#pragma once
#import <Foundation/Foundation.h>
#import <objc/runtime.h>

typedef void (*LGClockMessageHookFunction)(Class, SEL, IMP, IMP *);
typedef NS_ENUM(NSInteger, LGClockHookInstallResult) {
    LGClockHookSkippedUnavailable = 0,
    LGClockHookSkippedSignature = 1,
    LGClockHookAlreadyInstalled = 2,
    LGClockHookInstalled = 3
};
#ifdef __cplusplus
extern "C" {
#endif
// Accept only an Objective-C instance method with ABI void(id, SEL).
// No selector-based type guesses, missing-method injection, or inherited-method mutation.
LGClockHookInstallResult LGClockInstallVoidNoArgHook(Class cls, SEL selector,
    IMP replacement, IMP *original, LGClockMessageHookFunction installer);
#ifdef __cplusplus
}
#endif
