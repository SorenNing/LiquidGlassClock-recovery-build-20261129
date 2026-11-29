#pragma once
// This tweak is expected to coexist with the original multi-feature LiquidAss
// installation. Reusing its Objective-C runtime class names can make the
// runtime select incompatible class metadata/ivars on first launch. Apply this
// header forcibly to every production translation unit (including Logos).
#define LGClockArtworkState             LGCStandaloneClockArtworkState
#define LGClockEditorState               LGCStandaloneClockEditorState
#define LGClockFontPanel                 LGCStandaloneClockFontPanel
#define LGClockGlassView                 LGCStandaloneClockGlassView
#define LGClockLayoutDriver              LGCStandaloneClockLayoutDriver
#define LGClockLiteEditorController      LGCStandaloneClockLiteEditorController
#define LGClockLiteEntry                 LGCStandaloneClockLiteEntry
#define LGClockLiteFontController        LGCStandaloneClockLiteFontController
#define LGClockLiteState                 LGCStandaloneClockLiteState
#define LGClockRefractionView            LGCStandaloneClockRefractionView
#define LGClockReplacementTimeView       LGCStandaloneClockReplacementTimeView
#define LGClockResizeHandle              LGCStandaloneClockResizeHandle
#define LGClockSavedDockCoordinator      LGCStandaloneClockSavedDockCoordinator
#define LGClockSavedNotificationList     LGCStandaloneClockSavedNotificationList
#define LGClockSavedPosterDepthMask      LGCStandaloneClockSavedPosterDepthMask
#define LGClockSavedPosterLayout         LGCStandaloneClockSavedPosterLayout
#define LGClockWidgetDragRelay           LGCStandaloneClockWidgetDragRelay
#define LGClockFieldHeader LGCStandaloneClockFieldHeader
#define LGClockSavedNotificationListDock LGCStandaloneClockSavedNotificationListDock
#define LGBlurView                       LGCStandaloneBlurView
#define LGButtonView                     LGCStandaloneButtonView
#define LGLiveBackdropView               LGCStandaloneLiveBackdropView
#define LGVibranceView                   LGCStandaloneVibranceView
#define LGVibranceGlowView               LGCStandaloneVibranceGlowView
#define kLGClockPrefsDomain LGCStandaloneClockPrefsDomain
#define kLGClockPrefsChangedNotification LGCStandaloneClockPrefsChangedNotification
#define kLGClockSavedDockGeometryDidChangeNotification LGCStandaloneClockDockGeometryNotification
#define kLGClockSavedActiveBottomLayoutDidChangeNotification LGCStandaloneClockBottomLayoutNotification
#define kLGClockSavedProminentDisplayVibrancyDidChangeNotification LGCStandaloneClockVibrancyNotification
#define kLGClockSavedProminentDisplayContentAlphaDidChangeNotification LGCStandaloneClockContentAlphaNotification
#define kLGClockDockCoordinatorKey LGCStandaloneDockCoordinatorKey
#define kLGClockReplacementTimeKey kLGCStandaloneReplacementTimeKey

// Prefix exported C support symbols as well as ObjC classes, avoiding symbol
// interposition against the original LiquidAss dylib in shared processes.
#define LGAllClockViews LGCAllClockViews
#define LGRegisterClockView LGCRegisterClockView
#define LGUnregisterClockView LGCUnregisterClockView
#define LGGlassPreferenceValue LGCGlassPreferenceValue
#define LGClockAllocatePosterSlot LGCAllocatePosterSlot
#define LGClockReleasePosterSlot LGCReleasePosterSlot
#define LGClockEditorFieldMap LGCEditorFieldOpen
#define LGClockPosterFieldMap LGCPosterFieldOpen
#define LGClockMapSharedClockField LGCMainFieldOpen
#define LGClockFieldUnmap LGCFieldClose
#define LGClockFieldInvalidate LGCFieldInvalidate
#define LGClockFieldSetOrientation LGCFieldSetOrientation
#define LGClockFieldOrientation LGCFieldOrientation
#define LGClockFieldGenerationReady LGCFieldRendererReady
#define LGClockFieldPublish LGCFieldPublishPath
#define LGClockFieldPublishView LGCFieldPublishView
#define LGClockHostForView LGCHostForView
#define LGClockStateForView LGCStateForView
#define LGClockTickUpdate LGCTickUpdate
#define LGClockHookDidFire LGCHookDidFire
#define LGClockSavedIvarObject LGCSavedIvarObject
#define LGClockSavedQuickActionButtonsSupported LGCSavedQuickActionButtonsSupported
#define LGClockSavedQuickActionButtonCenterY LGCSavedQuickActionButtonCenterY
#define LGPerformPreferencesTransaction LGCPerformPreferencesTransaction
#define LGClockLiteCurrentStyle LGCLiteCurrentStyle
#define LGClockLiteCurrentProgress LGCLiteCurrentProgress
#define LGClockLiteSetActiveState LGCLiteSetActiveState
#define LGClockLiteActiveState LGCLiteActiveState
#define LGClockLiteStoreStyle LGCLiteStoreStyle
#define LGClockLiteRestoreStyle LGCLiteRestoreStyle
#define LGClockLiteNotificationScrollView LGCLiteNotificationScrollView
#define LGClockLiteEntryAvailable LGCLiteEntryAvailable
#define LGReloadPreferences LGCReloadPreferences
#define LGPreferencesValueForKey LGCPreferencesValueForKey
#define LGHasExplicitPreferenceValue LGCHasExplicitPreferenceValue
#define LG_prefBool LGC_prefBool
#define LG_prefFloat LGC_prefFloat
#define LG_prefInteger LGC_prefInteger
#define LG_prefString LGC_prefString
#define LG_globalEnabled LGC_globalEnabled
#define LGDebugLoggingEnabled LGC_DebugLoggingEnabled
#define LGLog LGCLog
#define LGIsSpringBoardProcess LGCIsSpringBoardProcess
#define LGIsPreferencesProcess LGCIsPreferencesProcess
#define LGIsAtLeastiOS16 LGCIsAtLeastiOS16
#define LGMainBundleIdentifier LGCMainBundleIdentifier
#define LGHostEnabled LGCHostEnabled
#define LGLocalized LGC_Localized
#define LGClockScaledPath LGCScaledPath
#define kLGClockAnimatorKey kLGCStandaloneAnimatorKey
#define kLGClockDepthMaskKey kLGCStandaloneDepthMaskKey
#define kLGClockLiteEditorKey kLGCStandaloneLiteEditorKey

/* force-include this file in every Objective-C/Logos translation unit. */