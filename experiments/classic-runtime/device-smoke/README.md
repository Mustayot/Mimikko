# Synthetic Android window and voice smoke

This is a standalone instrumentation APK, not a Mimikko build flavor. It has
no network permission, cannot publish Classic readiness, and does not contain
the recovered Cubism code, the original files, or a launcher screen.
It uses the production `ClassicSurface` / EGL10 / render loop / session and
`ClassicVoice`. Its only substitutions are a solid-color GL10 probe model
and the small test bridge that replaces Launcher3's Home UI owner.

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
already installed compatible version. A 400 ms quiet Vorbis test tone is
generated from a mathematical sine wave, not taken from any application.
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

Run only on a maintainer-approved, disposable Android 28+ emulator or test
device, awake and unlocked, with working EGL and local audio focus. Do not run
on a personal or shared launcher session. With SDK tools on PATH:

```sh
adb -s "$SMOKE_DEVICE_SERIAL" install "$SMOKE_APK"
adb -s "$SMOKE_DEVICE_SERIAL" shell am instrument -w -r \
    org.mimikko.classic.smoke/org.mimikko.launcher.companion.SmokeRunner
adb -s "$SMOKE_DEVICE_SERIAL" uninstall org.mimikko.classic.smoke
```

Do not use ADB exit status alone. Require
`CLASSIC_TEXTURE_EGL_MEDIA=PASS` and successful instrumentation completion.
An error line or timeout is not a pass. The runner asserts:

1. Before the first swap, the foreground TextureView is available but action
   dispatch is closed. A successful swap produces a red in-view pixel and hit
   data. A delivered tap starts the synthetic body/lip command and turns the
   pixel blue. Both a real MediaPlayer start after audio focus and its Vorbis
   completion callback must occur for the generated tone.
2. A resize restores body and lip with the original elapsed timestamp before
   the new EGL window's first draw. Removing/re-adding the same view requires a
   distinct `SurfaceTexture`; commands are rejected while it has no window.
   The replacement must also restore active tracks before its first draw.
3. A real session pause/resume deliberately discards the preceding order. The
   first new frame is red, and a new muted tap still produces blue without
   another voice start. EGL scene disposal is checked independently.

**Evidence:** the standalone fixture sources compiled against the Android 35
jar targeting Java 8. The host generated and decoded mono 44.1 kHz Vorbis of
0.400 s; attempts to overwrite the tone or reuse a compilation output were
rejected. The SDK 35.0.0 tools built and verified the standalone APK with a v3
signature, min SDK 28, target SDK 35, no permissions and only its instrumentation
classes and generated tone. Device installation and execution are **NOT_RUN**.
MediaPlayer callbacks on a later run would establish decoder/playback progression,
not an acoustic recording, an original voice match or official 2.7.6 parity.
