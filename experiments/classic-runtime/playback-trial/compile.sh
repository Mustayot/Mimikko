#!/bin/sh
# Existing visual compile profile, plus playback trial source; no APK or device.
set -eu
[ "$#" -eq 2 ] || { echo "Usage: sh compile.sh API_35_JAR NEW_OUTPUT" >&2; exit 2; }
api=$(realpath "$1")
out=$2
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
runtime=$(CDPATH= cd -- "$here/.." && pwd)
sh "$runtime/android-visual/compile.sh" "$api" "$out"
java -m jdk.compiler/com.sun.tools.javac.Main -proc:none -source 8 -target 8 -Xlint:-options \
    -encoding UTF-8 -cp "$api:$out/classes" -d "$out/classes" \
    "$runtime/android/org/mimikko/launcher/companion/ClassicPlaybackTrial.java" \
    "$runtime/../../app/src/main/java/org/mimikko/launcher/companion/ClassicVoice.java" \
    "$runtime/android/org/mimikko/launcher/companion/PlaybackTrialOwner.java" \
    "$here/PlaybackSpec.java" "$here/PlaybackEvidence.java" "$here/PlaybackActivity.java" "$here/PlaybackRunner.java" \
    "$here/PlaybackInputHost.java" "$here/PlaybackTrialHost.java" "$here/PlaybackTrialOwnerHost.java"
