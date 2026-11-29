# Build status — 2026-11-29

## Device regression — prior experimental package withdrawn

User reports immediate black screen after installing 0.1.3~experimental1, and normal desktop after uninstall. Do not reinstall or distribute that build. No matching recent SpringBoard crash report was found in the inspected CrashReporter listing, so an exact faulting instruction is NOT established.

Confirmed source defects: generated hooks used guessed object parameters for geometry and other unknown arguments; all 84 recovered sites were installed even if rendering was disabled; global UILabel callbacks reached refresh forwarding; controller `view` access could load views during callbacks; the renderer-readiness gate happened after private filter/view allocation. These are credible crash/hang paths, not proven identification of the observed black-screen instruction.

0.1.4~recovery1 is internal containment, not a feature repair release. Production hook installation and private view initialization are disabled before preference I/O. Only two no-argument void date-view methods remain as prospective candidates, each requiring actual runtime ABI validation and duplicate-install protection. Unknown geometry/setter/dealloc/global hooks are removed from the generated entry. Repaint forwarding uses main-thread/reentrancy gates and `viewIfLoaded`. Original metadata remains evidence, not enabled runtime coverage. This branch must not be advertised as working glass clock or device-validated.

## Latest successful experimental native build

- Run `46214822658`, attempt 1: success, both arm64 and arm64e. Input commit `c0e0c1b19912f34144f1ca0c9db2767db16a81c5`.
- Version `0.1.3~experimental1`; code signing strict verification passed before and after package extraction for both variants.
- arm64: 99,776 bytes; SHA-256 `bd57dd46a9e142ccb86638851b49338c2409221a96329214176a60407bdb5f30`.
- arm64e: 100,822 bytes; SHA-256 `fb3393e638a5e6ef90d4061d32fad146488c4c50cfe6f1409f190a6cd93c30a0`; subtype `0x80000002`.
- Official package artifact `15291208679`, ZIP digest `6ab766c941c4c0b0619dd3af6253fe38dc6316e72fda38f7aa48f028ce9f5cfc`; downloaded bytes matched GitHub digest and package receipt hashes.
- This clears class-level native link/package blockers. It does NOT clear the renderer/functionality blockers described below.

## Current source recovery (supersedes the prior failed build below)

Four independent base source units have now been added. Blur and vibrance reconstruct the observed native CAFilter chains; button/glow implement the clock-facing subset with explicitly documented animation differences. Backdrop implements actual layer creation, native blur, custom-filter lookup/attachment/readback and invalidation. No original dylib is bundled or linked and unresolved-symbol linker suppression is not used.

The original custom clock shader registration, complete shared-field consumer and original rim renderer remain unrecovered. A valid native link/package is only an experimental integration artifact. Auto-attachment requires a real filter, acknowledged field and glyph path; otherwise the original clock is retained and the unmasked blur rectangle is not mounted. Existing enabled preferences cannot bypass this readiness check.

Native build packaging now separates arm64 rootless (`var/jb/`) from arm64e RootHide (`Library/`, relocation-relative dylib ID and substrate dependency). Packages are signed and strict-verified before and after extraction; Mach-O subtype and dependency paths are checked. Device behavior is untested.

## Prior failed native build

- Repository: Ning9527Repo/LiquidClock, main.
- Build input commit: `6c43f9e6b9e40f106924439edd68e389fdae7a5a`.
- GitHub Actions run: `46211821071`, attempt 1, failed.
- All 18 Objective-C implementation units and the generated Logos entry compiled for arm64.
- Link failed because this source archive does not implement four required original LiquidAss classes: `LGBlurView`, `LGButtonView`, `LGLiveBackdropView`, `LGVibranceView`. Six class/metaclass symbols were unresolved.
- No installable arm64 or arm64e package was produced. The arm64e step was skipped after the arm64 link failure.

## Changes verified in this session

- Fixed declaration/import errors across editor, font panel, layout driver, notification list, poster layout, widget drag relay and support code.
- Fixed invalid protocol pointer types, removed manually spelled `.cxx_destruct` methods (ARC generates these), corrected CFPreferencesSetAppValue's void return usage, connected missing registry/preference/state support functions.
- Removed the unused BackBoardServices framework link requirement.
- Corrected LGLiveBackdropView's blur/specular override declarations to NSNumber object parameters after checking original metadata and setter disassembly. An earlier scalar declaration was incorrect.
- Local source syntax checks used `/var/minis/shared/sdks/iPhoneOS16.5.sdk`; the CI above independently compiled all source units.
- `Meta/verify.py` checks metadata coverage only, including 14 ARC-generated destructors. `Meta/verify_hooks.py` checks generated hook entry coverage. Neither proves original behavior, standalone completeness, runtime hook installation, or device safety.

## Remaining blockers

The four class-level link dependencies are implemented by the new base sources. Their original transitive custom renderer/filter-registration dependencies are still incomplete. Interfaces, empty classes, unresolved-symbol linker flags, or repackaging the original multi-feature binary are not substitutes for those missing rendering algorithms.

Runtime hook behavior is still mostly repaint forwarding, not evidence that the original replacement functions were reconstructed. Shared field publication does not currently supply a complete original renderer pipeline. A successful future link alone will not prove visual/function parity.

The workflow now uses native macOS compilation and separate package layouts with checked architecture, relocation-relative dependencies and strict signatures. This is not device validation. No installation, injection, respring or repository package publication was performed.
