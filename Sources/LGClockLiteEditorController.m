
#import "LGClockLiteEditorController.h"
#import "LGClockSupport.h"
#import <notify.h>

@implementation LGClockLiteEditorController
// original IMP 0x6f888 — hide a view, remembering whether it was visible
- (void)hideView:(UIView *)view {
    if (!view) {
        return;
    }
    if (self.hiddenViews == nil) {
        self.hiddenViews = [NSMapTable weakToStrongObjectsMapTable];
    }
    if ([self.hiddenViews objectForKey:view]) {
        return;
    }
    [self.hiddenViews setObject:@(view.isHidden) forKey:view];
    view.hidden = YES;
}
// original IMP 0x6f974
- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = [UIColor clearColor];
    self.hiddenViews = [NSMapTable weakToStrongObjectsMapTable];
    self.gestures = [NSMapTable weakToStrongObjectsMapTable];

    self.previousStyle = LGClockLiteCurrentStyle();
    self.previousProgress = LGClockLiteCurrentProgress();

    LGClockLiteState *state = [LGClockLiteState new];
    self.state = state;
    state.modern = YES;
    state.controller = self;
    state.progress = self.previousProgress ? [self.previousProgress doubleValue] : 0.0;
    if (self.previousStyle) {
        state.weight = [[self.previousStyle objectForKeyedSubscript:@"weight"] doubleValue];
        state.softness = [[self.previousStyle objectForKeyedSubscript:@"softness"] doubleValue];
    }

    LGClockLiteSetActiveState(state);
    [self updateClockBox];
}
// original IMP 0x70830
- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

    UIEdgeInsets insets = self.view.safeAreaInsets;
    [self.cancelButton updateLayoutWithFrame:CGRectMake(insets.left + 16.0, insets.top + 8.0, 88.0, 44.0)];
    [self.doneButton updateLayoutWithFrame:CGRectMake(CGRectGetWidth(self.view.bounds) - insets.right - 104.0,
                                                      insets.top + 8.0, 88.0, 44.0)];
    [self updateClockBox];
}
// original IMP 0x70950 — keep the clock box aligned with the live clock
- (void)updateClockBox {
    if (self.closing) {
        return;
    }
    if (!self.isViewLoaded) {
        return;
    }

    for (UIView *hidden in [[self.hiddenViews keyEnumerator] allObjects]) {
        hidden.hidden = YES;
    }

    UIView *timeView = self.timeView;
    if (!timeView) {
        return;
    }

    LGClockReplacementTimeView *rendered = objc_getAssociatedObject(timeView, &kLGClockReplacementTimeKey);
    CGRect box;
    if (rendered) {
        CGFloat top = rendered.renderedTop;
        CGFloat height = rendered.renderedHeight;
        CGRect converted = [rendered convertRect:rendered.bounds toView:self.view];
        box = CGRectMake(CGRectGetMinX(converted), top, CGRectGetWidth(converted), height);
    } else {
        box = [timeView convertRect:timeView.bounds toView:self.view];
    }

    box = CGRectInset(box, -8.0, -8.0);
    self.box.frame = box;

    CGSize windowSize = timeView.window.bounds.size;
    if (!self.state.resizing) {
        self.state.maximumHeight = CGRectGetMinY(self.view.bounds) + windowSize.height * 0.5;
        CGFloat minimum = MAX(self.state.maximumHeight - windowSize.height * 0.6, 0.0);
        self.state.minimumHeight = minimum;
    }

    self.handle.accessibilityValue = [NSString stringWithFormat:@"%.0f percent", self.state.progress * 100.0];

    [UIView performWithoutAnimation:^{
        [self.view setNeedsLayout];
        [self.view layoutIfNeeded];
    }];
}
// original IMP 0x70e68
- (void)resize:(UIPanGestureRecognizer *)recognizer {
    if (recognizer.state == UIGestureRecognizerStateBegan) {
        self.state.startProgress = self.state.progress;
        self.state.resizing = YES;
    }

    if (recognizer.state == UIGestureRecognizerStateBegan ||
        recognizer.state == UIGestureRecognizerStateChanged) {
        CGPoint translation = [recognizer translationInView:self.view];
        double span = self.state.maximumHeight - self.state.minimumHeight;
        double delta = span > 0.0 ? (translation.y / span) : 0.0;
        self.state.progress = fmax(0.0, fmin(1.0, self.state.startProgress + delta));
    }

    if (recognizer.state == UIGestureRecognizerStateCancelled) {
        self.state.progress = self.state.startProgress;
    }

    if (recognizer.state == UIGestureRecognizerStateEnded ||
        recognizer.state == UIGestureRecognizerStateCancelled) {
        self.state.resizing = NO;
        [self.state stageProgress];
    }
}
// original IMP 0x710d8
- (void)showFontPanel {
    if (self.presentedViewController) {
        return;
    }

    LGClockLiteFontController *controller = [LGClockLiteFontController new];
    controller.state = self.state;
    controller.modalPresentationStyle = UIModalPresentationPageSheet;
    controller.modalTransitionStyle = UIModalTransitionStyleCoverVertical;

    UISheetPresentationController *sheet = [controller sheetPresentationController];
    if (sheet) {
        sheet.detents = @[UISheetPresentationControllerDetent.mediumDetent];
        sheet.largestUndimmedDetentIdentifier = @"LGClockLiteFont";
        sheet.prefersGrabberVisible = YES;
        sheet.preferredCornerRadius = 23.25;
    }

    [self presentViewController:controller animated:YES completion:nil];
}
// original IMP 0x713f4
- (void)done {
    NSError *error = nil;
    BOOL saved = LGPerformPreferencesTransaction(^(BOOL *success, NSError **outError) {
        NSMutableDictionary *style = [self.previousStyle mutableCopy] ?: [NSMutableDictionary dictionary];
        style[@"weight"] = @(self.state.weight);
        style[@"softness"] = @(self.state.softness);
        style[@"modern"] = @(self.state.modern);
        BOOL ok = LGClockLiteStoreStyle(style, outError);
        if (success) *success = ok;
        return ok;
    }, &error);

    if (saved) {
        [self finish];
        notify_post("dylv.liquidassprefs/Reload");
        return;
    }

    NSString *message = [error localizedDescription];
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Couldn't save clock"
                                                                  message:message
                                                           preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self.presentedViewController presentViewController:alert animated:YES completion:nil];
}
// original IMP 0x715ec
- (void)cancel {
    if (self.closing) {
        return;
    }
    LGClockLiteRestoreStyle(self.previousStyle, self.previousProgress);
    [self finish];
}
// original IMP 0x7167c
- (void)finish {
    if (self.closing) {
        return;
    }
    self.closing = YES;

    if (self.presentedViewController) {
        [self dismissViewControllerAnimated:YES completion:nil];
    }

    for (UIView *hidden in [[self.hiddenViews keyEnumerator] allObjects]) {
        NSNumber *wasHidden = [self.hiddenViews objectForKey:hidden];
        hidden.hidden = wasHidden.boolValue;
    }
    [self.hiddenViews removeAllObjects];

    for (UIGestureRecognizer *gesture in [[self.gestures keyEnumerator] allObjects]) {
        NSNumber *wasEnabled = [self.gestures objectForKey:gesture];
        gesture.enabled = wasEnabled.boolValue;
    }
    [self.gestures removeAllObjects];

    LGClockLiteSetActiveState(nil);

    UIView *timeView = self.timeView;
    if (timeView) {
        UIScrollView *list = timeView.window ? LGClockLiteNotificationScrollView(timeView.window) : nil;
        if (list) {
            list.contentInset = UIEdgeInsetsMake(self.scrollTravel, list.contentInset.left,
                                                 list.contentInset.bottom, list.contentInset.right);
            [list setContentOffset:CGPointZero animated:NO];
        }
    }

    [self willMoveToParentViewController:nil];
    [self.view removeFromSuperview];
    [self removeFromParentViewController];
}
// original IMP 0x71a28
- (UIView *)timeView {
    return _timeView;
}
// original IMP 0x71a5c
- (void)setTimeView:(UIView *)value {
    _timeView = value;
}
// original IMP 0x71a70
- (LGClockLiteState *)state {
    return _state;
}
// original IMP 0x71a80
- (void)setState:(LGClockLiteState *)value {
    _state = value;
}
// original IMP 0x71a94
- (NSDictionary *)previousStyle {
    return _previousStyle;
}
// original IMP 0x71aa4
- (void)setPreviousStyle:(NSDictionary *)value {
    _previousStyle = value;
}
// original IMP 0x71ab0
- (NSNumber *)previousProgress {
    return _previousProgress;
}
// original IMP 0x71ac0
- (void)setPreviousProgress:(NSNumber *)value {
    _previousProgress = value;
}
// original IMP 0x71ad4
- (UIButton *)box {
    return _box;
}
// original IMP 0x71ae4
- (void)setBox:(UIButton *)value {
    _box = value;
}
// original IMP 0x71af8
- (LGClockResizeHandle *)handle {
    return _handle;
}
// original IMP 0x71b08
- (void)setHandle:(LGClockResizeHandle *)value {
    _handle = value;
}
// original IMP 0x71b1c
- (LGButtonView *)cancelButton {
    return _cancelButton;
}
// original IMP 0x71b2c
- (void)setCancelButton:(LGButtonView *)value {
    _cancelButton = value;
}
// original IMP 0x71b40
- (LGButtonView *)doneButton {
    return _doneButton;
}
// original IMP 0x71b50
- (void)setDoneButton:(LGButtonView *)value {
    _doneButton = value;
}
// original IMP 0x71b64
- (NSMapTable *)hiddenViews {
    return _hiddenViews;
}
// original IMP 0x71b74
- (void)setHiddenViews:(NSMapTable *)value {
    _hiddenViews = value;
}
// original IMP 0x71b88
- (NSMapTable *)gestures {
    return _gestures;
}
// original IMP 0x71b98
- (void)setGestures:(NSMapTable *)value {
    _gestures = value;
}
// original IMP 0x71bac
- (double)scrollTravel {
    return _scrollTravel;
}
// original IMP 0x71bbc
- (void)setScrollTravel:(double)value {
    _scrollTravel = value;
}
// original IMP 0x71bcc
- (BOOL)closing {
    return _closing;
}
// original IMP 0x71bdc
- (void)setClosing:(BOOL)value {
    _closing = value;
}



- (void).cxx_destruct {
    _timeView = nil;
    _state = nil;
    _previousStyle = nil;
    _previousProgress = nil;
    _box = nil;
    _handle = nil;
    _cancelButton = nil;
    _doneButton = nil;
    _hiddenViews = nil;
    _gestures = nil;
}
@end