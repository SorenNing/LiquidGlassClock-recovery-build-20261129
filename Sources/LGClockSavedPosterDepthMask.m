// LGClockSavedPosterDepthMask.m
// Weak-to-strong map from complication view -> depth mask layer.
#import "LGClockSavedPosterDepthMask.h"

@implementation LGClockSavedPosterDepthMask

// original IMPs 0x76e08 / 0x76e10 / 0x76e1c
- (NSMapTable *)masks {
    return _masks;
}

- (void)setMasks:(NSMapTable *)masks {
    _masks = masks;
}

- (void).cxx_destruct {
    _masks = nil;
}

@end
