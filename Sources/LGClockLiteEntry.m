// LGClockLiteEntry.m
// Gesture gate for the "tap the clock to open the lite editor" affordance on
// the lock screen / Today view. The touch must land on the clock host, must
// not sit inside notification cells or Control Center adjuncts, and no editor
// may already be on screen.
#import "LGClockLiteEntry.h"
#import "LGClockLiteEditorController.h"
#import "LGClockSupport.h"

// weak host that the lite editor is attached to (0xfc0f8)
static __weak UIView *gLGClockLiteHost;
// live lite editor window (0xfc100)
static __weak UIWindow *gLGClockLiteEditorWindow;
// key used to attach the editor controller to the host (0xfb198)
static const char kLGClockLiteEditorKey;

// Excluded class names — a touch inside any of them belongs to someone else.
static NSArray<NSString *> *LGClockLiteExcludedPrefixes(void) {
    static NSArray<NSString *> *prefixes;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        prefixes = @[
            @"NCNotificationShortLook",
            @"NCNotificationLongLook",
            @"NCNotificationListHeader",
            @"NCNotificationListSectionHeader",
            @"CSQuickActions",
            @"CSAdjunct",
        ];
    });
    return prefixes;
}

@implementation LGClockLiteEntry

// original IMP 0x71cdc
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)recognizer shouldReceiveTouch:(UITouch *)touch {
    if (gLGClockLiteEditorWindow) {
        return NO;
    }
    if (!LGHostEnabled(@"Clock")) {
        return NO;
    }
    if (!LGClockLiteEntryAvailable()) {
        return NO;
    }

    UIView *view = touch.view;
    while (view) {
        if (view == self.window) {
            break;
        }
        NSString *className = NSStringFromClass([view class]);
        if ([className isEqualToString:@"NCNotificationListCell"] ||
            [className isEqualToString:@"SBUICallToActionLabel"]) {
            return NO;
        }
        for (NSString *prefix in LGClockLiteExcludedPrefixes()) {
            if ([className hasPrefix:prefix]) {
                return NO;
            }
        }
        view = view.superview;
    }

    UIView *host = gLGClockLiteHost;
    if (!host) {
        return NO;
    }
    LGClockLiteEditorController *editor = objc_getAssociatedObject(host, &kLGClockLiteEditorKey);
    if (!editor) {
        return NO;
    }
    if ([host window] != self.window) {
        return NO;
    }
    if (host.isHidden) {
        return NO;
    }
    if ([editor respondsToSelector:@selector(view)] && [editor view].window == self.window) {
        return NO;
    }
    return YES;
}

// original IMP 0x722ac — a long press on the clock opens the lite editor over
// the current root view controller.
- (void)hold:(UILongPressGestureRecognizer *)recognizer {
    if (recognizer.state != UIGestureRecognizerStateBegan) {
        return;
    }
    if (!LGHostEnabled(@"Clock")) {
        return;
    }
    UIWindow *window = self.window;
    if (!window || window.isHidden) {
        return;
    }
    UIView *host = gLGClockLiteHost;
    if (!host) {
        return;
    }
    if (objc_getAssociatedObject(host, &kLGClockLiteEditorKey)) {
        return;
    }
    UIViewController *root = window.rootViewController;
    if (!root) {
        return;
    }

    LGClockLiteEditorController *editor = [LGClockLiteEditorController new];
    editor.timeView = host;
    gLGClockLiteEditorWindow = window;

    [root addChildViewController:editor];
    editor.view.frame = root.view.bounds;
    editor.view.autoresizingMask =
        UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [root.view addSubview:editor.view];
    [editor didMoveToParentViewController:root];
}

// original IMPs 0x7253c / 0x72568
- (UIWindow *)window {
    return _window;
}

- (void)setWindow:(UIWindow *)window {
    _window = window;
}

- (void).cxx_destruct {
    _window = nil;
}

@end
