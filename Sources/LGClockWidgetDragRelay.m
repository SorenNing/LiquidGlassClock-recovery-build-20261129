// LGClockWidgetDragRelay.m
// Relays a pan gesture on the clock host into the widget editor controller.
#import "LGClockWidgetDragRelay.h"
#import "LGClockSupport.h"
#import <notify.h>
#import <math.h>

@interface UIViewController (LGClockWidgetFocusPrivate)
- (BOOL)isFocused;
@end

@implementation LGClockWidgetDragRelay

// original IMP 0x7257c
- (BOOL)gestureRecognizerShouldBegin:(UIPanGestureRecognizer *)gesture {
    UIViewController *controller = self.controller;
    if (!controller) {
        return NO;
    }
    if ([controller isFocused]) {
        return NO;
    }
    if ([[controller view] subviews].count != 0) {
        return NO;
    }
    CGPoint velocity = [gesture velocityInView:[controller view]];
    return velocity.y > 0;
}

// original IMP 0x72680
// original IMP 0x72678 — forwards the pan into a Darwin notification so the
// editor (running in another process) can move the widget stack.
- (void)drag:(UIPanGestureRecognizer *)gesture {
    UIGestureRecognizerState state = gesture.state;
    UIViewController *parent = [self.controller parentViewController];
    CGFloat dy = [gesture translationInView:[parent view]].y;

    if (!isfinite(dy)) {
        return;
    }

    if (!(fabs(dy) >= 4.0 || state >= UIGestureRecognizerStateBegan)) {
        return;
    }

    static int token = -1;
    if (token < 0) {
        if (notify_register_check("dylv.liquidass.clock.widget-drag", &token) != NOTIFY_STATUS_OK) {
            return;
        }
    }

    int32_t packed = (int32_t)llround(dy * 16.0);
    uint64_t payload = ((uint64_t)state << 32) | (uint32_t)packed;
    notify_set_state(token, payload);
    notify_post("dylv.liquidass.clock.widget-drag");
}

- (UIViewController *)controller {
    return _controller;
}

- (void)setController:(UIViewController *)controller {
    _controller = controller;
}

- (UIPanGestureRecognizer *)pan {
    return _pan;
}

- (void)setPan:(UIPanGestureRecognizer *)pan {
    _pan = pan;
}


@end
