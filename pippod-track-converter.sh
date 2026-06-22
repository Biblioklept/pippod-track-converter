#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

find "$SCRIPT_DIR" -type f -iname "*.flac" | while read -r file; do
    base="${file%.*}"
    output="${base}.mp3"

    echo "Converting: $file"

    ffmpeg -y \
        -i "$file" \
        -ar 44100 \
        -sample_fmt s16 \
        -codec:a libmp3lame \
        -q:a 2 \
        "$output"
done

echo "Done."