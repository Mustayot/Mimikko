# Ordinary candidate fixture replay

**Candidate-only**, with no APKs, accounts, original payloads or personal Windows devices. Run after a single successful ordinary build. This plan is not a Quality gate, not the paired Classic replay and not acceptance of #7/#18. Android is **NOT_RUN** until a disposable run succeeds.

## Bind the built artifacts

The grouped draft initially selected head f60029548b15ab76d47528de6c29a502c13d4796
and main-relative preview 5c433bf3c8bca7841871b5f2be58964bc4abdd69, tree
8d23e629cad77e2de257cc43d2c9765aa36aee16. Those identify source, not APKs.
Use the exact commit **actually built** (preview, head or a later selected SHA)
and its tree. Never label a head build as a preview build, even with an identical tree.
A hosted green result without its bytes is not a locally available APK.

On an isolated Linux build host with the pinned SDK/toolchain, check out the selected
source in a separate clean directory, set `BUILD` to it and `PLAN` to the replay
checkout containing this file. With no private Gradle options or overlays, use:

```sh
cd "$BUILD"
test -z "$(git status --porcelain=v1)" || exit 2
git rev-parse HEAD HEAD^{tree}
./gradlew --no-daemon --dependency-verification strict :app:assembleDebug
python3 -B tools/verification/home.py
./gradlew --no-daemon --dependency-verification strict -PdeviceFixture=true :deviceFixture:assembleDebug
APK="$BUILD/app/build/outputs/apk/debug/app-debug.apk"
set -- "$BUILD"/tests/device/build/outputs/apk/debug/*.apk
test "$#" -eq 1 && test -f "$1" || exit 2
FIXTURE="$1"
sha256sum "$APK" "$FIXTURE"
```

Record the actual two build digests before transfer, keep these files unchanged,
and use those recorded values (not a fresh digest used as its own expectation):

```sh
python3 -B "$PLAN/tests/device/ordinary_replay_gate.py" --checkout "$BUILD" \
  --commit "$BUILT_COMMIT" --tree "$BUILT_TREE" --apk "$APK" --apk-sha256 "$BUILT_APK_SHA256" \
  --fixture-apk "$FIXTURE" --fixture-sha256 "$BUILT_FIXTURE_SHA256" \
  --aapt2 "$ANDROID_HOME/build-tools/35.0.0/aapt2"
```

The host gate checks the clean source, both supplied hashes and package names
(`org.mimikko.launcher` and `org.mimikko.fixture`), and rejects known private resource
and native markers. That is not cryptographic build provenance or a substitute for
the clean ordinary build and package audit. The existing fixture is unchanged.

## Disposable API 28 profile

Follow [the fixture setup](README.md#p3p4-drawer-folder-journey) and
[Classic isolation](../../docs/development/classic-replay.md#automated-comparison)
for a fresh offline API 28 x86 AVD, 1080 × 1920 at 420 dpi, English LTR. Create the
emulator/SDK **before** going offline; then require a loopback-only namespace,
one local adb emulator, both guest radios off, airplane mode and no forwarding
default route. No other installed copy, user data, work profile or restored
launcher storage. Set `FALLBACK` to the actual original Home component.
[Home check](../../tools/device/adb-probe.py) `before` checks for a fresh product
installation and fallback Home. Install both APKs manually in that image
without update/downgrade, runtime grant or cross-user switches. Open **Offline fixture**
once, complete candidate first-run by visible controls with throwaway values,
choose Home manually, and take the normal offline exit from preparation if needed.
If that route will not expose both the workspace and P9, stop at the last visible
state; do not seed preferences, suppress a guide or import assets.

```sh
# In the offline namespace only, with exactly one local device:
python3 -B "$BUILD/tools/verification/desktop_fixture.py" --serial "$ANDROID_SERIAL" \
  --apk "$APK" --fixture-apk "$FIXTURE" --verify-only
```

This existing gate checks installed bytes for both APKs, replay profile, resolved
and resumed launcher in primary user 0. Run it before interactions and after
changes to the installation. Keep raw dumps, UI XML, screenshots and APKs local;
record only build pins, profile, checkpoint result and fixed failure category.

## In-app checkpoints

1. **P9 guest Mine, cancel, save and reentry.** Start in Home with a valid
   initialized profile (synthetic launcher name `FixtureA`, known career and
   leap birthday). From the leading Services page use the avatar; Mine must
   say Guest/local and no sign-in. **Personal info** opens the M188 editor.
   Change name to `DiscardA`, change the staged birthday, then cancel its picker;
   the editor date must stay unchanged. Back → **Discard**; the Mine header
   and P9 guest line still show `FixtureA`. Return via Mine toolbar Back and
   re-enter using the P9 identity label. Set `SavedA`, change career and confirm a
   new civil date, then Save. Check Mine and P9 names immediately; reopen the
   editor and check all three fields. Tap **My Assistant** separately; it must
   not launch Mine or the editor. Missing/malformed profile is an independent
   optional pass, never induce it by changing private data.
2. **Warm and cold Home after Mine.** From Home open the installed **Offline
   fixture** through the drawer; confirm `org.mimikko.fixture/.Target` is resumed.
   Use `adb-probe.py home-check away --apk "$APK" --fallback "$FALLBACK"
   --target org.mimikko.fixture/.Target` and record the launcher PID locally.
   Press Home; require the same PID and reopen Mine from P9. Recheck `SavedA` and
   the date/career. Repeat the departure; use the existing documented background
   kill and `home-check stopped` as in the [Home matrix](../../docs/development/build-and-test.md#integrated-home-qualification), with the fixture still
   foreground. Press Home, require a new non-empty PID and verify the same saved
   state. No `pm clear`, uninstall/reinstall, forced task restore or direct
   launch of a non-exported Activity. A mere Home→Away→Home without observed
   PID exit is warm only. If preparation appears again but the ordinary offline
   route does not return to the page, record BLOCKED, not stale-profile FAIL.
3. **P4 exact components in primary profile.** With one free cell on Desktop 1
   and neither fixture leaf pinned, run the existing `desktop_fixture.py`
   command **without** `--verify-only`. It exercises folder selection/Cancel/Back,
   printable-key focus, ordinary search, two exact distinct fixture labels in
   chosen order, Beta launch, and warm/cold slot retention. Its foreground oracle
   checks `.FolderBeta` under user 0. Afterward, manually open the same folder and
   tap Alpha; verify the resumed component is `org.mimikko.fixture/.FolderAlpha`
   under user 0; use Home to return. If the product provides the separate **Add
   to desktop** batch route, test it independently on an empty test page: check
   selected label/component before confirmation, and use hardware Back to cancel
   a second selection without an added icon or a leaked search query. Folder
   fixture success alone does not qualify the direct-add route. The default AVD
   cannot qualify a duplicate across two profiles, work-profile removal or stale
   serial behavior. Mark those **NOT_RUN** unless a separate disposable managed
   emulator already has the same fixture component with distinct, observed profile
   badging; never change accounts or authentication for this pass.
4. **P3 Overview Add and prune.** On Home enter Overview by long-pressing a blank
   grid cell or the supported pinch. Record the Home default and ordinary page
   ordinals via **Go to page** (long-press the Apps button). In Overview scroll
   to **Add blank page** and press it once; an ordinary blank page should be
   selected before the trailing edit action. Back to Home and enumerate: the Add
   tile is not an ordinary page destination. Leave the added page empty and
   non-default, navigate to another regular page, exit Overview, and run the
   confirmed cold-reopen path. Expect ordinary pruning on model reload. Then
   repeat Add, give the second page an ordinary fixture shortcut (not widget
   or edit-only tile), exit, and verify its slot and page order persist after
   cold reopen. If the setup cannot show page ordinals or distinguish an
   observed prune from a page that was never added, mark that checkpoint BLOCKED.
   API profile, gesture and LTR only; no claim of original companion page edits.

## Optional P7: separate modern emulator only if source and menu include it

For a separate disposable API 31+ offline emulator, repeat build-pin and
installation binding and the manual Home checks. The API 28 desktop runner
intentionally rejects this profile; do not weaken it. Use only emulator-provided
or generated plain high-contrast disposable wallpapers; change them using
system UI. Start both **Launcher Lab** toggles OFF and record baseline status
icons and Overview marks. Keep the other toggle unchanged during each check:

- OFF K31: no launcher-driven wallpaper travel across ordinary pages.
  ON K31: use a wide wallpaper with visible features; check ordinary movement
  but no extra stop for temporary Overview Add or Services. A wallpaper that
  cannot visibly move on the system configuration is BLOCKED, not PASS.
- With a known valid light wallpaper hint, opt in to K35; compare Home glyphs
  and Overview marks, then switch OFF while it is still light and verify that
  the inherited status baseline returns. Repeat with a dark wallpaper and
  check drawer/status inheritance; keep unrelated flags untouched. Unknown
  hint or API <31 is fallback/unavailable evidence, not an ON pass.
- Exit Lab, reopen Home, then cold-reopen and check each persisted value and
  effect in isolation. No claim of the original two-strip classifier, original
  crop geometry, system wallpaper write, or paired 2.7.6 visual result.

Restore fallback Home manually and discard each disposable image when done.
Report: source+artifact pins; fixture vs product; API/ABI/size/density; warm and
cold process evidence; P9, P4, Overview and optional P7 separately as PASS, FAIL,
BLOCKED or NOT_RUN. Never overwrite the pinned Classic expected data with these
ordinary-candidate checkpoints.
