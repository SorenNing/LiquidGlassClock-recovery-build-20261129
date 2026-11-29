#ifndef LGC_FIELD_PROTOCOL_H
#define LGC_FIELD_PROTOCOL_H
#include <stdint.h>
#include <stddef.h>
#define LGC_FIELD_MAGIC 0x4c474446u
#define LGC_FIELD_VERSION 2u
#define LGC_FIELD_SLOT_BYTES 0x400040u
#define LGC_FIELD_PIXEL_BYTES 0x400000u
#define LGC_FIELD_HEADER_SIZE 0x40u

typedef struct LGCFieldHeader {
    uint32_t magic, version;
    uint64_t sequence, token_10, mach_absolute_time, reserved_20;
    uint32_t width, height;
    float points_width, points_height;
    uint32_t kind, reserved_3c;
} LGCFieldHeader;
#ifdef __cplusplus
static_assert(sizeof(LGCFieldHeader)==64, "field header must be 64 bytes");
static_assert(offsetof(LGCFieldHeader,width)==0x28, "width offset");
#else
_Static_assert(sizeof(LGCFieldHeader)==64, "field header must be 64 bytes");
_Static_assert(offsetof(LGCFieldHeader,width)==0x28, "width offset");
#endif
/* +0x20 is an opaque downstream cursor; its recovered units are unresolved.
 * Never infer GPU completion merely from a nonzero cursor or a stable copy. */
static inline int LGCFieldHeaderValid(const LGCFieldHeader *h) {
    return h && h->magic==LGC_FIELD_MAGIC && h->version==LGC_FIELD_VERSION &&
      h->token_10 && h->mach_absolute_time && h->width && h->height && h->width<=1024u && h->height<=1024u &&
      (uint64_t)h->width*h->height*4u<=LGC_FIELD_PIXEL_BYTES && h->points_width>0.0f &&
      h->points_width<=2048.0f && h->points_height>0.0f && h->points_height<=2048.0f &&
      h->kind>=1u && h->kind<=4u;
}
#ifdef __cplusplus
extern "C" {
#endif
int LGCFieldCopyStable(const void *mapped,size_t mapped_size,void *out,size_t out_capacity);
#ifdef __cplusplus
}
#endif
#endif
