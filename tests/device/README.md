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
