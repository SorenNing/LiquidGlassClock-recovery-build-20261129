// LGClockRefractionView.m
// Backdrop-backed refraction layer view. +layerClass must hand CA a
// CABackdropLayer when the runtime has one, otherwise fall back to CALayer.
#import "LGClockRefractionView.h"
#import "LGClockSupport.h"
#import <QuartzCore/QuartzCore.h>

@implementation LGClockRefractionView

// original IMP 0x8c16c
+ (Class)layerClass {
    Class backdrop = NSClassFromString(@"CABackdropLayer");
    if (backdrop) {
        return backdrop;
    }
    return [CALayer class];
}

@end
