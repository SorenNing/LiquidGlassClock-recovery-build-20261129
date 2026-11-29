#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>
#import <objc/runtime.h>
#import "LGClockHookInstaller.h"
#import "LGClockStartupPolicy.h"
#include <assert.h>
#include <stdio.h>

static int installs, originals, afters;
@interface LGHookTestHost : NSObject
- (void)layoutSubviews;
- (CGRect)geometry:(CGRect)rect;
- (BOOL)decision;
- (void)setLocation:(CGPoint)point;
@end
@implementation LGHookTestHost
- (void)layoutSubviews { ++originals; }
- (CGRect)geometry:(CGRect)rect { return rect; }
- (BOOL)decision { return YES; }
- (void)setLocation:(CGPoint)point {}
@end
@interface LGHookTestChild : LGHookTestHost @end
@implementation LGHookTestChild @end

static IMP saved;
static void replacement(id receiver, SEL command) {
    ((void (*)(id, SEL))saved)(receiver, command);
    ++afters;
}
// Mock only the hook engine's storage operation, to exercise the production
// installer's ABI rejection and duplicate guard against real ObjC method metadata.
// class_addMethod preserves an inherited superclass method.
static void install(Class cls, SEL sel, IMP imp, IMP *original) {
    ++installs;
    Method inherited = class_getInstanceMethod(cls, sel);
    *original = method_getImplementation(inherited);
    if (!class_addMethod(cls, sel, imp, method_getTypeEncoding(inherited)))
        method_setImplementation(class_getInstanceMethod(cls, sel), imp);
}
int main(void) { @autoreleasepool {
    assert(!LGClockProductionHooksAllowed());
    IMP unused = NULL;
    assert(LGClockInstallVoidNoArgHook(Nil, @selector(layoutSubviews), (IMP)replacement, &unused, install) == LGClockHookSkippedUnavailable);
    assert(LGClockInstallVoidNoArgHook(LGHookTestHost.class, sel_registerName("missing"), (IMP)replacement, &unused, install) == LGClockHookSkippedUnavailable);
    assert(LGClockInstallVoidNoArgHook(LGHookTestHost.class, @selector(geometry:), (IMP)replacement, &unused, install) == LGClockHookSkippedSignature);
    assert(LGClockInstallVoidNoArgHook(LGHookTestHost.class, @selector(decision), (IMP)replacement, &unused, install) == LGClockHookSkippedSignature);
    assert(LGClockInstallVoidNoArgHook(LGHookTestHost.class, @selector(setLocation:), (IMP)replacement, &unused, install) == LGClockHookSkippedSignature);
    assert(installs == 0 && unused == NULL);
    IMP parent = method_getImplementation(class_getInstanceMethod(LGHookTestHost.class, @selector(layoutSubviews)));
    assert(LGClockInstallVoidNoArgHook(LGHookTestChild.class, @selector(layoutSubviews), (IMP)replacement, &saved, install) == LGClockHookInstalled);
    IMP first = saved;
    assert(LGClockInstallVoidNoArgHook(LGHookTestChild.class, @selector(layoutSubviews), (IMP)replacement, &saved, install) == LGClockHookAlreadyInstalled);
    assert(installs == 1 && saved == first);
    assert(method_getImplementation(class_getInstanceMethod(LGHookTestHost.class, @selector(layoutSubviews))) == parent);
    [[LGHookTestChild new] layoutSubviews];
    assert(originals == 1 && afters == 1);
    [[LGHookTestHost new] layoutSubviews];
    assert(originals == 2 && afters == 1);
    puts("PASS: ABI rejection, missing method, duplicate install, preserved superclass, original forwarding and production-off policy");
} return 0; }
