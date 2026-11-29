
#import "LGClockEditorState.h"
#import "LGClockSupport.h"
#import <objc/runtime.h>
#import <QuartzCore/QuartzCore.h>
#import <notify.h>

@interface UIViewController (LGClockEditorPrivate)
- (id)focusedComplicationElement;
- (BOOL)isPresentingModalViewController;
- (void)setHasUpdatedLookProperties:(BOOL)value;
- (UIScrollView *)scrollView;
@end

@interface NSObject (LGClockPosterConfigurationPrivate)
- (NSDictionary *)loadUserInfoWithError:(NSError **)error;
- (BOOL)storeUserInfo:(NSDictionary *)userInfo error:(NSError **)error;
@end

@implementation LGClockEditorState
// original IMP 0x62c54 — live progress, easing out of the last clock animation
- (double)displayProgress {
    if (self.widgetPickerLayout) {
        return 0.0;
    }

    double progress = self.progress;
    if (!self.clockAnimating) {
        return progress;
    }

    CFTimeInterval elapsed = CACurrentMediaTime() - self.clockAnimationStart;
    if (elapsed >= kLGClockDeadlineSlack) {
        self.clockAnimating = NO;
        return progress;
    }

    double t = elapsed / kLGClockDeadlineSlack;
    if (t < 0.0) t = 0.0;
    return self.clockAnimationFrom + (progress - self.clockAnimationFrom) * t;
}
// original IMP 0x62d14 — animate progress down to zero
- (void)shrinkClock {
    self.clockAnimationFrom = [self displayProgress];
    self.clockAnimationStart = CACurrentMediaTime();

    if (UIAccessibilityIsReduceMotionEnabled()) {
        self.progress = 0.0;
        self.clockAnimating = NO;
    } else {
        self.clockAnimating = YES;
        self.progress = 0.0;
    }

    [self stageProgress];
}
// original IMP 0x62e14
- (void)layoutWidgetsWithDuration:(double)duration {
    if (self.widgetAnimating) {
        return;
    }
    if (duration == self.widgetAnimationDuration) {
        return;
    }

    self.widgetAnimationFrom = CGRectGetMinY(self.widgetsFrame);
    self.widgetAnimationStart = CACurrentMediaTime();
    self.widgetAnimationDuration = duration;
    self.widgetAnimating = YES;

    [self stageWidgetPosition];
}
// original IMP 0x65334
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)recognizer shouldReceiveTouch:(UITouch *)touch {
    id controller = self.controller;

    if (recognizer == self.widgetTap) {
        CGPoint point = [touch locationInView:[controller view]];
        return CGRectContainsPoint(self.widgetsFrame, point);
    }

    if (recognizer == self.widgetPan) {
        if ([controller respondsToSelector:@selector(focusedComplicationElement)] &&
            [controller focusedComplicationElement] == 2) {
            return NO;
        }
        if ([controller respondsToSelector:@selector(isPresentingModalViewController)] &&
            [controller isPresentingModalViewController]) {
            return NO;
        }
        return YES;
    }

    return YES;
}
// original IMP 0x654a8
- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)recognizer {
    if (recognizer == self.widgetPan) {
        CGPoint velocity = [(UIPanGestureRecognizer *)recognizer velocityInView:[self.controller view]];
        if (self.resizing) {
            return NO;
        }
        if (self.draggingWidgets) {
            return NO;
        }
        return fabs(velocity.y) > fabs(velocity.x);
    }

    if (recognizer == self.widgetTap) {
        return !self.resizing && !self.draggingWidgets;
    }

    return YES;
}
// original IMP 0x65594
- (void)tapWidgets:(UITapGestureRecognizer *)recognizer {
    if (recognizer.state != UIGestureRecognizerStateEnded) {
        return;
    }
    if (!LGHostEnabled(@"Clock")) {
        return;
    }
    notify_post("dylv.liquidass.clock.widget-add");
}
// original IMP 0x655e8
// original IMP 0x6569c — widget stack drag: moves the stack and optionally
// shrinks the clock while it hovers over the time.
- (void)dragWidgetsWithState:(UIGestureRecognizerState)state translation:(CGPoint)translation {
    id controller = self.controller;
    if (!controller) {
        return;
    }

    if (state == UIGestureRecognizerStateBegan) {
        self.draggingWidgets = YES;
        self.widgetShrankClock = NO;
        self.widgetStartTop = CGRectGetMinY(self.widgetsFrame);
        self.scrollingEnabled = [[controller scrollView] isScrollEnabled];
        [[controller scrollView] setScrollEnabled:NO];
        self.widgetDragTop = self.widgetStartTop;
    }

    if (state == UIGestureRecognizerStateBegan || state == UIGestureRecognizerStateChanged) {
        double top = self.widgetStartTop + translation.y;
        self.widgetDragTop = top;
        self.widgetsAtTop = (top <= 0.0);

        if (!self.modern && !self.widgetsAtTop && self.progress <= 0.0) {
            [self shrinkClock];
            self.widgetShrankClock = YES;
        }
    }

    if (state == UIGestureRecognizerStateEnded || state == UIGestureRecognizerStateCancelled) {
        self.draggingWidgets = NO;

        if (!self.widgetShrankClock) {
            [self persistProgress];
        }

        [[controller scrollView] setScrollEnabled:self.scrollingEnabled];
        [self layoutWidgetsWithDuration:0.35];
        [self stageWidgetPosition];
    }
}

// original IMP 0x6569c
- (void)dragWidgets:(UIPanGestureRecognizer *)recognizer {
    UIGestureRecognizerState state = recognizer.state;
    CGPoint translation = [recognizer translationInView:[self.controller view]];
    [self dragWidgetsWithState:state translation:translation];
}
// original IMP 0x658a0 — write the staged progress into the poster configuration
- (void)persistProgress {
    id configuration = self.targetConfiguration;
    if (!configuration) {
        return;
    }

    NSError *error = nil;
    id userInfo = nil;
    if ([configuration respondsToSelector:@selector(loadUserInfoWithError:)]) {
        userInfo = [configuration loadUserInfoWithError:&error];
    }
    if (!userInfo) {
        LGLog(@"[ClockPoster] cannot read target user info: %@", error);
        return;
    }
    if (![userInfo isKindOfClass:[NSDictionary class]]) {
        return;
    }

    NSMutableDictionary *updated = [userInfo mutableCopy];
    updated[@"progress"] = @(self.progress);
    updated[@"modern"] = @(self.modern);
    updated[@"weight"] = @(self.weight);
    updated[@"softness"] = @(self.softness);

    BOOL ok = NO;
    if ([configuration respondsToSelector:@selector(storeUserInfo:error:)]) {
        ok = [configuration storeUserInfo:updated error:&error];
    }
    LGLog(@"[ClockPoster] staged target progress=%.4f success=%d error=%@",
          self.progress, ok, error);
}
// original IMP 0x65a24 — keep the live preview in sync while dragging the handle
- (void)stageProgress {
    if (!self.modern && self.progress > 0.0) {
        self.clockAnimating = NO;
        if (self.widgetsAtTop) {
            self.widgetsAtTop = NO;
            [self layoutWidgetsWithDuration:0.42];
        }
    }

    id configuration = self.targetConfiguration;
    if (!configuration) {
        return;
    }

    NSDictionary *info = @{
        @"progress": @(self.progress),
        @"modern":   @(self.modern),
        @"weight":   @(self.weight),
        @"softness": @(self.softness),
    };
    objc_setAssociatedObject(configuration, @selector(stageProgress), info,
                             OBJC_ASSOCIATION_RETAIN_NONATOMIC);

    [self stageWidgetPosition];
}
// original IMP 0x65f20
- (void)stageWidgetPosition {
    id configuration = self.targetConfiguration;
    if (!configuration) {
        return;
    }

    objc_setAssociatedObject(configuration, @selector(stageWidgetPosition),
                             @(self.widgetsAtTop), OBJC_ASSOCIATION_RETAIN_NONATOMIC);

    id controller = self.controller;
    if ([controller respondsToSelector:@selector(setHasUpdatedLookProperties:)]) {
        [controller setHasUpdatedLookProperties:YES];
    }
}
// original IMP 0x660bc — the resize handle drag (height <-> progress)
- (void)drag:(UIPanGestureRecognizer *)recognizer {
    id controller = self.controller;
    if (!controller) {
        return;
    }

    UIGestureRecognizerState state = recognizer.state;

    if (state == UIGestureRecognizerStateBegan) {
        self.resizing = YES;
        self.progress = [self displayProgress];
        self.clockAnimating = NO;
        self.startProgress = self.progress;
        self.scrollingEnabled = [controller scrollView].scrollEnabled;
        [[controller scrollView] setScrollEnabled:NO];
    }

    if (state == UIGestureRecognizerStateBegan || state == UIGestureRecognizerStateChanged) {
        CGPoint translation = [recognizer translationInView:[controller view]];
        double span = self.maximumHeight - self.minimumHeight;
        double delta = span > 0.0 ? (translation.y / span) : 0.0;
        double progress = self.startProgress + delta;
        progress = fmax(0.0, fmin(1.0, progress));
        self.progress = progress;
        [self stageProgress];
    }

    if (state == UIGestureRecognizerStateEnded || state == UIGestureRecognizerStateCancelled) {
        self.resizing = NO;
        [[controller scrollView] setScrollEnabled:self.scrollingEnabled];
        [self persistProgress];
    }
}
// original IMP 0x662c4
- (UIViewController *)controller {
    return _controller;
}
// original IMP 0x662f0
- (void)setController:(UIViewController *)value {
    _controller = value;
}
// original IMP 0x662fc
- (LGClockResizeHandle *)handle {
    return _handle;
}
// original IMP 0x66304
- (void)setHandle:(LGClockResizeHandle *)value {
    _handle = value;
}
// original IMP 0x66310
- (CGRect)originalTimeFrame {
    return _originalTimeFrame;
}
// original IMP 0x6631c
- (void)setOriginalTimeFrame:(CGRect)value {
    _originalTimeFrame = value;
}
// original IMP 0x66328
- (CGRect)originalInlineFrame {
    return _originalInlineFrame;
}
// original IMP 0x66334
- (void)setOriginalInlineFrame:(CGRect)value {
    _originalInlineFrame = value;
}
// original IMP 0x66340
- (CGRect)originalWidgetsFrame {
    return _originalWidgetsFrame;
}
// original IMP 0x6634c
- (void)setOriginalWidgetsFrame:(CGRect)value {
    _originalWidgetsFrame = value;
}
// original IMP 0x66358
- (CGRect)originalGestureFrame {
    return _originalGestureFrame;
}
// original IMP 0x66364
- (void)setOriginalGestureFrame:(CGRect)value {
    _originalGestureFrame = value;
}
// original IMP 0x66370
- (UIView *)originalEmptySuperview {
    return _originalEmptySuperview;
}
// original IMP 0x6639c
- (void)setOriginalEmptySuperview:(UIView *)value {
    _originalEmptySuperview = value;
}
// original IMP 0x663a8
- (UIView *)reticleMaterial {
    return _reticleMaterial;
}
// original IMP 0x663d4
- (void)setReticleMaterial:(UIView *)value {
    _reticleMaterial = value;
}
// original IMP 0x663e0
- (CGRect)originalMaterialFrame {
    return _originalMaterialFrame;
}
// original IMP 0x663ec
- (void)setOriginalMaterialFrame:(CGRect)value {
    _originalMaterialFrame = value;
}
// original IMP 0x663f8
- (double)leadingInset {
    return _leadingInset;
}
// original IMP 0x66400
- (void)setLeadingInset:(double)value {
    _leadingInset = value;
}
// original IMP 0x66408
- (double)trailingInset {
    return _trailingInset;
}
// original IMP 0x66410
- (void)setTrailingInset:(double)value {
    _trailingInset = value;
}
// original IMP 0x66418
- (UILabel *)cropHint {
    return _cropHint;
}
// original IMP 0x66444
- (void)setCropHint:(UILabel *)value {
    _cropHint = value;
}
// original IMP 0x66450
- (CGRect)originalCropHintFrame {
    return _originalCropHintFrame;
}
// original IMP 0x6645c
- (void)setOriginalCropHintFrame:(CGRect)value {
    _originalCropHintFrame = value;
}
// original IMP 0x66468
- (BOOL)installed {
    return _installed;
}
// original IMP 0x66470
- (void)setInstalled:(BOOL)value {
    _installed = value;
}
// original IMP 0x66478
- (BOOL)applying {
    return _applying;
}
// original IMP 0x66480
- (void)setApplying:(BOOL)value {
    _applying = value;
}
// original IMP 0x66488
- (BOOL)scrollingEnabled {
    return _scrollingEnabled;
}
// original IMP 0x66490
- (void)setScrollingEnabled:(BOOL)value {
    _scrollingEnabled = value;
}
// original IMP 0x66498
- (BOOL)resizing {
    return _resizing;
}
// original IMP 0x664a0
- (void)setResizing:(BOOL)value {
    _resizing = value;
}
// original IMP 0x664a8
- (UIPanGestureRecognizer *)widgetPan {
    return _widgetPan;
}
// original IMP 0x664b0
- (void)setWidgetPan:(UIPanGestureRecognizer *)value {
    _widgetPan = value;
}
// original IMP 0x664bc
- (UITapGestureRecognizer *)widgetTap {
    return _widgetTap;
}
// original IMP 0x664c4
- (void)setWidgetTap:(UITapGestureRecognizer *)value {
    _widgetTap = value;
}
// original IMP 0x664d0
- (CGRect)widgetsFrame {
    return _widgetsFrame;
}
// original IMP 0x664dc
- (void)setWidgetsFrame:(CGRect)value {
    _widgetsFrame = value;
}
// original IMP 0x664e8
- (BOOL)widgetsAtTop {
    return _widgetsAtTop;
}
// original IMP 0x664f0
- (void)setWidgetsAtTop:(BOOL)value {
    _widgetsAtTop = value;
}
// original IMP 0x664f8
- (BOOL)widgetPickerLayout {
    return _widgetPickerLayout;
}
// original IMP 0x66500
- (void)setWidgetPickerLayout:(BOOL)value {
    _widgetPickerLayout = value;
}
// original IMP 0x66508
- (BOOL)draggingWidgets {
    return _draggingWidgets;
}
// original IMP 0x66510
- (void)setDraggingWidgets:(BOOL)value {
    _draggingWidgets = value;
}
// original IMP 0x66518
- (BOOL)remoteWidgetDragging {
    return _remoteWidgetDragging;
}
// original IMP 0x66520
- (void)setRemoteWidgetDragging:(BOOL)value {
    _remoteWidgetDragging = value;
}
// original IMP 0x66528
- (double)widgetDragTop {
    return _widgetDragTop;
}
// original IMP 0x66530
- (void)setWidgetDragTop:(double)value {
    _widgetDragTop = value;
}
// original IMP 0x66538
- (double)widgetStartTop {
    return _widgetStartTop;
}
// original IMP 0x66540
- (void)setWidgetStartTop:(double)value {
    _widgetStartTop = value;
}
// original IMP 0x66548
- (BOOL)widgetShrankClock {
    return _widgetShrankClock;
}
// original IMP 0x66550
- (void)setWidgetShrankClock:(BOOL)value {
    _widgetShrankClock = value;
}
// original IMP 0x66558
- (BOOL)widgetAnimating {
    return _widgetAnimating;
}
// original IMP 0x66560
- (void)setWidgetAnimating:(BOOL)value {
    _widgetAnimating = value;
}
// original IMP 0x66568
- (double)widgetAnimationFrom {
    return _widgetAnimationFrom;
}
// original IMP 0x66570
- (void)setWidgetAnimationFrom:(double)value {
    _widgetAnimationFrom = value;
}
// original IMP 0x66578
- (double)widgetAnimationTarget {
    return _widgetAnimationTarget;
}
// original IMP 0x66580
- (void)setWidgetAnimationTarget:(double)value {
    _widgetAnimationTarget = value;
}
// original IMP 0x66588
- (double)widgetAnimationStart {
    return _widgetAnimationStart;
}
// original IMP 0x66590
- (void)setWidgetAnimationStart:(double)value {
    _widgetAnimationStart = value;
}
// original IMP 0x66598
- (double)widgetAnimationDuration {
    return _widgetAnimationDuration;
}
// original IMP 0x665a0
- (void)setWidgetAnimationDuration:(double)value {
    _widgetAnimationDuration = value;
}
// original IMP 0x665a8
- (double)progress {
    return _progress;
}
// original IMP 0x665b0
- (void)setProgress:(double)value {
    _progress = value;
}
// original IMP 0x665b8
- (BOOL)clockAnimating {
    return _clockAnimating;
}
// original IMP 0x665c0
- (void)setClockAnimating:(BOOL)value {
    _clockAnimating = value;
}
// original IMP 0x665c8
- (double)clockAnimationFrom {
    return _clockAnimationFrom;
}
// original IMP 0x665d0
- (void)setClockAnimationFrom:(double)value {
    _clockAnimationFrom = value;
}
// original IMP 0x665d8
- (double)clockAnimationStart {
    return _clockAnimationStart;
}
// original IMP 0x665e0
- (void)setClockAnimationStart:(double)value {
    _clockAnimationStart = value;
}
// original IMP 0x665e8
- (double)startProgress {
    return _startProgress;
}
// original IMP 0x665f0
- (void)setStartProgress:(double)value {
    _startProgress = value;
}
// original IMP 0x665f8
- (double)minimumHeight {
    return _minimumHeight;
}
// original IMP 0x66600
- (void)setMinimumHeight:(double)value {
    _minimumHeight = value;
}
// original IMP 0x66608
- (double)maximumHeight {
    return _maximumHeight;
}
// original IMP 0x66610
- (void)setMaximumHeight:(double)value {
    _maximumHeight = value;
}
// original IMP 0x66618
- (id)targetConfiguration {
    return _targetConfiguration;
}
// original IMP 0x66644
- (void)setTargetConfiguration:(id)value {
    _targetConfiguration = value;
}
// original IMP 0x66650
- (BOOL)modern {
    return _modern;
}
// original IMP 0x66658
- (void)setModern:(BOOL)value {
    _modern = value;
}
// original IMP 0x66660
- (double)weight {
    return _weight;
}
// original IMP 0x66668
- (void)setWeight:(double)value {
    _weight = value;
}
// original IMP 0x66670
- (double)softness {
    return _softness;
}
// original IMP 0x66678
- (void)setSoftness:(double)value {
    _softness = value;
}



@end