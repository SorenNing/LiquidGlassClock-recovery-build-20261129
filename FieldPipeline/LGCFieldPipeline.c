#include "LGCFieldPipeline.h"
#include <stdlib.h>
struct LGCFieldView { LACClockFieldPublisher *publisher; };
LGCFieldView *LGCFieldViewOpen(const char *path,uint32_t slots,int create) {
    LGCFieldView *v=calloc(1,sizeof(*v));
    if(!v) return NULL;
    v->publisher=LACClockFieldPublisherOpen(path,slots,create);
    if(!v->publisher) { free(v); return NULL; }
    return v;
}
void LGCFieldViewClose(LGCFieldView *v) { if(v) { LACClockFieldPublisherClose(v->publisher); free(v); } }
int LGCFieldViewPublish(LGCFieldView *v,uint32_t slot,uint32_t kind,uint32_t w,uint32_t h,float pw,float ph,const float *s,size_t n) { return v && LACClockFieldPublish(v->publisher,slot,kind,w,h,pw,ph,s,n); }
int LGCFieldViewInvalidate(LGCFieldView *v,uint32_t slot) { return v && LACClockFieldInvalidate(v->publisher,slot); }
int LGCFieldViewObserve(const LGCFieldView *v,uint32_t slot,uint64_t *token,uint64_t *seq,uint64_t *timestamp,uint64_t *cursor) { return v && LACClockFieldObserve(v->publisher,slot,token,seq,timestamp,cursor); }
