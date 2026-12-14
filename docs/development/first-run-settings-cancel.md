# Candidate Home Settings cancellation

This case supports the observed-behavior requirements in [#40](https://github.com/Mustayot/Mimikko/issues/40). The existing [first-run fixture](first-run-fixture-replay.md) proves the initial Do not set path, not returning from the actual system screen after pressing Set and Next. This case is a separate candidate-only observation on the same authorized isolated API 28 x86 en-US profile with a fresh synthetic installation. It does not change or assign a default Home.

## Replay

1. On the verified disposable guest, resolve MAIN/HOME without starting it. Require an actual non-Mimikko fallback, not the generic ResolverActivity, and keep the identity private for comparison.
2. Follow the candidate's ordinary icon and guide to M143.5, enter the synthetic name and verify the initial Set choice is checked. Press Next on that page.
3. Require the Android Settings-owned **Default apps** screen. The pinned [Android 9 manifest](https://android.googlesource.com/platform/packages/apps/Settings/+/android-9.0.0_r61/AndroidManifest.xml) binds the public HOME_SETTINGS action to AdvancedAppsActivity. The [English title](https://android.googlesource.com/platform/packages/apps/Settings/+/android-9.0.0_r61/res/values/strings.xml) distinguishes this from an unrelated Settings screen. This is not permission to enter any preference or select a Home component.
4. Send only system Back. Require the candidate-owned M143.5 page with Set still selected and Next actionable. Press that separate Next and require confirmation of the synthetic name, occupation and **Home No**. Resolve MAIN/HOME again and require the same fallback. The read-only [Android 9 package resolver](https://android.googlesource.com/platform/frameworks/base/+/android-9.0.0_r61/services/core/java/com/android/server/pm/PackageManagerShellCommand.java) supplies component-only output.

A failure produces only its fixed fixture stage. XML is held transiently and removed. The case stops on confirmation; no role assignment, original APK, user data or profile finish is involved.

## Running and limits

Run `python3 -B -m unittest discover -s tests/ci -p test_first_run_settings_cancel.py -v` for simulated device controls. The separate case adapter accepts the caller's verified, freshly installed candidate device. Its CLI must be used only inside the existing authorized loopback-only AVD, after its normal setup and reset policy. This case-only checkpoint does not add or change a workflow, runner, dispatch, or Classic checkpoint.

The L3 guide routes the choice through the resolver and separately resolves the actual Home on confirmation. Android cancellation, implicit task return, activity/process recreation, later API role pickers and official 2.7.6 parity are not inferred. This test does not force-stop the app to manufacture recreation evidence. The Android case itself remains NOT_RUN until the coordinated fixture execution.

## Sources

- [Settings case adapter](../../tools/verification/first_run_settings_cancel.py), [host controls](../../tests/ci/test_first_run_settings_cancel.py).
- [Provisional guide evidence](../research/first-run-recovery.md) and [original comparison protocol](classic-replay.md).
