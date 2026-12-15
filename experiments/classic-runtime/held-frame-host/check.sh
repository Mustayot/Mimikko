#!/bin/sh
# Mesa + host JDK 21. The jar is Android API signatures, not Android execution.
set -eu
[ "$#" = 1 ] || { echo "usage: $0 /path/to/android-35/android.jar" >&2; exit 2; }
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
prod="$here/../../../app/src/main/java/org/mimikko/launcher/companion"
out=$(mktemp -d)
trap 'rm -rf -- "$out"' EXIT HUP INT TERM
java -m jdk.compiler/com.sun.tools.javac.Main --enable-preview -source 21 -target 21 \
    -cp "$1" -d "$out" "$prod/ClassicHeldFrame.java" "$here/ClassicHeldFrameMesa.java"
EGL_PLATFORM=surfaceless LIBGL_ALWAYS_SOFTWARE=1 \
    java --enable-preview --enable-native-access=ALL-UNNAMED -cp "$1:$out" \
    org.mimikko.launcher.companion.ClassicHeldFrameMesa
