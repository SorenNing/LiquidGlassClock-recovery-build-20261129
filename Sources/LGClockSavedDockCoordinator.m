
#import "LGClockSavedDockCoordinator.h"
#import "LGClockSupport.h"
#import <QuartzCore/QuartzCore.h>
#import <notify.h>

@implementation LGClockSavedDockCoordinator
// original IMP 0x746a0
- (instancetype)initWithCoverSheetViewController:(CSCoverSheetViewController *)coverSheet {
    self = [super init];
    if (!self) {
        return nil;
    }

    _coverSheetViewController = coverSheet;
    _enabled = LGHostEnabled(@"Clock");
    _depthEligibilityByReplica = [NSMapTable weakToStrongObjectsMapTable];
    _nativeDepthVetoByScene = [NSMapTable strongToStrongObjectsMapTable];
    _depthSceneByReplica = [NSMapTable weakToStrongObjectsMapTable];
    _overriddenDepthScenes = [NSHashTable weakObjectsHashTable];

    _notificationList = [[LGClockSavedNotificationList alloc] initWithCoverSheetViewController:coverSheet
                                                                                         dock:self];
    [self refresh];
    return self;
}
// original IMP 0x74830
- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    [self detach];
}
// original IMP 0x7489c
- (void)setEnabled:(BOOL)value {
    _enabled = value;
}
// original IMP 0x748d8
- (void)refresh {
    BOOL enabled = LGHostEnabled(@"Clock");
    if (_enabled != enabled) {
        _enabled = enabled;
    }

    if (!_enabled) {
        [self detach];
        return;
    }

    [self attachIfNeeded];
    [self layoutDock];
    [self publishDockGeometry];
    [self syncVibrancy];
    [self syncRowAlpha];
    [self.notificationList updateLayout];
}
// original IMP 0x74988
- (void)coverSheetViewDidLayout {
    if (!_enabled) {
        return;
    }
    [self layoutDock];
    [self publishDockGeometry];
    [self.notificationList updateLayout];
}
// original IMP 0x74a2c
- (BOOL)allowsWallpaperDepthEffect {
    if (!_enabled) {
        return NO;
    }
    if (!LG_prefBool(@"Clock.WallpaperDepth", YES)) {
        return NO;
    }
    return _hostView != nil;
}
// original IMP 0x74af0
- (void)updateWallpaperDepthEffectSource {
    if (_updatingWallpaperDepthSettings) {
        return;
    }
    _updatingWallpaperDepthSettings = YES;
    [self updateWallpaperDepthSettings];
    _updatingWallpaperDepthSettings = NO;
}
- (void)registerWallpaperDepthScene:(id)scene forReplica:(id)replica {
    if (!scene || !replica) {
        return;
    }
    if (!_depthSceneByReplica) {
        _depthSceneByReplica = [NSMapTable weakToStrongObjectsMapTable];
    }
    if (!_overriddenDepthScenes) {
        _overriddenDepthScenes = [NSHashTable weakObjectsHashTable];
    }
    [_depthSceneByReplica setObject:scene forKey:replica];
    [_overriddenDepthScenes addObject:scene];
    [self updateWallpaperDepthEffectSource];
}
// original IMP 0x75078
- (BOOL)hasWallpaperDepthReplicaForScene:(id)scene {
    if (!scene) {
        return NO;
    }
    return [_depthSceneByReplica objectForKey:scene] != nil;
}
- (void)prepareWallpaperDepthScene:(id)scene settings:(id)settings {
    if (!scene || _updatingWallpaperDepthSettings) {
        return;
    }

    BOOL allow = [self allowsWallpaperDepthEffect];
    BOOL nativeVeto = [[_nativeDepthVetoByScene objectForKey:scene] boolValue];
    BOOL eligible = allow && !nativeVeto;

    if ([scene respondsToSelector:@selector(setDepthEffectEnabled:)]) {
        [scene setDepthEffectEnabled:eligible];
    }
    if (_depthEligibilityByReplica) {
        [_depthEligibilityByReplica setObject:@(eligible) forKey:scene];
    }
}
// original IMP 0x754e8
- (void)updateWallpaperDepthSettings {
    if (!_enabled) {
        return;
    }
    for (id replica in [[_depthSceneByReplica keyEnumerator] allObjects]) {
        id scene = [_depthSceneByReplica objectForKey:replica];
        if (!scene) {
            continue;
        }
        [self prepareWallpaperDepthScene:scene settings:nil];
    }
}
// original IMP 0x758cc
- (BOOL)shouldHostDock {
    if (!_enabled) {
        return NO;
    }
    if (!_coverSheetViewController) {
        return NO;
    }
    return LG_prefBool(@"Clock.Dock", YES);
}
// original IMP 0x759c0
- (BOOL)dockVisible {
    if (!_enabled || !_attached) {
        return NO;
    }
    UIView *container = [self dockContainerView];
    if (!container || container.hidden) {
        return NO;
    }
    return _dockTopY > 0.0;
}
// original IMP 0x75ab8
- (UIView *)dockContainerView {
    if ([_coverSheetViewController respondsToSelector:@selector(dockContainerView)]) {
        return [_coverSheetViewController dockContainerView];
    }
    return _hostView ? _hostView.superview : nil;
}
// original IMP 0x75b10
- (double)complicationContainerHeight {
    id layout = _layoutController;
    if ([layout respondsToSelector:@selector(complicationContainerHeight)]) {
        return [layout complicationContainerHeight];
    }
    UIView *container = [self dockContainerView];
    return container ? CGRectGetHeight(container.bounds) : 0.0;
}
// original IMP 0x75b80
- (UIView *)contentView {
    if ([_coverSheetViewController respondsToSelector:@selector(contentView)]) {
        return [_coverSheetViewController contentView];
    }
    if ([_coverSheetViewController respondsToSelector:@selector(viewIfLoaded)]) {
        return [_coverSheetViewController viewIfLoaded];
    }
    return nil;
}
// original IMP 0x75c1c
- (BSUIVibrancyEffectView *)makeHostView {
    Class hostClass = NSClassFromString(@"BSUIVibrancyEffectView");
    if (!hostClass) {
        return nil;
    }
    BSUIVibrancyEffectView *view = [[hostClass alloc] initWithFrame:CGRectZero];
    view.userInteractionEnabled = NO;
    view.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    return view;
}
// original IMP 0x75cb4
- (void)insertHostViewIfNeeded {
    if (_hostView) {
        return;
    }
    UIView *container = [self dockContainerView];
    if (!container) {
        return;
    }
    _hostView = [self makeHostView];
    if (!_hostView) {
        return;
    }
    _hostView.frame = container.bounds;
    [container insertSubview:_hostView atIndex:0];
}
// original IMP 0x75e30
- (void)attachIfNeeded {
    if (_attached) {
        return;
    }
    if (![self shouldHostDock]) {
        return;
    }
    [self insertHostViewIfNeeded];
    _attached = (_hostView != nil);
}
// original IMP 0x760dc
- (void)detach {
    if (!_attached) {
        return;
    }
    [_hostView removeFromSuperview];
    _hostView = nil;
    _attached = NO;
}
// original IMP 0x76230
- (CSProminentLayoutController *)layoutController {
    return _layoutController;
}
// original IMP 0x762d8
- (double)dockBottomYInCoverSheetView:(UIView *)coverSheetView {
    UIView *container = [self dockContainerView];
    if (!container || !coverSheetView) {
        return 0.0;
    }
    CGRect rect = [container convertRect:container.bounds toView:coverSheetView];
    return CGRectGetMaxY(rect);
}
// original IMP 0x76360
- (void)publishDockGeometry {
    UIView *coverSheetView = nil;
    if ([_coverSheetViewController respondsToSelector:@selector(viewIfLoaded)]) {
        coverSheetView = [_coverSheetViewController viewIfLoaded];
    }
    if (!coverSheetView) {
        return;
    }

    UIView *container = [self dockContainerView];
    if (container) {
        CGRect rect = [container convertRect:container.bounds toView:coverSheetView];
        _dockTopY = CGRectGetMinY(rect);
        _dockBottomY = CGRectGetMaxY(rect);
    }

    [[NSNotificationCenter defaultCenter] postNotificationName:kLGClockSavedDockGeometryDidChangeNotification
                                                        object:self];
    notify_post("dylv.liquidglass.clockdock.geometry");
}
// original IMP 0x76428
- (void)layoutDock {
    UIView *container = [self dockContainerView];
    if (container && _hostView) {
        _hostView.frame = container.bounds;
    }
    [self insertHostViewIfNeeded];
    [self applyDateViewScale:_layoutController];
}
// original IMP 0x7676c
- (void)applyDateViewScale:(id)layoutController {
    UIView *dateView = nil;
    if ([layoutController respondsToSelector:@selector(dateView)]) {
        dateView = [layoutController dateView];
    }
    if (!dateView) {
        return;
    }
    double scale = LG_prefFloat(@"Clock.DateScale", 1.0);
    dateView.transform = CGAffineTransformMakeScale(scale, scale);
}
// original IMP 0x768b8
- (id)prominentDisplayViewController {
    id main = [_coverSheetViewController mainPageContentViewController];
    if ([main respondsToSelector:@selector(prominentDisplayViewController)]) {
        return [main prominentDisplayViewController];
    }
    return LGClockSavedIvarObject(main, "_prominentDisplayViewController");
}
// original IMP 0x76938
- (void)syncVibrancy {
    id prominent = [self prominentDisplayViewController];
    if (!prominent || !_hostView) {
        return;
    }
    CGFloat alpha = 0.0;
    if ([prominent respondsToSelector:@selector(contentAlpha)]) {
        alpha = [prominent contentAlpha];
    }
    _hostView.alpha = alpha;
}
// original IMP 0x76a90
- (void)syncRowAlpha {
    id prominent = [self prominentDisplayViewController];
    if (!prominent) {
        return;
    }
    CGFloat alpha = 1.0;
    if ([prominent respondsToSelector:@selector(contentAlpha)]) {
        alpha = [prominent contentAlpha];
    }
    for (UIView *row in _hostView.subviews) {
        row.alpha = alpha;
    }
}
// original IMP 0x76b4c
- (void)prominentDisplayContentAlphaDidChange:(NSNotification *)note {
    [self syncVibrancy];
    [self syncRowAlpha];
}
// original IMP 0x76be4
- (void)prominentDisplayVibrancyDidChange:(NSNotification *)note {
    [self syncVibrancy];
}
// original IMP 0x76c7c
- (LGClockSavedNotificationList *)notificationList {
    return _notificationList;
}
// original IMP 0x76c84
- (void)setNotificationList:(LGClockSavedNotificationList *)value {
    _notificationList = value;
}
// original IMP 0x76c90
- (CSCoverSheetViewController *)coverSheetViewController {
    return _coverSheetViewController;
}
// original IMP 0x76cbc
- (void)setCoverSheetViewController:(CSCoverSheetViewController *)value {
    _coverSheetViewController = value;
}
// original IMP 0x76cc8
- (void)setLayoutController:(CSProminentLayoutController *)value {
    _layoutController = value;
}
// original IMP 0x76cd4
- (BSUIVibrancyEffectView *)hostView {
    return _hostView;
}
// original IMP 0x76cdc
- (void)setHostView:(BSUIVibrancyEffectView *)value {
    _hostView = value;
}
// original IMP 0x76ce8
- (BOOL)enabled {
    return _enabled;
}
// original IMP 0x76cf0
- (BOOL)attached {
    return _attached;
}
// original IMP 0x76cf8
- (void)setAttached:(BOOL)value {
    _attached = value;
}
// original IMP 0x76d00
- (double)dockTopY {
    return _dockTopY;
}
// original IMP 0x76d08
- (void)setDockTopY:(double)value {
    _dockTopY = value;
}
// original IMP 0x76d10
- (double)dockBottomY {
    return _dockBottomY;
}
// original IMP 0x76d18
- (void)setDockBottomY:(double)value {
    _dockBottomY = value;
}
// original IMP 0x76d20
- (NSMapTable *)depthEligibilityByReplica {
    return _depthEligibilityByReplica;
}
// original IMP 0x76d28
- (void)setDepthEligibilityByReplica:(NSMapTable *)value {
    _depthEligibilityByReplica = value;
}
// original IMP 0x76d34
- (NSMapTable *)nativeDepthVetoByScene {
    return _nativeDepthVetoByScene;
}
// original IMP 0x76d3c
- (void)setNativeDepthVetoByScene:(NSMapTable *)value {
    _nativeDepthVetoByScene = value;
}
// original IMP 0x76d48
- (NSMapTable *)depthSceneByReplica {
    return _depthSceneByReplica;
}
// original IMP 0x76d50
- (void)setDepthSceneByReplica:(NSMapTable *)value {
    _depthSceneByReplica = value;
}
// original IMP 0x76d5c
- (NSHashTable *)overriddenDepthScenes {
    return _overriddenDepthScenes;
}
// original IMP 0x76d64
- (void)setOverriddenDepthScenes:(NSHashTable *)value {
    _overriddenDepthScenes = value;
}
// original IMP 0x76d70
- (BOOL)updatingWallpaperDepthSettings {
    return _updatingWallpaperDepthSettings;
}
// original IMP 0x76d78
- (void)setUpdatingWallpaperDepthSettings:(BOOL)value {
    _updatingWallpaperDepthSettings = value;
}

// original IMP 0x7437c
+ (BOOL)isSupported {
    Class coverSheet = NSClassFromString(@"CSCoverSheetViewController");
    Class layout = NSClassFromString(@"CSProminentLayoutController");
    return coverSheet != Nil && layout != Nil;
}
// original IMP 0x7454c
+ (LGClockSavedDockCoordinator *)coordinatorForCoverSheetViewController:(CSCoverSheetViewController *)controller {
    if (!controller) {
        return nil;
    }
    LGClockSavedDockCoordinator *coordinator = objc_getAssociatedObject(controller, &kLGClockDockCoordinatorKey);
    if (!coordinator) {
        coordinator = [[self alloc] initWithCoverSheetViewController:controller];
        objc_setAssociatedObject(controller, &kLGClockDockCoordinatorKey, coordinator,
                                 OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    return coordinator;
}
// original IMP 0x7461c
+ (LGClockSavedDockCoordinator *)coordinatorForCoverSheetView:(UIView *)view {
    UIResponder *responder = view;
    while (responder && ![responder isKindOfClass:[UIViewController class]]) {
        responder = responder.nextResponder;
    }
    if ([responder isKindOfClass:[UIViewController class]]) {
        return [self coordinatorForCoverSheetViewController:(id)responder];
    }
    return nil;
}
// original IMP 0x74670
+ (LGClockSavedDockCoordinator *)activeCoordinator {
    static __weak LGClockSavedDockCoordinator *active;
    return active;
}


- (void).cxx_destruct {
    _notificationList = nil;
    _coverSheetViewController = nil;
    _layoutController = nil;
    _hostView = nil;
    _depthEligibilityByReplica = nil;
    _nativeDepthVetoByScene = nil;
    _depthSceneByReplica = nil;
    _overriddenDepthScenes = nil;
}
@end