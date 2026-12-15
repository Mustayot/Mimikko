#!/bin/sh
# Replace nothing; the sole input is a freshly generated sine wave, not a voice asset.
set -euC
out=${1:?Usage: sh generate-audio.sh NEW_FILE.ogg}
ffmpeg -v error -xerror -nostdin -f lavfi -i 'sine=frequency=440:sample_rate=44100:duration=0.40' \
    -af volume=0.08 -map_metadata -1 -c:a libvorbis -f ogg pipe:1 > "$out"
