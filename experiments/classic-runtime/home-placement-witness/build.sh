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
java -m jdk.compiler/com.sun.tools.javac.Main -proc:none -source 8 -target 8 -Xlint:-options \
    -encoding UTF-8 -cp "$api:$out/source/classes" -d "$out/source/classes" \
    "$out/HomeCompanion.java" "$runtime/home-geometry/org/mimikko/launcher/companion/"*.java \
    "$here/PlacementActivity.java" "$here/PlacementWitness.java" "$here/PhysicalDriver.java" "$here/GenerateHomeAssets.java"
jar cf "$out/classes.jar" -C "$out/source/classes" .
optional="${api%/*}/optional"
libs="$optional/android.test.runner.jar:$optional/android.test.base.jar"
mkdir "$out/test-classes" "$out/test-dex"
java -m jdk.compiler/com.sun.tools.javac.Main -proc:none -source 8 -target 8 -Xlint:-options \
    -encoding UTF-8 -cp "$api:$libs:$out/source/classes" -d "$out/test-classes" "$here/PhysicalPlacementTest.java"
jar cf "$out/test.jar" -C "$out/test-classes" .
"$tools/d8" --min-api 28 --lib "$api" --lib "$optional/android.test.runner.jar" --lib "$optional/android.test.base.jar" \
    --classpath "$out/classes.jar" --output "$out/test-dex" "$out/test.jar"
mkdir "$out/dex"
"$tools/d8" --min-api 28 --lib "$api" --output "$out/dex" "$out/classes.jar"
keytool -genkeypair -alias witness -keyalg RSA -keysize 2048 -validity 10 \
    -dname "CN=Disposable P1 Witness" -keystore "$out/witness.p12" \
    -storetype PKCS12 -storepass synthetic-only -keypass synthetic-only >/dev/null
"$tools/aapt2" link --manifest "$here/TestManifest.xml" -I "$api" -o "$out/test-unsigned.apk"
jar uf "$out/test-unsigned.apk" -C "$out/test-dex" classes.dex
"$tools/zipalign" -f 4 "$out/test-unsigned.apk" "$out/test-aligned.apk"
"$tools/apksigner" sign --ks "$out/witness.p12" --ks-pass pass:synthetic-only --out "$out/test.apk" "$out/test-aligned.apk"
"$tools/apksigner" verify "$out/test.apk"
for variant in A B bad; do
    java -cp "$out/source/classes" org.mimikko.launcher.companion.GenerateHomeAssets \
        "$out/${variant}-generated" "$out/${variant}-assets" "$variant"
    marker=$variant; if [[ "$variant" == bad ]]; then marker=X; fi
    printf %s "$marker" > "$out/${variant}-assets/witness-variant.txt"
    "$tools/aapt2" link --manifest "$here/AndroidManifest.xml" -I "$api" -A "$out/${variant}-assets" \
        -o "$out/${variant}-unsigned.apk"
    jar uf "$out/${variant}-unsigned.apk" -C "$out/dex" classes.dex
    "$tools/zipalign" -f 4 "$out/${variant}-unsigned.apk" "$out/${variant}-aligned.apk"
    "$tools/apksigner" sign --ks "$out/witness.p12" --ks-pass pass:synthetic-only \
        --out "$out/${variant}.apk" "$out/${variant}-aligned.apk"
    "$tools/apksigner" verify "$out/${variant}.apk"
done
