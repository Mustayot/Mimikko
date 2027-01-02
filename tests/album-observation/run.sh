#!/usr/bin/env bash
set -euo pipefail
export JAVA_HOME="$JAVA_HOME_21_X64"
export PATH="$JAVA_HOME/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"
work=$(mktemp -d "$RUNNER_TEMP/album-observation.XXXXXX")
trap 'rm -rf -- "$work"' EXIT
image='system-images;android-28;default;x86'
python3 -m pip install --only-binary=:all: Pillow==12.3.0 > "$work/pip.log"
sdkmanager "platforms;android-35" "build-tools;35.0.0" "$image" <<< y > "$work/sdk.log"
test -d "$ANDROID_HOME/system-images/android-28/default/x86"
[[ -x "$ANDROID_HOME/emulator/emulator" ]] || sdkmanager emulator > "$work/emulator-sdk.log"
sudo chown "$(id -un)" /dev/kvm
# Pin an ephemeral debug identity for both APKs rather than assuming the location of
# AGP's runner-specific debug keystore. No repository or release signer is read.
keytool -genkeypair -keystore "$work/disposable.p12" -storetype PKCS12 -storepass android -keypass android \
    -alias androiddebugkey -dname "CN=Disposable Android Test" -keyalg RSA -keysize 2048 -validity 2 > "$work/keytool.log" 2>&1
if ! ./gradlew --no-daemon --dependency-verification strict \
    "-Pandroid.injected.signing.store.file=$work/disposable.p12" -Pandroid.injected.signing.store.password=android \
    -Pandroid.injected.signing.store.type=PKCS12 -Pandroid.injected.signing.key.alias=androiddebugkey \
    -Pandroid.injected.signing.key.password=android :app:assembleDebug > "$work/build.log" 2>&1; then
    python3 -B tools/verification/home_failure.py gradle 1 "$work/build.log" || true
    exit 1
fi
apk=app/build/outputs/apk/debug/app-debug.apk
# Compile the permission-free instrumentation separately; no production project sources change.
kit="$ANDROID_HOME/build-tools/35.0.0"
platform="$ANDROID_HOME/platforms/android-35/android.jar"
src=tests/album-observation
mkdir "$work/classes" "$work/dex" "$work/boot"
javac -source 8 -target 8 -classpath "$platform" -d "$work/classes" "$src/AlbumProbe.java" "$src/SyntheticDocuments.java"
jar cf "$work/classes.jar" -C "$work/classes" .
"$kit/d8" --min-api 28 --lib "$platform" --output "$work/dex" "$work/classes.jar"
mkdir "$work/assets"
ffmpeg -nostdin -loglevel error -f lavfi -i 'color=c=0x334477:s=128x128:r=25:d=1' -an -c:v libx264 -pix_fmt yuv420p -movflags +faststart "$work/assets/synthetic.mp4"
"$kit/aapt2" link -I "$platform" -A "$work/assets" --manifest "$src/AndroidManifest.xml" -o "$work/probe-raw.apk"
(cd "$work/dex" && zip -q "$work/probe-raw.apk" classes.dex)
"$kit/zipalign" -f 4 "$work/probe-raw.apk" "$work/probe-aligned.apk"
# Use the same ephemeral debug signer as the baseline source build; no release key or artifact upload.
"$kit/apksigner" sign --ks "$work/disposable.p12" --ks-key-alias androiddebugkey --ks-pass pass:android --key-pass pass:android --out "$work/probe.apk" "$work/probe-aligned.apk"
for item in "$apk" "$work/probe.apk"; do "$kit/apksigner" verify --print-certs "$item" | grep 'Signer #1 certificate SHA-256 digest:'; done > "$work/signers"
test "$(sort -u "$work/signers" | wc -l)" = 1
printf 'Candidate APK SHA-256: %s\n' "$(sha256sum "$apk" | cut -d' ' -f1)"
printf 'Probe APK SHA-256: %s\n' "$(sha256sum "$work/probe.apk" | cut -d' ' -f1)"
test -z "$("$kit/aapt" dump permissions "$work/probe.apk" | grep '^uses-permission' || true)"
# Reuse the established offline lifecycle and guards unmodified. Only the test-case file
# sourced after candidate installation is replaced in this private disposable directory.
cp tests/parity/offline.sh tests/parity/emulator_lifecycle.sh "$work/boot/"
cp "$src/installed-case.sh" "$work/boot/candidate_fixture_cases.sh"
export ANDROID_AVD_HOME="$work/avds"
mkdir "$ANDROID_AVD_HOME"
echo no | avdmanager create avd -n companion-fixture -k "$image" > "$work/avd.log"
test -s "$ANDROID_AVD_HOME/companion-fixture.ini"
sudo unshare --net bash -eu -c '
    ip link set lo up
    test "$(ip -o link show | wc -l)" = 1
    exec sudo -u "$1" -H env ANDROID_HOME="$2" PATH="$3" bash "$4/boot/offline.sh" "$4" companion-fixture "$5" album-observation
' -- "$(id -un)" "$ANDROID_HOME" "$PATH" "$work" "$apk"
