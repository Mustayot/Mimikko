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
java -m jdk.compiler/com.sun.tools.javac.Main -proc:none -source 8 -target 8 -Xlint:-options -encoding UTF-8 -cp "$api" -d "$classes" \
    "$here/ClassicHomePlayback.java" "$here/ProbeSpeech.java" "$here/SmokeActivity.java" "$here/SmokeRunner.java" "$here/SyntheticPack.java" \
    "$prod/ClassicActions.java" "$prod/ClassicActionTiming.java" "$prod/ClassicAppearance.java" \
    "$prod/ClassicDisplayedFrame.java" \
    "$prod/ClassicFrame.java" "$prod/ClassicGaze.java" "$prod/ClassicGeometry.java" "$prod/ClassicVoiceProfile.java" "$prod/ClassicGesture.java" "$prod/ClassicPower.java" "$prod/ClassicConnectivity.java" \
    "$prod/ClassicGlWindow.java" "$prod/ClassicHitAreas.java" "$prod/ClassicMotionState.java" \
    "$prod/ClassicPack.java" "$prod/ClassicVisualPack.java" "$prod/ClassicPlaybackProof.java" "$prod/ClassicVerifiedFiles.java" \
    "$prod/ClassicPosition.java" "$prod/ClassicPagePlacement.java" "$prod/ClassicPositionInput.java" "$prod/CompanionDisplayControls.java" \
    "$prod/ClassicPerformer.java" "$prod/ClassicRenderLoop.java" \
    "$prod/ClassicSession.java" "$prod/ClassicShake.java" "$prod/ClassicHeldFrame.java" "$prod/ClassicSurface.java" "$prod/ClassicVariant.java" \
    "$prod/CompanionVoiceControls.java"
