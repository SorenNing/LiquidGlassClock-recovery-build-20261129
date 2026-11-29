#import "LGClockHookInstaller.h"
#import <string.h>

static const char *LGClockSkipQualifiers(const char *type) {
    if (!type) return "";
    while (*type && strchr("rnNoORV", *type)) ++type;
    return type;
}
static BOOL LGClockTypeEquals(NSMethodSignature *signature, NSUInteger index, const char *type) {
    return strcmp(LGClockSkipQualifiers([signature getArgumentTypeAtIndex:index]), type) == 0;
}
LGClockHookInstallResult LGClockInstallVoidNoArgHook(Class cls, SEL selector,
        IMP replacement, IMP *original, LGClockMessageHookFunction installer) {
    if (!cls || !selector || !replacement || !original || !installer)
        return LGClockHookSkippedUnavailable;
    if (*original) return LGClockHookAlreadyInstalled;
    Method method = class_getInstanceMethod(cls, selector);
    if (!method) return LGClockHookSkippedUnavailable;
    const char *encoding = method_getTypeEncoding(method);
    if (!encoding) return LGClockHookSkippedSignature;
    NSMethodSignature *signature = [NSMethodSignature signatureWithObjCTypes:encoding];
    if (!signature || signature.numberOfArguments != 2 ||
        strcmp(LGClockSkipQualifiers(signature.methodReturnType), "v") != 0 ||
        !LGClockTypeEquals(signature, 0, "@") || !LGClockTypeEquals(signature, 1, ":"))
        return LGClockHookSkippedSignature;
    if (method_getImplementation(method) == replacement) return LGClockHookAlreadyInstalled;
    installer(cls, selector, replacement, original);
    return *original ? LGClockHookInstalled : LGClockHookSkippedUnavailable;
}
