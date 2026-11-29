// LGClockSupport.m
#import "LGClockSupport.h"
#import "LGClockGlassView.h"
#import "LGClockEditorState.h"
#import <objc/runtime.h>
#import <notify.h>
#import <os/lock.h>
#import <sys/mman.h>
#import <sys/stat.h>
#import <unistd.h>
#import <fcntl.h>
#import <stdarg.h>
#import <QuartzCore/QuartzCore.h>

NSString *const kLGClockPrefsDomain = @"dylv.liquidassprefs";
NSString *const kLGClockPrefsChangedNotification = @"dylv.liquidglass.prefschanged";
NSString *const kLGClockSavedDockGeometryDidChangeNotification = @"dylv.liquidglass.clockdock.geometry";
NSString *const kLGClockSavedActiveBottomLayoutDidChangeNotification = @"dylv.liquidglass.clockdock.bottomlayout";
NSString *const kLGClockSavedProminentDisplayVibrancyDidChangeNotification = @"dylv.liquidglass.clock.vibrancy";
NSString *const kLGClockSavedProminentDisplayContentAlphaDidChangeNotification = @"dylv.liquidglass.clock.contentalpha";

static os_unfair_lock gPrefsLock = OS_UNFAIR_LOCK_INIT;
static NSDictionary *gPrefs;

void LGReloadPreferences(void) {
    CFPreferencesAppSynchronize((__bridge CFStringRef)kLGClockPrefsDomain);
    CFPropertyListRef multi = CFPreferencesCopyMultiple(NULL,
        (__bridge CFStringRef)kLGClockPrefsDomain,
        kCFPreferencesCurrentUser, kCFPreferencesAnyHost);
    NSMutableDictionary *dict = [(__bridge_transfer id)multi mutableCopy];
    if (!dict) dict = [NSMutableDictionary dictionary];

    // Legacy plist merge: the tweak historically piped a raw plist through as well.
    NSString *legacyPath = @"/var/mobile/Library/Preferences/dylv.liquidassprefs.plist";
    NSDictionary *legacy = [NSDictionary dictionaryWithContentsOfFile:legacyPath];
    if (legacy.count) {
        NSMutableDictionary *merged = [legacy mutableCopy];
        [merged addEntriesFromDictionary:dict];
        dict = merged;
    }

    os_unfair_lock_lock(&gPrefsLock);
    gPrefs = dict;
    os_unfair_lock_unlock(&gPrefsLock);
}

id LGPreferencesValueForKey(NSString *key) {
    if (key.length == 0) return nil;
    os_unfair_lock_lock(&gPrefsLock);
    NSDictionary *cache = gPrefs;
    os_unfair_lock_unlock(&gPrefsLock);
    return cache[key];
}

id LGGlassPreferenceValue(NSString *key) {
    return LGPreferencesValueForKey(key);
}

BOOL LGHasExplicitPreferenceValue(NSString *key) {
    if (key.length == 0) return NO;
    return LGPreferencesValueForKey(key) != nil;
}

BOOL LG_prefBool(NSString *key, BOOL fallback) {
    id v = LGPreferencesValueForKey(key);
    if ([v isKindOfClass:[NSNumber class]]) fallback = [v boolValue];
    return fallback;
}

double LG_prefFloat(NSString *key, double fallback) {
    id v = LGPreferencesValueForKey(key);
    if ([v isKindOfClass:[NSNumber class]]) fallback = [v doubleValue];
    return fallback;
}

long long LG_prefInteger(NSString *key, long long fallback) {
    id v = LGPreferencesValueForKey(key);
    if ([v isKindOfClass:[NSNumber class]]) fallback = [v integerValue];
    return fallback;
}

NSString *LG_prefString(NSString *key, NSString *fallback) {
    id v = LGPreferencesValueForKey(key);
    if ([v isKindOfClass:[NSString class]]) fallback = v;
    return fallback;
}

BOOL LG_globalEnabled(void) { return LG_prefBool(@"Global.Enabled", NO); }
BOOL LGDebugLoggingEnabled(void) { return LG_prefBool(@"Debug.Logging.Enabled", NO); }

void LGLog(NSString *fmt, ...) {
    if (!LGDebugLoggingEnabled()) return;
    va_list ap; va_start(ap, fmt);
    NSString *msg = [[NSString alloc] initWithFormat:fmt arguments:ap];
    va_end(ap);
    NSLog(@"[liquidass] %@", msg);
}

BOOL LGIsSpringBoardProcess(void) {
    return [LGMainBundleIdentifier() isEqualToString:@"com.apple.springboard"];
}

BOOL LGIsPreferencesProcess(void) {
    return [LGMainBundleIdentifier() isEqualToString:@"com.apple.Preferences"];
}

BOOL LGIsAtLeastiOS16(void) {
    static BOOL v; static dispatch_once_t once;
    dispatch_once(&once, ^{ v = [NSProcessInfo.processInfo isOperatingSystemAtLeastVersion:
        (NSOperatingSystemVersion){16,0,0}]; });
    return v;
}

NSString *LGMainBundleIdentifier(void) {
    return NSBundle.mainBundle.bundleIdentifier ?: @"";
}

#pragma mark - shared field

static void *gEditorField;
static void *gPosterFields[16];

static void *LGMapField(const char *path, size_t size, BOOL create) {
    int flags = O_RDWR | (create ? O_CREAT : 0);
    int fd = open(path, flags, 0600);
    if (fd < 0) {
        LGLog(@"[ClockEditor] cannot open shared field: %d", errno);
        return NULL;
    }
    struct stat st;
    if (fstat(fd, &st) != 0 || !S_ISREG(st.st_mode) || st.st_uid != getuid() ||
        (st.st_mode & 077) != 0) {
        close(fd);
        return NULL;
    }
    if ((size_t)st.st_size < size) {
        if (!create) { close(fd); return NULL; }
        if (ftruncate(fd, (off_t)size) != 0) { close(fd); return NULL; }
    }
    void *m = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    close(fd);
    if (m == MAP_FAILED) return NULL;
    return m;
}

void *LGClockEditorFieldMap(BOOL createIfMissing) {
    static void *cached;
    if (cached) return cached;
    cached = LGMapField("/var/mobile/Library/Accessibility/liquidglass-clock-editor-field.bin",
                       0x180, createIfMissing);
    return cached;
}

void *LGClockPosterFieldMap(unsigned int slot) {
    if (slot > 15) return NULL;
    if (gPosterFields[slot]) return gPosterFields[slot];
    gPosterFields[slot] = LGMapField("/var/mobile/Library/Accessibility/liquidglass-clock-poster-fields.bin",
                                    0x80, NO);
    return gPosterFields[slot];
}

void LGClockFieldUnmap(void *mapping) {
    if (mapping) munmap(mapping, 0x180);
}

#pragma mark - reconstructed constants

const double kLGClockDeadlineSlack = 0.35;
const double kLGClockDefaultBlur = 6.0;
const double kLGClockMaxBlur = 50.0;
const double kLGClockDefaultBezelWidth = 9.0;
const double kLGClockMaxBezelWidth = 30.0;
const CFTimeInterval kLGClockDigitTransitionDuration = 0.24;
const CGFloat kLGClockMaskStrokeAlpha = 0.12;
const CGFloat kLGClockTintSaturationGain = 0.55;
const CGFloat kLGClockTintAlphaBase = 0.10;
const CGFloat kLGClockVibranceSaturation = 1.8;
const CGFloat kLGClockVibranceBrightness = 0.0;
const CGFloat kLGClockSpecularSaturation = 2.2;
const CGFloat kLGClockSpecularBrightness = 0.0;
const CGFloat kLGClockGlassBlurRadius = 6.0;
const char kLGClockAnimatorKey = 0;

#pragma mark - shared clock field

static void *gSharedClockField;

void *LGClockMapSharedClockField(void) {
    if (gSharedClockField) return gSharedClockField;
    gSharedClockField = LGMapField("/var/mobile/Library/Accessibility/liquidglass-clock-field.bin",
                                   0x180, YES);
    return gSharedClockField;
}

long LGClockAllocatePosterSlot(void) {
    // slots 0..15, tracked in the same bitfield the original keeps in __DATA
    static uint8_t used[16];
    for (int i = 0; i < 16; i++) {
        if (!used[i]) { used[i] = 1; return i; }
    }
    return -1;
}

void LGClockFieldSetOrientation(void *map, uint32_t orientation, CGSize screen) {
    if (!map) return;
    LGClockFieldHeader *h = (LGClockFieldHeader *)map;
    h->orientation = orientation;
    h->pointsW = (float)screen.width;
    h->pointsH = (float)screen.height;
    __sync_synchronize();
}

uint32_t LGClockFieldOrientation(void *map) {
    if (!map) return 0;
    return ((LGClockFieldHeader *)map)->orientation;
}

BOOL LGClockFieldGenerationReady(void *map, uint64_t firstGeneration) {
    if (!map) return NO;
    LGClockFieldHeader *h = (LGClockFieldHeader *)map;
    return h->generation != 0 && h->generation >= firstGeneration;
}

void LGClockFieldPublish(void *map, CGPathRef path, CGSize size, NSString *text) {
    if (!map) return;
    LGClockFieldHeader *h = (LGClockFieldHeader *)map;
    h->width = (uint32_t)size.width;
    h->height = (uint32_t)size.height;
    h->generation++;
    __sync_synchronize();
}

CGPathRef LGClockScaledPath(CGPathRef path, CGSize canvas, CGFloat scale, double bezel) {
    if (!path) return NULL;
    CGAffineTransform t = CGAffineTransformIdentity;
    if (bezel > 0.0001 && canvas.width > 0 && canvas.height > 0) {
        CGFloat inset = (CGFloat)bezel;
        t = CGAffineTransformTranslate(t, inset, inset);
        t = CGAffineTransformScale(t,
            (canvas.width - inset * 2) / canvas.width,
            (canvas.height - inset * 2) / canvas.height);
    }
    return CGPathCreateCopyByTransformingPath(path, &t);
}

void LGClockTickUpdate(id view) {
    if ([view respondsToSelector:@selector(updateFieldOrientation)]) [view updateFieldOrientation];
}

void LGClockFlushField(void) {
    __sync_synchronize();
}

id LGClockHostForView(id view) {
    return [view respondsToSelector:@selector(window)] ? [view window] : nil;
}

id LGClockStateForView(id view) {
    if (![view isKindOfClass:UIView.class]) return nil;
    LGClockEditorState *state = LGClockLiteActiveState();
    if (![state isKindOfClass:LGClockEditorState.class]) return nil;
    UIView *editorView = state.controller.viewIfLoaded;
    UIWindow *window = ((UIView *)view).window;
    if (!editorView || !window || editorView.window != window) return nil;
    return state;
}

#pragma mark - host / localisation

BOOL LGHostEnabled(NSString *feature) {
    if (!feature) return NO;
    NSString *key = [NSString stringWithFormat:@"%@.Enabled", feature];
    return LG_prefBool(key, NO);
}

NSString *LGLocalized(NSString *key) {
    static NSBundle *bundle;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        NSString *path = @"/Library/PreferenceBundles/LiquidAssPrefs.bundle";
        bundle = [NSBundle bundleWithPath:path];
    });
    NSString *value = [bundle localizedStringForKey:key value:key table:nil];
    return value ?: key;
}

id LGClockSavedIvarObject(id object, const char *name) {
    if (!object || !name) return nil;
    Ivar ivar = class_getInstanceVariable(object_getClass(object), name);
    if (!ivar) return nil;
    const char *encoding = ivar_getTypeEncoding(ivar);
    if (!encoding) return nil;
    if (encoding[0] == '@') {
        return object_getIvar(object, ivar);
    }
    return nil;
}

BOOL LGClockSavedQuickActionButtonsSupported(UIView *coverSheetView) {
    if (!coverSheetView) return NO;
    Class cls = NSClassFromString(@"CSQuickActionsView");
    return cls != Nil;
}

double LGClockSavedQuickActionButtonCenterY(UIView *coverSheetView) {
    if (!coverSheetView) return 0.0;
    UIView *quickActions = nil;
    for (UIView *view in coverSheetView.subviews) {
        if ([NSStringFromClass([view class]) hasPrefix:@"CSQuickActions"]) {
            quickActions = view;
            break;
        }
    }
    if (!quickActions) return 0.0;
    CGRect rect = [quickActions convertRect:quickActions.bounds toView:coverSheetView];
    return CGRectGetMidY(rect);
}

#pragma mark - live view registry

static NSHashTable *gLGClockViews;
static os_unfair_lock gLGClockViewsLock = OS_UNFAIR_LOCK_INIT;

NSHashTable *LGAllClockViews(void) {
    os_unfair_lock_lock(&gLGClockViewsLock);
    if (!gLGClockViews) {
        gLGClockViews = [NSHashTable weakObjectsHashTable];
    }
    NSHashTable *views = gLGClockViews;
    os_unfair_lock_unlock(&gLGClockViewsLock);
    return views;
}

void LGRegisterClockView(id view) {
    if (!view) return;
    NSHashTable *views = LGAllClockViews();
    os_unfair_lock_lock(&gLGClockViewsLock);
    [views addObject:view];
    os_unfair_lock_unlock(&gLGClockViewsLock);
}

void LGUnregisterClockView(id view) {
    if (!view) return;
    os_unfair_lock_lock(&gLGClockViewsLock);
    [gLGClockViews removeObject:view];
    os_unfair_lock_unlock(&gLGClockViewsLock);
}

void LGClockHookDidFire(NSString *className, NSString *selectorName, id receiver) {
    if (!receiver || !LG_globalEnabled()) return;

    UIView *host = nil;
    if ([receiver isKindOfClass:[UIView class]]) {
        host = (UIView *)receiver;
    } else if ([receiver respondsToSelector:@selector(view)]) {
        host = [receiver view];
    }
    if (!host) return;

    // Only repaint content — never schedule layout from here, otherwise the
    // layoutSubviews hooks would ping-pong with the clock's own pass.
    for (id v in [LGAllClockViews() allObjects]) {
        UIView *clock = (UIView *)v;
        if (clock == host || [clock isDescendantOfView:host] || [host isDescendantOfView:clock]) {
            if ([clock respondsToSelector:@selector(refreshAppearance)]) {
                [(LGClockGlassView *)clock refreshAppearance];
            }
        }
    }
}

#pragma mark - lite editor shared state

const char kLGClockDockCoordinatorKey = 0;
const char kLGClockReplacementTimeKey = 0;

static NSDictionary *gLGClockLiteStyle;
static NSNumber *gLGClockLiteProgress;
static __weak id gLGClockLiteActiveState;

NSDictionary *LGClockLiteCurrentStyle(void) { return gLGClockLiteStyle; }
NSNumber *LGClockLiteCurrentProgress(void) { return gLGClockLiteProgress; }
void LGClockLiteSetActiveState(id state) { gLGClockLiteActiveState = state; }
id LGClockLiteActiveState(void) { return gLGClockLiteActiveState; }

void LGClockLiteRestoreStyle(NSDictionary *style, NSNumber *progress) {
    gLGClockLiteStyle = style;
    gLGClockLiteProgress = progress;
    LGReloadPreferences();
    [[NSNotificationCenter defaultCenter] postNotificationName:kLGClockPrefsChangedNotification object:nil];
    notify_post("dylv.liquidassprefs/Reload");
}

BOOL LGClockLiteStoreStyle(NSDictionary *style, NSError **error) {
    if (!style) {
        if (error) {
            *error = [NSError errorWithDomain:@"dylv.liquidass.clock"
                                         code:1
                                     userInfo:@{NSLocalizedDescriptionKey: @"Nothing to save"}];
        }
        return NO;
    }
    gLGClockLiteStyle = style;
    CFPreferencesSetAppValue(CFSTR("Clock.LiteStyle"),
                             (__bridge CFPropertyListRef)style,
                             (__bridge CFStringRef)kLGClockPrefsDomain);
    BOOL ok = CFPreferencesAppSynchronize((__bridge CFStringRef)kLGClockPrefsDomain);
    if (!ok && error) {
        *error = [NSError errorWithDomain:@"dylv.liquidass.clock"
                                     code:2
                                 userInfo:@{NSLocalizedDescriptionKey: @"Preferences are not writable"}];
    }
    return ok;
}

UIScrollView *LGClockLiteNotificationScrollView(UIWindow *window) {
    static char kScrollViewKey;
    if (!window) return nil;
    UIScrollView *cached = objc_getAssociatedObject(window, &kScrollViewKey);
    if (cached) return cached;

    for (UIView *view in window.subviews) {
        if (![view isKindOfClass:[UIScrollView class]]) continue;
        if (![NSStringFromClass([view class]) hasPrefix:@"NC"]) continue;
        objc_setAssociatedObject(window, &kScrollViewKey, view, OBJC_ASSOCIATION_ASSIGN);
        return (UIScrollView *)view;
    }
    return nil;
}

BOOL LGClockLiteEntryAvailable(void) {
    if (!LGIsSpringBoardProcess()) return NO;
    return LG_prefBool(@"Clock.LiteEditor", YES);
}

#pragma mark - preference transaction

BOOL LGPerformPreferencesTransaction(BOOL (^block)(BOOL *success, NSError **error), NSError **error) {
    if (!block) return NO;
    os_unfair_lock_lock(&gPrefsLock);
    LGReloadPreferences();
    BOOL success = NO;
    NSError *inner = nil;
    block(&success, &inner);
    os_unfair_lock_unlock(&gPrefsLock);
    if (!success && error && inner) {
        *error = inner;
    }
    if (success) {
        LGReloadPreferences();
        [[NSNotificationCenter defaultCenter] postNotificationName:kLGClockPrefsChangedNotification object:nil];
    }
    return success;
}
