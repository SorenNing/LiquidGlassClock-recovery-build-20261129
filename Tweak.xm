// Tweak.xm — clock subsystem entry points
//
// GENERATED from Meta/hooks.json (see Meta/gen_tweak.py). Every %hook below is a
// MSHookMessageEx site recovered from liquidass.dylib 0.1.2t+r2 whose replacement
// body belongs to the clock subsystem. Meta/hooks.json keeps the full table:
// call site, hooked class, selector, replacement IMP and original-IMP slot.
//
// Each hook runs the original implementation first, then asks LGClockHookDidFire
// to repaint any glass clock living on (or under) the receiver.

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import <substrate.h>
#import "LGClockGlassView.h"
#import "LGClockLayoutDriver.h"
#import "LGClockSupport.h"
#import "LGClockReplacementTimeView.h"
#import "LGClockSavedDockCoordinator.h"

static LGClockLayoutDriver *gDriver;

static void LGClockPreferencesChanged(CFNotificationCenterRef center, void *observer,
                                     CFStringRef name, const void *object,
                                     CFDictionaryRef userInfo) {
    LGReloadPreferences();
}

static void LGClockAttachToDateView(UIView *dateView) {
    if (!dateView) return;
    if (!LG_globalEnabled()) return;
    if (!LG_prefBool(@"Lockscreen.Clock", YES)) return;

    static const void *kGlassKey = &kGlassKey;
    if (objc_getAssociatedObject(dateView, kGlassKey)) return;

    CGRect frame = dateView.bounds;
    if (CGRectIsEmpty(frame)) frame = dateView.frame;
    LGClockGlassView *glass = [[LGClockGlassView alloc] initWithFrame:frame];
    glass.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [glass refreshAppearance];
    // Do not attach an unmasked blur rectangle or replace stock time until
    // the actual clock filter, field acknowledgement and glyph path exist.
    if (!glass.clockRendererReady) return;
    [dateView addSubview:glass];
    objc_setAssociatedObject(dateView, kGlassKey, glass, OBJC_ASSOCIATION_RETAIN_NONATOMIC);

    if (!gDriver) gDriver = [LGClockLayoutDriver new];
    [gDriver start];
}

// Hooks that install the clock itself (not just a repaint pointer).
static void LGClockHookAttachHost(id receiver) {
    Class dateViewClass = NSClassFromString(@"SBFLockScreenDateView");
    if (!dateViewClass) return;
    if ([receiver isKindOfClass:dateViewClass]) {
        LGClockAttachToDateView((UIView *)receiver);
        return;
    }
    if (![receiver isKindOfClass:[UIView class]]) return;
    for (UIView *v in ((UIView *)receiver).subviews) {
        if ([v isKindOfClass:dateViewClass]) LGClockAttachToDateView(v);
    }
}


%hook BSUIVibrancyEffectView
- (void)setFrame:(CGRect)a1 {
    %orig;
    LGClockHookDidFire(@"BSUIVibrancyEffectView", @"setFrame:", self);
}
- (void)setBounds:(CGRect)a1 {
    %orig;
    LGClockHookDidFire(@"BSUIVibrancyEffectView", @"setBounds:", self);
}
- (void)setCenter:(CGPoint)a1 {
    %orig;
    LGClockHookDidFire(@"BSUIVibrancyEffectView", @"setCenter:", self);
}
%end

%hook BSUIVibrancyView
- (void)setConfiguration:(id)a1 {
    %orig;
    LGClockHookDidFire(@"BSUIVibrancyView", @"setConfiguration:", self);
}
%end

%hook CHUISWidgetHostViewControllerView
- (void)didMoveToWindow {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"CHUISWidgetHostViewControllerView", @"didMoveToWindow", self);
}
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"CHUISWidgetHostViewControllerView", @"layoutSubviews", self);
}
%end

%hook CSCombinedListViewController
- (void)scrollViewDidScroll:(id)a1 {
    %orig;
    LGClockHookDidFire(@"CSCombinedListViewController", @"scrollViewDidScroll:", self);
}
- (UIEdgeInsets)_listViewDefaultContentInsets {
    UIEdgeInsets _r = %orig;
    LGClockHookDidFire(@"CSCombinedListViewController", @"_listViewDefaultContentInsets", self);
    return _r;
}
- (void)viewDidLayoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"CSCombinedListViewController", @"viewDidLayoutSubviews", self);
}
- (UIEdgeInsets)notificationStructuredListViewControllerRequestsEdgeInsetsForOverlayFooterView:(id)a1 {
    UIEdgeInsets _r = %orig;
    LGClockHookDidFire(@"CSCombinedListViewController", @"notificationStructuredListViewControllerRequestsEdgeInsetsForOverlayFooterView:", self);
    return _r;
}
%end

%hook CSComplicationManager
- (void)_updateComplicationsForActivePosterConfiguration {
    %orig;
    LGClockHookDidFire(@"CSComplicationManager", @"_updateComplicationsForActivePosterConfiguration", self);
}
%end

%hook CSCoverSheetView
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"CSCoverSheetView", @"layoutSubviews", self);
}
- (void)_layoutDateView {
    %orig;
    LGClockHookDidFire(@"CSCoverSheetView", @"_layoutDateView", self);
}
%end

%hook CSCoverSheetViewController
- (void)viewDidLoad {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"CSCoverSheetViewController", @"viewDidLoad", self);
}
- (void)_updateComplicationsContainerView {
    %orig;
    LGClockHookDidFire(@"CSCoverSheetViewController", @"_updateComplicationsContainerView", self);
}
- (CGFloat)listMinY {
    CGFloat _r = %orig;
    LGClockHookDidFire(@"CSCoverSheetViewController", @"listMinY", self);
    return _r;
}
%end

%hook CSProminentDisplayViewController
- (void)_updateViewColors {
    %orig;
    LGClockHookDidFire(@"CSProminentDisplayViewController", @"_updateViewColors", self);
}
- (void)setVibrancyContentType:(NSInteger)a1 {
    %orig;
    LGClockHookDidFire(@"CSProminentDisplayViewController", @"setVibrancyContentType:", self);
}
- (void)interactiveTransition:(id)a1 didUpdate:(id)a2 {
    %orig;
    LGClockHookDidFire(@"CSProminentDisplayViewController", @"interactiveTransition:didUpdate:", self);
}
%end

%hook CSProminentLayoutController
- (CGRect)_frameForElement:(id)a1 withBoundingRect:(id)a2 variant:(id)a3 {
    CGRect _r = %orig;
    LGClockHookDidFire(@"CSProminentLayoutController", @"_frameForElement:withBoundingRect:variant:", self);
    return _r;
}
%end

%hook CSProminentSubtitleDateView
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"CSProminentSubtitleDateView", @"layoutSubviews", self);
}
%end

%hook CSProminentTimeView
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"CSProminentTimeView", @"layoutSubviews", self);
}
- (void)setAlpha:(CGFloat)a1 {
    %orig;
    LGClockHookDidFire(@"CSProminentTimeView", @"setAlpha:", self);
}
- (void)setHidden:(BOOL)a1 {
    %orig;
    LGClockHookDidFire(@"CSProminentTimeView", @"setHidden:", self);
}
- (void)didMoveToWindow {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"CSProminentTimeView", @"didMoveToWindow", self);
}
- (void)setDate:(id)a1 {
    %orig;
    LGClockHookDidFire(@"CSProminentTimeView", @"setDate:", self);
}
%end

%hook CSScrollView
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"CSScrollView", @"layoutSubviews", self);
}
%end

%hook CSWidgetGridViewController
- (void)setComplicationDescriptors:(id)a1 iconLayout:(id)a2 {
    %orig;
    LGClockHookDidFire(@"CSWidgetGridViewController", @"setComplicationDescriptors:iconLayout:", self);
}
%end

%hook FBSSceneSettings
- (BOOL)pr_isDepthEffectDisallowed {
    BOOL _r = %orig;
    LGClockHookDidFire(@"FBSSceneSettings", @"pr_isDepthEffectDisallowed", self);
    return _r;
}
- (BOOL)pr_isComplicationRowConfigured {
    BOOL _r = %orig;
    LGClockHookDidFire(@"FBSSceneSettings", @"pr_isComplicationRowConfigured", self);
    return _r;
}
%end

%hook NCNotificationListHeaderTitleView
- (void)didMoveToWindow {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"NCNotificationListHeaderTitleView", @"didMoveToWindow", self);
}
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"NCNotificationListHeaderTitleView", @"layoutSubviews", self);
}
%end

%hook NCNotificationListSectionRevealHintView
- (void)didMoveToWindow {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"NCNotificationListSectionRevealHintView", @"didMoveToWindow", self);
}
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"NCNotificationListSectionRevealHintView", @"layoutSubviews", self);
}
%end

%hook NCNotificationListView
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"NCNotificationListView", @"layoutSubviews", self);
}
- (void)setContentOffset:(CGPoint)a1 {
    %orig;
    LGClockHookDidFire(@"NCNotificationListView", @"setContentOffset:", self);
}
%end

%hook NCNotificationStructuredListView
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"NCNotificationStructuredListView", @"layoutSubviews", self);
}
%end

%hook PBUIPosterViewController
- (void)scene:(id)a1 willUpdateSettings:(id)a2 withTransitionContext:(id)a3 {
    %orig;
    LGClockHookDidFire(@"PBUIPosterViewController", @"scene:willUpdateSettings:withTransitionContext:", self);
}
- (void)viewDidLoad {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"PBUIPosterViewController", @"viewDidLoad", self);
}
- (void)updateConfiguration:(id)a1 {
    %orig;
    LGClockHookDidFire(@"PBUIPosterViewController", @"updateConfiguration:", self);
}
%end

%hook PRComplicationContainerViewController
- (void)viewDidLayoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"PRComplicationContainerViewController", @"viewDidLayoutSubviews", self);
}
%end

%hook PREditingFontAndColorPickerViewController
- (void)viewDidLayoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"PREditingFontAndColorPickerViewController", @"viewDidLayoutSubviews", self);
}
- (NSInteger)desiredDetent {
    NSInteger _r = %orig;
    LGClockHookDidFire(@"PREditingFontAndColorPickerViewController", @"desiredDetent", self);
    return _r;
}
%end

%hook PREditingReticleView
- (void)setAlpha:(CGFloat)a1 {
    %orig;
    LGClockHookDidFire(@"PREditingReticleView", @"setAlpha:", self);
}
- (void)setHidden:(BOOL)a1 {
    %orig;
    LGClockHookDidFire(@"PREditingReticleView", @"setHidden:", self);
}
- (void)setFrame:(CGRect)a1 {
    %orig;
    LGClockHookDidFire(@"PREditingReticleView", @"setFrame:", self);
}
- (void)setBounds:(CGRect)a1 {
    %orig;
    LGClockHookDidFire(@"PREditingReticleView", @"setBounds:", self);
}
- (void)setCenter:(CGPoint)a1 {
    %orig;
    LGClockHookDidFire(@"PREditingReticleView", @"setCenter:", self);
}
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"PREditingReticleView", @"layoutSubviews", self);
}
%end

%hook PREditingSceneViewController
- (void)setFocusedElement:(id)a1 {
    %orig;
    LGClockHookDidFire(@"PREditingSceneViewController", @"setFocusedElement:", self);
}
- (void)_presentComplicationGallery {
    %orig;
    LGClockHookDidFire(@"PREditingSceneViewController", @"_presentComplicationGallery", self);
}
- (BOOL)_shouldAllowAddComplicationsTapGesture {
    BOOL _r = %orig;
    LGClockHookDidFire(@"PREditingSceneViewController", @"_shouldAllowAddComplicationsTapGesture", self);
    return _r;
}
- (BOOL)_shouldAllowAddComplicationsTapGestureForLocation:(id)a1 {
    BOOL _r = %orig;
    LGClockHookDidFire(@"PREditingSceneViewController", @"_shouldAllowAddComplicationsTapGestureForLocation:", self);
    return _r;
}
- (void)viewDidLayoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"PREditingSceneViewController", @"viewDidLayoutSubviews", self);
}
%end

%hook PREditorCombinedRootViewController
- (void)viewDidLayoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"PREditorCombinedRootViewController", @"viewDidLayoutSubviews", self);
}
- (void)updateReticlesIfNeeded {
    %orig;
    LGClockHookDidFire(@"PREditorCombinedRootViewController", @"updateReticlesIfNeeded", self);
}
%end

%hook PREditorRootViewController
- (void)setPresentingModalViewController:(id)a1 {
    %orig;
    LGClockHookDidFire(@"PREditorRootViewController", @"setPresentingModalViewController:", self);
}
- (void)setFocusedComplicationElement:(id)a1 {
    %orig;
    LGClockHookDidFire(@"PREditorRootViewController", @"setFocusedComplicationElement:", self);
}
%end

%hook PREditorSeparatedRootViewController
- (void)viewDidLayoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"PREditorSeparatedRootViewController", @"viewDidLayoutSubviews", self);
}
- (void)updateReticlesIfNeeded {
    %orig;
    LGClockHookDidFire(@"PREditorSeparatedRootViewController", @"updateReticlesIfNeeded", self);
}
%end

%hook PRGraphicComplicationContainerViewController
- (void)setFocused:(BOOL)a1 animationSettings:(id)a2 {
    %orig;
    LGClockHookDidFire(@"PRGraphicComplicationContainerViewController", @"setFocused:animationSettings:", self);
}
- (void)_tapGestureRecognized:(id)a1 {
    %orig;
    LGClockHookDidFire(@"PRGraphicComplicationContainerViewController", @"_tapGestureRecognized:", self);
}
%end

%hook PRMutablePosterConfiguration
- (BOOL)storeUserInfo:(id)a1 error:(NSError **)a2 {
    BOOL _r = %orig;
    LGClockHookDidFire(@"PRMutablePosterConfiguration", @"storeUserInfo:error:", self);
    return _r;
}
- (BOOL)storeConfiguredProperties:(id)a1 error:(NSError **)a2 {
    BOOL _r = %orig;
    LGClockHookDidFire(@"PRMutablePosterConfiguration", @"storeConfiguredProperties:error:", self);
    return _r;
}
%end

%hook PRPosterEnvironmentImpl
- (CGRect)contentCutoutBounds {
    CGRect _r = %orig;
    LGClockHookDidFire(@"PRPosterEnvironmentImpl", @"contentCutoutBounds", self);
    return _r;
}
- (CGRect)floatingObscurableBounds {
    CGRect _r = %orig;
    LGClockHookDidFire(@"PRPosterEnvironmentImpl", @"floatingObscurableBounds", self);
    return _r;
}
%end

%hook SBCoverSheetWindow
- (void)setHidden:(BOOL)a1 {
    %orig;
    LGClockHookDidFire(@"SBCoverSheetWindow", @"setHidden:", self);
}
- (void)setAlpha:(CGFloat)a1 {
    %orig;
    LGClockHookDidFire(@"SBCoverSheetWindow", @"setAlpha:", self);
}
%end

%hook SBFLockScreenDateSubtitleDateView
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"SBFLockScreenDateSubtitleDateView", @"layoutSubviews", self);
}
%end

%hook SBFLockScreenDateView
- (void)didMoveToWindow {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"SBFLockScreenDateView", @"didMoveToWindow", self);
}
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"SBFLockScreenDateView", @"layoutSubviews", self);
}
- (void)setDate:(id)a1 {
    %orig;
    LGClockHookDidFire(@"SBFLockScreenDateView", @"setDate:", self);
}
%end

%hook SBIconListView
- (void)layoutSubviews {
    %orig;
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"SBIconListView", @"layoutSubviews", self);
}
%end

%hook UILabel
- (void)setTextColor:(id)a1 {
    %orig;
    LGClockHookDidFire(@"UILabel", @"setTextColor:", self);
}
- (void)setAttributedText:(id)a1 {
    %orig;
    LGClockHookDidFire(@"UILabel", @"setAttributedText:", self);
}
- (void)setFrame:(CGRect)a1 {
    %orig;
    LGClockHookDidFire(@"UILabel", @"setFrame:", self);
}
- (void)setCenter:(CGPoint)a1 {
    %orig;
    LGClockHookDidFire(@"UILabel", @"setCenter:", self);
}
%end

%hook _TtC11AegirPoster24AegirRenderingController
- (void)renderer:(id)a1 didInitializeWithEnvironment:(id)a2 {
    %orig;
    LGClockHookDidFire(@"_TtC11AegirPoster24AegirRenderingController", @"renderer:didInitializeWithEnvironment:", self);
}
- (void)renderer:(id)a1 didUpdateEnvironment:(id)a2 withTransition:(id)a3 {
    %orig;
    LGClockHookDidFire(@"_TtC11AegirPoster24AegirRenderingController", @"renderer:didUpdateEnvironment:withTransition:", self);
}
- (void)rendererDidInvalidate:(id)a1 {
    %orig;
    LGClockHookDidFire(@"_TtC11AegirPoster24AegirRenderingController", @"rendererDidInvalidate:", self);
}
%end

#pragma mark - runtime-resolved hooks (Swift / dotted class names)
static IMP g_d0;
static void lg_runtime_d0(id self, SEL _cmd) {
    ((void (*)(id, SEL))g_d0)(self, _cmd);
    LGClockHookAttachHost(self);
    LGClockHookDidFire(@"PosterBoard.LockScreenPosterCollectionViewCell", @"layoutSubviews", self);
}

static IMP g_d1;
static void lg_runtime_d1(id self, SEL _cmd, BOOL a1) {
    ((void (*)(id, SEL, BOOL))g_d1)(self, _cmd, a1);
    LGClockHookDidFire(@"MediaRemoteUI.CoverSheetBackgroundViewController", @"setArtworkVisible:", self);
}

static IMP g_d2;
static void lg_runtime_d2(id self, SEL _cmd) {
    ((void (*)(id, SEL))g_d2)(self, _cmd);
}

static IMP g_d3;
static void lg_runtime_d3(id self, SEL _cmd, id a1) {
    ((void (*)(id, SEL, id))g_d3)(self, _cmd, a1);
    LGClockHookDidFire(@"PosterBoard.LockScreenPosterCollectionViewCell", @"descriptorsDidChangeForDescriptorProvider:", self);
}

static void LGClockInstallRuntimeHooks(void) {
    {
        Class c = NSClassFromString(@"PosterBoard.LockScreenPosterCollectionViewCell");
        if (!c) c = NSClassFromString(@"_TtC11PosterBoard34LockScreenPosterCollectionViewCell");
        if (c) {
            Method m = class_getInstanceMethod(c, @selector(layoutSubviews));
            if (m && !g_d0) {
                // __hook__ PosterBoard.LockScreenPosterCollectionViewCell layoutSubviews
                MSHookMessageEx(c, @selector(layoutSubviews), (IMP)lg_runtime_d0, &g_d0);
            }
        }
    }
    {
        Class c = NSClassFromString(@"MediaRemoteUI.CoverSheetBackgroundViewController");
        if (c) {
            Method m = class_getInstanceMethod(c, @selector(setArtworkVisible:));
            if (m && !g_d1) {
                // __hook__ MediaRemoteUI.CoverSheetBackgroundViewController setArtworkVisible:
                MSHookMessageEx(c, @selector(setArtworkVisible:), (IMP)lg_runtime_d1, &g_d1);
            }
        }
    }
    {
        Class c = NSClassFromString(@"MediaRemoteUI.CoverSheetBackgroundViewController");
        if (c) {
            Method m = class_getInstanceMethod(c, sel_registerName("dealloc"));
            if (m && !g_d2) {
                // __hook__ MediaRemoteUI.CoverSheetBackgroundViewController dealloc
                MSHookMessageEx(c, sel_registerName("dealloc"), (IMP)lg_runtime_d2, &g_d2);
            }
        }
    }
    {
        Class c = NSClassFromString(@"PosterBoard.LockScreenPosterCollectionViewCell");
        if (c) {
            Method m = class_getInstanceMethod(c, @selector(descriptorsDidChangeForDescriptorProvider:));
            if (m && !g_d3) {
                // __hook__ PosterBoard.LockScreenPosterCollectionViewCell descriptorsDidChangeForDescriptorProvider:
                MSHookMessageEx(c, @selector(descriptorsDidChangeForDescriptorProvider:), (IMP)lg_runtime_d3, &g_d3);
            }
        }
    }
}

%ctor {
    LGReloadPreferences();
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), NULL,
        LGClockPreferencesChanged,
        (__bridge CFStringRef)kLGClockPrefsChangedNotification, NULL,
        CFNotificationSuspensionBehaviorDeliverImmediately);
    LGClockInstallRuntimeHooks();
}