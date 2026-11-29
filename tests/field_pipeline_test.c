#define _GNU_SOURCE
#define _POSIX_C_SOURCE 200809L
#include "../FieldPipeline/LGCFieldProtocol.h"
#include "../FieldPipeline/LACClockSDF.h"
#include "../FieldPipeline/LACClockFieldPublisher.h"
#include "../FieldPipeline/NGClockFieldCodec.h"
#include <assert.h>
#include <fcntl.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

int main(void) {
    char path[]="/tmp/lgc-field-XXXXXX"; int seed=mkstemp(path); assert(seed>=0); close(seed); unlink(path);
    LACClockFieldPublisher *p=LACClockFieldPublisherOpen(path,1,1); assert(p);
    int fd=open(path,O_RDWR|O_CLOEXEC); assert(fd>=0); struct stat st; assert(fstat(fd,&st)==0);
    assert(st.st_size==LGC_FIELD_SLOT_BYTES);
    unsigned char *map=mmap(NULL,st.st_size,PROT_READ|PROT_WRITE,MAP_SHARED,fd,0); assert(map!=MAP_FAILED);
    const float field[4]={1.0f,-1.0f,0.5f,-0.0f};
    assert(LACClockFieldPublish(p,0,1,2,2,2,2,field,4));
    unsigned char snap[64+sizeof(field)] __attribute__((aligned(8)));
    assert(LGCFieldCopyStable(map,st.st_size,snap,sizeof(snap)));
    LGCFieldHeader h; memcpy(&h,snap,sizeof(h)); assert(h.magic==LGC_FIELD_MAGIC && h.sequence%2==0);
    uint64_t token=h.token_10, seq=h.sequence, ts=h.mach_absolute_time, cursor=99;
    assert(LACClockFieldObserve(p,0,&token,&seq,&ts,&cursor)); assert(token==h.token_10 && seq==h.sequence && ts==h.mach_absolute_time);
    assert(cursor==0); /* reader success is not acknowledgement */
    uint16_t half[4]; assert(NGClockFieldSnapshotToR16(snap,sizeof(snap),half,sizeof(half)));
    assert(half[0]==0x3c00 && half[1]==0xbc00 && half[2]==0x3800 && half[3]==0x8000);
    uint8_t cov[25]={0}; cov[12]=255; float sdf[25]; assert(LACClockSDFCreate(cov,5,5,5,2,sdf,25));
    assert(LACClockFieldPublish(p,0,4,5,5,2.5f,2.5f,sdf,25));
    unsigned char glyph[64+sizeof(sdf)] __attribute__((aligned(8))); assert(LGCFieldCopyStable(map,st.st_size,glyph,sizeof(glyph)));
    assert(NGClockFieldSnapshotToR16(glyph,sizeof(glyph),half,sizeof(half))==0); /* capacity too small */
    uint16_t glyph_half[25]; assert(NGClockFieldSnapshotToR16(glyph,sizeof(glyph),glyph_half,sizeof(glyph_half)));
    LGCFieldHeader *live=(LGCFieldHeader *)map; live->token_10^=1;
    assert(LGCFieldCopyStable(map,st.st_size,glyph,sizeof(glyph))); /* coherent foreign writer is structurally valid */
    assert(!LACClockFieldObserve(p,0,&token,&seq,&ts,&cursor)); /* owner-specific observation rejects it */
    assert(LACClockFieldInvalidate(p,0)==0); /* foreign token cannot invalidate */
    live->token_10=h.token_10; assert(LACClockFieldInvalidate(p,0)); assert(!LGCFieldCopyStable(map,st.st_size,glyph,sizeof(glyph)));
    assert(!LACClockFieldPublish(p,0,1,2,2,2,2,(float[]){NAN,0,0,0},4));
    munmap(map,st.st_size); close(fd); LACClockFieldPublisherClose(p); unlink(path);
    char link[]="/tmp/lgc-field-link"; unlink(link); assert(symlink(path,link)==0); assert(!LACClockFieldPublisherOpen(link,1,0)); unlink(link);
    puts("PASS field pipeline: coverage->SDF->publish->stable snapshot->R16, validation, token, invalidation, symlink policy"); return 0;
}
