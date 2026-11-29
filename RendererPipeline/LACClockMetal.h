#pragma once
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#include "LACClockFilterContract.h"
// Data paths passed explicitly; this API does not install Backboard hooks.
typedef struct LACClockBackboardOptions {
    uint32_t version;
    const char *mainFieldPath;
    const char *editorFieldPath;
    const char *posterFieldsPath;
    const char *metalLibraryPath;
    uint32_t fieldOwnerUID;
} LACClockBackboardOptions;
/* Backend internals: never import/execute the uploaded Mach-O. */
bool LACClockMetalInitialize(const LACClockBackboardOptions *options);
bool LACClockMetalEncode(LACClockChannel channel,uint32_t slot,
                         id<MTLCommandBuffer> buffer,id<MTLTexture> source,
                         id<MTLTexture> destination);
// Host may consult this only as a liveness/readiness hint after publishing a
// real glyph field. The producer itself cannot manufacture consumer ACKs.
int LACClockMetalRendererReady(LACClockChannel channel,uint32_t slot,
                               uint64_t token,uint64_t sequence,uint64_t timestamp);
