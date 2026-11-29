// LGClockLiteState.m
// The lite editor keeps the same state object as the full editor; it only
// publishes the live stage progress that the preview header reads back.
#import "LGClockLiteState.h"
#import "LGClockSupport.h"

// File statics that mirror the two globals at 0xfc0e0 / 0xfc0e8 of the dylib.
static NSNumber *gLGClockStageProgress;
static NSDictionary *gLGClockStageMetadata;

@implementation LGClockLiteState

// original IMP 0x6ec7c — clamp to 0...1, publish number + styling dict
- (void)stageProgress {
    double progress = self.progress;
    progress = fmax(progress, 0.0);
    if (progress > 1.0) {
        progress = 1.0;
    }
    gLGClockStageProgress = @(progress);
    gLGClockStageMetadata = @{
        @"modern":   @YES,
        @"weight":   @(self.weight),
        @"softness": @(self.softness),
    };

    LGLog(@"stage progress %.3f weight %.3f softness %.3f",
          progress, self.weight, self.softness);
}

// original IMP 0x6edd8 — no-op override in the lite flavour
- (void)persistProgress {
}

@end
