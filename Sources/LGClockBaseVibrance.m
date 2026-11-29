#import "LGClockBaseVibrance.h"
#import <QuartzCore/QuartzCore.h>
#import <objc/message.h>
#import <math.h>

// _LGVibranceFilters 0x9394c, constant array 0xe77a0 -> 0xe7118:
// colorSaturate, colorContrast, in that order. Each consumes inputAmount.
static NSMutableArray *LGClockCreateVibranceFilters(double saturation, double contrast) {
    Class filterClass = NSClassFromString(@"CAFilter");
    if (!filterClass) return nil;
    NSMutableArray *filters = [NSMutableArray array];
    NSArray *names = @[@"colorSaturate", @"colorContrast"];
    NSArray *amounts = @[@(saturation), @(contrast)];
    SEL factory = NSSelectorFromString(@"filterWithType:");
    for (NSUInteger i = 0; i < names.count; ++i) {
        @try {
            id filter = ((id (*)(id, SEL, id))objc_msgSend)(filterClass, factory, names[i]);
            if (filter) {
                // The original retains/adds a filter even if its KVC input
                // throws; factory failures skip only that filter.
                @try { [filter setValue:amounts[i] forKey:@"inputAmount"]; }
                @catch (__unused NSException *exception) {}
                [filters addObject:filter];
            }
        } @catch (__unused NSException *exception) {}
    }
    return filters;
}

@implementation LGVibranceView {
    CGSize _baseSize;
    double _saturation;
    double _contrast;
    NSArray *_filters;
    BOOL _backdropConfigured;
}
@synthesize brightness = _brightness;
@synthesize captureScale = _captureScale;

// Original 0x93b8c.
+ (Class)layerClass {
    return NSClassFromString(@"CABackdropLayer") ?: [CALayer class];
}
// Original defaults: doubles at 0xc7898 and 0xc7780.
- (instancetype)initWithFrame:(CGRect)frame {
    return [self initWithFrame:frame saturation:1.85 contrast:1.06];
}
// Original 0x93be0; brightness starts at the zero-initialized ivar value.
- (instancetype)initWithFrame:(CGRect)frame saturation:(double)saturation contrast:(double)contrast {
    self = [super initWithFrame:frame];
    if (self) {
        _baseSize = frame.size;
        _saturation = saturation;
        _contrast = contrast;
        _captureScale = 1.0;
        self.userInteractionEnabled = NO;
        self.backgroundColor = UIColor.clearColor;
        self.opaque = NO;
        self.clipsToBounds = YES;
        self.layer.cornerRadius = frame.size.height * 0.5;
        self.layer.cornerCurve = kCACornerCurveContinuous;
        [self applyFilters];
    }
    return self;
}
- (void)didMoveToWindow { [super didMoveToWindow]; [self applyFilters]; }
- (void)layoutSubviews { [super layoutSubviews]; [self applyFilters]; }

// Original 0x93df8: reject non-positive/non-finite, update at delta >= .001.
- (void)setCaptureScale:(double)scale {
    if (!isfinite(scale) || scale <= 0.0) return;
    if (fabs(_captureScale - scale) < 0.001) return;
    _captureScale = scale;
    _backdropConfigured = NO;
    [self applyFilters];
}
// 0x93e88..0x93ef4; invalidate filters, not backdrop configuration.
- (void)setBrightness:(double)brightness {
    if (fabs(_brightness - brightness) < 0.001) return;
    _brightness = brightness;
    _filters = nil;
    [self applyFilters];
}

// Original 0x93ef8..0x9422c. Private API absence preserves the original
// no-filter fallback; there is no visual-effect substitute.
- (void)applyFilters {
    Class backdropClass = NSClassFromString(@"CABackdropLayer");
    CALayer *layer = self.layer;
    if (!backdropClass || ![layer isKindOfClass:backdropClass]) return;
    @try {
        if (!_backdropConfigured) {
            [layer setValue:@NO forKey:@"layerUsesCoreImageFilters"];
            [layer setValue:@YES forKey:@"windowServerAware"];
            [layer setValue:@(_captureScale) forKey:@"scale"];
            _backdropConfigured = YES;
        }
        if (!_filters.count) {
            NSMutableArray *filters = LGClockCreateVibranceFilters(_saturation, _contrast);
            if (!(fabs(_brightness) <= 0.001)) {
                Class filterClass = NSClassFromString(@"CAFilter");
                if (filterClass) {
                    SEL factory = NSSelectorFromString(@"filterWithType:");
                    id brightnessFilter = ((id (*)(id, SEL, id))objc_msgSend)(filterClass, factory, @"colorBrightness");
                    if (brightnessFilter) {
                        [brightnessFilter setValue:@(_brightness) forKey:@"inputAmount"];
                        [filters addObject:brightnessFilter];
                    }
                }
            }
            _filters = [filters copy];
        }
        if (_filters.count && ![layer.filters isEqualToArray:_filters])
            layer.filters = _filters;
    } @catch (__unused NSException *exception) {}
}

// Original 0x94230. Frame changes through UIKit alone do not rewrite baseSize.
- (void)updateShapeForBounds:(CGRect)frame {
    _baseSize = frame.size;
    self.frame = frame;
    [self updateShapeWithScale:1.0 stretchX:1.0 stretchY:1.0 shiftX:0.0 shiftY:0.0];
}
// Original 0x9428c: parent size if present, per-axis fallback 60, center about
// half the parent size (ignoring parent bounds.origin), no transform applied.
- (void)updateShapeWithScale:(double)scale stretchX:(double)stretchX stretchY:(double)stretchY shiftX:(double)shiftX shiftY:(double)shiftY {
    CGSize size = self.superview ? self.superview.bounds.size : _baseSize;
    double width = size.width > 0.0 ? size.width : 60.0;
    double height = size.height > 0.0 ? size.height : 60.0;
    self.bounds = CGRectMake(0.0, 0.0, width * scale * stretchX, height * scale * stretchY);
    self.center = CGPointMake(width * 0.5 + shiftX, height * 0.5 + shiftY);
    self.layer.cornerRadius = CGRectGetHeight(self.bounds) * 0.5;
}
@end
