#!/bin/sh
# Explicit local build only. No asset staging, device access or network.
set -eu
[ "$#" -eq 1 ] || { echo 'Usage: sh build.sh NEW_OUTPUT' >&2; exit 2; }
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
exec sh "$here/../android-visual/build.sh" "$1" --private-playback
