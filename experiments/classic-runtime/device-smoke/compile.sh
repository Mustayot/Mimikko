#!/bin/sh
# Source-only validation, with the official API jar and no device or build-tool requirement.
set -eu

api=${1:?Usage: sh compile.sh ANDROID_API_35_JAR CLASSES_DIRECTORY}
classes=${2:?Expected an empty output directory}
[ -f "$api" ] && [ ! -e "$classes" ] || {
    echo 'Expected an Android platform jar and a fresh output directory.' >&2
    exit 2
}
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
root=$(CDPATH= cd -- "$here/../../.." && pwd)
prod="$root/app/src/main/java/org/mimikko/launcher/companion"
mkdir "$classes"
# Stand in for generated app IDs. The isolated probes do not bind an ordinary
# M128 foreground role, so they never consume these accessibility resources.
cat > "$classes/R.java" <<'JAVA'
package com.android.launcher3;
public final class R {
    public static final class id { public static final int classic_foreground_face_action = 0x7f010001; }
    public static final class string {
        public static final int classic_foreground_figure = 0x7f020001;
        public static final int classic_foreground_face_action = 0x7f020002;
    }
}
JAVA
java -m jdk.compiler/com.sun.tools.javac.Main -proc:none -source 8 -target 8 -Xlint:-options -encoding UTF-8 -cp "$api" -d "$classes" "$classes/R.java" \
    "$here/ClassicHomePlayback.java" "$here/ProbeSpeech.java" "$here/SmokeActivity.java" "$here/SmokeRunner.java" "$here/SyntheticPack.java" \
    "$prod/ClassicActions.java" "$prod/ClassicActionTiming.java" "$prod/ClassicAppearance.java" \
    "$prod/ClassicFrame.java" "$prod/ClassicGaze.java" "$prod/ClassicGeometry.java" "$prod/ClassicVoiceProfile.java" "$prod/ClassicGesture.java" "$prod/ClassicPower.java" "$prod/ClassicConnectivity.java" \
    "$prod/ClassicGlWindow.java" "$prod/ClassicHitAreas.java" "$prod/ClassicMotionState.java" \
    "$prod/ClassicPack.java" "$prod/ClassicPose.java" "$prod/ClassicVisualPack.java" "$prod/ClassicPlaybackProof.java" "$prod/ClassicVerifiedFiles.java" \
    "$prod/ClassicPosition.java" "$prod/ClassicPagePlacement.java" "$prod/ClassicPositionInput.java" "$prod/CompanionDisplayControls.java" \
    "$prod/ClassicPerformer.java" "$prod/ClassicRenderLoop.java" \
    "$prod/ClassicSession.java" "$prod/ClassicShake.java" "$prod/ClassicHeldFrame.java" "$prod/ClassicSurface.java" "$prod/ClassicVariant.java" \
    "$prod/CompanionVoiceControls.java" "$prod/ClassicVoice.java"
rm "$classes/R.java"
