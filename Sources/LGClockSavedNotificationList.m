
#import "LGClockSavedNotificationList.h"
#import "LGClockSupport.h"

@interface NSObject (LGClockNotificationListPrivate)
- (id)structuredListViewController;
- (UIScrollView *)listView;
- (UIScrollView *)masterListView;
- (id)listModel;
- (id)masterList;
- (BOOL)isScrolling;
- (void)refreshVisibleRect;
- (UIEdgeInsets)notificationStructuredListViewControllerRequestsEdgeInsetsForOverlayFooterView:(id)controller;
- (UIEdgeInsets)notificationStructuredListViewControllerRequestsEdgeInsetsForOverlayFooterView:(id)controller forOrientation:(NSInteger)orientation;
@end

@implementation LGClockSavedNotificationList
- (instancetype)initWithCoverSheetViewController:(CSCoverSheetViewController *)coverSheet dock:(id)dock {
    self = [super init];
    if (!self) {
        return nil;
    }
    _coverSheetViewController = coverSheet;
    _dock = dock;
    return self;
}
// original IMP 0x73234
- (id)combinedListViewController {
    id main = [[self coverSheetViewController] mainPageContentViewController];
    if ([main respondsToSelector:@selector(combinedListViewController)]) {
        return [main combinedListViewController];
    }
    return LGClockSavedIvarObject(main, "_combinedListViewController");
}
// original IMP 0x732ac
- (id)structuredListViewControllerForCombinedListViewController:(id)combined {
    if ([combined respondsToSelector:@selector(structuredListViewController)]) {
        return [combined structuredListViewController];
    }
    return LGClockSavedIvarObject(combined, "_structuredListViewController");
}
// original IMP 0x732bc
- (UIScrollView *)listViewForStructuredListViewController:(id)structured {
    if ([structured respondsToSelector:@selector(listView)]) {
        return [structured listView];
    }
    id master = nil;
    if ([structured respondsToSelector:@selector(masterListView)]) {
        master = [structured masterListView];
    }
    if (master) {
        return master;
    }
    if ([structured respondsToSelector:@selector(scrollView)]) {
        return [structured scrollView];
    }
    return nil;
}
// original IMP 0x73358
- (id)listModelForStructuredListViewController:(id)structured {
    if ([structured respondsToSelector:@selector(listModel)]) {
        return [structured listModel];
    }
    if ([structured respondsToSelector:@selector(masterList)]) {
        return [structured masterList];
    }
    return nil;
}
// original IMP 0x733f4
- (UIView *)containerForStructuredListViewController:(id)structured {
    if ([structured respondsToSelector:@selector(containerView)]) {
        return [structured containerView];
    }
    UIView *view = nil;
    if ([structured respondsToSelector:@selector(viewIfLoaded)]) {
        view = [structured viewIfLoaded];
    }
    if ([view respondsToSelector:@selector(superview)]) {
        return view.superview;
    }
    return view;
}
// original IMP 0x73490
- (double)listMinYByAdjustingListMinY:(double)minY {
    if (![self.dock dockVisible]) {
        self.appliedListMinYAdjustment = 0.0;
        return minY;
    }
    double height = [self.dock complicationContainerHeight];
    double adjusted = minY + height;
    self.appliedListMinYAdjustment = adjusted - minY;
    return adjusted;
}
- (UIEdgeInsets)footerInsetsByAdjustingInsets:(UIEdgeInsets)insets forCombinedListViewController:(id)combined {
    self.originalInsets = insets;
    if (![self.dock dockVisible]) {
        return insets;
    }

    id structured = [self structuredListViewControllerForCombinedListViewController:combined];
    UIScrollView *listView = [self listViewForStructuredListViewController:structured];
    UIView *container = [self.dock.dockContainerView superview];
    (void)container;

    if (!listView || !self.dock.dockContainerView) {
        return insets;
    }

    CGPoint dockTop = [self.dock.dockContainerView convertPoint:self.dock.dockContainerView.bounds.origin
                                                         toView:listView.superview];
    CGFloat listBottom = CGRectGetMaxY(listView.frame);
    CGFloat delta = listBottom - dockTop.y;
    if (delta <= 0.0) {
        return insets;
    }

    UIEdgeInsets adjusted = insets;
    adjusted.bottom += delta;
    return adjusted;
}
- (UIEdgeInsets)requestedInsetsForCombinedListViewController:(id)combined structuredListViewController:(id)structured {
    if ([combined respondsToSelector:@selector(notificationStructuredListViewControllerRequestsEdgeInsetsForOverlayFooterView:forOrientation:)]) {
        UIView *view = [combined viewIfLoaded];
        if (view) {
            return [combined notificationStructuredListViewControllerRequestsEdgeInsetsForOverlayFooterView:structured
                                                                                             forOrientation:(NSInteger)view.bounds.size.width > view.bounds.size.height ? 1 : 0];
        }
    }
    if ([combined respondsToSelector:@selector(notificationStructuredListViewControllerRequestsEdgeInsetsForOverlayFooterView:)]) {
        return [combined notificationStructuredListViewControllerRequestsEdgeInsetsForOverlayFooterView:structured];
    }
    return self.originalInsets;
}
- (double)getFooterCenterY:(UIView *)footer forListView:(UIView *)listView {
    if (!footer || footer != self.adjustedListView) {
        if (![self.dock dockVisible]) {
            return 0.0;
        }
    }

    double distance = [self footerCenterDistanceFromBottomOfListView:listView];
    CGFloat listBottom;
    if ([listView respondsToSelector:@selector(visibleRect)]) {
        listBottom = CGRectGetMaxY([(id)listView visibleRect]);
    } else {
        listBottom = CGRectGetMaxY(listView.bounds);
    }
    return listBottom - distance + self.originalInsets.bottom;
}
- (double)getFooterTargetY:(UIView *)footer inCoverSheetView:(UIView *)coverSheetView {
    if (LGClockSavedQuickActionButtonCenterY(coverSheetView) > 0.0) {
        if (LGClockSavedQuickActionButtonsSupported(coverSheetView)) {
            return LGClockSavedQuickActionButtonCenterY(coverSheetView);
        }
    }

    if ([self.dock dockVisible]) {
        double bottom = [self.dock dockBottomYInCoverSheetView:coverSheetView];
        if (bottom > 0.0) {
            return bottom;
        }
    }

    return CGRectGetHeight(coverSheetView.bounds);
}
// original IMP 0x73a64
- (double)footerCenterDistanceFromBottomOfListView:(UIView *)listView {
    id coverSheet = [self coverSheetViewController];
    UIView *coverView = nil;
    if ([coverSheet respondsToSelector:@selector(viewIfLoaded)]) {
        coverView = [coverSheet viewIfLoaded];
    }
    if (!coverView) {
        return self.footerCenterDistanceFromListBottom;
    }

    double target = [self getFooterTargetY:coverView inCoverSheetView:coverView];
    if (target <= 0.0 || !listView) {
        return self.footerCenterDistanceFromListBottom;
    }

    CGPoint center = listView.center;
    CGFloat listBottom = CGRectGetMaxY(listView.bounds);
    CGPoint converted = [listView convertPoint:center toView:coverView];
    double distance = CGRectGetHeight(coverView.bounds) - target - (listBottom - converted.y);
    self.footerCenterDistanceFromListBottom = distance;
    return distance;
}
// original IMP 0x73c14
- (void)updateLayout {
    id combined = [self combinedListViewController];
    id structured = [self structuredListViewControllerForCombinedListViewController:combined];
    UIScrollView *list = [self listViewForStructuredListViewController:structured];
    UIView *container = [self containerForStructuredListViewController:structured];

    if (!list && !container) {
        return;
    }

    if (![self canUpdateListView:list combinedListViewController:combined]) {
        return;
    }

    [self updateContainer:container
                     list:list
 combinedListViewController:combined
structuredListViewController:structured];
    [self updateListView:list
 combinedListViewController:combined
structuredListViewController:structured];
    [self updateListMinYForCombinedListViewController:combined];
    [self refreshVisibleRectForList:list container:container structuredListViewController:structured];
}
- (BOOL)canUpdateListView:(UIScrollView *)listView combinedListViewController:(id)combined {
    if (!listView || !combined) {
        return NO;
    }
    if ([combined respondsToSelector:@selector(isScrolling)] && [combined isScrolling]) {
        return NO;
    }
    return YES;
}
- (void)updateContainer:(UIView *)container list:(UIScrollView *)listView combinedListViewController:(id)combined structuredListViewController:(id)structured {
    if (!container) {
        return;
    }

    CGRect frame = container.frame;
    double minY = [self listMinYByAdjustingListMinY:CGRectGetMinY(frame)];
    if (fabs(minY - CGRectGetMinY(frame)) > 0.5) {
        frame.origin.y = minY;
        container.frame = frame;
    }
}
- (void)updateListView:(UIScrollView *)listView combinedListViewController:(id)combined structuredListViewController:(id)structured {
    if (!listView) {
        return;
    }

    self.adjustedListView = listView;

    UIEdgeInsets insets = [self requestedInsetsForCombinedListViewController:combined
                                                 structuredListViewController:structured];
    insets = [self footerInsetsByAdjustingInsets:insets forCombinedListViewController:combined];

    if (!UIEdgeInsetsEqualToEdgeInsets(listView.contentInset, insets)) {
        listView.contentInset = insets;
    }
}
// original IMP 0x7402c
- (void)updateListMinYForCombinedListViewController:(id)combined {
    if (!combined) {
        return;
    }
    UIView *view = nil;
    if ([combined respondsToSelector:@selector(viewIfLoaded)]) {
        view = [combined viewIfLoaded];
    }
    if (!view) {
        return;
    }
    CGRect frame = view.frame;
    frame.origin.y = [self listMinYByAdjustingListMinY:frame.origin.y];
    view.frame = frame;
}
- (void)refreshVisibleRectForList:(UIScrollView *)listView container:(UIView *)container structuredListViewController:(id)structured {
    if (!listView) {
        return;
    }
    if ([structured respondsToSelector:@selector(refreshVisibleRect)] && container) {
        [structured refreshVisibleRect];
    }
    [listView setNeedsLayout];
}
// original IMP 0x74258
- (CSCoverSheetViewController *)coverSheetViewController {
    return _coverSheetViewController;
}
// original IMP 0x74284
- (void)setCoverSheetViewController:(CSCoverSheetViewController *)value {
    _coverSheetViewController = value;
}
// original IMP 0x74290
- (id<LGClockSavedNotificationListDock>)dock {
    return _dock;
}
// original IMP 0x742bc
- (void)setDock:(id<LGClockSavedNotificationListDock>)value {
    _dock = value;
}
// original IMP 0x742c8
- (UIView *)adjustedListView {
    return _adjustedListView;
}
// original IMP 0x742f4
- (void)setAdjustedListView:(UIView *)value {
    _adjustedListView = value;
}
// original IMP 0x74300
- (UIEdgeInsets)originalInsets {
    return _originalInsets;
}
// original IMP 0x7430c
- (void)setOriginalInsets:(UIEdgeInsets)value {
    _originalInsets = value;
}
// original IMP 0x74318
- (double)footerCenterDistanceFromListBottom {
    return _footerCenterDistanceFromListBottom;
}
// original IMP 0x74320
- (void)setFooterCenterDistanceFromListBottom:(double)value {
    _footerCenterDistanceFromListBottom = value;
}
// original IMP 0x74328
- (double)appliedListMinYAdjustment {
    return _appliedListMinYAdjustment;
}
// original IMP 0x74330
- (void)setAppliedListMinYAdjustment:(double)value {
    _appliedListMinYAdjustment = value;
}



@end