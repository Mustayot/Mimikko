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
- [verified] The original manifests are not merged. Setup and Home are exported separately, settings and the provider are private. Notifications, privileged wallpaper extraction, icon-mask override, remote search widget and hosted widgets are not enabled. English and Simplified Chinese are the initial resource configurations. Portrait supplies the default layout, with landscape and tablet overrides. API 19 compatibility and historical menu parity remain open. See [companion integration](#companion-on-home) for the substitute and service page.
- [Resource isolation](../docs/decisions/0011-source-resource-boundary.md): only source-derived R IDs here. [The negative control](../experiments/launcher3/check_legacy_ids.py) links synthetic animations twice with two stable IDs and once with one ID shifted. It exercises the existing comparator, not the entire shipped table. A hybrid still requires full [legacy reconciliation](../experiments/gradle-recovery/reports/resource-table-reconciliation.md).

The icon cache checks metadata only for enumerated launchables. Grid migration preserves positions and leaves app availability to the profile-aware loader. A missing profile has serial −1, never owner serial 0. The [serial test](src/test/java/com/android/launcher3/compat/ProfileSerialTest.java) covers this distinction, not real Android profile removal. There is no private-space support claim.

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

## Offline test bird

[Independent substitute](https://github.com/Mustayot/Mimikko/issues/9), **not a restored character**. Use the debug installation above, but leave the existing Home in place. From Setup choose **Offline test bird** (离线测试小鸟). This opens a private [test activity](src/main/java/org/mimikko/launcher/companion/FixtureActivity.java), not a workspace page. The button is hidden in non-debug builds.

1. On a fresh offline profile with no account, services or AI, enable audible system effects. Tap the head. Expect one short chirp, a brief beak opening and a longer bob, then stillness. After the motion finishes, repeat for a sideways shift. Touch empty space and try an immediate second head tap: neither should start another cue.
2. Flick sideways from the bird to hop. Try it during a head tap: the hop replaces the previous motion, not vice versa. Tap the belly for silent sleep; flicking does nothing asleep. Tap either region to wake. A second pointer, cancellation, a long hold or a drag out and back should not trigger a tap.
3. Toggle teal feathers on and off. With mute on, then separately with missing audio simulated, tap the head. Motion and the independent mouth track should finish silently. Disable the switch and check a later tap can chirp. Mute during playback should stop sound without starting it again on unmute.
4. Background the activity mid-cue, return, leave via **Back to setup** and reopen. Check no lingering sound, resumed command, stuck pose or duplicate reaction. Recheck after rotation. Color is a local preview, not a saved Home preference. No launcher role is requested by this flow.

### Local policy and reference boundary

[verified, static] The archived [view](../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali#L1014) uses a gesture detector and the [tap listener](../archived/decoded/smali/com/mimikko/live2d/view/Live2dView$3.smali#L57) transforms coordinates. The [controller](../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali) checks category priority and elapsed time (lines 746–757), selects a random entry (249) and checks mute and sound availability (401–408). The [order](../archived/decoded/smali_classes2/com/mimikko/mimikkoui/servant_service/ServantOrder.smali#L287) exposes duration, fades and priority; zero fade values read back as 2,000 ms. These descriptor checks corroborate the [generated readings](../reference/source/com/mimikko/servant/service/ServantControllerService.java#L315), not exact runtime ordering. See [character study](../docs/research/character-system-recovery.md) §§2–4 for the separate lip path.

The [fixture controller](src/main/java/org/mimikko/launcher/companion/ReactionController.java) uses different, short authored timings. The down position selects a scaled, moving head or body. A tap stays within touch slop; a flick requires at least three slops and the platform minimum fling speed before long press. Head taps alternate deterministically instead of sampling a database. Only a strictly higher priority interrupts: wake > sleep > hop > head tap. Sleep begins on acceptance and has no flick category. A missing category does nothing. Muting, absent sound or unavailable output never cancel body or lip motion. Only the current generation can complete playback. Pause clears playback; dispose is terminal. The [view](src/main/java/org/mimikko/launcher/companion/FigureView.java) draws only on invalidation. Home uses [different gesture arbitration and persistent settings](#companion-on-home). Real speech is not implemented.

### Material decision for fidelity work

[reported] Availability is from the [character study](../docs/research/character-system-recovery.md) §§1, 4–5 and [notices](../THIRD_PARTY_NOTICES.md), not a new asset extraction. None of the six classic inputs below has an established reuse grant here. Do not import them from the archive or viewer. [Private tracking is not permission](../docs/development/third-party-material.md).

| Input | Classic availability and permission gap | Usable now |
| --- | --- | --- |
| Runtime | Cubism 2.0.06 Java code in the archive, no independent SDK grant established | Android Canvas only |
| Editing projects | No authorized editable model or animation project identified; deployed files are not editing sources | Newly authored Java geometry and timing |
| Models | Nine deployed model files reported, not nine cleared characters | Original two-circle bird and two geometric hit regions |
| Motion and lip tracks | 320 motion files reported; no cleared body or lip clips | Original motion curves and 20–170 ms beak window |
| Textures | 51 PNG entries reported, not a verified texture count or license | Two source-defined color palettes |
| Voice | 290 OGG entries reported, no cleared voice recordings | [Original 180 ms sine sweep](src/main/java/org/mimikko/launcher/companion/Chirp.java), not speech |

For [fidelity work](https://github.com/Mustayot/Mimikko/issues/11), obtain a separately permitted compatible runtime and content before testing an original. Otherwise retain the substitute and keep the gap visible. No vendor media, runtime, network, private database or new library is needed by this test.

### Fixture runtime record

| Candidate and conditions | Expected and observed |
| --- | --- |
| [Debug implementation](https://github.com/Mustayot/Mimikko/commit/cde387944106ad0a06641fc22933e83c538a1ab0), Linux x86-64, JDK 21, SDK 35, local dependency mirror, no device | PASS for build and JVM checks only. 17 tests including [nine reaction tests and one PCM test](src/test/java/org/mimikko/launcher/companion), lint 0 errors and 255 warnings. Four activities, only Setup and Home exported, same single permission, no Internet or native payload. |
| Same code, local Java2D stand-in for Canvas and recording test double for audio calls, 220 × 220 pixels, injected time | PASS for a private smoke probe only. Ten sampled frames showed motion, sleep, wake and a second palette. One playback request for the first tap, none for the missing track, no replay after pause. Not Android graphics or audible output. |
| Same debug implementation, intended clean offline Android install with fallback Home, no account or AI | NOT_RUN: no connected emulator or device. API, ABI, screen, density and role not observed. Run steps 1–4 above for real input, drawing, audio, pause and disposal. Repeat for changes to host or playback. |
| Official 2.7.6 and patched v19, separate references | NOT_RUN for both. No timing, art, audio or behavior match claimed. Home integration remains untested and outside this fixture. |

## Companion on Home

[Verified in source](https://github.com/Mustayot/Mimikko/commit/e81c0e063c2ae3b23b2a7d9863db0b69a73cab39) for [#10](https://github.com/Mustayot/Mimikko/issues/10), **Android NOT_RUN**. Use the original test bird, not an imported model. The [standalone preview](#offline-test-bird) has separate, temporary controls. In Home, swipe right from the initial character page to **Test bird settings** (`测试小鸟设置`). Toggle night owl, travel cape, teal feathers or mute and use **Return to character page**. After reordering, settings stays at the leading edge. On the bird, accessibility activation targets the head; custom actions offer sleep/wake and settings.

[verified, static] The [archived subclass](../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.smali#L1509-L1541) resolves two distinct IDs, 1000 and −1001. The [generated layout reading](../reference/source/com/android/launcher3/CellLayout.java#L247-L253) places the full-screen layer below shortcuts. The [binding descriptor](../archived/decoded/smali/def/azi.smali#L593-L630) replaces its child. This does not establish touch priority or runtime fidelity.

[verified, source] The [source patch](launcher3.patch) instead keeps Launcher3 desktop ID 0 even when empty and rebuilds custom content ID −301 outside the database. [HomePages](src/main/java/org/mimikko/launcher/companion/HomePages.java) preserves existing desktop order. Restoring the selected page by ID avoids offset errors after inserting the service page; a missing page falls back to the companion. Launcher3 still owns shortcuts and their positions. One [in-process host](src/main/java/org/mimikko/launcher/companion/HomeCompanion.java) sits before the shortcut and pressed-icon layers, outside occupied grid cells. No overlay, external widget or second desktop database. Local preferences store [appearance](#home-variant-checks) and mute, not motion or playback. The debug renderer-omission switch removes the figure and locks its last color, not the desktop. This tests absence, not corrupt Live2D data.

[verified, source] [HomeFigure](src/main/java/org/mimikko/launcher/companion/HomeFigure.java) tests the same transformed pose it draws. A one-finger swipe remains interceptible by the parent, unlike the preview's flick. A second pointer on a model stream reserves that stream before an overview pinch can start on movement. [HomeTouch](src/main/java/org/mimikko/launcher/companion/HomeTouch.java) uses platform slop and long-press time. A change of span greater than twice slop selects teal (spread) or plum (pinch), committing only on final release. These are local interaction choices, not the archived [pinch rules](../reference/source/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.java#L201-L258). See [Android interception and cancellation](https://developer.android.com/develop/ui/views/touch-and-input/gestures/viewgroup).

### Integrated runtime record

[verified] Build and host evidence only, [debug implementation](https://github.com/Mustayot/Mimikko/commit/e81c0e063c2ae3b23b2a7d9863db0b69a73cab39), Linux x86-64, JDK 21, SDK 35, build-tools 35.0.0, verified local dependency mirror:

- PASS: [clean wrapper tasks](#clean-build), 24 JVM tests (including [page policy](src/test/java/org/mimikko/launcher/companion/HomePagesTest.java) and [gesture outcomes](src/test/java/org/mimikko/launcher/companion/HomeTouchTest.java)), lint 0 errors and 255 warnings. Signed package: 4 activities, 2 exports, 1 private provider, only wallpaper hints permission, 12 DEX, 1,996 classes, no service, receiver or native payload. The [audit](../tools/verification/home.py) rejects the earlier preview-only package for missing service controls. A single packaged class does not prove one runtime instance.
- PASS in a private stand-in probe only: actual Home host and figure code with Java2D at 220 × 220, injected events and time, simulated launcher flags, in-memory settings and recording audio calls. Observed cancellation, teal selection surviving a copied preference map, no figure during omission, one edit request for a hold, one observer after reattachment and four starts paired with four releases (pause, page exit, detach, focus loss). No Android dispatch, database, process death, audible sound or device rendering was tested.

[unverified] No attached Android target. For **each** device case below record revision, clean install or upgrade, API, emulator image or device family, ABI, resolution, density, permissions and actual Home role. Use [isolated installation and recovery](#isolated-installation-and-recovery) with a fallback, clean state, no network, account, AI or provider. Retest after changes to input, page binding, storage or playback. Keep raw evidence private.

1. Decline then choose Home. Drag a disposable app from All Apps onto the character page. Change color on the service page, return and tap the uncovered head. Expect one chirp and motion ending in idle. Open the icon and return via Home. Confirm the same icon, position, color and only one reaction to the next tap.
2. Recreate the activity (rotate with rotation enabled and confirm recreation). Repeat with the service page selected. Reorder ordinary pages and move the sole icon off the character page onto a new page; confirm the empty figure page remains and Home still targets it. Return the icon. With the app foregrounded, use the background kill procedure above. Verify process death, cold-open Home and check page count, placement, palette and idle state again. If the process survives, mark cold restart NOT_RUN.
3. Repeat the flow with **Simulate missing renderer**, including cold restart. Expect a usable desktop without the bird or sound. Clear the switch and verify one bird with its previous palette. Separately disconnect a previously connected emulator during playback; repeat the icon round trip and restart. Restore the former Home in system settings even if a check fails.

| Case | Expected owner and effect | Observed on Android |
| --- | --- | --- |
| Clean flow, recreation, cold restart, fallback | Launcher3 retains pages and icon; one host, saved palette, no cue replay | NOT_RUN |
| Icon covering a hit region; long press and drag across bird | Icon launches once or Launcher3 moves it, no reaction | NOT_RUN |
| Uncovered head, belly, miss, hold | One chirp or wake; silent sleep; empty workspace; overview only, respectively | NOT_RUN |
| Cancel before release; horizontal swipe from head | No action on cancellation; pager wins swipe, no flick or cue | NOT_RUN |
| Spread, pinch, third pointer, pinch on empty space | One color change on valid release, none for extra pointer; empty space keeps Launcher3 overview | NOT_RUN |
| Swipe up on bird; scroll settings in compact landscape or large text | Drawer takes the first; settings scrolls to lower controls without opening drawer | NOT_RUN |
| Switch page, drawer or app mid-cue; mute; return | Motion and sound stop on exit, mute silences sound, no replay, stuck pose or duplicate | NOT_RUN |
| Accessibility activation, sleep/wake, settings and return button | One equivalent action each, no touch gesture required | NOT_RUN |
| Renderer omitted; connectivity lost separately | Home and app launch remain usable, selection retained | NOT_RUN |
| Official 2.7.6; modified v19 | Compare each independently on matching configurations | NOT_RUN for each; no art, voice, timing or interaction parity claim |

## Home variant checks

[Partial #11](https://github.com/Mustayot/Mimikko/issues/11). **Keep the independent Canvas birds. No usable Live2D input pair has been established.** Neither a voice line nor a classic character is restored. No SDK, sample model or new runtime dependency was added.

### Renderer decision

- [reported] The [classic inventory](#material-decision-for-fidelity-work) lacks both a separately permitted 2.x runtime and cleared content. The [outfit study](../docs/architecture/character-assets.md) §3 reports one Mengmengnai pack. Missing and NOT_RUN: sleep, autumn, spring, maid, bride, summer, idol and winter (one color each); formula (default, royal blue, clear sky, cherry, jet black and three further colors not individually identified in the cited list). These are outfits, not nine different characters.
- [verified, documentation] The [migration manual](https://docs.live2d.com/en/cubism-editor-manual/convert-data-cubism-2-to-3/) requires editable `.cmox` and `.canx`, not the deployed `.moc` and `.mtn`. [Java Samples](https://github.com/Live2D/CubismJavaSamples#live2d-cubism-core-for-java) omit Core. [SDK terms](https://www.live2d.com/en/sdk/download/java/) require agreement; [sample material](https://help.live2d.com/en/other/other_16/) has separate conditions. No such acceptance or authorized modern model is assumed. A WebView would not supply the missing Core or content.
- [inferred] For newly authored or cleared modern content, compare the official Android Java path first. Preserve local action selection, not a vendor behavior graph. Load and validate inputs off the UI thread; keep graphics creation, swap and release on the graphics owner. Retest hit coordinates, poses, physics, transparency below icons and surface recreation. The [Java support table](https://docs.live2d.com/en/cubism-sdk-manual/platform/) lists API 21–34, while the [sample test matrix](https://github.com/Live2D/CubismJavaSamples#android) includes API 36 and a 16 KB configuration. Neither qualifies this target. Recheck the exact SDK, ABI and page sizes on adoption.

### Variant runtime record

[verified] [Debug implementation](https://github.com/Mustayot/Mimikko/commit/d34948a8d0e67a332dfe892d25e1ef90aefa5554), Linux x86-64, JDK 21, Android SDK 35, build-tools 35.0.0, offline dependency mirror. PASS: [clean wrapper tasks and audits](#clean-build), 30 JVM tests, lint 0 errors / 255 warnings, no native or Internet payload. [Selection tests](src/test/java/org/mimikko/launcher/companion/BirdSelectionTest.java) reject missing and wrong-length clips and superseded completions. The [owl test](src/test/java/org/mimikko/launcher/companion/HootTest.java) checks a generated 420 ms two-note call, beak open at 15–145 and 225–405 ms (ends exclusive), including a silent second window, then return to idle. Command time starts after the output attempt; it does not measure speaker latency. Focus is released on interruption, loss or observed motion completion, not at the last PCM sample. On a 700 ms wake, other audio may stay ducked about 520 ms beyond the 180 ms chirp, longer if the final frame stalls.

[verified, host doubles only] A private Java2D probe of the [Home host](src/main/java/org/mimikko/launcher/companion/HomeCompanion.java) rendered eight distinct 220 × 220 states (chick or owl × scarf or cape × plum or teal). Each reproduced after rebinding a copied preference map and chose the expected PCM length. Observed rollback on simulated missing clip, no stale swap after disposal, focus denial, loss and a stale loss during another cue. No actual process restart, Android rendering, audio focus or audible result.

[unverified] No Android target. Follow the [integrated procedure](#integrated-runtime-record) offline, with no account or AI. Record API, ABI, display, permissions, Home role and clean versus existing state. Repeat with official 2.7.6 and modified v19 separately where permitted. All configurations and both references are NOT_RUN.

| In Home | Expected or missing | Android |
| --- | --- | --- |
| Switch among all eight looks, rapidly reselect, restart | Latest validated combination persists. Character change clears sleep and playback | NOT_RUN |
| Debug missing clip, then change a setting; clear and retry | Previous look and settings survive failure. A valid retry succeeds | NOT_RUN |
| Tap, sleep, wake, mute, pinch, swipe, leave during a cue and return | One matched call or silence. No replay. Pinch changes color; horizontal swipe stays with the pager. Flick is preview-only; no shake or speech | NOT_RUN |
| Deny or lose [audio focus](https://developer.android.com/media/optimize/audio-focus), then tap after idle | Silent visual completion, no automatic replay; a later action can request focus again | NOT_RUN |
| Same launcher and profile with renderer enabled, then omitted | Compare foreground frame times, memory, icon composition, sound onset against lip windows, pause and recovery; repeat after disconnect | NOT_RUN |

## Workspace and drawer

[Partial #12](https://github.com/Mustayot/Mimikko/issues/12). **Android NOT_RUN.** These are independent defaults and controls on Launcher3, not restored vendor content.

- **First use.** The [archived layout](../archived/decoded/res/xml/h.xml) has eight positions in two rows of four. The [replacement map](src/main/java/com/android/launcher3/StarterLayout.java) tries two independently chosen packages in each of eight groups, only for the current user on a new desktop. It chooses one visible launcher component per package in stable name order. No match means no item; one becomes a single icon, two a folder. Work apps require an explicit pin. The original 119-entry mapping, titles and exact service behavior are not reproduced.
- **Grid changes.** [WorkspaceStore](src/main/java/com/android/launcher3/WorkspaceStore.java) seeds only with the fresh flag and empty favorites and screen tables. Even an empty result persists the companion screen before clearing the flag. Deleting a group or later installing an app does not request another bootstrap. [WorkspaceGrid](src/main/java/com/android/launcher3/WorkspaceGrid.java) first reserves valid rectangles and hotseat ranks, including the drawer button. It retains manual pins on the companion but never allocates overflow there or on the service page. Conflicts, dock overflow and out-of-bounds items take free rectangles in ordinary page order, row first, then a new page. Oversized spans do not silently shrink. The grid comes from Launcher3's device profile on load, not an in-app size switch.
- **Storage.** One SQLite transaction covers layout preparation. Page and favorite IDs, profile serial, exact launch component, folder parent and rank, and widget host ID/provider survive reflow. Launcher3's schema and modification fields and the versioned drawer preference replace the need to import legacy UUID/version fields. [Placement batches](src/main/java/com/android/launcher3/model/PlacementBatch.java) group synchronous drop, reorder, resize and folder edits through the existing provider. Screen order and later animation callbacks are separate commits, not a promise that a whole drag is crash-atomic. A widget row in the allocator is not a hosted widget: the disabled host does not display or interactively reserve it. See [#13](https://github.com/Mustayot/Mimikko/issues/13).
- **Profile loss and removal.** On each load, refresh the profile serial cache. [ProfileRows](src/main/java/com/android/launcher3/model/ProfileRows.java) defers an unknown user’s rows and the entire affected folder, including visible siblings, to prevent automatic dissolution. The loader skips empty-page pruning and shortcut unpinning on an incomplete snapshot. This trades immediate visibility for preservation: a permanently lost serial can keep a mixed folder hidden. For a known user, an inaccessible app or unresolved component binds as a disabled placeholder. Package additions and updates request a reload instead of retargeting a pin. Only an explicit uninstall callback confirms package removal; a missed event while Home is stopped can leave a placeholder until manual removal or reinstall. This does not establish private-space support.
- **Menus and appearance.** Hold the Apps button or choose **Quick menu** (快捷菜单) on the settings page. Open All Apps, reverse the locale sort, refresh Home, select a page, enter overview, open settings or request the system wallpaper picker. [Drawer choices](src/main/java/com/android/launcher3/WorkspaceMenu.java) hide exact component and profile pairs from the drawer and search, not from pinned icons or Android. This is not a privacy lock. The choice survives reinstall of that same identity. Restore by unchecking. Reuse Launcher3 icon normalization, badging, shortcut popups, drag targets and page overview instead of copying the fork's quick, shortcut, top and over panels. No proprietary icon masks or wallpaper gallery. [Historical comparison](../docs/research/launcher-upstream-identification.md) §§7.4–7.7 is static, not an interaction trace.

### Workspace runtime record

[verified] [Code candidate](https://github.com/Mustayot/Mimikko/commit/769791d5cd7a48576b18eb25de6f132d5b0223e0), Linux x86-64, JDK 21, SDK 35, build-tools 35.0.0, cached inputs and offline dependency mirror. PASS: [clean wrapper tasks](#clean-build), 42 JVM tests, lint 0 errors / 255 warnings, package and stable-ID controls. Four activities, two exports, one private provider, wallpaper hints permission only, no Internet or native payload.

- [Allocator tests](src/test/java/com/android/launcher3/WorkspaceGridTest.java): zero, one and all eight groups. Clamping to three columns leaves six positions. The actual 3×3 result is `0 1 2 / 4 5 6 / 3 7 –`; at 3×2 the last two overflow to the next ordinary page. Additional checks cover spans, occupied cells, reserved pages, dock ranks, expansion and 25 grid shapes. [Drawer tests](src/test/java/com/android/launcher3/DrawerCatalogTest.java) cover updates, removal, restore and profile separation. [Batch tests](src/test/java/com/android/launcher3/model/PlacementBatchTest.java) check nested ordering and failure with an injected commit result, not Android IPC. [Profile tests](src/test/java/com/android/launcher3/model/ProfileRowsTest.java) exercise deferral, sibling preservation and access denial after initial visibility.
- PASS on a private host probe only. The production store and allocator ran against Python SQLite through Android API doubles. Zero, one and 16 synthetic component matches produced 0, 1 and 24 favorites respectively (eight folders plus 16 children). A stale first-run flag did not duplicate them. A trigger aborted a later update during 4×3 to 3×2 reflow; earlier writes and the extra screen rolled back. After retry and reread, the manual title, child ranks and synthetic widget ID, provider and spans remained intact. This is not the Android loader, process death or a device run.

[unverified] Use [isolated setup and recovery](#isolated-installation-and-recovery) with a fallback Home, no account, AI or network. Repeat on a current emulator and at the proposed floor. Record revision, install or upgrade, API, ABI, resolution, density, actual grid, profile state, permissions and Home role. Recheck after changing loading, drag, drawer, page or profile handling.

| Journey | Expected comparison | Android |
| --- | --- | --- |
| Fresh and existing profiles | Check zero, singleton and folder defaults. Rename, reorder and dissolve a folder, remove a default and cold-open. No surprise reseeding or duplicate pin | NOT_RUN |
| Companion active on normal and narrow displays | Move an icon over the bird, move another to the dock, reorder pages, shrink and expand. Check overflow, label clipping, drag priority, swipe, pinch, hold, keyboard and accessibility actions against the [gesture cases](#integrated-runtime-record) | NOT_RUN |
| Both quick menu routes, drawer and search | Hide, cancel, confirm, reverse sort, refresh and restore. Update and uninstall a disposable app. Pause and resume a test profile; never launch a personal copy in its place. Compare an observed uninstall to one while Home is stopped and verify a mixed folder after profile access returns. Verify changes after reboot | NOT_RUN |
| Shortcut popup, drag targets, overview and wallpaper | Open existing app shortcuts where supported. Move, remove and reorder. Select or cancel wallpaper; also exercise a missing or restricted picker. Restore the former Home | NOT_RUN |
| Official 2.7.6 and patched v19 | Separately compare folders, dock, menus, icons, gestures, wallpaper and screen changes. No visual or behavioral match claimed | NOT_RUN for each |

## Sources

- [Renderer](src/main/java/org/mimikko/launcher/companion/BirdRenderer.java), [selection](src/main/java/org/mimikko/launcher/companion/BirdSelection.java), [playback](src/main/java/org/mimikko/launcher/companion/FigureAudio.java), [controller](src/main/java/org/mimikko/launcher/companion/ReactionController.java) and [original call](src/main/java/org/mimikko/launcher/companion/Hoot.java).
- [Character study](../docs/research/character-system-recovery.md) §§1–6, [costume inventory](../docs/architecture/character-assets.md) §3 and the official SDK and Android sources linked above.

- [Setup and component checks](src/main/java/org/mimikko/launcher), [manifest](src/main/AndroidManifest.xml), [tests](src/test/java/org/mimikko/launcher/ExactLaunchTest.java), [package audit](../tools/verification/home.py) and [runtime evidence format](../docs/development/build-and-test.md#product-runtime-evidence).
- [Launcher study](../docs/research/launcher-upstream-identification.md), [archived manifest](../archived/decoded/AndroidManifest.xml), [AGP compatibility](https://developer.android.com/build/releases/agp-8-9-0-release-notes), [Android Home role](https://developer.android.com/reference/android/app/role/RoleManager) and [LauncherApps](https://developer.android.com/reference/android/content/pm/LauncherApps).
