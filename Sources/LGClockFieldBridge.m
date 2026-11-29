#import "LGClockSupport.h"
#import "../FieldPipeline/LGCFieldPipeline.h"
#import "../FieldPipeline/LACClockSDF.h"
#import "../GlyphPipeline/LACClockTextField.h"
#import <QuartzCore/QuartzCore.h>
#import <math.h>
#import <stdlib.h>
#import <string.h>

// Main-thread ownership only. Each source view owns exactly one slot; a second
// main/editor source cannot overwrite a live source. Poster slots share one
// locked publisher but have distinct owners, tokens/sequences and invalidation.
typedef struct {
    LGCFieldView *publisher;
    unsigned references;
    BOOL occupied[16];
} LGChannel;
typedef struct {
    LGChannel *channel;
    unsigned slot;
    uint32_t kind;
    uint64_t token, sequence, timestamp;
} LGFieldHandle;
static LGChannel gChannels[3];
static BOOL gAllocatedPosterSlots[16];
static NSMutableSet<NSValue *> *gHandles;

static LGFieldHandle *LGKnownHandle(void *opaque) {
    if (!NSThread.isMainThread || !opaque || ![gHandles containsObject:[NSValue valueWithPointer:opaque]]) return NULL;
    return opaque;
}
static void *LGOpenField(unsigned channel, unsigned slot, BOOL create) {
    if (!NSThread.isMainThread || channel > 2 || slot >= (channel == 2 ? 16u : 1u)) return NULL;
    LGChannel *entry = &gChannels[channel];
    if (entry->occupied[slot]) return NULL;
    if (!entry->publisher) {
        // Separate from original-plugin files: never resize/corrupt an installed
        // LiquidAss field. No automatic privileged directory or sandbox mutation.
        NSString *name = channel == 0 ? @"main" : channel == 1 ? @"editor" : @"posters";
        NSString *path = [NSString stringWithFormat:@"/var/mobile/Library/Accessibility/com.ning.lgc-%@-v2.bin", name];
        // Parent is provisioned by an explicitly validated package/sandbox policy.
        // Never alter permissions of the shared system Accessibility directory.
        entry->publisher = LGCFieldViewOpen(path.fileSystemRepresentation, channel == 2 ? 16 : 1, create);
        if (!entry->publisher) return NULL;
    }
    LGFieldHandle *handle = calloc(1, sizeof(*handle));
    if (!handle) {
        if (!entry->references) { LGCFieldViewClose(entry->publisher); entry->publisher = NULL; }
        return NULL;
    }
    handle->channel = entry; handle->slot = slot; handle->kind = 1;
    entry->occupied[slot] = YES; ++entry->references;
    if (!gHandles) gHandles = NSMutableSet.new;
    [gHandles addObject:[NSValue valueWithPointer:handle]];
    return handle;
}
void *LGClockMapSharedClockField(void) { return LGOpenField(0, 0, YES); }
void *LGClockEditorFieldMap(BOOL create) { return LGOpenField(1, 0, create); }
void *LGClockPosterFieldMap(unsigned int slot) { return LGOpenField(2, slot, YES); }
long LGClockAllocatePosterSlot(void) {
    if (!NSThread.isMainThread) return -1;
    for (unsigned i = 0; i < 16; ++i) if (!gAllocatedPosterSlots[i]) {
        gAllocatedPosterSlots[i] = YES; return i;
    }
    return -1;
}
void LGClockReleasePosterSlot(long slot) {
    if (NSThread.isMainThread && slot >= 0 && slot < 16) gAllocatedPosterSlots[slot] = NO;
}
void LGClockFieldUnmap(void *opaque) {
    LGFieldHandle *handle = LGKnownHandle(opaque); if (!handle) return;
    LGChannel *channel = handle->channel;
    LGCFieldViewInvalidate(channel->publisher, handle->slot);
    channel->occupied[handle->slot] = NO;
    [gHandles removeObject:[NSValue valueWithPointer:opaque]];
    if (!--channel->references) { LGCFieldViewClose(channel->publisher); channel->publisher = NULL; }
    free(handle);
}
void LGClockFieldInvalidate(void *opaque) {
    LGFieldHandle *handle = LGKnownHandle(opaque); if (!handle) return;
    LGCFieldViewInvalidate(handle->channel->publisher, handle->slot);
    handle->token = handle->sequence = handle->timestamp = 0;
}
void LGClockFieldSetOrientation(void *opaque, uint32_t orientation, CGSize screen) {
    LGFieldHandle *handle = LGKnownHandle(opaque);
    if (handle && orientation >= 1 && orientation <= 4) handle->kind = orientation;
    // Kind is stored on the next coherent publish. Screen size never overwrites
    // the glyph's local point size or the consumer cursor in mapped storage.
}
uint32_t LGClockFieldOrientation(void *opaque) {
    LGFieldHandle *handle = LGKnownHandle(opaque); return handle ? handle->kind : 0;
}
static BOOL LGPublishSamples(LGFieldHandle *handle, uint32_t width, uint32_t height,
                            CGSize points, const float *samples, size_t count) {
    if (!handle || !LGCFieldViewPublish(handle->channel->publisher, handle->slot, handle->kind,
             width, height, (float)points.width, (float)points.height, samples, count)) return NO;
    uint64_t cursor = 0;
    if (!LGCFieldViewObserve(handle->channel->publisher, handle->slot,
            &handle->token, &handle->sequence, &handle->timestamp, &cursor)) {
        LGClockFieldInvalidate(handle); return NO;
    }
    return YES;
}
BOOL LGClockFieldGenerationReady(void *opaque, uint64_t firstGeneration) {
    LGFieldHandle *handle = LGKnownHandle(opaque);
    if (!handle || !handle->sequence || !handle->timestamp || handle->timestamp < firstGeneration) return NO;
    uint64_t token=0, sequence=0, timestamp=0, cursor=0;
    if (!LGCFieldViewObserve(handle->channel->publisher, handle->slot, &token,&sequence,&timestamp,&cursor)) return NO;
    return token == handle->token && sequence == handle->sequence && timestamp == handle->timestamp &&
           !(sequence & 1) && cursor >= sequence;
}
BOOL LGClockFieldPublishView(void *opaque, UIView *source, CGFloat scale) {
    LGFieldHandle *handle = LGKnownHandle(opaque); if (!handle || !source) return NO;
    LACClockSDFSnapshot snapshot = {0};
    if (!LACClockGetSDFForView(source, (float)scale, 0, &snapshot)) {
        LGClockFieldInvalidate(handle); return NO;
    }
    return LGPublishSamples(handle, snapshot.width, snapshot.height,
           CGSizeMake(snapshot.points_width, snapshot.points_height), snapshot.distance, snapshot.count);
}
void LGClockFieldPublish(void *opaque, CGPathRef path, CGSize size, NSString *text) {
    LGFieldHandle *handle = LGKnownHandle(opaque);
    if (!handle) return;
    if (!path || CGPathIsEmpty(path) || !isfinite(size.width) || !isfinite(size.height) || size.width <= 0 || size.height <= 0 || size.width > 1024 || size.height > 1024) {
        LGClockFieldInvalidate(handle); return;
    }
    CGFloat scale = MIN(2.0, MIN(1024.0 / size.width, 1024.0 / size.height));
    if (scale < 1) { LGClockFieldInvalidate(handle); return; }
    size_t width = (size_t)ceil(size.width * scale), height = (size_t)ceil(size.height * scale);
    uint8_t *coverage = calloc(width, height);
    float *samples = malloc(width * height * sizeof(float));
    CGColorSpaceRef gray = CGColorSpaceCreateDeviceGray();
    CGContextRef context = coverage && gray ? CGBitmapContextCreate(coverage,width,height,8,width,gray,kCGImageAlphaNone) : NULL;
    BOOL ok = NO;
    if (context && samples) {
        CGContextTranslateCTM(context, 0, height);
        CGContextScaleCTM(context, scale, -scale);
        CGContextSetGrayFillColor(context, 1, 1);
        CGContextAddPath(context,path); CGContextFillPath(context); CGContextFlush(context);
        if (LACClockSDFCreate(coverage,(uint32_t)width,(uint32_t)height,width,(float)scale,samples,width*height))
            ok = LGPublishSamples(handle,(uint32_t)width,(uint32_t)height,size,samples,width*height);
    }
    if (!ok) LGClockFieldInvalidate(handle);
    if (context) CGContextRelease(context);
    if (gray) CGColorSpaceRelease(gray);
    free(coverage); free(samples);
}
