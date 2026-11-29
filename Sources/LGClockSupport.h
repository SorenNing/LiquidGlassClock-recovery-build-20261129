// LGClockSupport.h
// Shared preference access, clock field (shared memory) plumbing, logging.
// Reconstructed from liquidass.dylib 0.1.2t+r2.

#ifndef LGClockSupport_h
#define LGClockSupport_h

#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>
#import <UIKit/UIKit.h>

#ifdef __cplusplus
extern "C" {
#endif

extern NSString *const kLGClockPrefsDomain;            // "dylv.liquidassprefs"
extern NSString *const kLGClockPrefsChangedNotification;
extern NSString *const kLGClockSavedDockGeometryDidChangeNotification;
extern NSString *const kLGClockSavedActiveBottomLayoutDidChangeNotification;
extern NSString *const kLGClockSavedProminentDisplayVibrancyDidChangeNotification;
extern NSString *const kLGClockSavedProminentDisplayContentAlphaDidChangeNotification;

// ---- preferences (cached dictionary, os_unfair_lock guarded) ----
void LGReloadPreferences(void);
id   LGPreferencesValueForKey(NSString *key);
BOOL LGHasExplicitPreferenceValue(NSString *key);
BOOL LG_prefBool(NSString *key, BOOL fallback);
double LG_prefFloat(NSString *key, double fallback);
long long LG_prefInteger(NSString *key, long long fallback);
NSString *LG_prefString(NSString *key, NSString *fallback);
BOOL LG_globalEnabled(void);
BOOL LGDebugLoggingEnabled(void);
void LGLog(NSString *fmt, ...);

// ---- env helpers ----
BOOL LGIsSpringBoardProcess(void);
BOOL LGIsPreferencesProcess(void);
BOOL LGIsAtLeastiOS16(void);
NSString *LGMainBundleIdentifier(void);

// ---- clock shared field (SpringBoard <-> backboardd) ----
// Field header layout (from ivar type ^{?=IIQQQQIIffI}):
//   uint32 magic;  uint32 version;  uint64 generation; uint64 epoch;
//   uint32 width;  uint32 height;  uint32 orientation; uint32 flags;
//   float  pointsW; float pointsH; uint32 slot;
typedef struct LGClockFieldHeader {
    uint32_t magic;
    uint32_t version;
    uint64_t generation;
    uint64_t producer;
    uint64_t firstGeneration;
    uint64_t reserved;
    uint32_t width;
    uint32_t height;
    uint32_t orientation;
    uint32_t flags;
    float    pointsW;
    float    pointsH;
    uint32_t slot;
    uint32_t pad;
} LGClockFieldHeader;

void *LGClockEditorFieldMap(BOOL createIfMissing);
void *LGClockPosterFieldMap(unsigned int slot);
void  LGClockFieldUnmap(void *mapping);


// ---- host / localisation helpers used across the clock subsystem ----
BOOL LGHostEnabled(NSString *feature);              // prefs gate for a feature id ("Clock")
NSString *LGLocalized(NSString *key);               // LiquidAssPrefs.bundle string
id LGClockSavedIvarObject(id object, const char *name);  // ivar reader used by the saved-* hooks
BOOL LGClockSavedQuickActionButtonsSupported(UIView *coverSheetView);
double LGClockSavedQuickActionButtonCenterY(UIView *coverSheetView);

// ---- live view registry (LGClockGlassView instances) ----
NSHashTable *LGAllClockViews(void);
void LGRegisterClockView(id view);
void LGUnregisterClockView(id view);
id LGGlassPreferenceValue(NSString *key);

// Called by every system hook after %orig has run: refresh any glass clock view
// that lives on (or under) the receiver. Class/selector are used for logging only.
void LGClockHookDidFire(NSString *className, NSString *selectorName, id receiver);

// ---- lite editor shared state (globals 0xfc0e0 / 0xfc0e8 / 0xfc0f0) ----
NSDictionary *LGClockLiteCurrentStyle(void);
NSNumber *LGClockLiteCurrentProgress(void);
void LGClockLiteSetActiveState(id state);
id LGClockLiteActiveState(void);
BOOL LGClockLiteStoreStyle(NSDictionary *style, NSError **error);
void LGClockLiteRestoreStyle(NSDictionary *style, NSNumber *progress);
UIScrollView *LGClockLiteNotificationScrollView(UIWindow *window);
BOOL LGClockLiteEntryAvailable(void);

// ---- preference transaction (read-modify-write under one lock) ----
BOOL LGPerformPreferencesTransaction(BOOL (^block)(BOOL *success, NSError **error), NSError **error);

// assoc keys
extern const char kLGClockDockCoordinatorKey;
extern const char kLGClockReplacementTimeKey;

#ifdef __cplusplus
}
#endif

#endif

// ---- reconstructed constants (read out of __const / cfstring pools) ----
extern const double kLGClockDeadlineSlack;        // 0.35
extern const double kLGClockDefaultBlur;          // 6.0
extern const double kLGClockMaxBlur;              // 50.0
extern const double kLGClockDefaultBezelWidth;    // 9.0
extern const double kLGClockMaxBezelWidth;        // 30.0
extern const CFTimeInterval kLGClockDigitTransitionDuration;
extern const CGFloat kLGClockMaskStrokeAlpha;
extern const CGFloat kLGClockTintSaturationGain;
extern const CGFloat kLGClockTintAlphaBase;
extern const CGFloat kLGClockVibranceSaturation;
extern const CGFloat kLGClockVibranceBrightness;
extern const CGFloat kLGClockSpecularSaturation;
extern const CGFloat kLGClockSpecularBrightness;
extern const CGFloat kLGClockGlassBlurRadius;

// ---- shared clock field helpers ----
void *LGClockMapSharedClockField(void);
long  LGClockAllocatePosterSlot(void);
void  LGClockFieldSetOrientation(void *map, uint32_t orientation, CGSize screen);
uint32_t LGClockFieldOrientation(void *map);
BOOL  LGClockFieldGenerationReady(void *map, uint64_t firstGeneration);
void  LGClockFieldPublish(void *map, CGPathRef path, CGSize size, NSString *text);
CGPathRef LGClockScaledPath(CGPathRef path, CGSize canvas, CGFloat scale, double bezel);
void  LGClockTickUpdate(id view);
void  LGClockFlushField(void);

// view helpers used by LGClockLayoutDriver
id LGClockHostForView(id view);
id LGClockStateForView(id view);
extern const char kLGClockAnimatorKey;
