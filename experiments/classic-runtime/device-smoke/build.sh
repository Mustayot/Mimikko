#!/bin/sh
# Build only a disposable, self-instrumented APK. Never installs or starts a device.
set -eu

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
sdk=${ANDROID_HOME:?Set ANDROID_HOME to an installed Android SDK}
version=${CLASSIC_SMOKE_BUILD_TOOLS:-35.0.0}
api="$sdk/platforms/android-35/android.jar"
bt="$sdk/build-tools/$version"
[ -f "$api" ] || { echo 'Missing Android API 35.' >&2; exit 2; }
for tool in aapt2 d8 zipalign apksigner; do
    [ -x "$bt/$tool" ] || { echo "Missing Android build tool: $tool." >&2; exit 2; }
done
for tool in java keytool ffmpeg; do
    command -v "$tool" >/dev/null || { echo "Missing host tool: $tool." >&2; exit 2; }
done

jar_tool() {
    if command -v jar >/dev/null; then jar "$@"; else
        java -m jdk.jartool/sun.tools.jar.Main "$@"
    fi
}

out=$(mktemp -d "${TMPDIR:-/tmp}/mimikko-classic-smoke.XXXXXXXX")
mkdir "$out/dex" "$out/assets"
sh "$here/generate-audio.sh" "$out/assets/probe.ogg" "$out/assets/probe.pin"

sh "$here/compile.sh" "$api" "$out/classes"
jar_tool cf "$out/smoke.jar" -C "$out/classes" .
"$bt/d8" --release --min-api 28 --lib "$api" --output "$out/dex" "$out/smoke.jar"
"$bt/aapt2" link --manifest "$here/AndroidManifest.xml" -I "$api" \
    -A "$out/assets" -o "$out/unsigned.apk"
jar_tool uf "$out/unsigned.apk" -C "$out/dex" classes.dex
"$bt/zipalign" -f 4 "$out/unsigned.apk" "$out/aligned.apk"
# Ephemeral test key, unique to this APK build. Do not use for Mimikko releases.
keytool -genkeypair -alias smoke -keyalg RSA -keysize 2048 -validity 90 \
    -storetype PKCS12 -dname "CN=Mimikko Synthetic Smoke" -keystore "$out/test.p12" \
    -storepass only-for-smoke -keypass only-for-smoke >/dev/null
"$bt/apksigner" sign --ks "$out/test.p12" --ks-pass pass:only-for-smoke \
    --out "$out/classic-synthetic-smoke.apk" "$out/aligned.apk"
"$bt/apksigner" verify "$out/classic-synthetic-smoke.apk"
printf '%s\n' "$out/classic-synthetic-smoke.apk"
