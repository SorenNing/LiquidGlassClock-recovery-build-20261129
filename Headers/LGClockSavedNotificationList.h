// LGClockSavedNotificationList — reconstructed from binary metadata (instanceSize=80)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "LGClockExternal.h"

@interface LGClockSavedNotificationList : NSObject
{
    CSCoverSheetViewController * _coverSheetViewController; // +0x8 (@"CSCoverSheetViewController")
    __weak id<LGClockSavedNotificationListDock> _dock; // +0x10 (@"<LGClockSavedNotificationListDock>")
    UIView * _adjustedListView; // +0x18 (@"UIView")
    double _footerCenterDistanceFromListBottom; // +0x20 (d)
    double _appliedListMinYAdjustment; // +0x28 (d)
    UIEdgeInsets _originalInsets; // +0x30 ({UIEdgeInsets="top"d"left"d"bottom"d"right"d})
}
@property (nonatomic) CSCoverSheetViewController * coverSheetViewController; // [T@"CSCoverSheetViewController",W,N,V_coverSheetViewController]
@property (nonatomic, weak) id<LGClockSavedNotificationListDock> dock; // [T@"<LGClockSavedNotificationListDock>",W,N,V_dock]
@property (nonatomic) UIView * adjustedListView; // [T@"UIView",W,N,V_adjustedListView]
@property (nonatomic) UIEdgeInsets originalInsets; // [T{UIEdgeInsets=dddd},N,V_originalInsets]
@property (nonatomic) double footerCenterDistanceFromListBottom; // [Td,N,V_footerCenterDistanceFromListBottom]
@property (nonatomic) double appliedListMinYAdjustment; // [Td,N,V_appliedListMinYAdjustment]
- (instancetype)initWithCoverSheetViewController:(CSCoverSheetViewController *)coverSheet dock:(id)dock;
- (id)combinedListViewController;
- (id)structuredListViewControllerForCombinedListViewController:(id)combined;
- (UIScrollView *)listViewForStructuredListViewController:(id)structured;
- (id)listModelForStructuredListViewController:(id)structured;
- (UIView *)containerForStructuredListViewController:(id)structured;
- (double)listMinYByAdjustingListMinY:(double)minY;
- (UIEdgeInsets)footerInsetsByAdjustingInsets:(UIEdgeInsets)insets forCombinedListViewController:(id)combined;
- (UIEdgeInsets)requestedInsetsForCombinedListViewController:(id)combined structuredListViewController:(id)structured;
- (double)getFooterCenterY:(UIView *)footer forListView:(UIView *)listView;
- (double)getFooterTargetY:(UIView *)footer inCoverSheetView:(UIView *)coverSheetView;
- (double)footerCenterDistanceFromBottomOfListView:(UIView *)listView;
- (void)updateLayout;
- (BOOL)canUpdateListView:(UIScrollView *)listView combinedListViewController:(id)combined;
- (void)updateContainer:(UIView *)container list:(UIScrollView *)listView combinedListViewController:(id)combined structuredListViewController:(id)structured;
- (void)updateListView:(UIScrollView *)listView combinedListViewController:(id)combined structuredListViewController:(id)structured;
- (void)updateListMinYForCombinedListViewController:(id)combined;
- (void)refreshVisibleRectForList:(UIScrollView *)listView container:(UIView *)container structuredListViewController:(id)structured;
- (CSCoverSheetViewController *)coverSheetViewController;
- (void)setCoverSheetViewController:(CSCoverSheetViewController *)value;
- (<LGClockSavedNotificationListDock> *)dock;
- (void)setDock:(<LGClockSavedNotificationListDock> *)value;
- (UIView *)adjustedListView;
- (void)setAdjustedListView:(UIView *)value;
- (UIEdgeInsets)originalInsets;
- (void)setOriginalInsets:(UIEdgeInsets)value;
- (double)footerCenterDistanceFromListBottom;
- (void)setFooterCenterDistanceFromListBottom:(double)value;
- (double)appliedListMinYAdjustment;
- (void)setAppliedListMinYAdjustment:(double)value;
@end