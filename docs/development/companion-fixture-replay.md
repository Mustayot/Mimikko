# Candidate-only companion fixture replay

**Engineering check for #9/#10, never L1 parity.** The [workflow](../../.github/workflows/companion-fixture.yml)
runs a separate candidate pass on the same disposable API 28 x86 AOSP profile and
[guest isolation](classic-replay.md#automated-comparison). It builds a debug APK,
installs only that APK, checks the installed digest and does not set the Home role.
No original APK, assets, account, license acceptance in the app or network access
in the guest. No fixture content or app source changes. The PR uses the existing
authorized SDK image provisioning. Run the workflow on a dedicated hosted runner;
do not run this procedure on a personal device.

The [verifier](../../tools/verification/companion_fixture.py) invokes the ordinary
launcher icon intent. If the guide is visible, it uses its explicit
**Use Home without the assistant** action. Identify the candidate-owned Android
button by the exact label or its Material all-caps presentation. It never advances past consent or
writes setup readiness. It checks the initial plum figure, swipes to the services
page, opens fixture settings and selects **Teal feathers**. After returning to the
character page, it verifies the expected color in a real screenshot. It
force-stops the candidate, repeats the icon entry and verifies the teal figure
again. The selected debug preference alone is not an observation: use the
accessible Finch view and its rendered, source-authored color. No screenshots,
UI dumps, logs or APKs are uploaded. Only fixed outcome or blocker stages are
reported.

At the disable-touch and re-enable-touch checks, the verifier pins the focused
Launcher window and proves both visible, ordered, nonoverlapping checkboxes as
siblings in the named Services settings slot inside Workspace. Both rows must
span the horizontal swipe anchors; the grid and developer toggle need not be
visible. The [Android 9 verbose dump](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-9.0.0_r61/cmds/uiautomator/cmds/uiautomator/src/com/android/commands/uiautomator/DumpCommand.java#L61-L80)
[includes non-important views](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-9.0.0_r61/cmds/uiautomator/library/testrunner-src/com/android/uiautomator/core/UiAutomationShellWrapper.java#L73-L79),
so a tree missing the settings ancestry is not accepted.
Only a successful dump command that explicitly reports a null root *after* the
tap can spend a single fresh read per companion journey. The failed capture is
discarded and cleaned first. The same window, unchanged visibility setting and
requested touch setting must be observed without repeating any input.

On a terminal UI capture error in this ordinary synthetic case only, a fixed
receipt distinguishes dump exit, exact known signal, pull, XML and cleanup. One
passive Android 9 native activity sample may confirm that the same focused
user-0 Launcher ActivityRecord has a live, attached ViewRoot. Two bounded
window checks bracket the sample; ambiguity, loss of ownership, incomplete
evidence or transport failure yields `unknown`. The existing initial plum
checkpoint reports earlier UI evidence without adding any pre-failure device
reads. It does not calibrate the later native sample. The sample cannot prove selected/checked UI state, change an exit, allow the
next case or replay any input or UI capture. No raw evidence leaves the runner.

A green result covers appearance change, return and persistence for the existing
synthetic fixture only. It does not verify tap audio, lip sync, gesture
interception, renderer preparation, original variant behavior, official timing
or a working default-Home role transition. The existing original comparison and
required gates are unchanged. A failed or unrun fixture pass cannot establish
runtime behavior. See [product runtime evidence](build-and-test.md#product-runtime-evidence).

## Sources

- [Candidate-only verifier](../../tools/verification/companion_fixture.py) and [host rejection controls](../../tests/ci/test_companion_fixture.py).
- [Candidate-only workflow](../../.github/workflows/companion-fixture.yml) and [classic replay isolation policy](classic-replay.md#automated-comparison).
- [Android 9 Material button text appearance](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-9.0.0_r1/core/res/res/values/styles_material.xml#L2552-L2561) and [accessibility text transformation](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-9.0.0_r1/core/java/android/widget/TextView.java#L10386-L10392).
