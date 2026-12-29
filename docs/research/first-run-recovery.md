# First-run replay: icon, guide and Home

**PROVISIONAL, #40.** [Candidate code](https://github.com/Mustayot/Mimikko/commit/c57233dcebf5e213a3f68f2cccb3a731ecabaa2e) from [main and L3 inputs](https://github.com/Mustayot/Mimikko/commit/e8415ece36cccf7006cf4d06e2c6dd4bf061cc95). No #7, #31 or #40 closure. L1 official 2.7.6 behavior UNKNOWN. The [name resource](#initial-name) now has direct static evidence. L1, patched v19 and candidate Android execution NOT_RUN; paired fidelity BLOCKED. See [pins](classic-reference.md#reference-pins) and [P40 pending differences](classic-reference.md#exception-register). Read the earlier [setup comparison](core-screen-parity.md#entry-and-re-entry) as a snapshot, not the current route.

## Classic integration checkpoint

**PROVISIONAL M46/M56, M143.0–7, M144 and M188; #7/#40/#14.** Base
`0f89c96a`, companion contract `dbcb1e1e`. The replay matrix below records an
earlier build. The isolated profile adds these cases; it is not a release.

```sh
./gradlew --offline --no-build-cache --no-configuration-cache --dependency-verification strict -PlocalClassic=true :app:assembleDebug
```

Use a provisioned [Home build](../../app/README.md#clean-build). Only the exact
offline debug command can stage the checked local inputs. Keep
`build/private-classic/` private. Do not combine with the fixture, settings-only
or servant-proxy switches. A missing or changed input is a build error.
The ordinary build has no star scene or historical paragraphs.
Add `-PlocalClassicRuntime=true` to the same command for the separate
[Java/GLES source experiment](../../experiments/classic-runtime/README.md).
It writes only under `build/private-classic-runtime/` for app build outputs.
The runtime flag alone is invalid. Compiling the adapter does not provide
a character, infer success or write the package version.

| Replay | Source and expected effect | Outstanding |
| --- | --- | --- |
| Fresh icon/Home, Next, Back, Next, wait 5 s, finish | [L3 StarLayout](../../reference/source/com/mimikko/mimikkoui/feature_launcher_init/view/StarLayout.java), [wave constants](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_init/view/StarLayout$1.smali), [is](../../archived/decoded/res/layout/is.xml), awq.aw, awn. [GuideSky](../../app/src/main/java/org/mimikko/launcher/GuideSky.java) fades in the backdrop; leaving Welcome zooms and starts seven trails then six more. Back to Welcome or Last reverses the zoom and cancels any delayed wave. | Compare first visible frame, cropping, sound, timing and the extra offline escape. |
| M143.1 scroll to end, Back, return and advance | [awh.aV](../../archived/decoded/smali_classes3/def/awh.smali), [er](../../archived/decoded/res/layout/er.xml). [Local staging](../../app/guide-scene.gradle) supplies the pinned document and [native fallback](#historical-agreement-reader). | See the [MuMu comparison](recovery-status.md#welcome-on-offline-mumu) for measured bounds, scroll and animation gaps. |
| Interrupt role request or edit, recreate owner, decline, press Next | [Draft](../../app/src/main/java/org/mimikko/launcher/GuidePresenter.java) carries incomplete fields in Android saved instance state only. No replay of the final timer or saved grant. Recheck the actual role at Next, not callback delivery. [Editor](../../app/src/main/java/org/mimikko/launcher/LauncherInfoEditor.java) can reopen a completed profile from another owner; concurrent editors share a compare/write lock. | Launcher saved-state and P9 wiring integrated from 62703572. Force-stop is not a recreation. |
| M144 missing, failure, retry, offline exit, late result, cold return | [Adapter](../../app/src/main/java/org/mimikko/launcher/ClassicSource.java) binds one cancellable request to Home's process-local generation. Only the same current loaded binding may write version 6. Retry and destruction invalidate old ownership. Enter checks again. | No qualified original runtime in this checkpoint. No original playback or success inferred. |

[verified] JDK 21, `javac --release 8` and JUnit 4.13.2:
GuideDraftTest, GuidePresenterTest, GuidePreparationTest and GuideWelcomeTest
passed 19 tests. The wrong-branch controls reject a reconstructed final timer
and an invalid civil date. Android execution, cold reopen, native visual
comparison, L1 parity and independent combined review NOT_RUN.

### Historical agreement reader

**M143.1, PROVISIONAL.** [AgreementFragment](../../reference/source/def/AgreementFragment.java)
opens one packaged local HTML document. Its actions select Welcome or Career; this is not
a login form. [er](../../archived/decoded/res/layout/er.xml) keeps the title and page
actions outside the scrolling panel. The pinned HTML contains 81 paragraph elements: 74 readable rows, including seven bold section titles,
and seven whitespace-only separators. Standalone and private debug builds use the local
document in an offline WebView with JavaScript disabled. The buttons move the local pager
without recording consent. The external smoke variant omits the document.

If WebView is unavailable, the [native reader](../../app/src/main/java/org/mimikko/launcher/GuideAgreement.java)
puts the historical-use notice before the document, preserves distinct paragraphs and
bold titles, exposes those titles as headings on API 28+, and uses the 8 dp vertical
thumb/track from er (p5/p6). Font scaling, native text metrics, historical notice,
and the deliberate non-consent control labels differ from a WebView. Reuse the adjacent
viewport checks for Back to Welcome and return from Career; nothing is saved on disk.
[Host controls](../../tests/ci/test_guide_agreement.py) exercise plain/private binding,
all section positions, resource boundaries and the actual guide route. With a local
Gradle Groovy runtime (groovy on PATH or MIMIKKO_TEST_GROOVY_JAR), the additional
generation test compares every readable output paragraph and section to the pinned input.
All three reader tests (including actual Groovy 3.0.22 staging), both viewport tests and
three system-Back tests passed on the host. No APK or device was exercised in this slice.
Android rendering, TalkBack, scroll physics and paired official 2.7.6 are NOT_RUN.

### Integrated return routes

[verified] At `547702e7` (C `62703572`, B `7b1d6bf7`) the pinned bootstrap,
API 35 AAPT2 resource link and Java 8-target compile passed. All 454 host
JUnit tests passed with Android stubs. This includes no Android execution.

[unverified] After completing the guide, open Services → local profile,
cancel an edit, then edit through Launcher settings → desktop tools and
verify the change on returning to Services. Repeat without an initialized
profile and verify there is no write. From the tools footer open Notebook,
navigate into a folder and press Back twice; the second Back should return
to tools rather than the general planner. Open the roster, planner, photo
picker (cancel), tint and floating controls in turn. Compare system Back,
process recreation and the persisted values separately. Also repeat
widget cancellation and malformed widget-result handling on the same Home.
These states are outside the four automated entry checkpoints.

### Package and host checks

[verified] Integrated source [86bb416f](https://github.com/Mustayot/Mimikko/commit/86bb416f58f1248edfb39a4fd607648fbef74dc8)
includes the [private staging fix](../../app/classic-runtime.gradle) at
`03ac3908` and [drawer key guard](../../tests/analysis/run-drawer-key-probe.py)
at `a5525d89`. Linux, JDK 21, Gradle 8.11.1, Android SDK 35, strict dependency
verification with a provisioned local mirror, offline with
build and configuration caches disabled:

- `python3 -B tools/build/prepare_home.py` and
  `:app:assembleDebug :app:testDebugUnitTest :app:lintDebug` passed.
  454 tests, none skipped; lint reported 301 warnings and no errors.
  [Home audit](../../tools/verification/home.py) passed on the ordinary APK.
  [Widget return](../../tests/analysis/run-widget-result-probe.py) and drawer
  host probes passed 37 and 15 controls respectively. These use doubles.
- The two private commands above built from empty profile outputs. Signatures
  verified for all three debug APKs. Ordinary had no staged welcome frames,
  preparation cards or sky images. Both private APKs contained 18, 7 and 13
  respectively. Only the runtime profile packaged ClassicGles and the recovered
  closure (69 source descriptors from 50 files, plus two synthetic lambdas in
  DEX). No native libraries, model, motion or voice files in these packages.
- The runtime flag alone, classic with each of the settings-only, fixture or
  proxy flags, classic release and a second requested task all failed as
  required. For successive builds use distinct Gradle project cache directories
  (for example `--project-cache-dir .gradle/checkpoint-classic` for classic).
  With shared task history the ordinary APK was absent after switching profiles.
  Rebuild the desired profile before checking its APK. The
  output paths are separate, but the Android application ID is the same.

[unverified] Build and signature checks do not establish install, first visible
frame, live keyboard focus, cold reopen, original character loading, audio or
2.7.6 parity. In particular the Java/GLES packaging experiment has no qualified
original media pairing. Keep all private outputs local.

### Broad integration freeze

[verified] [605245f8](https://github.com/Mustayot/Mimikko/commit/605245f8187a087d5cdd0460b4a230a323859196)
preserves the reviewed dormant lifecycle changes at `39a33e38` and the earlier
desktop keyboard fix at `a5525d89`. Cold M144 now shows the existing availability
caption during the pending check. An existing guide panel stays in place until
the timed reveal or a result arrives. The
[exact transition probe](../../tests/ci/test_preparation_entry.py) passed and
failed before the caption was added. The profile editor does not recover
unsaved edits after owner recreation.

One broad offline build on Linux (JDK 21, SDK 35, Gradle 8.11.1, locked Maven
inputs, separate project caches) passed ordinary assembly, all 462 JVM tests
and Android lint (301 warnings, 0 errors); private Classic and private runtime
also assembled from empty profile outputs. All three debug signatures verified.
The ordinary APK passed the Home audit; the 18 welcome frames, seven feature
cards, 13 sky images, source drawers and historical agreement remained private.
The runtime-only APK again contained the recovered closure and adapter but
no original media or native libraries. Two stage tests, 15 key-routing controls
and 37 widget-result controls passed. Omitting `drawable/gr.xml` in a disposable
control rejected Classic while the earlier Settings-only build still passed
without the optional drawer art. Locked archived inputs and tracked-file hygiene
passed. No device or paired-reference run was performed.

### Replay drift review on draft #171

[verified, hosted] [Quality 49525695499](https://github.com/Mustayot/Mimikko/actions/runs/49525695499)
sampled icon, Back, icon and cold against L1 on `5a9c9972`. All three tracks
had the app in front at every checkpoint. Both candidate and base differed
from L1 in both pixel and UI fields at all four checkpoints. The four *new*
entries were unmatched UI changes relative to base, not four controls lost.
The run reported no matched-control or matched-region losses. It published
no raw replay artifact; the changed nodes are not identified by the log.

[verified, source and host] The ordinary guide's direct content root was
replaced by a wrapper even when original art was disabled. Keep the direct
root again when the local Classic scene is off; keep the Classic guide's sky
behind the foreground root and exclude sky from direct preparation entry.
The exact-method host controls exercise both profiles without changing the
[replay comparator](../../tools/verification/classic_parity.py). The
[ordinary repository tests](../../tests/ci/test_my_assistant_entry.py) now also
exercise local-only P9 routing and Home voice ownership instead of requiring
a stale settings-loop or brace shape.

[unverified] The reverted wrapper is a source-proven difference at the entry
surface, not proof it explains all four observed UI changes. A fresh paired
run is still required on the reviewed repair to identify any remaining drift.
No earlier difference is reclassified, accepted or masked.

## Replay matrix

Use [separate reference passes](../development/build-and-test.md#isolated-reference-passes) with a synthetic profile, fixed date (2024-02-29), offline, portrait zh-CN, no account. Start with a disposable API 28 x86 image supporting 32-bit applications and a known working fallback Home. Repeat candidate on API 29+ (role) and API 35 (insets, gesture Back), en and rotated layouts. Restore clean state between tracks, not between steps of one journey. Capture timestamps, focus, frames, final role, writes and cold state privately. Do not infer timing tolerances before repeated L1 measurements.

The middle column is L3 static [verified], not an L1 observation. The last column is expected from source, not an Android result. D means `smali_classes3/def`; G is `com/mimikko/mimikkoui/feature_launcher_init/activity`. See [method aliases](../../data/mappings/symbols/launcher.json), [trace and source ranges](core-screen-parity.md#guide-and-preparation). Every row needs L1 identity, independent resource joins, execution and matched retest under #31.

| Key and input | L3 branch / unqualified layout | Candidate effect and persisted state |
| --- | --- | --- |
| M46, M56: icon vs direct HOME; repeat while open | MimikkoStartActivity.onCreate, launcher3/customization/c.aiL()Z; false or missing initialization takes precedence over version | Icon MAIN/LAUNCHER tries only Mimikko’s HOME filter, then its explicit launcher once if needed. Its resume owns one dialog. The separate setup entry remains recoverable; no role request on icon launch. Existing workspaces without the new flag can see the guide; no layout reseed or legacy import. |
| M143.0: swipe, Back, wait, Next | GuideActivity.acZ()V, onBackPressed()V, D awq.adm()V; b0, ez | No page swipe. Back at 0 stays. Reveal Next after 720 + 1200 + 700 ms, fade 700 ms. Other Back steps return one page except at 7. No draft writes. |
| M143.1: decline or advance | awh, er; local agreement HTML | Back → [retained welcome](#return-to-welcome). Text explicitly identifies unavailable terms. Next → 2, no consent recorded. |
| M143.2–3: choose each occupation; revisit date | awk, awj; et, es | Student initially; OFFICE or SOHO follows radio order. Wheel or editable spinner, today initially, 1900 through current year. Back retains choices only in this presenter. |
| M143.4: edit, Back and revisit; spaces, 8 and 9 UTF-16 units | awo.av(Object), ex; awf$m.text_luancher_name → a8k, h9 date format | Limit before trim. Submit empty twice: [replace the short toast](#empty-name-feedback); same field, no write. Correct it: advance to M143.5 with trimmed name in memory only. Unconfirmed edits reset. On clean zh-CN and non-Chinese profiles, compare the four-unit [initial name](#initial-name), cursor and confirmation. Repeat on v19 separately with its longer default. |
| M143.5–6: decline; request then cancel or grant; revisit both unchanged and changed | awp.au(Object), cZ(Z)V, awl.ZQ()V; ey, eu | Set initially checked. First request only on explicit Next. Return does not advance or grant by itself; press Next again. Confirmation displays and adopts resolved status. Revisiting asks only for a changed choice. System settings for change away, older API or unavailable role. Both launch for result with a reserved code; unrelated Launcher3 results are not consumed. No forced default. |
| M143.7: interrupt at 4999 ms vs wait at least 5000 ms | awn.adl()V, awr.x(Runnable), ads()V, aws; ew | Back stays; destruction or explicit offline exit cancels pending work. Background alone does not cancel. One private preference edit applies name, career, birthday and initialized flag in order. No role, package or draft stored here. Inspect process loss before and after asynchronous disk flush separately. |
| M144: retry, interrupt, offline exit, launch an app, return, cold reopen | NewFeaturesActivity$1 callbacks, cY(Z)V; az; servant_library/utils/b.fA,fB | Missing pair → unavailable with Retry and offline exit, never fake progress or success. Retry rechecks the same absent capability. Exit dismisses for this Launcher instance, not permanently. Same instance stays usable. New instance checks guide then preparation again. No package version written. |

### Why cold return can check again

[verified, L3 static] [M56 c.aiL](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/c.java#L198)
starts the guide first if uninitialized; otherwise a failed version preparation
check routes to M144 again. [M144](../../reference/source/com/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity.java)
consumes Back, binds Enter to the completion branch, and exposes Retry on
failure without a demonstrated retry subscription. The explicit local
offline exit remains a candidate compatibility action on the same launcher
instance in both ordinary and isolated Classic builds. A cold owner still
checks readiness; no persisted offline skip, success flag or package
version is inferred from the available source. Installed cold return and
L1 pairing remain NOT_RUN.

## Terminal guide handoff while Home is paused

**PROVISIONAL M143.7 → M144, #40.** The [L3 terminal callback](../../reference/source/def/LastFragment.java)
saves and closes the guide; [MimikkoLauncher.onStart/onResume](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.java)
then run the [entry check](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/c.java).
In the maintained single-Activity route, the five-second terminal timer still commits the profile
in the background, but it no longer mounts preparation or asks the source while Launcher is paused.
The same owner's next resume rechecks the current package and starts M144 once if needed.
When Launcher is already resumed, the ordinary handoff remains immediate. Destroying the owner
retires the pending handoff; a new owner independently checks the persisted profile.

**Maintained saved-state compatibility, not an observed original rotation result:** If Android
recreates the owner on the terminal page *before* that write, the saved instance state retains
the name, career and birthday at the confirmation summary. Home ownership is resampled. The
user must confirm again for a fresh five-second timer. A raw terminal page cannot be restored;
an already initialized profile takes precedence over an older summary. With no saved instance
state and no initialized profile, first run still starts at Welcome. This does not persist
a new checkpoint to disk or grant role/content readiness. Host coverage:
[terminal handoff probe](../../tests/analysis/GuideHandoffProbe.java.in); Android recreation
and paired 2.7.6 comparison NOT_RUN.

| Replay | Maintained effect |
| --- | --- |
| Background on the terminal page before 5 s, then let the timer fire | Save the profile once. Do not start preparation or write package readiness while paused. |
| Resume the same owner and current original readiness is unavailable | Mount the existing preparation panel once; retain Retry and explicit offline exit. |
| Resume and a current original package already meets the existing gate | Return to Home; neither check nor timer synthesizes readiness. A stale version alone still leads to M144. |
| Leave offline or destroy the owner before the deadline | Cancel the guide timer, with no profile or package write. If destroyed after commit, the new owner reads the profile and checks preparation normally. |

The [host probe](../../tests/ci/test_preparation_entry.py) drives the actual guide timer, resume,
pause and disposal methods with an Activity double. It checks 4,999/5,000 ms, exactly one
handoff, current rather than cached readiness and cancellation of an already-running attempt.
Installed Android lifecycle ordering, background timer scheduling and paired official 2.7.6 are **NOT_RUN**.

### Acknowledge the confirmed profile before handoff

**PROVISIONAL M143.7 → M144, #40.** The [L3 terminal
callback](../../reference/source/def/LastFragment.java#L46-L63) writes the
name, career and birthday and then initialization via
[the presenter](../../reference/source/def/GuidePresenter.java#L84-L89)
before returning to the launcher. That ordering is a source finding, not
an observation of old Android disk behavior.

At exact merged `aef84a1e`, the maintained terminal callback entered
Preparation even when a preferences test double updated Android's
in-process map but rejected the disk write. First run now advances the
same profile batch only on acknowledged persistence. During a write or
after failure, neither another Guide entry nor the local profile reader
can use an unacknowledged initialization from the same preferences.
Failure attempts to restore the four previous values (including their
absence and types); the same-process gate remains closed even if rollback
also fails. This keeps the existing name, career, birthday and
initialization keys and adds no persisted flags. The once-per-confirmation
write does not alter Home role, package readiness, consent controls or
the terminal countdown.

The same owner retains the confirmed data and returns to the existing
Confirmation with a local save error only when the exact Guide dialog and
pager are still showing, attached, focused, and resumed. The current
Guide focus and resume callbacks can present it once in either order;
dismissal, replacement or detachment cannot transfer it to another
surface. Nothing automatically retries a failed write. A new explicit
confirmation starts the existing five-second timer; a cold failed attempt
uses the prior disk state.

The [host control](../../tests/ci/test_guide_durable_completion.py) runs
the actual terminal callbacks, GuidePresenter, GuideProfile and the
local reader. It checks the failing-memory observation, failed rollback,
both focus/resume orderings, covered and retired Guide windows, exact
fields, bounded retry and successful cold state in a storage double. It
does not induce a real Android disk failure. The existing candidate-only **first-run** job can verify the
normal offline profile → M144 entry and cold Preparation return without
changing the Home role. It does not exercise forced write faults or
official 2.7.6. Device and paired acceptance remain **NOT_RUN** for this
checkpoint until an exact candidate run is recorded.

## Keyboard Back in the name and profile editors

M143.4's [name field](../../archived/decoded/smali_classes3/def/awo.smali) advances on
explicit Next; [M188](launcher-user-info.md#evidence-and-limits) prompts on leaving a
changed profile. These are *application* Back actions, not keyboard dismissal actions.
Registering both dialog callbacks at overlay priority could pop the guide or prompt to
discard a profile while dismissing the input method. Both now use the platform dialog's
existing `onBackPressed` fallback. [Android 13 Dialog](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-13.0.0_r1/core/java/android/app/Dialog.java)
registers it before the IME at default priority; [Android 14 Dialog](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-14.0.0_r1/core/java/android/app/Dialog.java)
uses the system fallback. The explicit navigation and Save/Cancel buttons have not changed.

The [first-run replay](../../tools/verification/first_run_fixture.py) checks that Back
with the keyboard visible keeps the same name field and its edited text before proceeding.
Host controls reject a simulated jump to Birthday there; the native guide travel tests
exercise Back after it reaches the dialog. On device, also retest M188 with a dirty name:
one Back should hide the keyboard and preserve the draft, and a subsequent Back should
offer Save/Discard. Installed IME interaction and paired official 2.7.6 remain **NOT_RUN**.

## Guide navigation click timing

**PROVISIONAL M143, #40.** [Code](https://github.com/Mustayot/Mimikko/commit/42646a2953b241bfb8a735455c8924b79f8f4eb3) on [01429b0](https://github.com/Mustayot/Mimikko/commit/01429b0543dd433afabdc61332947924f07dfc10). [verified] L3 [awi.kg(I)](../../archived/decoded/smali_classes3/def/awi.smali#L329) dispatches into [l(Integer)](../../archived/decoded/smali_classes3/def/awi.smali#L105) and [awi.aX(View)](../../archived/decoded/smali_classes3/def/awi.smali#L222) into [aY(View)](../../archived/decoded/smali_classes3/def/awi.smali#L59). Each wraps one view's click source with throttleFirst(1000 ms). The [name](../../archived/decoded/smali_classes3/def/awo.smali#L168), [agreement](../../archived/decoded/smali_classes3/def/awh.smali#L34) and [role](../../archived/decoded/smali_classes3/def/awp.smali#L52) bindings use these routes. This does not impose one window across the page or on hardware/system Back.

[verified, L3 static] [GuideActivity](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity.smali#L352) uses [awg, a FragmentPagerAdapter](../../archived/decoded/smali_classes3/def/awg.smali), with the support ViewPager's [default one-neighbor retention](../../archived/decoded/smali/android/support/v4/view/ViewPager.smali#L41).

[verified, candidate source and host] [FirstRun.navigation](../../app/src/main/java/org/mimikko/launcher/FirstRun.java) retains [separate Next and Back timing](../../app/src/main/java/org/mimikko/launcher/GuideClickGate.java) for the current page and its immediate neighbors, even when it rebuilds the buttons. Accept the first click, drop repeats less than 1000 ms after the last accepted click, and do not move the threshold on dropped clicks. Off-range pages, preparation and disposal retire those windows. Old, detached and busy controls do not consume a window. System Back, M144 Retry/Enter, role resolution, save timing and offline exit remain outside this timing. No clock is persisted.

Android and paired official 2.7.6: NOT_RUN. The host boundaries do not establish reachability during real transitions. Compare quick returns at non-default animation scales, stale input during transitions, picker cancellation and explicit next, and background/rotation; uptime replaces the legacy scheduler.

| Replay input | Candidate source expectation |
| --- | --- |
| Blank name: click Next at 0, 999 and 1000 ms | Empty-name response at 0 and 1000 only; name stays open and no write. |
| Blank name: click Next then press Back within 1000 ms | Separate Back button and system Back remain available; return to date. |
| Revisit the name from the adjacent page before its Next window closes | Next still observes the earlier window; Back remains independent. Compare with threshold-open and more-than-one-page-away controls. |
| Role picker returns to the same binding within 1000 ms | A repeated Next before the window closes is ignored; a later Next follows the ordinary live-role check. |

[verified] API 35 stub compile and 40 JUnit host checks passed. Removing the window in a scratch copy failed both [targeted controls](../../app/src/test/java/org/mimikko/launcher/GuideClickGateTest.java); 11 Classic replay host checks passed. [unverified] Actual touch/keyboard activation and L1/candidate Android comparison NOT_RUN. The existing M46 Back checkpoint does not press an on-screen guide button.

## Adjacent first-run reading position

**PROVISIONAL M143, #40.** The checked-in [GuideActivity](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity.smali#L352) mounts the swipe-less pager with [a FragmentPagerAdapter](../../archived/decoded/smali_classes3/def/awg.smali) and the support pager's default one-neighbor view retention. The [agreement fragment](../../archived/decoded/smali_classes3/def/awh.smali) loads the reader on view creation, not on every adjacent click. The former native port recreated visible scroll views on every Back or Next.

[FirstRun](../../app/src/main/java/org/mimikko/launcher/FirstRun.java) now retains the ordinary page scroller, and the existing Classic agreement reader when present, for the mounted guide and immediate neighbors only. It restores into the exact new attached viewport after layout and clamps to measured content; it cannot apply an old view's callback, capture an unlaid initial zero, or carry a position across a wider jump, terminal page, preparation, disposal or recreation. No terms, consent, Home role, profile or saved draft behavior changes.

Host: exact native binding with synthetic long, short, detached and retired views; 2 viewport and 5 existing preparation checks passed. Full FirstRun Java SDK 35 slice passed with temporary resource, preparation factory and unchanged carousel seams. Actual Android scrolling, focus/TalkBack, and paired official 2.7.6: NOT_RUN.

## System Back during guide travel

**PROVISIONAL M143, #40.** [GuideActivity.onBackPressed](../../reference/source/com/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity.java#L151-L157) retreats from the pager's selected target, including during a transition, except on Welcome and the terminal page. The [support pager](../../archived/decoded/smali/android/support/v4/view/ViewPager.smali#L9120-L9166) uses the active scroller's sampled or starting coordinate before aborting it. The [custom scroller](../../archived/decoded/smali_classes3/def/awv.smali) and GuideActivity establish a new linear 800 ms run if travel remains.

Both ordinary system Back bindings now retarget the existing guide from its last drawn page coordinate. The current logical step changes once per eligible system Back even if an earlier step was still moving. Retired transitions cannot update the new layer, and intermediate layers along a rapid retreat are drawing-only until the current view settles. No other page can receive controls or accessibility focus from those layers. A zero-distance retreat settles immediately. Detach retires travel; preparation, terminal and Welcome boundaries remain distinct. The on-screen Back throttle/busy gate, consent, role behavior and the guide's adjacent-only reader/outer offsets are unchanged.

Host checks exercise the exact native callback and frame methods with synthetic animator and viewport doubles: interrupt and repeat, linear continuity, zero distance, stale and detached frames, nested Agreement return, Welcome/terminal and preparation, plus existing viewport/preparation probes. Scoped Android API 35 Java compile covers the whole changed FirstRun and actual guide sources with resource and unchanged preparation seams. Installed Back delivery, gesture/accessibility behavior and paired official 2.7.6 remain NOT_RUN.

## Method recovery

- [verified] `reference/source-index.tsv` identifies `def/WelcomeFragment.java` as `Ldef/awq;`. The Java delay multiplies by an unresolved `r0.getNumberOfFrames()`. [Smali lines 283–336](../../archived/decoded/smali_classes3/def/awq.smali#L283) retain the drawable in v0 after start. The [welcome layout](../../archived/decoded/res/layout/ez.xml) references [qk](../../archived/decoded/res/drawable/qk.xml), 18 entries; `awf$j.guide_logo_duration` → 0x7f0b0027 → `ac` → 40 ms. [Fade](../../archived/decoded/res/anim/a2.xml) uses `ab` (700 ms). Recovered the multiplication in [GuidePresenter](../../app/src/main/java/org/mimikko/launcher/GuidePresenter.java), not a new arbitrary timeout. The normal build retains its text fallback. See [local Welcome resources](#local-welcome-resources) for the debug comparison.
- [verified] Recovered `L` + G + `/GuideActivity;->a(Landroid/view/View;F)V` from the [indexed Java](../../reference/source/com/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity.java) against [Smali lines 50–146](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity.smali#L50). The maintained overlay starts with no horizontal movement, hence no pager translation to cancel. Both endpoints have zero alpha, but −0.5 is visible and +0.5 invisible. Linear 800 ms animation, no private scroller reflection. Additional joins: `awf$l` → [public.xml](../../archived/decoded/res/values/public.xml) → 0x7f0d003e–003f and 00ca–00d2 (skip 00ce). Checked default layouts only, not all qualified variants.
- [verified] `Ldef/aws;->a(Ldef/yw;)V` stores a Career-typed preference; [Java](../../reference/source/def/LauncherInitMaster.java) incorrectly casts STUDENT to String. [Smali](../../archived/decoded/smali_classes3/def/aws.smali) and [Career](../../reference/source/com/mimikko/common/config/enums/Career.java) support the typed default. [GuideProfile](../../app/src/main/java/org/mimikko/launcher/GuideProfile.java) serializes the enum name with the other fields rather than importing the obsolete preference stack. [FirstRun](../../app/src/main/java/org/mimikko/launcher/FirstRun.java) uses lifecycle cancellation instead of removing the launcher task.
- [verified] [Preparation](../../app/src/main/java/org/mimikko/launcher/Preparation.java) separates indeterminate, numeric, failure, cancellation, missing input and verified completion. Terminal callbacks cannot reopen an attempt. Only the test supplies success. L3 Retry visibility is established, not its activation. See [local preparation preview](#local-preparation-preview) for the recovered carousel; original loading, progress, playback and destination handoff remain untested and missing. #41 needs a permitted variant and use scope; #32 a permitted matching runtime and isolated comparison; #11 a verified loader. The [qualification record](character-qualification.md) still applies. No legacy service call or fixture counts as package readiness.
- [verified] No license to copy the vendor application was inferred. These are typed behavioral repairs and ports of the specific decisions, not verbatim source, legacy resources or a recompiled vendor module. Eleven inferred aliases only; no renaming across DEX, serialized fields, reflection or JNI.

### Icon entry and recovery

**PROVISIONAL M46.** L3 [MimikkoStartActivity.onCreate](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/MimikkoStartActivity.smali#L40) normally calls [b.cq → y](../../archived/decoded/smali/com/mimikko/common/utils/b.smali#L897). The helper sends MAIN/HOME limited to its own package; if that fails, it sends MAIN to the exact launcher activity. Both use NEW_TASK and RESET_TASK_IF_NEEDED. The separate historical device branch [detects older OEM restrictions](../../archived/decoded/smali_classes3/def/avq.smali#L1201) and uses a background PendingIntent adapter. The candidate does not revive that adapter, mock a default role, use finishAffinity, or forward the incoming intent or legacy page extra.

[HomeEntry](../../app/src/main/java/org/mimikko/launcher/HomeEntry.java) applies the scoped request and one explicit fallback to the launcher icon and the existing Setup **Enter Home** action. The previous icon used only the explicit activity; the recovery button's unscoped HOME request could open another launcher when Mimikko was not the default. If both local attempts from the icon fail, leave setup visible. If the user presses Enter there and both attempts fail, keep the existing Home settings recovery. The separate role-request path still requires a tap and still reads the actual system result on resume.

| Probe | Candidate contract |
| --- | --- |
| Explicit launcher icon, with or without the Home role | One same-package MAIN/HOME request on success. No incoming extras, external Home package or role request. |
| Android rejects the package-specific filter | One exact Launcher MAIN fallback, with the same task flags. If it also fails, remain in setup. |
| Open setup directly, refuse the role, or open on API 27 without a role API | No automatic handoff. Refusal does not re-request. A later explicit Enter opens Mimikko instead of resolving to another default Home. |

A synthetic dispatch probe runs the actual SetupActivity and HomeEntry with recording Android doubles. Six of seven cases reproduce failures before the port and all seven pass with it. [The JUnit branch tests](../../app/src/test/java/org/mimikko/launcher/HomeEntryTest.java) cover successful short-circuit, explicit fallback, total failure and an unexpected exception. Java 8 compilation against Android API 35 and 42 related guide, role and entry JVM tests passed. Removing package scope, the explicit fallback or the task-reset flag failed the corresponding dispatch controls. No real task stack, OEM behavior or default Home change is established. The [Classic replay](../development/classic-replay.md) compares fresh M46 icon, Back, re-entry and cold-open snapshots; keep its current reference and expectations unchanged. Replay does not compare injected handler failures or the real Home chooser. Those interactions remain Android NOT_RUN.

### Keep Home in place while the guide owns re-entry

**PROVISIONAL M56 → M143/M144, #40/#18.** In L3,
[MimikkoLauncher.onNewIntent](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.smali#L2921)
returns before stock Home handling while [task/b.fJ](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/task/b.smali#L1073)
resolves the guide to the receiving launcher. Returning to the same launcher
with its Guide or preparation window showing no longer resets the workspace,
drawer or widgets underneath it. This holds while Android covers the same
window, but not after the mount is detached, dismissed or replaced. A queued
ordinary Home snap rechecks this ownership before it moves a page. Android
still receives the intent; non-MAIN shortcut pinning and normal Home after
closing the guide keep their existing routes. No profile, role or preparation
receipt changes.

[Native host replay](../../tests/analysis/run-home-intent-return-probe.py)
runs the patched Launcher method after materializing the pinned Launcher3
source. The preceding tree failed the covered same-activity return; the
candidate passed all 71 checks using Android doubles. This does not sample
Android Home-key delivery, picker return or the official 2.7.6 UI; those
comparisons remain **NOT_RUN**.

### Return to welcome

**PROVISIONAL M143.0–2, #40.** [Code](https://github.com/Mustayot/Mimikko/commit/39cd7feb16ebf88fb2bafc533b146805c7b6c77f) on [237a443](https://github.com/Mustayot/Mimikko/commit/237a44378e83a0343be9b0fedc50805a0bf5b117). [verified] L3 static: [WelcomeFragment](../../reference/source/def/WelcomeFragment.java) and [awq.aV(View)](../../archived/decoded/smali_classes3/def/awq.smali#L185) start adm() on view creation. [setUserVisibleHint(Z)](../../archived/decoded/smali_classes3/def/awq.smali#L338) calls ki(1) and adb(), not adm(). [GuideActivity.aca](../../reference/source/com/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity.java) uses [awg](../../archived/decoded/smali_classes3/def/awg.smali). The [pager](../../archived/decoded/smali/android/support/v4/view/ViewPager.smali#L7577) keeps [one neighbor](../../archived/decoded/smali/android/support/v4/view/ViewPager.smali#L410) and can [detach](../../archived/decoded/smali/android/support/v4/app/FragmentPagerAdapter.smali#L101) farther pages after filling the width. The [page width](../../archived/decoded/smali/android/support/v4/view/PagerAdapter.smali#L127) is 1.0. [reported] [L1 static](classic-reference.md#first-run-resource-comparison) confirms default layouts, not callbacks or retention.

[inferred] The preceding branch predicts retention at Agreement and detachment at Career for full-width pages without extra horizontal pager padding. [verified] [GuideWelcome](../../app/src/main/java/org/mimikko/launcher/GuideWelcome.java) tracks view age without retaining the view. [FirstRun](../../app/src/main/java/org/mimikko/launcher/FirstRun.java) seeks the lift and Next fade when rebuilding the controls. No draft or disk write.

| Input | Expected from candidate code, not Android observation |
| --- | --- |
| Clean icon → Welcome → Next → Agreement → Back, repeat | Fresh reveal starts at 2620 ms nominal. Back keeps the lifted title at y=130 px and does not impose another intro delay. Normal page transition still applies. |
| Career → Back → Agreement → Back | Entering Career drops the old clock. Returning to Agreement starts a new one. At 800 ms the lift is 80 ms in and Next has 1820 ms left. Wait 3320 ms on Agreement instead and both stages have settled. |

[verified] Host: [GuideWelcomeTest](../../app/src/test/java/org/mimikko/launcher/GuideWelcomeTest.java) exercises these presenter paths. Java 8 source/target against API 35 stubs with a local R double; 41 JUnit 4.13.2 checks passed (`Guide*`, BirthdayWheel and HomeChoice). Resetting the clock on every page in a scratch mutation failed both Back tests. [unverified] The nominal uptime schedule is not an observation of the original animation callbacks. Replay fast and slow Back with real page padding, duration scales, interruption and recreation. L1 and candidate Android comparison NOT_RUN; Classic M46 Back does not navigate through Agreement. No original logo, version art or star layer restored.

### Welcome lift anchor

**PROVISIONAL M143.0, #40/#33.** [Classic replay at #314](https://github.com/Mustayot/Mimikko/actions/runs/51511490372/job/159193729259)
recognized Welcome in all four official and current candidate checkpoints. That is
observable surface identity only, not a sampled title trajectory, completed guide, or pixel match.

The [checked L1/L3 layout](classic-reference.md#first-run-resource-comparison)
uses [ez](../../archived/decoded/res/layout/ez.xml): center the 150 dp logo slot
and place the existing Next 60 dp from the page bottom. The [L3 lift](../../archived/decoded/smali_classes3/def/awq.smali#L67)
targets y=130 **pixels** after the original frame span. The candidate previously
captured the current top when arming a property animator. An attached but unlaid
view could start with top=0; an existing view's center could also move during a reflow.
The old translation would then end at 130 plus the change in the layout top.

The existing native [Welcome route](../../app/src/main/java/org/mimikko/launcher/FirstRun.java)
now applies the same decelerated lift fraction to the live laid-out top. A first
layout or resize keeps that fraction, including the absolute endpoint after the
lift. Detachment retires the old layout listener and animator. The 150 dp slot,
60 dp Next margin, scroll fallback, reveal timeline, action ownership, and
distinction between the ordinary title and opt-in original art are unchanged.

The [host control](../../tests/ci/test_welcome_anchor.py) exercises the actual
production binding before first layout, during the same lift after reflow, at a
settled reflow and after detachment. It checks normal motion and a short viewport
without device interaction. Stable geometry on physical Android and paired
pixel comparison remain **NOT_RUN**. Reflow behavior itself is a maintained
compatibility correction, not a claim about original multi-window support.

### Local Welcome resources

**PROVISIONAL #40, M143.0.** The [local adapter](../../app/local-guide-art.gradle) runs under the existing offline settings-art build guard. It stages only the pinned `ez` group, `qk`, 18 xxhdpi images and the `m5` version vector from the frozen L3 reference into a temporary debug resource root. It maps the logo and version views to two scoped framework IDs and supplies the accessibility name from the candidate. The standard build keeps the existing programmatic TextView and measurement calls. Only the isolated debug overlay sets `guide_original_welcome` true. The [placeholder layout](../../app/src/main/res/layout/guide_welcome.xml) reserves the opt-in resource ID and is not inflated by the ordinary path.

```sh
./gradlew --offline --no-daemon --no-build-cache --no-configuration-cache --dependency-verification strict -PlocalSettingsArt=true :app:assembleDebug
```

Use a provisioned checkout and the isolated API 28 profile. From clean icon entry verify the 150 dp logo slot and one-shot frame order (40 ms per frame). At 720 ms the group starts the existing 1200 ms lift to y=130 px. The 100 × 20 dp version view starts fading at 1920 ms and Next starts at 2620 ms. Next → Agreement → Back retains the end frame. Going through Career starts a new clock on returning to Agreement. [GuideWelcomeTest](../../app/src/test/java/org/mimikko/launcher/GuideWelcomeTest.java) exercises frame boundaries and return timing. The candidate seeks by elapsed uptime rather than replaying missed frames. Inspect actual pacing and clipping on short screens; no L1 paired timing, sound, backdrop, button artwork or consent behavior is established.

### Local navigation art

**PROVISIONAL, #40.** Uses the same local Welcome resource guard and build command. [hv](../../archived/decoded/res/layout/hv.xml) gives the 50 × 17 dp label slot, 20 × 20 dp active arrow and 10 dp gap. Welcome uses m3; Career, Birthday, Name and Default use m0/m3; Confirm uses m4/m1. The hidden opposite arrow has no slot. e2/eb supply the arrow images. The local adapter reads the pinned vector bytes directly. Native Button text, action, focus and hit region remain; the opt-in only changes how the button draws its content and preserves each vector's aspect ratio. Agreement and Last are deliberately unchanged, and this does not make any claim about original consent.

A local Gradle 8.11.1 script harness, Android 35 resource link and Java 8 source/target compile passed for both standard and overlaid guide sources. In the linked standard table the guard was false and the six artwork XML entries were absent; with the overlay the guard was true and all six compiled vector files were present. The scoped timing/navigation JUnit checks passed (six per configuration). This is not a full opt-in launcher build or an installed comparison. Recheck the ordinary Classic trace and locally inspect xhdpi/large-font readout, TalkBack, Back, and disabled role-return controls. L1 nav art, consent semantics and visual parity remain unverified.

### Initial name

[verified, static] [#51's full-checkout check](https://github.com/Mustayot/Mimikko/actions/runs/49081894863/job/150978635177) found a single unqualified a8k in each APK. Official 2.7.6 uses the four-unit public product name; v19's nine-unit override was incorrectly used for zh-CN at [341f109](https://github.com/Mustayot/Mimikko/commit/341f1099ac526bfaa8769dded7ca5f1d2d48eefd). The [unqualified candidate resource](../../app/src/main/res/values/strings.xml) now uses that same name without a locale override. Previously only zh-CN used the official value; other locales seeded the independently translated name, which could be confirmed and saved. Guide labels and the launcher title remain localized. [FirstRun](../../app/src/main/java/org/mimikko/launcher/FirstRun.java) loads the seed into the presenter and still filters the editable value to eight UTF-16 units before trimming. No migration or existing-profile overwrite.

[Host regressions](../../app/src/test/java/org/mimikko/launcher/GuideInitialNameTest.java) check that no qualified XML overrides the seed and exercise accepting or replacing it, Back, confirmation and delayed save. Compare actual resource resolution in both locales, keyboard edits, cursor and post-restart state separately. Android NOT_RUN.

### Empty name feedback

[verified] [Code](https://github.com/Mustayot/Mimikko/commit/34a59efd9ee32dc5f02324e73ab032ea158ac805) on [main and L3 inputs](https://github.com/Mustayot/Mimikko/commit/818edfe16768b3086f10c0a56ee8beceb5940d8a). The existing `validateLauncherName` alias points to D [awo.av(Object)](../../archived/decoded/smali_classes3/def/awo.smali#L29), lines 29–90. Empty after trim calls G [GuideActivity.fB(String)](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity.smali#L419) and returns before fC and page 5. D [awf$m](../../archived/decoded/smali_classes3/def/awf$m.smali) msg_luancher_name → 0x7f1202ec → [tl](../../archived/decoded/res/values/public.xml). [ToastUtils](../../reference/source/def/ToastUtils.java) matches D [bht](../../archived/decoded/smali_classes3/def/bht.smali#L153): ad(Context,String) → b(Context,CharSequence) → a(Context,CharSequence,int), lines 202, 236–250 and 153–198. Cancel and release the prior toast, use application context and duration 0, show and retain. [FirstRun](../../app/src/main/java/org/mimikko/launcher/FirstRun.java) keeps only this guide's toast and cancels it on disposal instead of retaining a process singleton. Local `guide_empty` wording, not original text.

[verified] Targeted host suite below: 24 tests passed (OpenJDK 21, Java 8 source/target, API 35 stubs, R double, JUnit 4.13.2). Trimming before clipping failed two. A separate scratch probe called FirstRun.advance with a recording Toast double: make/show, cancel then make/show, no new toast on correction, cancel once on disposal. Both the old inline error and an omitted cancellation failed the probe. Android, including keyboard, focus, RTL and landscape behavior, NOT_RUN. Compare actual timing, visibility and repeated taps separately on L1, L3 and candidate.

### Android role contract

Android [requires a for-result launch](https://developer.android.com/reference/android/app/role/RoleManager#createRequestRoleIntent(java.lang.String)); [PermissionController](https://android.googlesource.com/platform/packages/modules/Permission/+/5e9f18aad4fd5167abadffd9d67fb90f90d45b3c/PermissionController/src/com/android/permissioncontroller/role/ui/RequestRoleActivity.java#72) uses the calling package. The guide waits for request 46, which Launcher3 consumes before touching widget or shortcut results. Success, refusal and Settings return release the pending state without assuming a grant. The next explicit Next reads the actual role. This corrects the earlier provisional launch, which did not request a result.

### Recover from unavailable Android Home settings

**PROVISIONAL M143.5 → M318, #40/#33.** L3 [M318's controller](../../reference/source/com/mimikko/mimikkoui/desktopresolver/guide/activity/a.java)
builds ordered Select Mimikko and Return-to-Home instructions; the [builder](../../reference/source/def/GuideViewBuilder.java)
renders them as two rows. Resource 0x7f1203e1 (a08) labels selection and
0x7f120297 (ra) tells the user to return to the desktop. The original floating
OEM surface and its delayed launch are not copied.

If the explicit guide action cannot open either the native role request or
Home settings, the candidate shows these steps in its own dialog instead of
giving only a toast. If changing away from Mimikko, the steps name the other
launcher's selection rather than instructing the user to choose Mimikko. Only
an explicit tap opens Android Default apps (or general Settings if unavailable).
Both denied leaves the message and Skip available. Back returns to the same
question and permits another attempt. Skip or Next after a real external
return reads the current system role before confirmation. The local sheet is
not an external round trip and is not restored on recreation; an old callback
cannot consume a new sheet. No overlay, default assignment, provider, extra
permission, role result inference or readiness write.

The [host replay](../../tests/ci/test_guide_home_recovery.py) drives the actual
request, button and result callbacks against Android doubles. A queued Next
from a paused, covered or retired guide is rejected before its click timer,
so an eligible foreground Next can still open Settings or advance. Installed
Default apps, OEM activity results, foreground and focus timing, TalkBack
and paired official 2.7.6 remain NOT_RUN.

### Post-preparation default-Home reminder

**PROVISIONAL #40/#17, M56 → default-Home guide.** The archived
[MimikkoLauncher.onStart](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.java#L169-L175)
runs its startup delegates only after initialization and the package-version gate.
[The original role sheet service](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService.java#L48-L126)
asks only if another app holds Home, the user has not selected Never, and the
current local day has not been recorded. Its [ed layout](../../archived/decoded/res/layout/ed.xml)
has the prompt, Set, Never and direct instructions at the bottom of the original
card. Back records the current day; Help is not a refusal. The parked launcher
returns through the app-owned sheet, not a background platform role request.
The [paired startup record](recovery-status.md#welcome-on-offline-mumu) observed
the official Home prompt after M144; it does not establish date or refusal behavior.

The maintained Launcher checks this after resume, native focus and the model bind,
only on an owned, ready desktop after the existing package and live preparation
checks. Initialization, a still-mounted guide, a declined agreement, a previous
receipt without a live qualified original, and the offline exit are not evidence
that preparation finished. Only explicit Set calls the existing Android Home
role/settings route; a cancellation is not a role grant. Back suppresses today's
visit, Never suppresses future visits, and Help opens the existing local topic.
A covered or retired window cannot launch a picker. Every action, including
Back, rechecks the same prepared FirstRun visit even when renderer failure has
left the sheet focused. Lost preparation retires that sheet without a date,
preference change, or external navigation. Programmatic dismissal does not
record a user choice. The M150 Settings banner remains separate. There is
no notification access request, silent role assignment or package/profile write.

The existing isolated settings-art profile stages exact archived `wm.png` by
digest; ordinary builds present the same choices without reproduced art. The
localized labels use the source resources, with adaptive width, readable ink
and larger native action targets. Do not infer pixel parity.

The exact parent `b336bc8` exposed no daily offer at prepared native Home.
`python3 -B tests/analysis/run-home-role-reminder-probe.py app/.launcher3`
exercises the native resume, focus and bind paths after the pinned patch.
`python3 -B tests/ci/test_home_role_reminder.py` checks the maintained prepared
gate, original choices, local date, stale actions, failed windows and resources.
Android role picker/refusal, configuration changes and paired official 2.7.6
behavior are **NOT_RUN**.

### First-run request with Home already held

**PROVISIONAL M143.5–6, #40.** [Code](https://github.com/Mustayot/Mimikko/commit/d88915145bcf2f4e30b56b9e91c25fbb5d61937d) on [237a443](https://github.com/Mustayot/Mimikko/commit/237a44378e83a0343be9b0fedc50805a0bf5b117). [verified] L3: [awp.au(Object)](../../archived/decoded/smali_classes3/def/awp.smali#L80) dispatches and returns before page 6, with no held-role condition; [cZ(Z)](../../archived/decoded/smali_classes3/def/awp.smali#L227) marks the callback regardless of its value. [The resolver manager](../../archived/decoded/smali/com/mimikko/mimikkoui/desktopresolver/b.smali#L88) passes through to [avq.a(Context,c)](../../archived/decoded/smali_classes3/def/avq.smali#L109), whose OEM checks and [generic resolver route](../../archived/decoded/smali_classes3/def/avq.smali#L556) attempt system UI without a held-role shortcut. The callback follows dispatch, not a grant. Only [awl.ZQ()](../../archived/decoded/smali_classes3/def/awl.smali#L37) samples actual Home for confirmation.

[verified] [FirstRun](../../app/src/main/java/org/mimikko/launcher/FirstRun.java) no longer calls Next recursively when Mimikko already holds Home and Set is selected. [GuidePresenter](../../app/src/main/java/org/mimikko/launcher/GuidePresenter.java) selects public Home Settings rather than re-requesting an already held role. Return (or inability to open Settings) leaves the guide on the same page; the next explicit tap samples actual Home. Use the existing for-result code and unsupported-handler notice. Do not invoke private resolver components or OEM workarounds.

| Replay inputs on a disposable device with known fallback Home | Expected from candidate source |
| --- | --- |
| Hold Mimikko Home; fresh guide → Set → Next; Back from Settings without changes → Next | One settings launch, stay on the Set page after return, then confirmation shows Yes. |
| Same start; change Home to the fallback in Settings, return to the guide → Next | Confirmation shows No if the owning guide instance survives; otherwise compare the restarted guide. No role or guide draft writes from this step. |
| No Settings handler; otherwise same start | Stay on the Set page, show unavailable, then sample the role on explicit Next. No fabricated role grant. |

[verified] 39 JUnit host checks passed after Java 8 compile against Android API 35 stubs (local R double). Restoring the recursive shortcut in the guide model caused the held-role test to receive SHOW instead of OPEN_HOME_SETTINGS. Eleven Classic replay host controls passed. [unverified] Real Settings return, task survival, OS-specific routes and L1 behavior NOT_RUN. Public Settings versus OEM/private resolver is an intentional provisional compatibility difference under P40a. Classic M46 does not cover this setting.

## Guide layout recovery

[Code](https://github.com/Mustayot/Mimikko/commit/3e7e82bce5746bbbd44acd7df35136b1a1081b43) on [#44 main and L3 inputs](https://github.com/Mustayot/Mimikko/commit/b6c7f7e21766abe8627430bb46a38722fa07c406). #40 implements, #31 and #33 compare. **Every row below is L3 static → PROVISIONAL, L1 UNKNOWN, Android NOT_RUN** for all three tracks. Replay with the inputs above; no change to role requests, interrupted writes or cold entry. No screenshot, pixel tolerance or permission to use artwork inferred.

[verified] [GuideActivity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity.java) chooses page order. Join D [awf$l](../../archived/decoded/smali_classes3/def/awf$l.smali) and [awf$i](../../archived/decoded/smali_classes3/def/awf$i.smali) with [public.xml](../../archived/decoded/res/values/public.xml). [awf$o](../../archived/decoded/smali_classes3/def/awf$o.smali) ConstraintLayout_Layout array 1d, indices 15/16/21/22/34/39/40/43 resolve lg/lh/lm/ln/lz/m4/m5/m8: bottom-bottom, bottom-top, end-end, end-start, left-left, start-end, start-start and top-top. [attrs.xml](../../archived/decoded/res/values/attrs.xml) z4 = parent (0). Thus [GuideForm](../../app/src/main/java/org/mimikko/launcher/GuideForm.java) centers the **control** between the top and navigation, with the heading above it. Default qr uses 14 sp white with white shadow radius 10. The 1 × 14 dp rule precedes text by 5 dp. Compare heading origin and control center separately.

| Replay | Recovered constraint or branch | Missing or provisional retest |
| --- | --- | --- |
| M143.0 ez, b0 | Center the 150 dp title slot. awq.ado()V moves the group to y=130 **px**. Next centered 60 dp above bottom. | Text normally; local comparison uses qk and m5. Sound and StarLayout/is backdrop absent. Verify short-window scroll and reveal. |
| M143.1 er | Title starts 20/30 dp from left/top with 10 dp rule. ag panel: 15 dp sides, 10 above, 20 below, radius 3, translucent white. | Notice only. No original HTML, WebView, scrollbar or consent. |
| M143.2 et | Three 129 × 29 dp choices, 15 dp **between**, 15 dp title gap. cx selects k_ when checked, kd otherwise. | [GuideSurface](../../app/src/main/java/org/mimikko/launcher/GuideSurface.java) scales 24% white fills and side rails, not the original paths. Compare every state and focus. |
| M143.3 es | 10 dp heading gap, centered [birthday wheel](#birthday-wheel) in a 120 dp row. | Native editor may be taller. Verify clipping, changed date and revisits. |
| M143.4 ex | 129 × 25 dp, ke→kd, 8 dp start inset. D awo.setUserVisibleHint(Z)V positions cursor at trimmed field length after filtering. | cw white 2 dp cursor on API 29+; system cursor below. Check IME and long input. |
| M143.5 ey | Two prompt lines 1.5 dp apart; 15 dp to group, 10 dp between choices. | Compare both choices, actual role denial and second Next. |
| M143.6 eu | Rule starts at panel edge. f2→f1, 220 dp panel, 10 dp start and 17 dp vertical padding. Four 1:2 rows, 20 dp column and 10 dp row gaps. | [ConfirmFragment](../../reference/source/def/ConfirmFragment.java) and D [awl](../../archived/decoded/smali_classes3/def/awl.smali) aV(View)/ZQ()V: bYB–bYE → a_d/a_c/a_f/aad, career/date/name/resolved yes or no. Compare wrapping, refusal and revisit. |
| M143.7 ew | Centered qr pair with 3 dp gap and no navigation. | No original assistant sequence. Existing availability text and offline exit remain. |
| M144 az | Bottom actions: 48 dp band with 8 dp margins, pp white outline and pressed fill, 36 dp button with 16 dp side padding. [v21 az](../../archived/decoded/res/layout-v21/az.xml) also tints both progress modes white. | Only unavailable + retry reachable. Local debug uses the recovered carousel and selected-page indicator; no success. The caption now requires actual preparation callbacks. Retest other branches after #41/#32/#11. |

[verified] G's sibling view/[GuideButtonImageView](../../reference/source/com/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView.java) Qz()V and [setShowBack(Z)V](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView.smali): awf$o array 2c maps ch/jo to center image/back flag. [hv](../../archived/decoded/res/layout/hv.xml) (0x7f0d013d) keeps qt on Back, rj otherwise, opposite GONE. Reserve one 20 dp slot + 10 dp gap beside the 50 × 17 dp label area with 8 dp padding. Pages 1–6 transition with these controls at 20 dp sides and 30 dp bottom. No arrow or page-specific label images. The separate emergency exit reduces available height. Larger fonts and system widgets can expand nominal geometry; constrain titles and allow vertical scrolling instead of overlap. Compare insets, translation, compact screens and font scales before acceptance.

[verified] Checked the eleven listed layout names including hv at default, land, sw600dp and v21 paths. Only v21/az also resolved; checked v21 styles/colors/dimensions and land/sw600dp dimensions for relevant overrides. Not an exhaustive qualifier inventory. No legacy IDs consumed or vendor resources copied. Host JUnit 4.13.2 with API 35 stubs and local R doubles: 15 tests including [GuideFormTest](../../app/src/test/java/org/mimikko/launcher/GuideFormTest.java). Deliberately subtracting title height and gap before centering failed two tests (career top 204 instead of 221 at height 560). Arithmetic only, not Android measurement or rendering.

### Ordinary form frames and navigation

**PROVISIONAL M143.2–6 (#40/#33).** The ordinary Career and Default selectors
keep [cx](../../archived/decoded/res/drawable/cx.xml)'s selected/unselected
order. [GuideSurface](../../app/src/main/java/org/mimikko/launcher/GuideSurface.java)
now follows the exact quadratic contour and authored rail-before-fill order of
[k_](../../archived/decoded/res/drawable/k_.xml), [kd](../../archived/decoded/res/drawable/kd.xml)
(also the Name field through ke) and [f1](../../archived/decoded/res/drawable/f1.xml)
(Confirmation through f2). Both rails and the 24% fill share the same outer
opacity. The 129 dp reference width applies to standard-scale choices whose
labels fit; large or translated labels keep the readable adaptive width and
the existing native touch targets.

Career, Birthday, Name, Default and Confirmation now expose ordinary Back/Next
arrows in [hv](../../archived/decoded/res/layout/hv.xml)'s 20 dp directional slot
and keep native translated labels, focus and the existing pager click gate.
The segmented arrows use native strokes rather than archived ink; the private
Classic artwork path is unchanged. Welcome, Agreement and the last page do not
gain new actions. Role requests, consent, persisted fields and M144 are unchanged.
Host checks exercise real path calls, opacity grouping and source resource joins.
Installed focus/rotation, RTL presentation and paired official 2.7.6 are NOT_RUN.

### Confirmation panel

**PROVISIONAL M143.6, #40/#33.** [Code](https://github.com/Mustayot/Mimikko/commit/4e09236ab23ca0ac8cc2d2f792106b877164a0a6) on [01429b0](https://github.com/Mustayot/Mimikko/commit/01429b0543dd433afabdc61332947924f07dfc10). [verified] The L3 [eu layout](../../archived/decoded/res/layout/eu.xml) uses a fixed 220 dp panel, 10 dp left and 17 dp vertical padding, and four rows with 20 dp between 1:2 columns. Values are single-line, 14 sp ([dt](../../archived/decoded/res/values/dimens.xml)), white ([kz](../../archived/decoded/res/values/colors.xml)). [reported] The [pinned L1 resource comparison](classic-reference.md#first-run-resource-comparison) includes eu and dt and records a match, not a measured screen.

[verified] [GuideSummary](../../app/src/main/java/org/mimikko/launcher/GuideSummary.java) gives the panel exactly 220 dp when it fits the viewport at normal-scale text and the measured strings fit their individual weighted columns. It uses 10 dp start padding, 17 dp vertical padding, 10 dp row spacing and no value wrapping in that mode. [FirstRun](../../app/src/main/java/org/mimikko/launcher/FirstRun.java) passes the same four values; no change to name, date, role or writes. If the viewport is narrower, the font scale exceeds the default, a string exceeds its column, or a field contains a line break, the full-width layout stacks each label above its wrapping value. The guide's existing vertical scroller remains available. This is a provisional accessibility difference, not the original restricted geometry.

| Replay input | Candidate source expectation |
| --- | --- |
| Portrait zh-CN, normal font scale, enough width, common nickname and date | 220 dp panel. With density rounded after layout, the L3 190 dp text space gives about 63 dp to the label and 127 dp to the value. Four single-line rows with matching order. |
| Narrow window, 200% text, or longer localized label/name than its column | Same text and order with stacked, wrapping rows, bounded by the available width. Scroll to confirm. Shrinking or enlarging the viewport restores the applicable mode. |

[verified] API 35 stub compile with Java 8 target, 40 host JUnit checks and 11 Classic host controls passed. A mutation allowing any font/viewport and comparing only the combined string widths failed both [targeted geometry checks](../../app/src/test/java/org/mimikko/launcher/GuideSummaryTest.java). [unverified] Canvas, layout measurements, focus order, RTL, scaling, navigation reachability and L1/candidate runtime comparison NOT_RUN. No new original artwork, colors or media imported; M46 replay does not reach this page.

### Birthday wheel

For a new touch on a moving column, see [stop an in-flight birthday wheel](birthday-wheel-interruption.md).

**PROVISIONAL #40.** L3 `def/awj.adi`, its padding helper and visibility callback configure and restore three one-based columns (calendar month + 1). See [layout es](../../archived/decoded/res/layout/es.xml), [inner row lw](../../archived/decoded/res/layout/lw.xml), [L3 setup](../../archived/decoded/smali_classes3/def/awj.smali) and [wheel operations](../../archived/decoded/smali/com/aigestudio/wheelpicker/WheelPicker.smali). The [SDK check](../../tests/ci/test_reference_resources.py) compares both layouts, transparent background, unit strings and dimension entries across L1 and v19. This does not establish the L1 listener or draw path.

- [Candidate](../../app/src/main/java/org/mimikko/launcher/BirthdayPicker.java): 16 sp digits, 6 dp on each side, 8 dp label margins except the final end. Five rows; curved height is twice the text-plus-four-12-dp-gaps arc divided by π, capped by the 120 dp parent. The L3 white selected color equals the wheel's -1 sentinel. Its atmospheric alpha replaces the configured half-alpha, with no second selected band. The integer angle drives rise and depth; rotation uses the float.
- [Date and geometry](../../app/src/main/java/org/mimikko/launcher/BirthdayWheel.java): non-wrapping 1900 through the current year including December; clamp day on a shorter month. [Host tests](../../app/src/test/java/org/mimikko/launcher/BirthdayWheelTest.java) include Back, delayed save, leap centuries, both drag ends, half-step ties, projection and fallback. For flings, [o(I)I](../../archived/decoded/smali/com/aigestudio/wheelpicker/WheelPicker.smali#L1191) uses the current drag sign with the projected remainder. June at step 20, drag +20 and projection −32 snaps back to June, not August. No profile format or service change.
- Civil days: seed the [presenter](../../app/src/main/java/org/mimikko/launcher/GuidePresenter.java) from local Gregorian fields, not an instant. Validate each choice in a cleared UTC calendar to avoid retaining the local clock across date changes. Back, native editor callbacks, confirmation and ASCII profile storage still use Y/M/D. Retest Dhaka 2009-06-19, Nuuk 2024-03-30 and Kiritimati 1994-12-31, including platform picker normalization where a whole local day was skipped. No migration.
- Compatibility differences: the candidate stores the bounded target in the presenter on release rather than waiting for the last animation frame. Interruption cannot write a stale page. A tap switches to the platform spinner for direct editing. Assistive services, hardware keyboard, enlarged text and insufficient screen width start there. Horizontal scrolling protects the editor in narrower windows.

[verified, host only] The [handoff probe](../../tests/ci/test_birthday_handoff.py) drives the shared picker and real guide and profile editor callbacks with a synthetic row, dialog, settings and event queue. With the page open, assistance, hardware keys, larger text or a clipped row now switch to the native editor at the current civil day. An already active editor stays in place. Reversed changes, a disabled outgoing page and a stale tap after detach do not take focus. The M188 modal keeps its pending date separate until OK; Cancel does not publish it. This is a modern input adaptation, not observed original behavior. Compare actual focus, keyboard, TalkBack and layout changes on device.

[verified] A scratch host replay of the picker with recording Android doubles used mdpi, 9 px digits, 22 px font height and 14 px units: 190 px row, 30 × 100 px month with 6 px sides. Checked cancel, release before frames, two advances then two Back, center value, tap requesting editor focus, 189 px/assisted/keyboard/enlarged fallbacks and both fling bounds. Removing the release write failed the selected-day check. This is synthetic geometry and dispatch, not platform rendering or actual focus.

Android NOT_RUN. Compare five visible rows at rest, top/bottom clipping, fling interruption, tapping Next mid-fling, changing January 31 to February, 2000→1900, Back, focus and IME on tap, TalkBack and keyboard navigation, 320 dp and split-screen widths, enlarged text and the final saved day. Do not infer touch, rendered or timing parity from host arithmetic.

The native fallback confirms typed spinner input on the currently mounted Birthday
page before forwarding explicit Next to the presenter. Android's
[NumberPicker focus-loss validation](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-14.0.0_r1/core/java/android/widget/NumberPicker.java#L706-L717)
sends its date callback through the same civil-day path as other spinner edits.
Next does not read unvalidated platform fields; a replaced or detached spinner
cannot write. Back does not force a commit, while the settled original-style
wheel retains its existing release behavior. Host controls run the ordinary
advance callback through Confirmation and delayed save with a typed leap day,
and cover busy Next, detached/replaced editors, no new callback and the ordinary
wheel. This is part of the maintained native fallback, not an observed original
keyboard path; installed keyboard behavior remains NOT_RUN.

### Agreement positioning and touch targets

[verified] The agreement heading explicitly uses START gravity. With a full-width child measured minus its 20 dp start margin, the Android 15 vertical [LinearLayout placement](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/core/java/android/widget/LinearLayout.java#L1656) gives 20 dp from the left in LTR or from the right in RTL. Inheriting CENTER_HORIZONTAL would place it at 30 dp in LTR and clip 10 dp. RTL mirroring is a modern platform adaptation, not an L3 observation. The original layout specifies a left margin.

[verified] The real control views own the enlarged touch bounds. Inset fills and focus feedback keep the L3 nominal visual heights of 36/25/29 dp at ordinary scale. Back/Next, Retry and the name field reach 48 dp wherever the viewport permits. Navigation preserves the visible bottom margin; the extra touch band leaves slightly less space above it. Neighboring selectors split the exact visible gap and spend outside padding on the end rows, without placing any targets over each other or the heading. The center occupation row is limited to a 44 dp pitch rather than overlapping a neighboring target. Selector roles, keyboard focus and the editable field remain native; no forwarding or duplicate controls.

Android pointer focus, IME, taps between adjacent choices, Back vs Next and Retry are NOT_RUN. On the isolated replay, tap the inset strips and visual centers separately; verify one checked update, caret/IME focus on the original editable view, correct Back and Next selection, and Retry still unavailable without setting readiness. Toggle RTL and compare both horizontal margins. Compare size and focus with larger fonts before accepting the visual/device rows.

## Preparation and Home return

[Code](https://github.com/Mustayot/Mimikko/commit/76086daadd3927c49f26166f251ebb28dc2f4a0d) on [#45 main and L3 inputs](https://github.com/Mustayot/Mimikko/commit/1cc805e438636ad3c537b44de14b902147db74a4). **PROVISIONAL #40.** Follow the replay setup above. L1 UNKNOWN, all Android tracks NOT_RUN. The following are v19 static branches and candidate expectations, not observations. Paths below use S = `smali_classes2/com/mimikko/servant/`. Reuse the existing launcher aliases for aiL, fA, fB and cY.

| Input | L3 branch [verified] | Candidate effect / recheck |
| --- | --- | --- |
| Finish the guide with a saved version 6; repeat with 0 and 7 | D awn.adl()V → awr.ads()V then adk()V; MimikkoLauncher.onResume()V → c.aiL()Z. The Home caller routes without a routerPath. | Guide still wins when uninitialized. After the profile edit, check the exact version before consulting current verification. Only 6 plus a verified package can skip preparation. Compare actual task return and disk flush separately. |
| Begin, prepare complete, 2/3, 1/0, 100% | S service/filesystem/task/a.i(FileTaskInfo)I: float division, nonpositive denominator → 1, multiply by 100, truncate. G NewFeaturesActivity$1.adf()V, ade()V, ke(I)V; az and v21/az use a2m, um and y2. | Indeterminate → numeric; 66 then 100, **no version edit**. The progress caption, Enter and Retry use the L3 default Chinese labels; no matching override in values-zh-rCN. English is an adaptation. Compare visibility, timing and focus on device. |
| File COMPLETE, then delay, fail or interrupt entity loading | S utils/ServantInitUtils$UnzipReceiver.a(Context,FileTaskInfo)V → a(String,boolean,IInitCallBack)V with true → g.jY(String) → kl(String). This is not the activity's onComplete(). | Keep the last bar state, start one load, ignore duplicate file events. Error/cancel gives Retry, offline exit detaches and suppresses late callbacks. No write. Repeat with a new attempt and a stale completion. |
| Entity returned; press Enter, or abandon before Enter and cold reopen | ServantInitUtils.b(IInitCallBack,ServantEntity)V → onComplete()V → cX(true), fB(Context)V. cY(true) exposes Enter, ZR()V binds it; as(Object)V optionally forwards. | Test fixture only: require current verification, apply version 6 separately before rendering Enter, recheck on Enter or cold entry. L3 posts UI work before requesting persistence; relative execution unobserved. No external destination on this Home path. |
| Actual build: repeated Retry, offline exit, return and cold reopen | cY(false) exposes Retry. No retry subscription established in ZR. | Missing input immediately renders unavailable without loading. Retain the existing Retry control on another immediate miss. Test scroll, keyboard focus, Back and taps. No package edit; offline exit remains instance-local. |

[verified] [Indexed Java](../../reference/source/com/mimikko/servant/utils/ServantInitUtils.java) has invalid outer callback references. Resolve them via the [switch map](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/ServantInitUtils$1.smali#L39), [receiver](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/ServantInitUtils$UnzipReceiver.smali#L35) lines 35–176, 224–231 and [callback capture](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/ServantInitUtils.smali#L248) lines 138–168, 248–288. The [entity load](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/g.smali#L4029) reads metadata and conditionally stores actions, not proof of renderability. [File task](../../archived/decoded/smali_classes2/com/mimikko/servant/service/filesystem/task/a.smali#L151) lines 151–202, 238–302: its onCancel actually publishes ERROR; the receiver separately handles CANCEL. Do not infer which one reaches a particular device.

[verified] [Preparation](../../app/src/main/java/org/mimikko/launcher/Preparation.java) ports the branches to one callback owner per attempt, not the process singleton. The #11 source must deliver events on the UI thread, do actual work off it and report failure explicitly. Only MISSING is wired; no original task, metadata, service or runtime runs. The separate local preview does not imply a qualified package. [Tests](../../app/src/test/java/org/mimikko/launcher/GuidePreparationTest.java) and the profile proxy use fixtures only. At the linked code revision, the targeted host suite below (OpenJDK 21, Java 8 source/target, API 35 stubs, R double, JUnit 4.13.2) passed 23 tests. Calling loaded() directly instead of source.load(this) failed three. No Android behavior inferred.

### Local preparation preview

**PROVISIONAL #40, M144.** In L3, [NewFeaturesActivity.ZQ and its pager adapter](../../reference/source/com/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity.java) set up the carousel before binding the original service. Features 1–7 map via `awf$h` and `public.xml` to `u6,u7,u8,u9,u_,ua,ub` under `drawable-xxhdpi`. All seven checked-in images are 945 × 1482 px. The `pw` panel uses a 4 dp radius and `ak` (#44ffffff). [az](../../archived/decoded/res/layout-v21/az.xml) supplies 6 dp pager padding via `dj`, a 6 dp page gap via `setPageMargin`, and the separate 16 dp indicator band and 8 dp gaps. The maintained support ViewPager now implements the horizontal gesture; see [presentation continuity](#preparation-presentation-continuity) for selection timing and controls.

The [adapter](../../app/local-preparation-art.gradle) stages the seven checked images for standalone and private debug builds, excluding the fixture and external smoke paths. The [carousel](../../app/src/main/java/org/mimikko/launcher/PreparationCarousel.java) assigns all remaining height to the pager and fixes the indicator band at 16 dp. Ordinary unavailable builds keep Retry and the offline exit. The geometry-only profile offers the local exit in the original entry slot without writing a package receipt. See [paired runs](recovery-status.md#welcome-on-offline-mumu).

Local replay: reach M144 through the candidate's ordinary guide; confirm the unavailable message and Retry remain. Swipe across all seven distinct cards; check the indicator at both ends and no wrap. At card 4 press Retry and verify it remains unavailable on card 4. Choose the explicit offline exit, then check warm Home and cold re-entry. On cold re-entry check card 1. Also test TalkBack horizontal navigation and portrait/large text; no L1 paired or installed opt-in verdict yet.

### Preparation presentation continuity

**M144 · #40/#33 · PROVISIONAL.** On [d0b9401](https://github.com/Mustayot/Mimikko/commit/d0b9401a79a13bf4f4b8f483984be2ce348725fd), each progress or state callback replaced the whole page, including the live pager. [L3 Qz/ZQ, adf/ade/ke and cY](../../reference/source/com/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity.java) bind once and update the bar and actions in place. [FirstRun](../../app/src/main/java/org/mimikko/launcher/FirstRun.java) now keeps [one panel](../../app/src/main/res/layout/preparation_panel.xml) for the overlay, rebinding Retry and Enter to the current attempt, not the prior listener. No carousel in the ordinary profile. The local unavailable notice, offline exit, vertically scrollable minimum and expandable action band remain adaptations.

The same M144 panel now mounts **before** asking the source, both after a confirmed
guide and on cold re-entry. This follows L3 Qz/ZQ ordering; the local checking
caption in its footer does not claim loading, and the absent source produces a
missing notice and Retry without a progress animation. Real preparation,
interruption and completion update that one panel. A repeated immediate miss
retains the Retry focus and carousel position. Android resolves a queued
`View.PerformClick` against the listener at delivery; rebinding Retry/Enter
cancels the old button input and resets its pressed state, without changing the
saved profile or a different window. Enter still rechecks the live original
snapshot before Home; a replaced snapshot goes through preparation again. The
ordinary no-role/missing notice and explicit offline exit remain adaptations,
and original cards still require the existing private comparison profile.

Focused host controls exercise the exact first-run method bodies with view
doubles and the real Preparation state machine: cold/after-form mounting before
source entry; checking vs actual progress; a 100% report that cannot enable
Enter; queued Retry, stale/busy owner, interruption and immediate missing retry;
changed readiness vs verified Home. Android screen, physical input, opt-in
packaging, and paired 2.7.6 remain **NOT_RUN**.

For the opt-in preview, [CircleIndicator](../../reference/source/me/relex/circleindicator/CircleIndicator.java) hJ/hK/hL and [its resource IDs](../../reference/source/me/relex/circleindicator/b.java) resolve via public.xml to [ql](../../archived/decoded/res/drawable/ql.xml) and [r](../../archived/decoded/res/animator/r.xml). Each 5 dp oval has 5 dp margins on both sides. Selection grows 1 → 1.8, opacity 0.5 → 1 over the platform short duration; the previous dot uses the reverse linear fraction. [The carousel](../../app/src/main/java/org/mimikko/launcher/PreparationCarousel.java) uses the same support ViewPager family with 6 dp padding on each edge, unclipped padding and a separate 6 dp page margin. Its seven image pages are instantiated on demand by the adapter. The active dot follows `onPageSelected` as the target changes during travel rather than waiting for a RecyclerView idle/snap callback. A partial drag with no new target does not select another dot. One mounted M144 panel still owns the pager across source updates and Retry; a newly entered panel starts at card 1. This remains the local original-art profile only, not an assistant readiness signal.

**Preparation card on recreation.** L3 [az](../../archived/decoded/res/layout-v21/az.xml) assigns the original support ViewPager a stable resource ID. The [support pager's saved-state contract](https://android.googlesource.com/platform/prebuilts/fullsdk/sources/android-28/+/a192cc2a132cb0ee8588e2df755563ec7008c179/android/support/v4/view/ViewPager.java) records the current target card, not the fractional drag. The maintained pager is constructed inside a Home-owned dialog; it now puts only that card index in the Home Activity's saved instance state, separate from the guide draft. If the new owner still enters M144, select that card and its indicator without paging from card 1. A true fresh launch with no saved state, an invalid index, or a new guide starts at card 1. The ordinary profile still has no carousel. The new owner runs the existing package/receipt and preparation checks; no progress, callback ownership or readiness is restored from the selected card. Host coverage checks the actual save boundary and pager binding, including an in-flight target, no-art entry and disposal. Installed rotation and compared 2.7.6 remain **NOT_RUN**.

The [host pager probe](../../tests/ci/test_preparation_carousel.py) runs the production constructor/listener and card adapter against synthetic pager and image callbacks. It checks all seven card identities/labels, page removal, a target change before idle, retargeting in flight, and a new independent panel. It does not simulate Android touch physics, frame timing or original device pixels.


Run `python -m unittest discover -s tests/ci -p 'test*preparation*.py'` with a JDK. The host probes exercise the production callback methods against doubles, including Retry focus and rebinding, progress during a single presentation, cancellation and stale attempts. On Android, additionally drag card 4 through a progress change, then retry and verify the same settled card and focus after another immediate miss. Check large text, small windows and the first/last card in both orientations. Installed scrolling, actual focus, animator timing, runtime preparation and official 2.7.6 paired comparison **NOT_RUN**; no readiness or parity inferred.

### Returning with a previous preparation receipt

**PROVISIONAL M56/M144, #40/#11.** L3 [M56's entry](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/c.java)
checks initialization before the version gate. The [servant utility](../../reference/source/com/mimikko/mimikkoui/servant_library/utils/b.java)
reads the literal package version 6 in `fA`; M144's successful callback
writes it through `fB`. A valid local original in a new process previously
reopened M144 and needed another Enter simply because the process-local
readiness state was empty.

For an initialized profile with the exact old receipt and a configured
local source, a cold availability check may now finish directly at Home
after that same attempt newly verifies the original. The current snapshot,
profile and live guide owner are rechecked immediately before return. This
check does not rewrite the old receipt or grant a default launcher, and
Home still requires its own first-window frame before admitting a character.
An attached and shown foreground Guide must own actual window focus. If
the check resolves before the dialog's first focus, that same dialog can
consume it on first focus only after rechecking the live original. Actual
focus loss, detachment or pause retires automatic return for that attempt;
regaining focus does not dismiss the guide. A verified result can still
offer the explicit Enter action. A new or malformed receipt, stale
generation, missing input, timeout or pause
never shortcuts preparation. On failure the current panel remains available;
any explicit Retry uses the ordinary recovery path and still requires Enter.
Normal builds without an original source keep the same immediate unavailable
message and explicit offline exit. No device evidence or official parity claim.

### Bounded first-use character preparation

**PROVISIONAL M144 #40/#11.** L3 NewFeaturesActivity hands an error or a
cancellation to the non-success footer with Retry. The ordinary maintained
build still reports absent original capability immediately and never arms an
original reader. In a qualified local build, the exact first-run reader now
has a 10-second monotonic deadline, matching the maintained Home/M128
preparation window. The duration is a compatibility policy, not observed
official timing. Expiry returns to the same panel with Retry and offline
exit. A completion delivered after the deadline cannot write readiness or
enable Enter, even if the timer callback itself is still queued. Choosing
the offline exit or pausing retires only first-run's ticket; another owner may still
need the shared reader. A retry cannot revive an older attempt or guarantee
immediate access to an already stalled worker.

Retry, Enter and offline exit require a current, resumed, focused attached
control and cannot act from a covered or retired guide. The established
snapshot check for Enter and first-window qualification on Home remain
separate. No asset, persistence format, role admission or renderer change.
Host tests use synthetic workers and real callback methods; installed timing,
official 2.7.6 behavior and original playback remain **NOT_RUN**.

## Checks and retests

Use the [clean Home build and package checks](../../app/README.md#clean-build). Targeted checks from the repository root:

```sh
./gradlew --no-daemon --dependency-verification strict :app:testDebugUnitTest --tests 'org.mimikko.launcher.Guide*Test' --tests org.mimikko.launcher.HomeChoiceTest --tests org.mimikko.launcher.HomeEntryTest
python3 -B tools/analysis/symbol-map.py validate data/mappings/symbols/launcher.json
python3 -B tools/analysis/symbol-map.py merge -i data/mappings/symbols -o data/mappings/symbol-map.json --generated 2026-12-13
git diff --exit-code -- data/mappings/symbol-map.json
```

[verified] Targeted cloud host: OpenJDK 21 compiler with Java 8 source/target, public API 35 stubs and local R/Launcher/fixture doubles; JUnit 4.13.2 passed nine guide/profile cases and three role launch-contract cases. The latter exercise the result code and fallback callback dispatch, not the real picker. Changing the positive visibility bound to inclusive in a scratch copy failed exactly the boundary test. Fresh pinned Launcher3 unpack + zero-context patch replay matched the edited source tree. Mapping merge: 301 entries, no conflicts, all 290 prior entries preserved. Android controls, picker, disk flush, task ordering and visual timing are not host-test results. No local SDK build or device; no emulator or hardware acceleration. GitHub connector did not deliver the complete L1 APK (transport closed); hash, manifest and signer not independently verified here. [Standalone Home CI at the code revision](https://github.com/Mustayot/Mimikko/actions/runs/49068358169/job/150935890993) passed strict clean debug assembly, JVM tests, lint, package and ID checks and device fixture compilation/host tests. This is not Android runtime evidence.

## Sources

- [Restoration pilot](https://github.com/Mustayot/Mimikko/issues/40), [recovery decision](../decisions/0012-source-recovery-first.md), [material rules](../development/third-party-material.md).
- [L3 core comparison](core-screen-parity.md), [guide unit tests](../../app/src/test/java/org/mimikko/launcher/GuidePresenterTest.java), [profile unit test](../../app/src/test/java/org/mimikko/launcher/GuideProfileTest.java).

### Career and Home answers across page changes

**M143.2→3 and M143.5→6, provisional.** The original [Career fragment](../../archived/decoded/smali_classes3/def/awk.smali)
owns its answer, while the [Default fragment](../../archived/decoded/smali_classes3/def/awp.smali) returns from the chooser and the [confirmation fragment](../../archived/decoded/smali_classes3/def/awl.smali) samples the actual Home role. This is a correction to the maintained overlay, not a claim about a defect in the original.

A radio callback delivered after its page departs must not overwrite the current answer, even when Back has reopened the same page. A covered, detached or paused current group, or one waiting on the system chooser, keeps its accepted selection. This preserves the user's career through the final profile write and does not turn a stale Home choice into a role grant.

The [host replay](../../tests/ci/test_guide_choice_ownership.py) drives the actual listener, guide presenter and visit ownership with Android control doubles. The old listener overwrote Career after departure; the corrected path also exercises same-page return, background/foreground, pending picker, denial, confirmation and terminal profile save. Native queued click timing, installed device and paired official 2.7.6 comparison: **NOT_RUN**.

### Guide and preparation system bars

**PROVISIONAL M143 → M144, #40/#33.** The two historical windows were not interchangeable.
[GuideActivity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity.java)
sets fullscreen. Both it and [NewFeaturesActivity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity.java)
call [bhm.ac/ad](../../archived/decoded/smali_classes3/def/bhm.smali): stable layout behind transparent system bars,
not a request to hide Android navigation. Guide’s b0 sky is outside the inset-aware guide content. M144’s az root
fits system windows; its g5 theme does not request fullscreen. The local original-art guide now configures its
own dialog before showing it. Cold preparation and the last-page handoff bind M144 chrome when its panel mounts,
without changing Home’s window, IME mode or role. The ordinary text-only Welcome retains its current layout.

The host probe checks flag transitions, preservation of an unrelated secure flag, bar colors and inset requests;
it is not a compositor test. M144 still uses an opaque fallback: turning an overlay transparent would not prove
that the system wallpaper alone, rather than the underlying workspace, was visible. Android status bar ownership,
keyboard/inset geometry, actual wallpaper composition and direct L1 comparisons remain unverified. The four
existing icon/Back/icon/cold checkpoints do not establish which step reached Guide or preparation.

### Declining the historical reader and guide accessibility

On M143.1, the original visible Disagree returns to Welcome. In the staged
WebView build, only that deliberate refusal now reveals **Use Home without
agreeing** there. Android Back alone returns to the original Welcome; fresh
Welcome and the reader keep their visual layout. The new action dismisses
only this launcher instance's gate. No consent, selected role, initialized
profile or package receipt is written. Leaving that visit invalidates its
exit listener.

[Provisional, M143.1] The historical document's native fallback now exposes
the same explicit **Disagree → Welcome → Use Home without agreeing** route,
rather than generic Back. The archived [two callbacks](../../archived/decoded/smali_classes3/def/awh.smali#L62-L95)
go directly to index 0 or 2. System Back still does not record a refusal;
native Next means navigation, not consent. The ordinary build without the
historical document keeps its existing controls. The host probe calls the
actual fallback Button listener and failed against the old label and route.
It covers the current covered/retired click, the owned offline exit, no
profile save, and normal Next. The existing WebView path and replay are
unchanged; device/WebView fallback and paired 2.7.6 are **NOT_RUN**.

Agreement and form image composites expose one named Button (including
distinct Agree, Disagree, Review choices and Confirm actions). The child
images are decorative. Welcome's original Next FrameLayout keeps the
same inert image subtree and input owner. It names its standard click
**Next** for accessibility clients in every input mode and describes its
custom button role. Android touch exploration exposes the same focus target
as a named Button so a screen reader can announce and activate it without
reading the artwork. This changes no layout, hit target, or action.
Generic pager scroll cannot accept terms, request a Home role or confirm a
profile. Explicit labeled actions and the WebView's independent scroll remain
available.

The four-checkpoint run of `42da051` recovered all four Welcome RGB samples
but reported four new ordered UI differences. The accessible focus target in
ordinary Welcome no longer replaces the original projected widget class,
description or child order; action labels and custom role metadata remain
available separately. The exact RGB/UI comparator, plan and expected data are
unchanged. A new isolated paired run is needed to verify the ordinary tree;
touch exploration, TalkBack speech and non-touch assistive technology remain
**NOT_RUN** on Android.

M144 clears inherited wallpaper flags. Only API 34+ with a confirmed
disabled wallpaper touch path can show the wallpaper. Older APIs, exceptions,
or ignored opt-out requests get an opaque black window **and** decor. This
is a privacy accommodation, not proof of identical M144 pixels on API 28.
See the [guide actions](../../tests/ci/test_guide_image_actions.py) and
[window ownership](../../tests/ci/test_first_run_chrome.py) host controls.
