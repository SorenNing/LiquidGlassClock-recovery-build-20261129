#!/usr/bin/env python3
"""Generate Tweak.xm from Meta/hooks.json.

Every MSHookMessageEx site that belongs to the clock subsystem (Meta/hooks.json,
field clock/band) becomes a Logos %hook so the standalone module installs the
same entry points the original tweak had.
"""
import sys, os, json, re
from collections import OrderedDict, defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)

# return type per selector (arm64 ABI: wrong return type = broken caller)
RET = {
    'listMinY': 'CGFloat',
    'desiredDetent': 'NSInteger',
    'contentCutoutBounds': 'CGRect',
    'floatingObscurableBounds': 'CGRect',
    '_listViewDefaultContentInsets': 'UIEdgeInsets',
    'notificationStructuredListViewControllerRequestsEdgeInsetsForOverlayFooterView:': 'UIEdgeInsets',
    '_shouldAllowAddComplicationsTapGesture': 'BOOL',
    '_shouldAllowAddComplicationsTapGestureForLocation:': 'BOOL',
    'pr_isComplicationRowConfigured': 'BOOL',
    'pr_isDepthEffectDisallowed': 'BOOL',
    'storeUserInfo:error:': 'BOOL',
    'storeConfiguredProperties:error:': 'BOOL',
    '_frameForElement:withBoundingRect:variant:': 'CGRect',
}

# per-selector argument types (default: id)
ARGS = {
    'setHidden:': ['BOOL'],
    'setFocused:': ['BOOL'],
    'setArtworkVisible:': ['BOOL'],
    'setAlpha:': ['CGFloat'],
    'setCenter:': ['CGPoint'],
    'setFrame:': ['CGRect'],
    'setBounds:': ['CGRect'],
    'setContentOffset:': ['CGPoint'],
    'setVibrancyContentType:': ['NSInteger'],
    'setFocused:animationSettings:': ['BOOL', 'id'],
    'storeUserInfo:error:': ['id', 'NSError **'],
    'storeConfiguredProperties:error:': ['id', 'NSError **'],
}

CLASS_IMPORTS = OrderedDict([
    ('SBFLockScreenDateView', 'SpringBoardUI'),
    ('SBFLockScreenDateSubtitleDateView', 'SpringBoardUI'),
    ('CSProminentTimeView', 'CoverSheet'),
    ('CSProminentSubtitleDateView', 'CoverSheet'),
    ('PREditingReticleView', 'PosterBoard'),
])

PRELUDE = '''// Tweak.xm — clock subsystem entry points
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
'''


def params(sel):
    """selector -> [(name,type)]"""
    if not sel or ':' not in sel:
        return []
    n = sel.count(':')
    types = ARGS.get(sel)
    if not types or len(types) != n:
        types = ['id'] * n
    base = re.sub(r':', '', sel).replace('_', '')
    return [('a%d' % (i + 1), t) for i, t in enumerate(types)]


IDENTIFIER = re.compile(r'^[A-Za-z_][A-Za-z0-9_]*$')


def runtime_signature(sel, tag):
    """C function signature for a runtime hook trampoline."""
    ps = params(sel)
    ret = RET.get(sel, 'void')
    if not ps:
        return 'static %s lg_runtime_%s(id self, SEL _cmd)' % (ret, tag)
    parts = []
    for i, (name, t) in enumerate(ps):
        parts.append('%s %s' % (t.replace('*', '* '), name))
    return 'static %s lg_runtime_%s(id self, SEL _cmd, %s)' % (
        ret, tag, ', '.join(parts))


def orig_call(sel, tag, ret):
    """statement(s) that invoke the saved original IMP."""
    ps = params(sel)
    if not ps:
        call = '((%s (*)(id, SEL))g_%s)(self, _cmd)' % (ret, tag)
    else:
        args = ', '.join(p[0] for p in ps)
        call = '((%s (*)(id, SEL, %s))g_%s)(self, _cmd, %s)' % (
            ret, ', '.join(p[1] for p in ps), tag, args)
    return call


def build():
    hooks = json.load(open(os.path.join(HERE, 'hooks.json')))
    clock = [h for h in hooks if h.get('band') and h.get('cls') and h.get('sel')]

    # Split: plain-identifier classes -> Logos %hook; dotted/Swift-runtime classes
    # -> runtime installer (class name is only resolvable via NSClassFromString).
    static_hooks = []
    runtime_hooks = []
    for h in clock:
        if IDENTIFIER.match(h['cls']):
            static_hooks.append(dict(h, cls=h['cls']))
        else:
            runtime_hooks.append(h)

    by_class = defaultdict(list)
    for h in static_hooks:
        sels = by_class[h['cls']]
        if h['sel'] not in sels:
            sels.append(h['sel'])

    out = [PRELUDE]
    attached = 0
    for cls in sorted(by_class):
        out.append('\n%%hook %s' % cls)
        for sel in by_class[cls]:
            ret = RET.get(sel, 'void')
            ps = params(sel)
            if ps:
                labels = sel.split(':')[:-1]
                sig = ' '.join('%s:(%s)%s' % (labels[i], t, ps[i][0])
                               for i, (n, t) in enumerate(ps))
            else:
                sig = sel
            head = '- (%s)%s' % (ret, sig)
            body = ['    %s;' % ('%orig' if ret == 'void' else 'id _r = %orig')]
            if ret != 'void':
                body = ['    %s _r = %%orig;' % ret]
            is_installer = sel in ('viewDidLoad', 'didMoveToWindow', 'layoutSubviews',
                                   'viewDidLayoutSubviews')
            if is_installer:
                body.append('    LGClockHookAttachHost(self);')
                attached += 1
            body.append('    LGClockHookDidFire(@"%s", @"%s", self);' % (cls, sel))
            if ret != 'void':
                body.append('    return _r;')
            out.append(head + ' {')
            out.extend(body)
            out.append('}')
        out.append('%end')

    # ---- runtime-resolved hooks (dotted / Swift class names) ----
    if runtime_hooks:
        out.append('\n#pragma mark - runtime-resolved hooks (Swift / dotted class names)')
        # dedupe by (cls-fallback-list, sel)
        runtime_uniq = OrderedDict()
        for h in runtime_hooks:
            key = (h['cls'], h.get('fallback'), h['sel'])
            runtime_uniq.setdefault(key, h)
        tags = {}
        idx = 0
        for key, h in runtime_uniq.items():
            tag = 'd%d' % idx
            idx += 1
            tags[key] = tag
            cls, fb, sel = key
            ret = RET.get(sel, 'void')
            ps = params(sel)
            out.append('static IMP g_%s;' % tag)
            out.append(runtime_signature(sel, tag) + ' {')
            if sel == 'dealloc':
                # Never load the receiver view or retain self during deallocation.
                # Repaint forwarding has no safe dealloc-side action to perform.
                out.append('    %s;' % orig_call(sel, tag, ret))
            else:
                out.append('    %s;' % orig_call(sel, tag, ret))
                if sel in ('layoutSubviews', 'viewDidLoad', 'viewDidLayoutSubviews', 'didMoveToWindow'):
                    out.append('    LGClockHookAttachHost(self);')
                    attached += 1
                out.append('    LGClockHookDidFire(@"%s", @"%s", self);' % (cls, sel))
            out.append('}')
            out.append('')
        out.append('static void LGClockInstallRuntimeHooks(void) {')
        seen_sel = set()
        for key, h in runtime_uniq.items():
            cls, fb, sel = key
            tag = tags[key]
            ret = RET.get(sel, 'void')
            ps = params(sel)
            # class lookup: primary + optional fallback
            lookup = 'NSClassFromString(@"%s")' % cls
            if fb:
                lookup = ('NSClassFromString(@"%s");\n        if (!c) c = NSClassFromString(@"%s")'
                          % (cls, fb))
            if sel == 'dealloc':
                selstr = 'sel_registerName("dealloc")'
            else:
                selstr = '@selector(%s)' % sel
            out.append('    {')
            out.append('        Class c = %s;' % lookup)
            out.append('        if (c) {')
            out.append('            Method m = class_getInstanceMethod(c, %s);' % selstr)
            out.append('            if (m && !g_%s) {' % tag)
            out.append('                // __hook__ %s %s' % (cls, sel))
            out.append('                MSHookMessageEx(c, %s, (IMP)lg_runtime_%s, &g_%s);' % (selstr, tag, tag))
            out.append('            }')
            out.append('        }')
            out.append('    }')
        out.append('}')
    if runtime_hooks:
        out.append('\n%ctor {')
        out.append('    LGReloadPreferences();')
        out.append('    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), NULL,')
        out.append('        LGClockPreferencesChanged,')
        out.append('        (__bridge CFStringRef)kLGClockPrefsChangedNotification, NULL,')
        out.append('        CFNotificationSuspensionBehaviorDeliverImmediately);')
        out.append('    LGClockInstallRuntimeHooks();')
        out.append('}')
    else:
        out.append('''
%ctor {
    LGReloadPreferences();
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), NULL,
        LGClockPreferencesChanged,
        (__bridge CFStringRef)kLGClockPrefsChangedNotification, NULL,
        CFNotificationSuspensionBehaviorDeliverImmediately);
}
''')
    src = '\n'.join(out)
    open(os.path.join(ROOT, 'Tweak.xm'), 'w').write(src)
    print('hooks: %d classes, %d selectors (%d install the clock)' %
          (len(by_class), sum(len(v) for v in by_class.values()), attached))


def sel_name(sel, i):
    parts = sel.split(':')
    return parts[i] if i < len(parts) else 'a%d' % i


if __name__ == '__main__':
    build()
