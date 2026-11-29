// LGClockSavedPosterLayout.m
// PosterBoard side of the clock: gives the complication cells a "depth mask"
// so the clock's glass reads as if it sits behind the widgets, and adjusts
// widget frames when the bottom layout is in use.
#import "LGClockSavedPosterLayout.h"
#import "LGClockSavedPosterDepthMask.h"
#import "LGClockSupport.h"
#import <objc/runtime.h>
#import <QuartzCore/QuartzCore.h>

@interface NSObject (LGClockPosterLayoutPrivate)
- (id)traitEnvironment;
@end

@interface UIView (LGClockPosterCellPrivate)
- (UIView *)complicationRowView;
- (NSArray *)complications;
@end

static const char kLGClockDepthMaskKey;      // assoc key for LGClockSavedPosterDepthMask
static NSHashTable *gLGClockComplicationContainers;   // 0xfc120

// original IMP 0x779e8 / 0x77a84 / 0x77f08: geometry helpers that walk
// traitEnvironment -> view -> screen coordinates.
static UIView *LGClockViewForLayoutController(id layoutController) {
    id env = nil;
    if ([layoutController respondsToSelector:@selector(traitEnvironment)]) {
        env = [layoutController traitEnvironment];
    }
    if (!env) {
        env = layoutController;
    }
    if ([env isKindOfClass:[UIViewController class]]) {
        return [(UIViewController *)env viewIfLoaded];
    }
    if ([env isKindOfClass:[UIView class]]) {
        return (UIView *)env;
    }
    return nil;
}

@implementation LGClockSavedPosterLayout

// original IMP 0x76e28
+ (void)clearDepthMaskForPosterCell:(UIView *)cell {
    LGClockSavedPosterDepthMask *mask = objc_getAssociatedObject(cell, &kLGClockDepthMaskKey);
    for (UIView *view in [[mask.masks keyEnumerator] allObjects]) {
        if (view.layer.mask) {
            view.layer.mask = nil;
        }
    }
    objc_setAssociatedObject(cell, &kLGClockDepthMaskKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

// original IMP 0x77040
+ (void)updateDepthMaskForPosterCell:(UIView *)cell {
    if (!cell) {
        return;
    }

    UIView *complicationRowView = nil;
    if ([cell respondsToSelector:@selector(complicationRowView)]) {
        complicationRowView = [cell complicationRowView];
    }
    NSArray *complications = nil;
    if ([cell respondsToSelector:@selector(complications)]) {
        complications = [cell complications];
    }
    if (!complicationRowView || !complications.count) {
        [self clearDepthMaskForPosterCell:cell];
        return;
    }
    if (complicationRowView.hidden || CGRectIsEmpty(complicationRowView.bounds)) {
        [self clearDepthMaskForPosterCell:cell];
        return;
    }

    // Collect the visible sibling views that live above the clock cut-out.
    NSMutableArray<UIView *> *targets = [NSMutableArray array];
    for (UIView *sibling in complicationRowView.superview.subviews) {
        if (sibling == complicationRowView) {
            continue;
        }
        if (sibling.hidden) {
            continue;
        }
        if (CGRectEqualToRect(sibling.bounds, complicationRowView.bounds)) {
            continue;
        }
        CGRect converted = [sibling convertRect:sibling.bounds toView:complicationRowView];
        if (CGRectGetMinY(converted) >= CGRectGetMidY(complicationRowView.bounds)) {
            continue;
        }
        if (!CGRectIntersectsRect(converted, complicationRowView.bounds)) {
            continue;
        }
        [targets addObject:sibling];
    }

    if (!targets.count) {
        [self clearDepthMaskForPosterCell:cell];
        return;
    }

    LGClockSavedPosterDepthMask *mask = objc_getAssociatedObject(cell, &kLGClockDepthMaskKey);
    if (!mask) {
        mask = [LGClockSavedPosterDepthMask new];
        mask.masks = [NSMapTable weakToStrongObjectsMapTable];
        objc_setAssociatedObject(cell, &kLGClockDepthMaskKey, mask,
                                 OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }

    // Drop masks for views that are no longer part of the cut-out.
    for (UIView *view in [[mask.masks keyEnumerator] allObjects]) {
        if ([targets containsObject:view]) {
            continue;
        }
        if (view.layer.mask) {
            view.layer.mask = nil;
        }
        [mask.masks removeObjectForKey:view];
    }

    [CATransaction begin];
    [CATransaction setDisableActions:YES];

    for (UIView *view in targets) {
        CAShapeLayer *shape = [mask.masks objectForKey:view];
        if (!shape) {
            shape = [CAShapeLayer layer];
            [mask.masks setObject:shape forKey:view];
        }

        CGRect rectInRow = [view convertRect:view.bounds toView:complicationRowView];
        UIBezierPath *path = [UIBezierPath bezierPathWithRect:complicationRowView.bounds];
        [path appendPath:[UIBezierPath bezierPathWithRect:rectInRow]];

        if (!CGRectEqualToRect(shape.frame, view.bounds)) {
            shape.frame = view.bounds;
        }
        if (!shape.path || !CGPathEqualToPath(shape.path, path.CGPath)) {
            shape.path = path.CGPath;
        }
        if (view.layer.mask != shape) {
            view.layer.mask = shape;
        }
    }

    [CATransaction commit];
}

// original IMP 0x77d40
+ (BOOL)isSupported {
    Class layoutController = NSClassFromString(@"CSProminentLayoutController");
    if (!layoutController) {
        return NO;
    }
    SEL withRect = NSSelectorFromString(@"frameForElements:variant:withBoundingRect:");
    if (![layoutController instancesRespondToSelector:withRect]) {
        return NO;
    }
    SEL plain = NSSelectorFromString(@"frameForElements:variant:");
    if (![layoutController instancesRespondToSelector:plain]) {
        return NO;
    }
    Class complication = NSClassFromString(@"PRComplicationContainerViewController");
    if (!complication) {
        return NO;
    }
    return [complication instancesRespondToSelector:@selector(init)];
}

// original IMP 0x77dec — YES when the dock sits under the widget stack
+ (BOOL)layoutControllerUsesBottomLayout:(id)layoutController {
    UIView *view = LGClockViewForLayoutController(layoutController);
    if (!view) {
        return NO;
    }
    CGRect frameInWindow = [view convertRect:view.bounds toView:nil];
    CGRect screen = [UIScreen mainScreen].bounds;
    if (!CGRectIsNull(frameInWindow)) {
        if (CGRectGetMinY(frameInWindow) <= 0.0) {
            return NO;
        }
        if (CGRectGetMaxY(frameInWindow) < CGRectGetMaxY(screen)) {
            return NO;
        }
    }
    return LG_prefBool(@"Clock.WidgetsUseBottomLayout", NO);
}

// original IMP 0x77fd8
+ (CGRect)frameByAdjustingFrame:(CGRect)frame
                     forElement:(id)element
                   boundingRect:(CGRect)boundingRect
                        variant:(NSUInteger)variant
               layoutController:(id)layoutController {
    if (!LGHostEnabled(@"Clock")) {
        return frame;
    }
    if (variant == 2) {
        return frame;
    }
    if (![self layoutControllerUsesBottomLayout:layoutController]) {
        return frame;
    }

    UIView *view = LGClockViewForLayoutController(layoutController);
    if (!view || CGRectIsNull(view.frame)) {
        return frame;
    }
    if (CGRectGetMidY(frame) >= CGRectGetMaxY(boundingRect)) {
        return frame;
    }
    if (CGRectGetMaxY(frame) <= CGRectGetMinY(boundingRect)) {
        return frame;
    }

    CGFloat shift = CGRectGetMaxY(boundingRect) - CGRectGetMinY(frame);
    if (shift <= 0.0) {
        return frame;
    }
    frame.origin.y += shift;
    return frame;
}

// original IMP 0x78120
+ (void)registerComplicationContainerViewController:(UIViewController *)controller {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        gLGClockComplicationContainers = [NSHashTable weakObjectsHashTable];
    });
    if (!controller) {
        return;
    }
    [gLGClockComplicationContainers addObject:controller];
}

// original IMP 0x78198
+ (void)relayoutAnimated:(BOOL)animated {
    if (!gLGClockComplicationContainers.count) {
        return;
    }
    BOOL animate = animated && !UIAccessibilityIsReduceMotionEnabled();
    if (!animate) {
        for (UIViewController *controller in gLGClockComplicationContainers.allObjects) {
            [controller.view setNeedsLayout];
            [controller.view layoutIfNeeded];
        }
        return;
    }
    [UIView animateWithDuration:0.35
                          delay:0.0
         usingSpringWithDamping:0.85
          initialSpringVelocity:0.0
                        options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                     animations:^{
        for (UIViewController *controller in gLGClockComplicationContainers.allObjects) {
            [controller.view layoutIfNeeded];
        }
    } completion:nil];
}

@end
