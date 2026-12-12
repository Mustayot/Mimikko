# Standalone Home

[verified] This is a source port of Android 8.1 Launcher3 with a separate setup activity and private workspace. It does not install over the original. The signed debug package uses a local development key. There is no release identity or claim of restoration.

## Clean build

Use an x86-64 host, Git, Python 3.9+, JDK 21 (`JAVA_HOME` and PATH), and an Android SDK (`ANDROID_HOME` with command-line tools on PATH). Use the repository root. On Windows replace `./gradlew` with `.\gradlew.bat` and `python3` with `python`. Only Linux has a build result here.

```sh
sdkmanager "platforms;android-35" "build-tools;35.0.0" "platform-tools"
./gradlew --no-daemon --dependency-verification strict clean :app:assembleDebug :app:testDebugUnitTest :app:lintDebug
python3 -B tools/verification/home.py
python3 -B experiments/launcher3/check_legacy_ids.py
```

The first build downloads public source and tools. Once populated, rerun the wrapper with `--offline` to use Gradle's cached dependencies. The bootstrap separately needs its verified files under `.gradle/home-inputs` and `gradle/wrapper`; a missing file there triggers a download. No credentials or network permission are needed by the installed Home. Do not commit the debug keystore, APK, reports or device logs. If the debug key changes, start on a new isolated emulator, not by removing a personal app.

## Inputs and maintenance

- [Verified source](../experiments/launcher3/README.md): [bootstrap](../tools/build/prepare_home.py) checks all 714 archive file paths and contents before materialization. Digest the sorted POSIX path, NUL and raw SHA-256 per file with SHA-256. Exclude tar metadata. The [patch](launcher3.patch) is applied to that exact tree, then protoc generates the three nano classes. Never edit `.launcher3` in place: the wrapper replaces it. Edit custom Java under [src/main](src/main), or regenerate the zero-context patch from a pristine pinned tree with `git diff -U0` and rerun all checks.
- [Toolchain](build.gradle): compile/target 35, proposed floor 27 for the public wallpaper color API, build-tools 35.0.0, AGP 8.9.2, Gradle 8.11.1. No tested device floor. The root scripts check the official [wrapper JAR](https://services.gradle.org/distributions/gradle-8.11.1-wrapper.jar.sha256); [wrapper properties](../gradle/wrapper/gradle-wrapper.properties) pin the distribution. Review [dependency checksums](../gradle/verification-metadata.xml) against Google Maven and Maven Central for changes. Never regenerate verification metadata in CI. Keep [notices](../THIRD_PARTY_NOTICES.md#9-independent-home-inputs) with the application.
- [verified] The first SDK 35 compile rejected 15 uses of removed Canvas constants. The patch uses public save and layer overloads. It preserves upstream workspace, drag, drawer, favorites storage and package callbacks, but uses local initial layouts, a dedicated all-apps button and explicit profile/component validation before starting apps. The platform, not the app, grants the Home role. No platform key, privileged Recents integration, blanket package query or legacy database import.
- [verified] The original manifests are not merged. Setup and Home are exported separately, settings and the provider are private. Notifications, privileged wallpaper extraction, icon-mask override, remote search widget and hosted widgets are not enabled. English and Simplified Chinese are the initial resource configurations. Portrait supplies the default layout, with landscape and tablet overrides. API 19 compatibility, custom menus and companion pages are not part of this port.
- [Resource isolation](../docs/decisions/0011-source-resource-boundary.md): only source-derived R IDs here. [The negative control](../experiments/launcher3/check_legacy_ids.py) links synthetic animations twice with two stable IDs and once with one ID shifted. It exercises the existing comparator, not the entire shipped table. A hybrid still requires full [legacy reconciliation](../experiments/gradle-recovery/reports/resource-table-reconciliation.md).

The icon cache checks metadata only for enumerated launchables. Grid migration validates syntax and leaves app availability to the profile-aware loader. A missing profile has serial −1, never owner serial 0. The [serial test](src/test/java/com/android/launcher3/compat/ProfileSerialTest.java) covers this distinction, not real Android profile removal. There is no private-space support claim.

## Isolated installation and recovery

Use a disposable emulator with exactly one connected emulator and a known working fallback Home. Start with no private data, mobile data or Wi-Fi; do not connect a personal phone. Record the original Home privately in system settings. If no fallback is available, stop before changing the role.

```sh
adb -e install app/build/outputs/apk/debug/app-debug.apk
adb -e shell am start -n org.mimikko.launcher/.SetupActivity
```

1. On API 29+, select **Choose Home**, decline and verify no retry or default change. Request again and select Mimikko. For API 27–28 or unavailable role UI use **Home settings**. Press Home. Long-press the workspace and check that Home settings opens a route back to setup even on a tablet without a rotation preference. No account, cached session, AI or provider should be required.
2. Open all apps, drag a known disposable test app onto the workspace, launch it and press Home. Launch it again, then while Home is backgrounded run `adb -e shell am kill org.mimikko.launcher`. Confirm the process actually exited before pressing Home and checking the icon persists. Also check after reboot.
3. Remove the disposable test app through Settings. Check that the stale icon cannot start another activity. If a managed test profile is available, put the same app in both profiles, pause and then remove the managed profile. Check that its icon never opens the personal copy, including after restart.
4. Always restore the original default in Settings → Apps → Default apps → Home app. If setup is unreachable, open the system chooser with `adb -e shell am start -a android.settings.HOME_SETTINGS`. Verify Home returns to the fallback before discarding the emulator.

## Runtime record

| Candidate and conditions | Expected | Observed |
| --- | --- | --- |
| [Debug target at dcaf4cc](https://github.com/Mustayot/Mimikko/commit/dcaf4ccd80e6a508eff1753488c6301e4347a3cd), current clean emulator, offline, no account or AI | Refusal, role selection, drag, launch, return, restart, removal, profile loss and fallback as above | NOT_RUN: no connected emulator or hardware acceleration. API, ABI, density, screen and actual Home role not observed |
| Same debug target, proposed API 27 boundary | System settings route and same checks | NOT_RUN: no emulator. No older or OEM compatibility claim |
| Official 2.7.6 and modified v19, separate installations | Compare setup and Home behavior independently | NOT_RUN. The archived filters are static evidence only; replacement setup and upstream workspace are not fidelity claims |

[verified] Build evidence only: a clean Linux wrapper build with a local mirror of pinned Google Maven and Maven Central inputs passed assemble, seven JVM tests and lint (0 errors, 255 warnings). The package check found a valid debug signature, three activities, two exports, one private provider, one wallpaper-hints permission, zero services, receivers or native libraries, and 1,961 class definitions across 12 DEX files. The stable-ID check observed comparator exit 0 for the match and 1 for drift. The previous package failed the new setup-link and inventory checks; the candidate passed both. The [hosted clean build](https://github.com/Mustayot/Mimikko/actions/runs/49013271599/job/150757392066) independently passed with the same package and resource counts. These checks do not prove Android behavior. Retest the entire procedure after changing role handling, workspace code or renderer integration.

## Sources

- [Setup and component checks](src/main/java/org/mimikko/launcher), [manifest](src/main/AndroidManifest.xml), [tests](src/test/java/org/mimikko/launcher/ExactLaunchTest.java), [package audit](../tools/verification/home.py) and [runtime evidence format](../docs/development/build-and-test.md#product-runtime-evidence).
- [Launcher study](../docs/research/launcher-upstream-identification.md), [archived manifest](../archived/decoded/AndroidManifest.xml), [AGP compatibility](https://developer.android.com/build/releases/agp-8-9-0-release-notes), [Android Home role](https://developer.android.com/reference/android/app/role/RoleManager) and [LauncherApps](https://developer.android.com/reference/android/content/pm/LauncherApps).
