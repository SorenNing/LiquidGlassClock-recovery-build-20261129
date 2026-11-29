#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#import "../RendererPipeline/LACClockMetal.h"
#import "../RendererPipeline/LACClockData.h"
#include "../FieldPipeline/LGCFieldPipeline.h"
#include <assert.h>
#include <fcntl.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

static void publish(LGCFieldView *publisher, unsigned width, unsigned height, unsigned cx, unsigned cy) {
    float *sdf=(float *)calloc(width*height,sizeof(float)); assert(sdf);
    for(unsigned y=0;y<height;++y)for(unsigned x=0;x<width;++x)
        sdf[(size_t)y*width+x]=hypotf((float)x-cx,(float)y-cy)-20;
    assert(LGCFieldViewPublish(publisher,0,1,width,height,width,height,sdf,width*height));free(sdf);
}
static uint64_t cursor(LGCFieldView *publisher, uint64_t *sequence) {
    uint64_t token=0,timestamp=0,ack=0;
    assert(LGCFieldViewObserve(publisher,0,&token,sequence,&timestamp,&ack));
    return ack;
}
static void finish(id<MTLCommandBuffer> command) {
    dispatch_semaphore_t completed=dispatch_semaphore_create(0);
    [command addCompletedHandler:^(id<MTLCommandBuffer> buffer) {
        (void)buffer; dispatch_semaphore_signal(completed);
    }];
    [command commit];
    assert(dispatch_semaphore_wait(completed,dispatch_time(DISPATCH_TIME_NOW,60*NSEC_PER_SEC))==0);
    assert(command.status==MTLCommandBufferStatusCompleted&&!command.error);
}
int main(int argc,char **argv) { @autoreleasepool {
    assert(argc==3);
    NSString *library=[NSString stringWithUTF8String:argv[1]];
    NSString *directory=[NSString stringWithUTF8String:argv[2]];
    NSString *main=[directory stringByAppendingPathComponent:@"field.bin"];
    NSString *editor=[directory stringByAppendingPathComponent:@"editor.bin"];
    NSString *poster=[directory stringByAppendingPathComponent:@"posters.bin"];
    LGCFieldView *publisher=LGCFieldViewOpen(main.fileSystemRepresentation,1,1); assert(publisher);
    LACClockBackboardOptions options={1,main.fileSystemRepresentation,editor.fileSystemRepresentation,poster.fileSystemRepresentation,library.fileSystemRepresentation,(uint32_t)geteuid()};
    assert(LACClockMetalInitialize(&options));
    id<MTLDevice>device=MTLCreateSystemDefaultDevice();assert(device);
    id<MTLCommandQueue>queue=[device newCommandQueue];assert(queue);
    const unsigned width=128,height=128;
    MTLTextureDescriptor *descriptor=[MTLTextureDescriptor texture2DDescriptorWithPixelFormat:MTLPixelFormatRGBA32Float width:width height:height mipmapped:NO];
    descriptor.storageMode=MTLStorageModeShared;
    descriptor.usage=MTLTextureUsageShaderRead|MTLTextureUsageRenderTarget;
    id<MTLTexture>source=[device newTextureWithDescriptor:descriptor];
    id<MTLTexture>destination=[device newTextureWithDescriptor:descriptor];assert(source&&destination);
    float *background=(float *)calloc(width*height*4,sizeof(float));assert(background);
    for(unsigned y=0;y<height;++y)for(unsigned x=0;x<width;++x){size_t i=4*((size_t)y*width+x);background[i]=(float)x/width;background[i+1]=(float)y/height;background[i+2]=.35;background[i+3]=1;}
    MTLRegion region=MTLRegionMake2D(0,0,width,height);
    [source replaceRegion:region mipmapLevel:0 withBytes:background bytesPerRow:width*16];
    publish(publisher,width,height,37,43);
    uint64_t sequence=0;assert(cursor(publisher,&sequence)==0);
    id<MTLCommandBuffer>stale=[queue commandBuffer];
    assert(LACClockMetalEncode(LACClockChannelMain,0,stale,source,destination));
    publish(publisher,width,height,75,82); // invalidate the tuple captured by stale encode
    finish(stale);
    assert(cursor(publisher,&sequence)==0); // stale GPU completion cannot ack a newer field
    id<MTLCommandBuffer>current=[queue commandBuffer];
    assert(!LACClockMetalEncode(LACClockChannelMain,0,current,source,source));
    assert(!LACClockMetalEncode(LACClockChannelMain,1,current,source,destination));
    assert(LACClockMetalEncode(LACClockChannelMain,0,current,source,destination));
    assert(cursor(publisher,&sequence)==0); // encoding alone is not completion
    finish(current);
    uint64_t ack=cursor(publisher,&sequence);assert(sequence&&ack>=sequence);
    float *pixels=(float *)calloc(width*height*4,sizeof(float));assert(pixels);
    [destination getBytes:pixels bytesPerRow:width*16 fromRegion:region mipmapLevel:0];
    // The imported filter returns a full opaque backdrop; a separate host glyph
    // mask clips it. Test localized RGB refraction, not a nonexistent alpha mask.
    unsigned nonzero=0;double changedX=0,changedY=0,checksum=0;
    for(unsigned y=0;y<height;++y)for(unsigned x=0;x<width;++x){
        size_t i=4*((size_t)y*width+x);double delta=0;
        for(unsigned c=0;c<4;++c){assert(isfinite(pixels[i+c]));checksum+=fabs(pixels[i+c]);if(c<3)delta+=fabs(pixels[i+c]-background[i+c]);}
        assert(fabs(pixels[i+3]-1)<.0001);
        if(delta>.001){++nonzero;changedX+=x;changedY+=y;assert(hypotf((float)x-75,(float)y-82)<33);}
    }
    assert(nonzero>100&&nonzero<5000);
    assert(fabs(changedX/nonzero-75)<5&&fabs(changedY/nonzero-82)<5);
    assert(checksum>100&&fabs(pixels[0]-background[0])<.0001&&fabs(pixels[1]-background[1])<.0001);
    assert(LGCFieldViewInvalidate(publisher,0));
    id<MTLCommandBuffer>invalid=[queue commandBuffer];
    assert(!LACClockMetalEncode(LACClockChannelMain,0,invalid,source,destination));
    printf("PASS production Metal encoder: finite pixels, localized glyph refraction, orientation, no alias, stale completion rejected, GPU completion acknowledged\n");
    NSDictionary *receipt=@{@"passed":@YES,@"suite":@"production-metal-public-runtime",@"refractedPixels":@(nonzero),@"requiresHostGlyphMask":@YES,@"checksum":@(checksum),@"staleCompletionRejected":@YES,@"deviceValidated":@NO,@"privateRegistrationValidated":@NO};
    NSData *json=[NSJSONSerialization dataWithJSONObject:receipt options:NSJSONWritingPrettyPrinted error:NULL];
    assert([json writeToFile:[directory stringByAppendingPathComponent:@"result.json"] atomically:YES]);
    LGCFieldViewClose(publisher);free(background);free(pixels);
} return 0; }
