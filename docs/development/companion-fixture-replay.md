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
