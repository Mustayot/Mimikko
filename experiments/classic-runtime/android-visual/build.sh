#!/bin/sh
# Explicit disposable APK build only. No asset packaging, device, network or installation.
set -eu
: "${ANDROID_HOME:?Set ANDROID_HOME to an existing API 35 SDK}"
out=${1:?Usage: sh build.sh NEW_LOCAL_DIRECTORY}
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
profile=visual
signer="Disposable Classic Visual Probe"
case "${2-}" in
    '') ;;
    --private-playback) here="$here/../playback-trial"; profile=playback; signer="Disposable Classic Playback Probe" ;;
    *) echo 'Unknown private build profile' >&2; exit 2 ;;
esac
[ "$#" -le 2 ] || exit 2
api="$ANDROID_HOME/platforms/android-35/android.jar"
tools="$ANDROID_HOME/build-tools/${CLASSIC_VISUAL_BUILD_TOOLS:-35.0.0}"
for t in aapt2 d8 zipalign apksigner; do
    [ -x "$tools/$t" ] || { echo "Missing approved build tool: $t" >&2; exit 2; }
done
[ -f "$api" ] && [ ! -e "$out" ] || { echo 'Expected API 35 and fresh output' >&2; exit 2; }
umask 077
mkdir "$out"
sh "$here/compile.sh" "$api" "$out/source"
mkdir "$out/dex"
jar_cmd() { java -m jdk.jartool/sun.tools.jar.Main "$@"; }
if [ "$profile" = playback ]; then
    python3 -B "$here/trial-bytecode.py" "$out/source/classes" "$out/bytecode.jar"
else
    jar_cmd cf "$out/bytecode.jar" -C "$out/source/classes" .
fi
"$tools/d8" --min-api 28 --lib "$api" --output "$out/dex" "$out/bytecode.jar"
"$tools/aapt2" link --manifest "$here/AndroidManifest.xml" -I "$api" -o "$out/unsigned.apk"
jar_cmd uf "$out/unsigned.apk" -C "$out/dex" classes.dex
"$tools/zipalign" -f 4 "$out/unsigned.apk" "$out/aligned.apk"
keytool -genkeypair -alias isolated -keyalg RSA -keysize 2048 -validity 10 \
    -dname "CN=$signer" -keystore "$out/disposable.p12" \
    -storetype PKCS12 -storepass test-probe-only -keypass test-probe-only >/dev/null
"$tools/apksigner" sign --ks "$out/disposable.p12" --ks-pass pass:test-probe-only \
    --out "$out/classic-$profile-probe.apk" "$out/aligned.apk"
"$tools/apksigner" verify "$out/classic-$profile-probe.apk"
printf '%s\n' "$out/classic-$profile-probe.apk"
