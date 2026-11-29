// LGClockSavedDockCoordinator — reconstructed from binary metadata (instanceSize=96)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "LGClockExternal.h"
#import "LGClockSavedNotificationList.h"

@interface LGClockSavedDockCoordinator : NSObject <LGClockSavedNotificationListDock>
{
    BOOL _enabled; // +0x8 (B)
    BOOL _attached; // +0x9 (B)
    BOOL _updatingWallpaperDepthSettings; // +0xa (B)
    LGClockSavedNotificationList * _notificationList; // +0x10 (@"LGClockSavedNotificationList")
    CSCoverSheetViewController * _coverSheetViewController; // +0x18 (@"CSCoverSheetViewController")
    CSProminentLayoutController * _layoutController; // +0x20 (@"CSProminentLayoutController")
    BSUIVibrancyEffectView * _hostView; // +0x28 (@"BSUIVibrancyEffectView")
    double _dockTopY; // +0x30 (d)
    double _dockBottomY; // +0x38 (d)
    NSMapTable * _depthEligibilityByReplica; // +0x40 (@"NSMapTable")
    NSMapTable * _nativeDepthVetoByScene; // +0x48 (@"NSMapTable")
    NSMapTable * _depthSceneByReplica; // +0x50 (@"NSMapTable")
    NSHashTable * _overriddenDepthScenes; // +0x58 (@"NSHashTable")
}
@property (nonatomic) CSCoverSheetViewController * coverSheetViewController; // [T@"CSCoverSheetViewController",W,N,V_coverSheetViewController]
@property (nonatomic) LGClockSavedNotificationList * notificationList; // [T@"LGClockSavedNotificationList",&,N,V_notificationList]
@property (nonatomic) CSProminentLayoutController * layoutController; // [T@"CSProminentLayoutController",&,N,V_layoutController]
@property (nonatomic) BSUIVibrancyEffectView * hostView; // [T@"BSUIVibrancyEffectView",&,N,V_hostView]
@property (nonatomic) BOOL enabled; // [TB,N,V_enabled]
@property (nonatomic) BOOL attached; // [TB,N,V_attached]
@property (nonatomic) double dockTopY; // [Td,N,V_dockTopY]
@property (nonatomic) double dockBottomY; // [Td,N,V_dockBottomY]
@property (nonatomic) NSMapTable * depthEligibilityByReplica; // [T@"NSMapTable",&,N,V_depthEligibilityByReplica]
@property (nonatomic) NSMapTable * nativeDepthVetoByScene; // [T@"NSMapTable",&,N,V_nativeDepthVetoByScene]
@property (nonatomic) NSMapTable * depthSceneByReplica; // [T@"NSMapTable",&,N,V_depthSceneByReplica]
@property (nonatomic) NSHashTable * overriddenDepthScenes; // [T@"NSHashTable",&,N,V_overriddenDepthScenes]
@property (nonatomic) BOOL updatingWallpaperDepthSettings; // [TB,N,V_updatingWallpaperDepthSettings]
@property (nonatomic) BOOL allowsWallpaperDepthEffect; // [TB,R,N]
@property (nonatomic) BOOL dockVisible; // [TB,R,N]
@property (nonatomic) UIView * dockContainerView; // [T@"UIView",R,N]
@property (nonatomic) double complicationContainerHeight; // [Td,R,N]
@property (nonatomic) unsigned long long hash; // [TQ,R]
@property (nonatomic) Class superclass; // [T#,R]
@property (nonatomic) NSString * description; // [T@"NSString",R,C]
@property (nonatomic) NSString * debugDescription; // [T@"NSString",?,R,C]
- (instancetype)initWithCoverSheetViewController:(CSCoverSheetViewController *)coverSheet;
- (void)dealloc;
- (void)setEnabled:(BOOL)value;
- (void)refresh;
- (void)coverSheetViewDidLayout;
- (BOOL)allowsWallpaperDepthEffect;
- (void)updateWallpaperDepthEffectSource;
- (void)registerWallpaperDepthScene:(id)scene forReplica:(id)replica;
- (BOOL)hasWallpaperDepthReplicaForScene:(id)scene;
- (void)prepareWallpaperDepthScene:(id)scene settings:(id)settings;
- (void)updateWallpaperDepthSettings;
- (BOOL)shouldHostDock;
- (BOOL)dockVisible;
- (UIView *)dockContainerView;
- (double)complicationContainerHeight;
- (UIView *)contentView;
- (BSUIVibrancyEffectView *)makeHostView;
- (void)insertHostViewIfNeeded;
- (void)attachIfNeeded;
- (void)detach;
- (CSProminentLayoutController *)layoutController;
- (double)dockBottomYInCoverSheetView:(UIView *)coverSheetView;
- (void)publishDockGeometry;
- (void)layoutDock;
- (void)applyDateViewScale:(id)layoutController;
- (id)prominentDisplayViewController;
- (void)syncVibrancy;
- (void)syncRowAlpha;
- (void)prominentDisplayContentAlphaDidChange:(NSNotification *)note;
- (void)prominentDisplayVibrancyDidChange:(NSNotification *)note;
- (LGClockSavedNotificationList *)notificationList;
- (void)setNotificationList:(LGClockSavedNotificationList *)value;
- (CSCoverSheetViewController *)coverSheetViewController;
- (void)setCoverSheetViewController:(CSCoverSheetViewController *)value;
- (void)setLayoutController:(CSProminentLayoutController *)value;
- (BSUIVibrancyEffectView *)hostView;
- (void)setHostView:(BSUIVibrancyEffectView *)value;
- (BOOL)enabled;
- (BOOL)attached;
- (void)setAttached:(BOOL)value;
- (double)dockTopY;
- (void)setDockTopY:(double)value;
- (double)dockBottomY;
- (void)setDockBottomY:(double)value;
- (NSMapTable *)depthEligibilityByReplica;
- (void)setDepthEligibilityByReplica:(NSMapTable *)value;
- (NSMapTable *)nativeDepthVetoByScene;
- (void)setNativeDepthVetoByScene:(NSMapTable *)value;
- (NSMapTable *)depthSceneByReplica;
- (void)setDepthSceneByReplica:(NSMapTable *)value;
- (NSHashTable *)overriddenDepthScenes;
- (void)setOverriddenDepthScenes:(NSHashTable *)value;
- (BOOL)updatingWallpaperDepthSettings;
- (void)setUpdatingWallpaperDepthSettings:(BOOL)value;
+ (BOOL)isSupported;
+ (LGClockSavedDockCoordinator *)coordinatorForCoverSheetViewController:(CSCoverSheetViewController *)controller;
+ (LGClockSavedDockCoordinator *)coordinatorForCoverSheetView:(UIView *)view;
+ (LGClockSavedDockCoordinator *)activeCoordinator;
@end