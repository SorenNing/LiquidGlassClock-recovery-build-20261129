#pragma once
#include <stdbool.h>

// Containment for the reported black-screen regression. This flag must not
// become a preference: legacy original-plugin settings cannot enable it.
// Re-enable only with ABI/runtime tests AND recovered glyph/field/shader flow.
static inline bool LGClockProductionHooksAllowed(void) {
    return false;
}
