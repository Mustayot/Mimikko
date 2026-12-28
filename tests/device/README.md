# Disposable offline fixture

For [integrated Home qualification](../../docs/development/build-and-test.md#integrated-home-qualification) only. This separate, permission-free test application is not a launcher. It has no dependency on the product or its storage. Use an isolated offline emulator with a known fallback and no accounts, other share targets or personal data. Never use a personal device.

From the same checkout and [pinned toolchain](../../app/README.md#clean-build), compile resources and Java and run the host checks:

```sh
./gradlew --no-daemon --dependency-verification strict -PdeviceFixture=true \
  :deviceFixture:processDebugResources :deviceFixture:compileDebugJavaWithJavac \
  :deviceFixture:testDebugUnitTest
```

This does not install anything. For a separately authorized emulator run, build the fixture locally with the same flags and `:deviceFixture:assembleDebug`. Install the resulting test package from `tests/device/build/outputs/apk/debug/` only in that disposable image. Keep it and all observations private. Run the following checks manually; they are **NOT_RUN** until observed.

- **Target:** open **Offline fixture** once. Set `TARGET=org.mimikko.fixture/.Target` for the [Home checkpoints](../../tools/device/adb-probe.py). Return using Home. This target must stay installed throughout the round trip.
- **Widget:** record the bound count in Offline fixture. Follow the [widget cases](../../app/README.md#widget-and-card-runtime-record) with **Fixture tile**. Cancel binding and configuration separately; after cleanup expect the original count. On **Place tile**, expect one additional binding. Compare the tile number across moves and reopen, and minimum width/height hints after resizing. Tap to return to the target. Remove and check the count again. Bound count cannot detect unbound allocations or prove row cleanup. Run provider uninstall cases **last**, on a separate fresh pass: they remove the test target too.
- **Postcard:** the receiver starts disabled. Tap **Arm one local postcard check** and use only the [daily postcard](../../app/README.md#discovery-runtime-record). Cancel the chooser; reopen the target to confirm **Disarm postcard check** is still offered. Retry and select only **Offline fixture: check once**. A delivery disarms the receiver. Compare the displayed fixed expectation with the exact selected passage, not just a recognized card. An unexpected envelope, mismatched passage or grant flag needs investigation, not a pass. Explicitly disarm after cancellation or interruption and discard the image when done.

[Postcard](src/main/java/org/mimikko/fixture/Postcard.java) checks the received action, MIME type, data, selector, extra and optional single plain clip. It does not open URIs, persist payloads or display unknown text. [Host tests](src/test/java/org/mimikko/fixture/PassageTest.java) exercise only the passage comparison. System routing can change the envelope; this observation neither proves sender identity nor replaces checking the [outgoing intent](../../app/src/main/java/org/mimikko/launcher/discover/Postcard.java).

## P3/P4 drawer folder journey

Use the desktop fixture runner only on an authorized, freshly restored, offline API 28
x86 replay image (1080 × 1920 at 420 dpi, English LTR). Install the exact candidate and this
fixture APK manually in that image. Finish setup, choose the candidate as Home manually and
start on its workspace. Keep a known fallback. The first ordinary page ("Desktop 1") needs
one vacancy, and neither fixture leaf may already be pinned. Set `FIXTURE_APK` to the installed
fixture APK file in the Gradle debug output directory.

```sh
python3 -B tools/verification/desktop_fixture.py --serial "$ANDROID_SERIAL" \
  --apk app/build/outputs/apk/debug/app-debug.apk \
  --fixture-apk "$FIXTURE_APK"
```

The runner requires a loopback-only namespace, the default local ADB server and one local emulator.
It then checks both installed digests, the offline replay profile and the resolved/resumed Home
before interacting. Each dump checks that the candidate Home is still foreground. It uses the visible drawer to cancel and Back out, verifies ordinary search,
places two distinct fixture applications in reverse alphabetical order, renames the folder
in place, launches its first child, verifies a warm return in the same process, and checks the
same slot and exactly the two intended children after a verified process exit and Home restart. It uses input and public observations, not the launcher database.
Exit 0 covers this **candidate-only** journey; 1 is an observed mismatch; 2 is blocked or
unqualified evidence. No role change, reset, installation or personal data is handled by the runner.
Always restore the fallback Home manually and discard the disposable image after testing.
P3/P4 exact paired 2.7.6 behavior and any unavailable Android run remain **NOT_RUN**.

### Hosted candidate-only 9+2 boundary

The separate `desktop-folder-boundary` choice is not part of `all`, `both` or the
PR-triggered default. It assembles the synthetic candidate and inert companion
fixture and uses the existing fresh API 28 x86, English LTR, loopback-only AVD
with no original APK, credentials, physical device, user account or extra profile.
The normal first-run route declines Home and explicitly enters offline Home.
The preparation step then opens the stock Android Default apps screen and uses
its visible Home app row and unchecked candidate radio. The only preference
change is through that Android UI. A foreign foreground/row, different Settings
implementation, surprise existing holder, wrong APK or unobserved selection
blocks without retrying consent. Android must independently resolve and resume
the candidate as Home, and the unchanged two-APK `--verify-only` runs before
the folder journey. The job does not use a forced role command or upload media.

This is candidate-only: 11 distinct children should split 9+2, a held pointer
crosses page two before cancel or commit, and the resulting folder slot and ranks
are checked after a verified cold Home reopen. The host tests cover dispatch and
refusal boundaries only. Record the actual Android result separately; the
original 2.7.6 role, geometry and cross-page behavior are not established here.
