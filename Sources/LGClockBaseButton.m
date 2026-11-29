#import "LGClockBaseButton.h"
#import "LGClockBaseBlur.h"
#import "LGClockBaseVibrance.h"
#import <QuartzCore/QuartzCore.h>
#import <math.h>

/* Evidence: Meta/glass-base-evidence/{LGButtonView,LGVibranceGlowView}.asm.
 * Addresses below are the actual first instructions (metadata IMPs are -8).
 * This is a source-level clock subset, not a binary-layout compatible shim.
 * No menu forwarding, shader registration, or claim of custom-filter parity.
 */
@interface LGVibranceGlowView ()
@property(nonatomic, strong) LGVibranceView *vibrance;
@property(nonatomic, strong) CAGradientLayer *glowMask;
@property(nonatomic, readwrite) CGPoint glowPoint;
@property(nonatomic) NSUInteger releaseGeneration;
@end

@implementation LGVibranceGlowView
// 0x973dc: separate vibrance + radial gradient mask, initially hidden.
- (instancetype)initWithFrame:(CGRect)frame {
    if ((self = [super initWithFrame:frame])) {
        self.userInteractionEnabled = NO;
        self.accessibilityElementsHidden = YES;
        self.clipsToBounds = YES;
        self.alpha = 0.0;
        self.hidden = YES;
        _vibrance = [[LGVibranceView alloc] initWithFrame:self.bounds
                                            saturation:2.2 contrast:1.08];
        _vibrance.brightness = 0.2;
        _vibrance.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        _glowMask = [CAGradientLayer layer];
        _glowMask.type = kCAGradientLayerRadial;
        _glowMask.startPoint = CGPointMake(0.5, 0.5);
        _glowMask.endPoint = CGPointMake(1.0, 1.0);
        _glowMask.colors = @[(__bridge id)UIColor.whiteColor.CGColor,
            (__bridge id)[UIColor colorWithWhite:1 alpha:0.45].CGColor,
            (__bridge id)UIColor.clearColor.CGColor];
        // Endpoint locations inferred; original CFArray not decoded.
        _glowMask.locations = @[@0.0, @0.5, @1.0];
        _vibrance.layer.mask = _glowMask;
        [self addSubview:_vibrance];
    }
    return self;
}
- (double)brightness { return self.vibrance.brightness; }
- (void)setBrightness:(double)value { self.vibrance.brightness = value; }
- (void)setDiameter:(double)value {
    _diameter = value;
    [self moveToPoint:self.glowPoint];
}
// 0x97a60: mask rect is centered on the recorded local touch point.
- (void)moveToPoint:(CGPoint)point {
    _glowPoint = point;
    CGFloat diameter = self.diameter > 0 ? self.diameter : MAX(self.bounds.size.width, self.bounds.size.height);
    if (UIAccessibilityIsReduceMotionEnabled()) diameter *= 1.25;
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    self.glowMask.frame = CGRectMake(point.x - diameter / 2, point.y - diameter / 2, diameter, diameter);
    [CATransaction commit];
}
- (void)layoutSubviews {
    [super layoutSubviews];
    self.vibrance.frame = self.bounds;
    [self moveToPoint:self.glowPoint];
}
- (BOOL)lg_clockHostVisible {
    if (!self.window) return NO;
    // Ignore this glow's own hidden/alpha values while deciding to show it.
    for (UIView *view = self.superview; view; view = view.superview) {
        if (view.hidden || view.alpha < 0.01) return NO;
    }
    return YES;
}
// 0x97b40; simplified clock-only fade, not original release-ring animation.
- (void)showAtPoint:(CGPoint)point {
    if (![self lg_clockHostVisible]) { [self stopGlow]; return; }
    ++_releaseGeneration;
    [self.layer removeAllAnimations];
    [self moveToPoint:point];
    self.hidden = NO;
    self.alpha = 1;
}
- (void)hideGlow {
    NSUInteger generation = ++_releaseGeneration;
    [UIView animateWithDuration:UIAccessibilityIsReduceMotionEnabled() ? 0 : 0.2
                          delay:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                     animations:^{ self.alpha = 0; } completion:^(BOOL finished) {
        if (self.releaseGeneration == generation) self.hidden = YES;
    }];
}
- (void)stopGlow {
    ++_releaseGeneration;
    [self.layer removeAllAnimations];
    [self.glowMask removeAllAnimations];
    self.hidden = YES;
    self.alpha = 0;
}
- (void)didMoveToWindow {
    [super didMoveToWindow];
    if (!self.window) [self stopGlow];
}
@end

@interface LGButtonView ()
@property(nonatomic, strong) LGBlurView *clockBlur;
@end

@implementation LGButtonView
// Original LGClockResizeHandle init (0x62594) calls title initializer with
// blur radius 3.0. The existing extracted handle instead calls initWithFrame:.
// Bridge that source discrepancy here; dispatch commonInit once, never twice.
- (instancetype)initWithFrame:(CGRect)frame {
    return [self initWithFrame:frame blurRadius:3.0];
}
- (instancetype)initWithFrame:(CGRect)frame blurRadius:(double)radius {
    if ((self = [super initWithFrame:frame])) {
        [self commonInitWithBlurRadius:radius];
    }
    return self;
}
- (instancetype)initWithCoder:(NSCoder *)coder {
    if ((self = [super initWithCoder:coder])) {
        [self commonInitWithBlurRadius:3.0];
    }
    return self;
}
// 0x991c4. Handle overrides this whole visual tree. The generic clock-only
// base uses real independent blur, not a made-up custom filter identifier.
// Original shadow plate/dynamic tint/custom PrefsButton filter are omitted.
- (void)commonInitWithBlurRadius:(double)radius {
    self.backgroundColor = UIColor.clearColor;
    [self unclipHierarchy];
    self.isAccessibilityElement = YES;
    self.accessibilityTraits = UIAccessibilityTraitButton;
    self.backgroundContainer = [[UIView alloc] initWithFrame:self.bounds];
    self.backgroundContainer.userInteractionEnabled = NO;
    self.backgroundContainer.backgroundColor = [UIColor colorWithWhite:1 alpha:0.04];
    [self addSubview:self.backgroundContainer];
    self.clockBlur = [[LGBlurView alloc] initWithFrame:self.bounds blurRadius:radius];
    [self.backgroundContainer addSubview:self.clockBlur];
    self.innerGlowView = [[LGVibranceGlowView alloc] initWithFrame:self.bounds];
    self.innerGlowView.brightness = 0.3;
    self.innerGlowView.diameter = MAX(self.bounds.size.width, self.bounds.size.height) * 3.2;
    [self.backgroundContainer addSubview:self.innerGlowView];
    CAShapeLayer *mask = [CAShapeLayer layer];
    self.backgroundContainer.layer.mask = mask;
    [self setNeedsLayout];
}
// 0x9a288: do not reset a currently pressed/animating container.
- (void)updateLayoutWithFrame:(CGRect)frame {
    self.frame = frame;
    if (!self.isPressed && self.backgroundContainer.layer.animationKeys.count == 0) {
        [self updateShapeWithTransform:CGAffineTransformIdentity shiftX:0 shiftY:0];
    }
    [self setNeedsLayout];
}
- (CGSize)intrinsicContentSize {
    return self.bounds.size.width > 0 ? self.bounds.size : CGSizeMake(44, 44);
}
// 0x9a4dc: direct applyFilters; no fabricated success flag.
- (void)refreshGlass {
    [self.lgView applyFilters];
    [self.clockBlur applyFilters];
}
- (void)didMoveToSuperview { [super didMoveToSuperview]; [self unclipHierarchy]; }
- (void)didMoveToWindow {
    [super didMoveToWindow];
    [self unclipHierarchy];
    if (!self.window && self.isPressed) [self handleTouchCancelled];
}
// 0x9a5b8: preserve the handle's nested CALayer ring mask. Only an actual
// CAShapeLayer mask belongs to the generic oval/rounded-rect path.
- (void)layoutSubviews {
    [super layoutSubviews];
    [self unclipHierarchy];
    UIView *container = self.backgroundContainer;
    if (!container) return;
    if (!CGSizeEqualToSize(container.bounds.size, self.bounds.size)) {
        container.bounds = (CGRect){CGPointZero, self.bounds.size};
        container.center = CGPointMake(CGRectGetMidX(self.bounds), CGRectGetMidY(self.bounds));
    }
    for (UIView *child in container.subviews) child.frame = container.bounds;
    CGFloat radius = MIN(self.bounds.size.width, self.bounds.size.height) / 2;
    BOOL round = fabs(self.bounds.size.width - self.bounds.size.height) < 1;
    // Do not impose generic capsule clipping on the handle's custom ring.
    if ([container.layer.mask isKindOfClass:CAShapeLayer.class]) {
        container.layer.cornerRadius = radius;
        container.layer.cornerCurve = round ? kCACornerCurveCircular : kCACornerCurveContinuous;
        CAShapeLayer *mask = (CAShapeLayer *)container.layer.mask;
        mask.frame = container.bounds;
        mask.path = (round ? [UIBezierPath bezierPathWithOvalInRect:container.bounds] :
            [UIBezierPath bezierPathWithRoundedRect:container.bounds cornerRadius:radius]).CGPath;
    }
}
// 0x9ab80 walks ancestors. Handle override intentionally only unclips itself.
- (void)unclipHierarchy {
    for (UIView *view = self; view; view = view.superview) {
        view.clipsToBounds = NO;
        view.layer.masksToBounds = NO;
    }
}
// 0x9ac60. shift arguments are unused by the original base implementation.
- (void)updateShapeWithTransform:(CGAffineTransform)transform shiftX:(CGFloat)x shiftY:(CGFloat)y {
    self.backgroundContainer.transform = transform;
}
// 0x9ade4: relative to center + shift, clamped to max dimension / 2.
- (void)updateGlowPositionWithTouchPoint:(CGPoint)point shiftX:(CGFloat)x shiftY:(CGFloat)y {
    CGFloat cx = self.bounds.size.width / 2, cy = self.bounds.size.height / 2;
    CGFloat dx = point.x - (cx + x), dy = point.y - (cy + y);
    CGFloat distance = hypot(dx, dy), limit = MAX(self.bounds.size.width, self.bounds.size.height) / 2;
    if (distance > limit && distance > 0.001) { dx *= limit / distance; dy *= limit / distance; }
    [self.innerGlowView moveToPoint:CGPointMake(cx + dx, cy + dy)];
}

// 0x9b3f0 / 0x9b428: original tracking methods return YES. UIControl
// supplies ordinary target/action events; do not send touch-up twice.
- (BOOL)beginTrackingWithTouch:(UITouch *)touch withEvent:(UIEvent *)event {
    if (!self.enabled) return NO;
    [self handleTouchDownAtPoint:[touch locationInView:self]];
    return YES;
}
- (BOOL)continueTrackingWithTouch:(UITouch *)touch withEvent:(UIEvent *)event {
    [self handleTouchMovedToPoint:[touch locationInView:self]];
    return YES;
}
// 0x9b460: displacement threshold 55, action delay 60 ms. No menu fallback.
- (void)endTrackingWithTouch:(UITouch *)touch withEvent:(UIEvent *)event {
    CGPoint point = [touch locationInView:self];
    CGFloat travel = hypot(point.x - self.touchStartPoint.x, point.y - self.touchStartPoint.y);
    BOOL activate = self.isPressed && self.enabled && travel < 55.0;
    [self handleTouchEnded];
    if (activate && self.actionHandler) {
        void (^action)(void) = [self.actionHandler copy];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.06 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{ if (self.enabled) action(); });
    }
}
- (void)cancelTrackingWithEvent:(UIEvent *)event { [self handleTouchCancelled]; }
// 0x9b644: original expands bounds by 90 only while pressed.
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    return self.isPressed ? CGRectContainsPoint(CGRectInset(self.bounds, -90, -90), point) :
                            [super pointInside:point withEvent:event];
}
// 0x9b6f4 / delayed block 0x9ba30: press state, soft haptic and
// 50 ms delayed stretch activation, protected against a later touch cycle.
- (void)handleTouchDownAtPoint:(CGPoint)point {
    if (self.isPressed || !self.enabled) return;
    self.isPressed = YES;
    self.highlighted = YES;
    self.stretchActive = NO;
    self.touchStartPoint = point;
    self.touchDownTime = CACurrentMediaTime();
    NSUInteger cycle = ++self.touchCycleId;
    [self unclipHierarchy];
    UIImpactFeedbackGenerator *feedback = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleSoft];
    [feedback prepare];
    [feedback impactOccurred];
    self.innerGlowView.diameter = MAX(self.bounds.size.width, self.bounds.size.height) * 3.2;
    self.innerGlowView.transform = CGAffineTransformIdentity;
    [self updateGlowPositionWithTouchPoint:point shiftX:0 shiftY:0];
    [self.innerGlowView showAtPoint:self.innerGlowView.glowPoint];
    __weak LGButtonView *weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.05 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        LGButtonView *button = weakSelf;
        if (button.isPressed && button.touchCycleId == cycle && !button.stretchActive)
            [button handleTouchMovedToPoint:button.touchStartPoint];
    });
}
// 0x9baa8: movement >=2pt or elapsed >=50ms enables stretch. Original
// _LGButtonDragTransform (0x90bcc) is not reproduced here; translate only.
// This does not alter the handle: its override always restores identity.
- (void)handleTouchMovedToPoint:(CGPoint)point {
    if (!self.isPressed) [self handleTouchDownAtPoint:point];
    if (!self.isPressed) return;
    [self unclipHierarchy];
    CGFloat dx = point.x - self.touchStartPoint.x, dy = point.y - self.touchStartPoint.y;
    CGFloat distance = hypot(dx, dy);
    BOOL previouslyStretching = self.stretchActive;
    if (!self.stretchActive) {
        [self updateGlowPositionWithTouchPoint:point shiftX:0 shiftY:0];
        if (distance < 2 && CACurrentMediaTime() - self.touchDownTime < 0.05) return;
        self.stretchActive = YES;
    }
    CGAffineTransform transform = UIAccessibilityIsReduceMotionEnabled() ?
        CGAffineTransformIdentity : CGAffineTransformMakeTranslation(dx, dy);
    void (^shape)(void) = ^{ [self updateShapeWithTransform:transform shiftX:dx shiftY:dy]; };
    if (previouslyStretching || UIAccessibilityIsReduceMotionEnabled()) shape();
    else [UIView animateWithDuration:0.18 delay:0 usingSpringWithDamping:0.55
              initialSpringVelocity:1.2 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                         animations:shape completion:nil];
    [self updateGlowPositionWithTouchPoint:point shiftX:dx shiftY:dy];
    self.innerGlowView.diameter = MAX(self.bounds.size.width, self.bounds.size.height) *
                                 3.2 * (1 + MIN(distance * 0.006, 0.45));
    [self.innerGlowView moveToPoint:self.innerGlowView.glowPoint];
}
// 0x9bdac / 0x9bff0: minimum press 120ms, then 520ms return spring.
- (void)handleTouchEnded {
    if (!self.isPressed) return;
    self.isPressed = NO;
    self.highlighted = NO;
    [self.innerGlowView hideGlow];
    NSUInteger cycle = self.touchCycleId;
    CFTimeInterval delay = MAX(0, 0.12 - (CACurrentMediaTime() - self.touchDownTime));
    __weak LGButtonView *weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(delay * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        LGButtonView *button = weakSelf;
        if (!button || button.touchCycleId != cycle || button.isPressed) return;
        [UIView animateWithDuration:UIAccessibilityIsReduceMotionEnabled() ? 0 : 0.52
                              delay:0 usingSpringWithDamping:0.44 initialSpringVelocity:1.8
                            options:UIViewAnimationOptionBeginFromCurrentState
                         animations:^{
            [button updateShapeWithTransform:CGAffineTransformIdentity shiftX:0 shiftY:0];
            button.innerGlowView.transform = CGAffineTransformIdentity;
        } completion:^(BOOL finished) {
            if (button.touchCycleId == cycle && !button.isPressed) button.stretchActive = NO;
        }];
    });
}
// 0x9c2b0 tailcalls handleTouchEnded; cancellation must never invoke action.
- (void)handleTouchCancelled { [self handleTouchEnded]; }
- (void)setEnabled:(BOOL)enabled {
    [super setEnabled:enabled];
    if (!enabled) [self handleTouchCancelled];
}
// Public UIKit accessibility support added for this source extraction.
// Resize-handle label/Adjustable trait and +/-0.1 remain in the subclass.
- (BOOL)accessibilityActivate {
    if (!self.enabled) return NO;
    if (self.actionHandler) self.actionHandler();
    else [self sendActionsForControlEvents:UIControlEventTouchUpInside];
    return YES;
}
@end
