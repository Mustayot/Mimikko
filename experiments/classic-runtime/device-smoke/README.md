# Synthetic Android window and voice smoke

This is a standalone instrumentation APK, not a Mimikko build flavor. It has
no network permission, cannot publish Classic readiness, and does not contain
the recovered Cubism code, the original files, or a launcher screen.
It uses the production `ClassicSurface` / EGL10 / render loop / session.
The substitutes are a solid-color GL10 probe model, a test bridge instead of
Launcher3's Home UI owner, and a test-only MediaPlayer speaker with callbacks.
That speaker verifies generated media and performer dispatch. A separate
phase uses the production `ClassicVoice` with the same generated media,
without changing the preceding EGL or dispatch assertions. It uses the
existing read-only player observation; no production observer or runtime
registration is introduced.

## Local build

In a full checkout on Linux/macOS with a JDK (17+), FFmpeg with libvorbis, and
official Android API 35 / build-tools 35.0.0 already installed:

```sh
export ANDROID_HOME=/path/to/android-sdk
sh experiments/classic-runtime/device-smoke/build.sh
```

The script compiles, packages, zipaligns and verifies a locally signed
`classic-synthetic-smoke.apk` in a fresh temporary directory. It never
installs or starts a device. Use `CLASSIC_SMOKE_BUILD_TOOLS` to select another
already installed compatible version. A 1.2 s quiet Vorbis test tone is
generated from a mathematical sine wave, not taken from any application. The
build records the generated tone's exact byte count and SHA-256. The standalone
runner supplies that pin and its source-written synthetic placeholders to the
bounded verified-snapshot loader in a temporary test-only directory. The probe
reads generated audio from the verified bytes through a media data source.
There is no original-content receipt, runtime provider or input selection.
Keep the output, disposable signing material and generated tone out of Git.

Without the packaging tools, validate only source and audio generation:

```sh
p=experiments/classic-runtime/device-smoke
out=$(mktemp -d)
sh "$p/compile.sh" "$ANDROID_HOME/platforms/android-35/android.jar" "$out/classes"
sh "$p/generate-audio.sh" "$out/probe.ogg"
ffprobe -v error -select_streams a:0 \
    -show_entries stream=codec_name,sample_rate,channels,duration "$out/probe.ogg"
ffmpeg -v error -xerror -i "$out/probe.ogg" -f null -
```

## Deliberate device run

Run only on a maintainer-approved, disposable single-user Android 28+ instance,
awake and unlocked, with working EGL, local audio focus, and a platform package
manager that supports fresh-only installation with `-R`. Never run on a
personal or shared launcher session. Explicitly set the already selected
serial; the script does not discover devices:

```sh
SMOKE_CONFIRM_DISPOSABLE_ANDROID=1 SMOKE_DEVICE_SERIAL=YOUR_SELECTED_SERIAL \
    sh experiments/classic-runtime/device-smoke/run-on-disposable-device.sh
```

The script builds its own APK, refuses any package lookup result or ambiguity,
requests a no-replacement install, and runs instrumentation **only** after that
fresh install explicitly succeeds. It never replaces, retries without the
guard, uninstalls or resets anything. Discard the dedicated device snapshot
after saving results. The script requires
one complete raw Android stream receipt with `CLASSIC_TEXTURE_EGL_MEDIA=PASS`,
`CLASSIC_PRODUCTION_VOICE=PASS`, and the single terminal success code.
A partial, contradictory, duplicated, or reordered report is not evidence,
even when ADB exits successfully. The probe asserts:

1. The foreground session is resumed and its GL thread has drawn, but a
   test-only latch keeps the first swap paused. During this interval action
   dispatch and speech are still closed. Releasing the latch lets the first
   swap produce a red in-view pixel and hit
   data. A delivered tap starts the synthetic body/lip command and turns the
   pixel blue. Both a real MediaPlayer start after audio focus and its Vorbis
   completion callback must occur for the generated tone.
2. A resize restores body and lip before the new EGL window's first draw.
   Both timestamps must equal the first rendered body/lip commands of the
   initially admitted tap. Removing/re-adding the same view requires a distinct
   `SurfaceTexture`; commands are rejected while it has no window, and the
   replacement first draw must preserve the same initial timestamps.
3. A real session pause/resume deliberately discards the preceding order. The
   first new frame is red, and a new muted tap still produces blue without
   another speech request or voice start. The fixture counts every synthetic
   model release callback; it does not independently inspect EGL context or
   window destruction after the callback.

4. The separate production phase must observe the real MediaPlayer playing
   an already-aged touch order near its elapsed position and then see the
   line retire. It exercises the Android codec, audio service and focus
   path. It does not measure acoustic output or prove which terminal platform
   callback retired the line.

**Earlier evidence:** the fixture compiled against the Android 35 jar and its
APK was built and signature-verified with SDK 35.0.0 tools before the verified-input migration. The packaged
0.400 s, mono 44.1 kHz Vorbis tone decoded on the host. Four host tests, using
only a temporary fake ADB executable, cover refusal before device operations,
existing/uncertain package lookup, failed/uncertain install and contradictory
instrumentation output:

```sh
python3 -B -m unittest discover -s experiments/classic-runtime/device-smoke -p test_device_runner.py -v
```

Real device installation and execution are **NOT_RUN**. A later MediaPlayer
callback would establish decoder/playback progression, not acoustic recording,
an original voice match or 2.7.6 parity.

The verified-input migration passed host generation, exact byte-count/digest
pinning, no-overwrite control, FFmpeg decode, and a host Java signature compile
of the new pack/speaker code with the production byte and metadata classes. The official
API 35 source compile, APK build and Android run were **NOT_RUN** for that earlier change.

The production voice phase compiled against official API 35. SDK 35.0.0
built and signature-verified the isolated APK; the packaged 1.2 s mono
44.1 kHz Vorbis tone decoded on the host. The runner tests now also reject
a missing or contradictory production result. Device execution and an
official 2.7.6 comparison are **NOT_RUN**.
