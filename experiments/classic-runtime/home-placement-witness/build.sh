#!/bin/bash
# Verification only, no Gradle or ordinary application packaging.
set -euo pipefail
out=${1:?fresh output directory}
here=$(cd -- "$(dirname -- "$0")" && pwd)
runtime="$here/.."
api="$ANDROID_HOME/platforms/android-35/android.jar"
tools="$ANDROID_HOME/build-tools/35.0.0"
mkdir -m 700 "$out"
bash "$runtime/android-visual/compile.sh" "$api" "$out/source"
# Compile-only Home interface shell copied verbatim: no role ownership or behavior.
cat > "$out/HomeCompanion.java" <<'JAVA'
package org.mimikko.launcher.companion;
import android.view.MotionEvent;
final class HomeCompanion {
    interface GeometryPreview {
        boolean framePresented();
        void observe(MotionEvent local);
        void cancel();
    }
}
JAVA
# Decorate only the synthetic APK copy at its rejection boundary. No extra draws,
# timings, swaps, retries, asset paths or Throwable messages are recorded.
src="$runtime/home-geometry/org/mimikko/launcher/companion"
python3 -B - "$src/LocalHomeGeometryPreview.java" "$out/LocalHomeGeometryPreview.java" <<'PYCAUSE'
import sys
from pathlib import Path
s=Path(sys.argv[1]).read_text()
anchor="private boolean mounted, presented, rejected;"
assert s.count(anchor)==1
# Keep all source line numbers stable in the generated build copy. Capture only
# package-local method locations from the thrown exception, never its message.
helper="""volatile String witnessCause="unset"; private void witnessCause(Throwable failure) {
 StringBuilder b=new StringBuilder(failure.getClass().getSimpleName());
 for(StackTraceElement e:failure.getStackTrace()){
 String c=e.getClassName(); if(c.startsWith("org.mimikko.launcher.companion.")||c.startsWith("jp.live2d.")){
 b.append(' ').append(c.substring(c.lastIndexOf('.')+1).replaceAll("[^A-Za-z0-9]",""));
 b.append(' ').append(e.getMethodName().replaceAll("[^A-Za-z0-9]","")).append(' ').append(e.getLineNumber());
 } if(b.length()>144)break;
 } witnessCause=b.toString(); }"""
s=s.replace(anchor,anchor+' '+helper.replace('\n',' '))
anchor="catch (RuntimeException | LinkageError rejected) {"
assert s.count(anchor)==1
s=s.replace(anchor,anchor+" witnessCause(rejected);")
anchor="if (width <= 0 || height <= 0) {"
assert s.count(anchor)==1
s=s.replace(anchor,anchor+' witnessCause="invalid size "+width+" "+height;')
Path(sys.argv[2]).write_text(s)
PYCAUSE
java -m jdk.compiler/com.sun.tools.javac.Main -proc:none -source 8 -target 8 -Xlint:-options \
    -encoding UTF-8 -cp "$api:$out/source/classes" -d "$out/source/classes" \
    "$out/HomeCompanion.java" "$out/LocalHomeGeometryPreview.java" "$src/HistoricalGeometryInput.java" "$src/HistoricalGeometryFootprint.java" \
    "$here/PlacementActivity.java" "$here/PlacementRunner.java" "$here/GenerateHomeAssets.java"
jar cf "$out/classes.jar" -C "$out/source/classes" .
mkdir "$out/dex"
"$tools/d8" --min-api 28 --lib "$api" --output "$out/dex" "$out/classes.jar"
keytool -genkeypair -alias witness -keyalg RSA -keysize 2048 -validity 10 \
    -dname "CN=Disposable P1 Witness" -keystore "$out/witness.p12" \
    -storetype PKCS12 -storepass synthetic-only -keypass synthetic-only >/dev/null
for variant in A B bad; do
    java -cp "$out/source/classes" org.mimikko.launcher.companion.GenerateHomeAssets \
        "$out/${variant}-generated" "$out/${variant}-assets" "$variant"
    "$tools/aapt2" link --manifest "$here/AndroidManifest.xml" -I "$api" -A "$out/${variant}-assets" \
        -o "$out/${variant}-unsigned.apk"
    jar uf "$out/${variant}-unsigned.apk" -C "$out/dex" classes.dex
    "$tools/zipalign" -f 4 "$out/${variant}-unsigned.apk" "$out/${variant}-aligned.apk"
    "$tools/apksigner" sign --ks "$out/witness.p12" --ks-pass pass:synthetic-only \
        --out "$out/${variant}.apk" "$out/${variant}-aligned.apk"
    "$tools/apksigner" verify "$out/${variant}.apk"
done
