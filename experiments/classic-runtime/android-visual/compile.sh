#!/bin/sh
# Source-only probe validation. This script never assembles or installs an APK.
set -eu
api=${1:?Usage: sh compile.sh ANDROID_API_35_JAR NEW_OUTPUT_DIRECTORY}
out=${2:?Expected a fresh isolated output directory}
[ -f "$api" ] && [ ! -e "$out" ] || {
    echo 'Expected an existing Android platform jar and fresh output directory.' >&2
    exit 2
}
dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
root=$(CDPATH= cd -- "$dir/../../.." && pwd)
runtime="$root/experiments/classic-runtime"
prod="$root/app/src/main/java/org/mimikko/launcher/companion"
mkdir "$out"
sh "$runtime/device-smoke/compile.sh" "$api" "$out/classes"
python3 -B "$runtime/stage.py" "$root" "$out/core"
cat > "$out/BuildConfig.java" <<'JAVA'
package com.android.launcher3;
public final class BuildConfig {
    public static final boolean DEBUG = true;
    public static final boolean COMPANION_FIXTURE = false;
    public static final String CLASSIC_ORIGINAL_CATALOG_SHA256 = "";
}
JAVA
python3 -B - "$out" <<'PYTHON'
from pathlib import Path
import sys
root = Path(sys.argv[1])
with (root / "core.args").open("w", encoding="utf-8") as run:
    for file in sorted((root / "core").rglob("*.java")):
        run.write('"' + str(file).replace("\\", "\\\\").replace('"', '\\"') + '"\n')
PYTHON
java -m jdk.compiler/com.sun.tools.javac.Main -proc:none -source 8 -target 8 -Xlint:-options \
    -encoding UTF-8 -cp "$api:$out/classes" -d "$out/classes" "@$out/core.args" \
    "$out/BuildConfig.java" "$prod/ClassicReviewedCatalog.java" \
    "$prod/ClassicExport.java" "$prod/ClassicReadiness.java" "$prod/ClassicRuntime.java" "$prod/ClassicAlarmVoice.java" \
    "$prod/ClassicPagePlacement.java" \
    "$prod/ClassicSelectionStore.java" "$prod/ClassicWardrobe.java" "$prod/ClassicWardrobeEntry.java" \
    "$runtime/android/jp/live2d/motion/ClassicMotionStart.java" \
    "$runtime/android/jp/live2d/physics/ClassicHairState.java" \
    "$runtime/android/jp/live2d/ClassicSavedParameters.java" \
    "$runtime/android/org/mimikko/launcher/companion/ClassicGles.java" \
    "$dir/ClassicAndroidVisualProbe.java" "$dir/VisualProbeSpec.java" \
    "$dir/VisualSurfaceLease.java" "$dir/VisualTrialPair.java" "$dir/VisualProbeActivity.java" "$dir/VisualProbeRunner.java" "$dir/VisualSyntheticFixture.java"
