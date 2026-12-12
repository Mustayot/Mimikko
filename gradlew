#!/bin/sh
set -eu
cd "$(dirname "$0")"
python3 tools/build/prepare_home.py
exec "${JAVA_HOME:+$JAVA_HOME/bin/}java" -classpath gradle/wrapper/gradle-wrapper.jar org.gradle.wrapper.GradleWrapperMain "$@"
