// LGClockLayoutDriver.m
#import "LGClockLayoutDriver.h"
#import "LGClockSupport.h"
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>

@interface NSObject (LGClockLayoutStatePrivate)
- (BOOL)clockAnimating;
- (BOOL)widgetAnimating;
- (BOOL)animating;
@end

// original IMPs: start 0x67108 / tick: 0x67314 / accessors 0x6c484..0x6c4ac
@implementation LGClockLayoutDriver

- (float)start {
    self.deadline = CACurrentMediaTime() + kLGClockDeadlineSlack;

    if (self.displayLink) {
        return (float)self.displayLink.preferredFramesPerSecond;
    }

    CADisplayLink *link = [CADisplayLink displayLinkWithTarget:self selector:@selector(tick:)];
    self.displayLink = link;

    NSInteger maxFPS = (NSInteger)[UIScreen mainScreen].maximumFramesPerSecond;
    NSInteger pref = (NSInteger)LG_prefInteger(@"Clock.FPS", maxFPS);
    NSInteger fps = MIN(maxFPS, MAX(pref, 1));
    link.preferredFramesPerSecond = fps;

    if ([link respondsToSelector:@selector(setPreferredFrameRateRange:)]) {
        float f = (float)fps;
        link.preferredFrameRateRange = CAFrameRateRangeMake(f, f, f);
    }

    [link addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
    return (float)fps;
}

- (void)tick:(CADisplayLink *)link {
    NSMutableSet *visitedHosts = [NSMutableSet set];
    BOOL clocksAnimating = NO;

    for (id view in [LGAllClockViews() allObjects]) {
        id host = LGClockHostForView(view);
        if (!host) continue;
        if ([visitedHosts containsObject:host]) continue;
        [visitedHosts addObject:host];

        id state = LGClockStateForView(view);
        if ([state respondsToSelector:@selector(clockAnimating)] && [state clockAnimating]) {
            clocksAnimating = YES;
        } else if ([state respondsToSelector:@selector(widgetAnimating)] &&
                   [state widgetAnimating]) {
            clocksAnimating = YES;
        }
    }

    BOOL anyVisible = NO;
    BOOL runningAnimators = NO;

    for (id view in [LGAllClockViews() allObjects]) {
        id window = LGClockHostForView(view);
        if (!window || [window isHidden]) continue;

        LGClockTickUpdate(view);
        id animator = objc_getAssociatedObject(view, &kLGClockAnimatorKey);
        if ([animator respondsToSelector:@selector(animating)] && [animator animating]) {
            runningAnimators = YES;
        }
        anyVisible = YES;
    }

    LGClockFlushField();

    BOOL keepRunning = anyVisible &&
        (clocksAnimating || runningAnimators || link.timestamp < self.deadline);
    if (!keepRunning) {
        [self.displayLink invalidate];
        self.displayLink = nil;
    }
}

- (CADisplayLink *)displayLink { return _displayLink; }
- (void)setDisplayLink:(CADisplayLink *)link { _displayLink = link; }
- (double)deadline { return _deadline; }
- (void)setDeadline:(double)deadline { _deadline = deadline; }


@end
