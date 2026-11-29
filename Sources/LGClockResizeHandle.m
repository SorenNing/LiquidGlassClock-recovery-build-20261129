// LGClockResizeHandle.m
// Round grab handle used while the clock is being resized. Draws a stroked
// ring (radius 16, stroke 12) inside a background container and reports its
// adjustments through an `adjust` block (+0.1 / -0.1 per accessibility step).
#import "LGClockResizeHandle.h"
#import "LGClockSupport.h"
#import <QuartzCore/QuartzCore.h>

@implementation LGClockResizeHandle

// original IMP 0x6258c
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.isAccessibilityElement = YES;
        self.accessibilityLabel = @"Clock size";
        self.accessibilityTraits = UIAccessibilityTraitAdjustable;
    }
    return self;
}

// original IMP 0x62624
- (void)commonInitWithBlurRadius:(double)blurRadius {
    UIView *container = [[UIView alloc] initWithFrame:self.bounds];
    self.backgroundContainer = container;

    container = self.backgroundContainer;
    container.userInteractionEnabled = NO;
    [self addSubview:container];

    // ring path: centre (14,14), radius 16, from 0 to M_PI_2
    UIBezierPath *ring = [UIBezierPath bezierPathWithArcCenter:CGPointMake(14.0, 14.0)
                                                        radius:16.0
                                                    startAngle:0.0
                                                      endAngle:M_PI_2
                                                     clockwise:YES];
    CGPathRef stroked = CGPathCreateCopyByStrokingPath(ring.CGPath, NULL,
                                                       12.0, kCGLineCapRound,
                                                       kCGLineJoinRound, 1.0);

    CAShapeLayer *ringLayer = [CAShapeLayer layer];
    ringLayer.path = stroked;

    CALayer *shapeLayer = [CALayer layer];
    shapeLayer.frame = self.bounds;
    [shapeLayer addSublayer:ringLayer];
    self.backgroundContainer.layer.mask = shapeLayer;

    LGBlurView *blur = [[LGBlurView alloc] initWithFrame:self.bounds blurRadius:blurRadius];
    [self.backgroundContainer addSubview:blur];

    LGVibranceView *vibrance = [[LGVibranceView alloc] initWithFrame:self.bounds
                                                         saturation:0.0
                                                           contrast:0.0];
    [vibrance setBrightness:kLGClockVibranceBrightness];
    [self.backgroundContainer addSubview:vibrance];

    LGVibranceView *innerGlow = [[LGVibranceView alloc] initWithFrame:self.bounds
                                                           saturation:0.0
                                                             contrast:0.0];
    [innerGlow setBrightness:kLGClockSpecularBrightness];
    [innerGlow setDiameter:150.0];
    self.innerGlowView = innerGlow;
    [self.backgroundContainer addSubview:self.innerGlowView];

    CAShapeLayer *outline = [CAShapeLayer layer];
    outline.path = stroked;
    outline.fillColor = [UIColor clearColor].CGColor;
    outline.strokeColor = [UIColor colorWithWhite:1.0 alpha:0.22].CGColor;
    outline.lineWidth = 0.5;
    [self.backgroundContainer.layer addSublayer:outline];

    CGPathRelease(stroked);
}

// original IMP 0x62a70
- (void)unclipHierarchy {
    self.clipsToBounds = NO;
    self.layer.masksToBounds = NO;
}

// original IMP 0x62ac8 — resets the container transform to identity
- (void)updateShapeWithTransform:(CGAffineTransform)transform shiftX:(CGFloat)shiftX shiftY:(CGFloat)shiftY {
    self.backgroundContainer.transform = CGAffineTransformIdentity;
}

// original IMP 0x62b24
- (void)accessibilityIncrement {
    void (^adjust)(double) = self.adjust;
    if (adjust) {
        adjust(0.1);
    }
}

// original IMP 0x62ba4
- (void)accessibilityDecrement {
    void (^adjust)(double) = self.adjust;
    if (adjust) {
        adjust(-0.1);
    }
}

// original IMPs 0x62c24 / 0x62c34
- (id)adjust {
    return _adjust;
}

- (void)setAdjust:(id)adjust {
    _adjust = [adjust copy];
}

- (void).cxx_destruct {
    _adjust = nil;
}

@end
