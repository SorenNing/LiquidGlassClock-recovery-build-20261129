// LGClockGlassView.m
// Reconstructed from -[LGClockGlassView ...] implementations in liquidass.dylib.
// Each method keeps the original IMP address so it can be diffed against
// Assembly/LGClockGlassView.asm.

#import "LGClockGlassView.h"
#import "LGClockRefractionView.h"
#import "LGClockSupport.h"
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#import <mach/mach_time.h>

@implementation LGClockGlassView

#pragma mark - layer / glass backing

// original IMP 0x8c1ac
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (!self) return nil;

    self.userInteractionEnabled = NO;
    self.backgroundColor = [UIColor clearColor];
    self.opaque = NO;

    CGRect bounds = self.bounds;

    // glyph mask sits on the material layer and is what actually gets the
    // clock artwork path
    _glyphMask = [CAShapeLayer layer];
    _glyphMask.fillColor = [UIColor clearColor].CGColor;
    _glyphMask.strokeColor = [UIColor colorWithWhite:1.0 alpha:kLGClockMaskStrokeAlpha].CGColor;
    _glyphMask.lineWidth = 1.0;
    _glyphMask.contentsGravity = kCAGravityResize;
    _glyphMask.contentsScale = [UIScreen mainScreen].scale;
    _glyphMask.opacity = 1.0;

    _material = [[UIView alloc] initWithFrame:bounds];
    _material.backgroundColor = [UIColor clearColor];
    _material.layer.mask = _glyphMask;
    [self addSubview:_material];

    _blur = [[LGCStandaloneBlurView alloc] initWithFrame:bounds blurRadius:6.0];
    if ([_blur respondsToSelector:@selector(setFollowsSurfaceLiquidity:)]) {
        [_blur setFollowsSurfaceLiquidity:YES];
    }
    [_blur.layer setValue:@(1.0) forKey:@"scale"];
    [self addSubview:_blur];

    _vibrance = [[LGCStandaloneVibranceView alloc]
                 initWithFrame:bounds saturation:kLGClockVibranceSaturation contrast:1.0];
    [_vibrance setBrightness:kLGClockVibranceBrightness];
    _vibrance.layer.cornerRadius = 0;
    [self addSubview:_vibrance];

    // The glass surface only exists inside SpringBoard; Preview/PosterBoard get
    // a plain backdrop instead (this is the bundle check at 0x8c3e4..0x8c424)
    BOOL isSpringBoard = [[NSBundle mainBundle].bundleIdentifier isEqualToString:@"com.apple.springboard"];
    _editor = !isSpringBoard;
    _posterSlot = -1;

    // Original 0x8c48c allocates slots in PosterBoard only, not SpringBoard.
    BOOL isPosterBoard = [NSBundle.mainBundle.bundleIdentifier isEqualToString:@"com.apple.PosterBoard"];
    if (isPosterBoard) _posterSlot = LGClockAllocatePosterSlot();

    NSString *filterType = _editor ? @"dylv.liquidglass.clockeditor" : @"dylv.liquidglass.clock";
    if (_posterSlot >= 0) {
        filterType = [filterType stringByAppendingFormat:@".poster%ld", (long)_posterSlot];
    }

    // Original 0x8c518 uses LGClockRefractionView, nil groupName, clock filter type.
    _glass = [[LGClockRefractionView alloc] initWithFrame:bounds groupName:nil filterType:filterType];
    if ([_glass respondsToSelector:@selector(setLgNativeBlurRadiusOverride:)]) {
        [_glass setLgNativeBlurRadiusOverride:@(kLGClockGlassBlurRadius)];
    }
    if ([_glass respondsToSelector:@selector(setLgSpecularEnabledOverride:)]) {
        [_glass setLgSpecularEnabledOverride:@YES];
    }
    [self addSubview:_glass];

    _colorTint = [[UIView alloc] initWithFrame:bounds];
    _colorTint.userInteractionEnabled = NO;
    [self addSubview:_colorTint];

    _clockSpecular = [CAShapeLayer layer];
    _clockSpecular.contentsScale = [UIScreen mainScreen].scale;
    [self.layer addSublayer:_clockSpecular];

    _specularVibrance = [[LGCStandaloneVibranceView alloc]
                         initWithFrame:bounds saturation:kLGClockSpecularSaturation contrast:1.0];
    [_specularVibrance setBrightness:kLGClockSpecularBrightness];
    [self addSubview:_specularVibrance];

    // shared field: editor process maps the editor field, everything else
    // maps the plain clock field (0x8c77c..0x8c884)
    if (_posterSlot >= 0) _mapping = LGClockPosterFieldMap((unsigned)_posterSlot);
    else _mapping = _editor ? LGClockEditorFieldMap(YES) : LGClockMapSharedClockField();

    _firstGeneration = mach_absolute_time();
    LGRegisterClockView(self);
    return self;
}

#pragma mark - layout

// original IMP 0x8d89c
- (void)layoutSubviews {
    [super layoutSubviews];
    [self updateFieldOrientation];

    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    CGRect b = self.bounds;
    _material.frame = b;
    _colorTint.frame = b;
    _glyphMask.frame = b;
    _blur.frame = b;
    _glass.frame = b;
    _vibrance.frame = b;
    _clockSpecular.frame = b;
    _specularVibrance.frame = b;
    [CATransaction commit];

    if (LGDebugLoggingEnabled()) [self logClockGeometry:@"layout"];
}

// original IMP 0x8d9d8
- (float)updateFieldOrientation {
    if (!_mapping) return 0;
    UIWindow *window = self.window;
    if (!window) return 0;
    UIScreen *screen = window.screen;
    CGRect spaceBounds = screen.fixedCoordinateSpace.bounds;
    CGPoint p0 = [self convertPoint:CGPointZero toCoordinateSpace:screen.fixedCoordinateSpace];
    CGPoint p1 = [self convertPoint:CGPointMake(1, 0) toCoordinateSpace:screen.fixedCoordinateSpace];
    BOOL landscape = fabs(p1.x - p0.x) >= fabs(p1.y - p0.y);
    uint32_t orientation = landscape ? 2 : 1;
    LGClockFieldSetOrientation(_mapping, orientation, spaceBounds.size);
    if ([_glass respondsToSelector:@selector(lgInvalidateFilterContents)]) {
        [_glass lgInvalidateFilterContents];
    }
    return 0;
}

#pragma mark - appearance

// original IMP 0x8db88
- (void)setClockColor:(UIColor *)color {
    if ([_clockColor isEqual:color]) return;
    _clockColor = color;

    CGFloat h = 0, s = 0, b = 0, a = 1.0;
    [color getHue:&h saturation:&s brightness:&b alpha:&a];
    s = MIN(MAX(s, 0.0), 1.0);
    s = sqrt(s);
    CGFloat overlayAlpha = a * (s * kLGClockTintSaturationGain + kLGClockTintAlphaBase);
    UIColor *overlay = [color colorWithAlphaComponent:overlayAlpha];

    _colorTint.backgroundColor = overlay;
    _clockSpecular.strokeColor = overlay.CGColor;

    LGLog(@"[ClockColor] glass view=%p input=%@ alpha=%.3f saturation=%.3f overlay=%@",
          self, color, overlayAlpha, s, overlay);
}

// original IMP 0x8dcc8
- (float)refreshAppearance {
    id keyValue = LGGlassPreferenceValue(@"Clock.Blur");
    double radius = kLGClockDefaultBlur;
    if ([keyValue respondsToSelector:@selector(doubleValue)]) radius = [keyValue doubleValue];
    if (!isfinite(radius)) radius = kLGClockDefaultBlur;
    radius = MAX(radius, 0.0);
    radius = MIN(radius, kLGClockMaxBlur);

    [_blur setBlurRadius:radius];
    _blur.hidden = (_blur.blurRadius <= 0.0);
    [_blur applyFilters];
    [_glass applyFilters];
    return (float)radius;
}

- (BOOL)clockRendererReady {
    return _glass.lgFilterAttached && _glyphMask.path != NULL && self.fieldReady;
}

// original IMP 0x8ddb0
- (BOOL)fieldReady {
    if (!_mapping) return NO;
    if (!_glass) return NO;
    return LGClockFieldGenerationReady(_mapping, _firstGeneration);
}

// original IMP 0x8de1c
- (float)invalidateField {
    _invalidated = YES;
    _fieldEpoch++;
    LGClockFieldInvalidate(_mapping);
    return 0;
}

// original IMP 0x8f940
- (float)publishPendingField {
    if (!_mapping || !_pendingPath) return 0;
    CGPathRef pending = _pendingPath;
    _pendingPath = NULL;
    LGClockFieldPublish(_mapping, pending, _pendingSize, _digitText);
    CGPathRelease(pending);
    _publishedCount++;
    return 0;
}

// original IMP 0x8caa0
- (float)ensureFieldOwnership {
    if (!_mapping) {
        _mapping = _editor ? LGClockEditorFieldMap(YES) : LGClockMapSharedClockField();
    }
    [self updateFieldOrientation];
    if (_pendingPath) [self publishPendingField];
    return 0;
}

// original IMP 0x8dfb4
- (void)setGlyphPath:(CGPathRef)path canvasSize:(CGSize)canvasSize deferRendering:(BOOL)defer {
    for (CALayer *layer in [_glyphMask.sublayers copy]) [layer removeFromSuperlayer];

    CGFloat scale = self.window.screen.scale;
    if (scale <= 0) scale = [UIScreen mainScreen].scale;

    double bezel = kLGClockDefaultBezelWidth;
    id v = LGGlassPreferenceValue(@"Clock.BezelWidth");
    if ([v respondsToSelector:@selector(doubleValue)]) bezel = [v doubleValue];
    if (!isfinite(bezel)) bezel = kLGClockDefaultBezelWidth;
    bezel = MAX(bezel, 0.0);
    bezel = MIN(bezel, kLGClockMaxBezelWidth);

    CGPathRef scaled = LGClockScaledPath(path, canvasSize, scale, bezel);
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    _glyphMask.frame = (CGRect){CGPointZero, canvasSize};
    _glyphMask.path = scaled;
    if (scaled) CGPathRelease(scaled);
    [CATransaction commit];

    if (_pendingPath) CGPathRelease(_pendingPath);
    _pendingPath = path ? CGPathCreateCopy(path) : NULL;
    _pendingSize = canvasSize;
    _pendingDeferred = defer;
    if (!_pendingPath) { [self invalidateField]; return; }
    if (defer) return;
    [self ensureFieldOwnership];
    [self publishPendingField];
}

// original IMP 0x8ec7c
- (void)transitionDigits:(NSArray *)digits text:(NSString *)text animated:(BOOL)animated {
    if ([_digitText isEqualToString:text] && !animated) return;
    _digitText = [text copy];

    CGFloat scale = self.window.screen.scale;
    if (scale <= 0) scale = [UIScreen mainScreen].scale;

    double bezel = kLGClockDefaultBezelWidth;
    id v = LGGlassPreferenceValue(@"Clock.BezelWidth");
    if ([v respondsToSelector:@selector(doubleValue)]) bezel = [v doubleValue];
    bezel = MIN(MAX(bezel, 0.0), kLGClockMaxBezelWidth);

    NSUInteger count = MIN(digits.count, _digitPaths.count ?: digits.count);
    [CATransaction begin];
    [CATransaction setDisableActions:!animated];
    for (NSUInteger i = 0; i < count; i++) {
        CAShapeLayer *layer = (i < _digitPaths.count) ? _digitPaths[i] : nil;
        if (!layer) {
            layer = [CAShapeLayer layer];
            layer.contentsScale = scale;
            [_material.layer addSublayer:layer];
        }
        CGPathRef p = (__bridge CGPathRef)digits[i];
        layer.frame = (CGRect){CGPointZero, self.bounds.size};
        layer.path = p;
        if (animated) {
            CABasicAnimation *anim = [CABasicAnimation animationWithKeyPath:@"path"];
            anim.duration = kLGClockDigitTransitionDuration;
            anim.timingFunction =
                [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionLinear];
            anim.fillMode = kCAFillModeBoth;
            anim.removedOnCompletion = YES;
            [layer addAnimation:anim forKey:@"path"];
        }
    }
    [CATransaction commit];

    _digitTransition++;
    _pendingSize = self.bounds.size;
    [self publishPendingField];
}

// original IMP 0x8cc70
- (void)logClockGeometry:(NSString *)reason {
    if (!LGDebugLoggingEnabled()) return;
    LGLog(@"[ClockPosterField] reason=%@ process=%@ view=%p editor=%d slot=%ld mapping=%p "
          @"owner=%llu currentProducer=%llu generation=%llu consumed=%llu valid=%d "
          @"field=%ux%u points=%.3fx%.3f orientation=%u filter=%@ attached=%d",
          reason, NSProcessInfo.processInfo.processName, self, _editor, (long)_posterSlot,
          _mapping, _firstGeneration, _producer, _fieldEpoch, _publishedCount,
          [self fieldReady], 0u, 0u, _pendingSize.width, _pendingSize.height,
          LGClockFieldOrientation(_mapping), @"", 0);
}

// original IMP 0x90810
- (UIColor *)clockColor { return _clockColor; }

// original IMP 0x8df40
- (void)dealloc {
    LGUnregisterClockView(self);
    LGClockFieldUnmap(_mapping);
    _mapping = NULL;
    LGClockReleasePosterSlot(_posterSlot);
    if (_pendingPath) CGPathRelease(_pendingPath);
    _pendingPath = NULL;
}


@end
