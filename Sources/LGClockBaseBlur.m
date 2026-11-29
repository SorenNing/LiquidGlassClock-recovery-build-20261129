#import "LGClockBaseBlur.h"
#import <QuartzCore/QuartzCore.h>
#import <objc/message.h>
#import <math.h>

// Existing project preference-cache bridge; no original dylib dependency.
// Missing/non-numeric/non-finite Global.Liquidity defaults to 0.7 (0xc7870).
extern id LGGlassPreferenceValue(NSString *key);

@implementation LGBlurView {
    id _blurFilter;
    CALayer *_fadeLayer;
    double _appliedBlurRadius;
    BOOL _backdropConfigured;
}
@synthesize blurRadius = _blurRadius;
@synthesize followsSurfaceLiquidity = _followsSurfaceLiquidity;
@synthesize cornerRadius = _cornerRadius;
@synthesize qualityScale = _qualityScale;
@synthesize capturesAppIcon = _capturesAppIcon;

// Original 0x94504: plain CALayer fallback has no backdrop filtering.
+ (Class)layerClass {
    return NSClassFromString(@"CABackdropLayer") ?: [CALayer class];
}

// Original 0x94544. Deliberately no invented initWithFrame: default radius.
- (instancetype)initWithFrame:(CGRect)frame blurRadius:(double)radius {
    self = [super initWithFrame:frame];
    if (self) {
        _blurRadius = radius;
        _qualityScale = 0.35;
        @try { [self.layer setValue:@YES forKey:@"ignoresScreenClip"]; }
        @catch (__unused NSException *exception) {}
        self.userInteractionEnabled = NO;
        self.backgroundColor = UIColor.clearColor;
        self.opaque = NO;
        self.layer.cornerCurve = kCACornerCurveContinuous;
        [self applyFilters];
    }
    return self;
}

- (void)setCornerRadius:(double)radius {
    _cornerRadius = radius;
    self.layer.cornerRadius = radius;
    self.layer.cornerCurve = kCACornerCurveContinuous;
    self.layer.masksToBounds = YES;
}
- (void)didMoveToWindow { [super didMoveToWindow]; [self applyFilters]; }
- (void)layoutSubviews { [super layoutSubviews]; [self applyFilters]; }

// 0x947e4 uses 0.01, while filter replacement below uses 0.001.
- (void)setBlurRadius:(double)radius {
    if (fabs(_blurRadius - radius) <= 0.01) return;
    _blurRadius = radius;
    [self applyFilters];
}
- (void)setFollowsSurfaceLiquidity:(BOOL)follows {
    if (_followsSurfaceLiquidity == follows) return;
    _followsSurfaceLiquidity = follows;
    [self applyFilters];
}

// 0x94830..0x95004. Exception boundaries preserve the original private-API
// failure policy: stop this application, retain state, retry on next layout.
- (void)applyFilters {
    Class backdropClass = NSClassFromString(@"CABackdropLayer");
    CALayer *layer = self.layer;
    if (!backdropClass || ![layer isKindOfClass:backdropClass]) return;
    @try {
        if (self.blurRadius <= 0.0) {
            // Original only clears the root's filters here; it does NOT remove
            // an already-created fade backdrop. Preserve that observable quirk.
            if (layer.filters.count) layer.filters = nil;
            return;
        }
        if (!_backdropConfigured) {
            [layer setValue:@NO forKey:@"layerUsesCoreImageFilters"];
            [layer setValue:@YES forKey:@"windowServerAware"];
            if (![layer valueForKey:@"groupName"])
                [layer setValue:NSUUID.UUID.UUIDString forKey:@"groupName"];
            _backdropConfigured = YES;
        }
        double opacity = 1.0;
        double radius = self.blurRadius;
        BOOL fade = NO;
        if (self.followsSurfaceLiquidity) {
            id value = LGGlassPreferenceValue(@"Global.Liquidity");
            double liquidity = [value respondsToSelector:@selector(doubleValue)] ? [value doubleValue] : 0.7;
            if (!isfinite(liquidity)) liquidity = 0.7;
            if (liquidity < 1.0) {
                // 0x94af8..0x94b30: ((max(L, .1)-.1)*.65)/.9+.35.
                opacity = ((fmax(liquidity, 0.1) - 0.1) * 0.65) / 0.9 + 0.35;
                fade = opacity < 1.0;
            }
            if (!fade) {
                // _LGBlurRadiusWithLiquidity at 0x90b30 re-reads preference.
                value = LGGlassPreferenceValue(@"Global.Liquidity");
                liquidity = [value respondsToSelector:@selector(doubleValue)] ? [value doubleValue] : 0.7;
                if (!isfinite(liquidity)) liquidity = 0.7;
                radius *= fmin(fmax(liquidity, 0.1), 2.0);
            }
        }
        BOOL replaced = NO;
        if (!_blurFilter || !(fabs(_appliedBlurRadius - radius) <= 0.001)) {
            Class filterClass = NSClassFromString(@"CAFilter");
            SEL factory = NSSelectorFromString(@"filterWithName:");
            if (!filterClass || ![filterClass respondsToSelector:factory]) return;
            id filter = ((id (*)(id, SEL, id))objc_msgSend)(filterClass, factory, @"gaussianBlur");
            if (!filter) return;
            [filter setValue:@(radius) forKey:@"inputRadius"];
            [filter setValue:@YES forKey:@"inputNormalizeEdges"];
            _blurFilter = filter;
            _appliedBlurRadius = radius;
            replaced = YES;
        }
        if (fade && !_fadeLayer) {
            _fadeLayer = [backdropClass layer];
            [_fadeLayer setValue:@NO forKey:@"layerUsesCoreImageFilters"];
            [_fadeLayer setValue:@YES forKey:@"windowServerAware"];
            [layer addSublayer:_fadeLayer];
        } else if (opacity >= 1.0 && _fadeLayer) {
            [_fadeLayer removeFromSuperlayer];
            _fadeLayer = nil;
        }
        if (_fadeLayer) {
            [_fadeLayer setValue:[layer valueForKey:@"groupName"] forKey:@"groupName"];
            _fadeLayer.frame = layer.bounds;
            _fadeLayer.opacity = (float)opacity;
            if (replaced || _fadeLayer.filters.firstObject != _blurFilter)
                _fadeLayer.filters = @[_blurFilter];
            if (layer.filters.count) layer.filters = nil;
        } else if (replaced || layer.filters.count != 1 || layer.filters.firstObject != _blurFilter) {
            layer.filters = @[_blurFilter];
        }
    } @catch (__unused NSException *exception) {}
}
@end
