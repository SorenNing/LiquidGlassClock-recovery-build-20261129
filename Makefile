TARGET := iphone:clang:latest:15.0
ARCHS = arm64 arm64e
INSTALL_TARGET_PROCESSES = SpringBoard backboardd PosterBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LiquidGlassClock

LiquidGlassClock_FILES = Tweak.xm \
    Sources/LGClockHookInstaller.m \
    Sources/LGClockBaseBackdrop.m \
    Sources/LGClockBaseBlur.m \
    Sources/LGClockBaseButton.m \
    Sources/LGClockBaseVibrance.m \
    Sources/LGClockArtworkState.m \
    Sources/LGClockEditorState.m \
    Sources/LGClockFontPanel.m \
    Sources/LGClockGlassView.m \
    Sources/LGClockLayoutDriver.m \
    Sources/LGClockLiteEditorController.m \
    Sources/LGClockLiteEntry.m \
    Sources/LGClockLiteFontController.m \
    Sources/LGClockLiteState.m \
    Sources/LGClockRefractionView.m \
    Sources/LGClockReplacementTimeView.m \
    Sources/LGClockResizeHandle.m \
    Sources/LGClockSavedDockCoordinator.m \
    Sources/LGClockSavedNotificationList.m \
    Sources/LGClockSavedPosterDepthMask.m \
    Sources/LGClockSavedPosterLayout.m \
    Sources/LGClockSupport.m \
    Sources/LGClockWidgetDragRelay.m

LiquidGlassClock_CFLAGS = -fobjc-arc -IHeaders -ISources -Wno-everything
LiquidGlassClock_FRAMEWORKS = UIKit QuartzCore CoreGraphics Foundation

include $(THEOS_MAKE_PATH)/tweak.mk
