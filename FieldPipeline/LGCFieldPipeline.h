#ifndef LGC_FIELD_PIPELINE_H
#define LGC_FIELD_PIPELINE_H
#include <stddef.h>
#include <stdint.h>
#include "LACClockFieldPublisher.h"
#ifdef __cplusplus
extern "C" {
#endif
typedef struct LGCFieldView LGCFieldView;
LGCFieldView *LGCFieldViewOpen(const char *path, uint32_t slots, int create_if_missing);
void LGCFieldViewClose(LGCFieldView *view);
int LGCFieldViewPublish(LGCFieldView *view, uint32_t slot, uint32_t kind,
                        uint32_t width, uint32_t height, float points_width,
                        float points_height, const float *sdf, size_t samples);
int LGCFieldViewInvalidate(LGCFieldView *view, uint32_t slot);
int LGCFieldViewObserve(const LGCFieldView *view, uint32_t slot,
                        uint64_t *token, uint64_t *sequence,
                        uint64_t *timestamp, uint64_t *consumer_cursor);
/* Observation is read-only and never reports GPU completion. */
#ifdef __cplusplus
}
#endif
#endif
