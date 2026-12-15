#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
set -- README.md README_en.md package.json scripts/pack.sh
for song in ai-baby moonhome; do
  dir=examples/$song
  set -- "$@" "$dir/$song.mp3" "$dir/$song.musicxml" "$dir/$song.pdf" "$dir/preview.png"
done
for file do
  if [ ! -f "$file" ] || [ -L "$file" ]; then
    echo "Expected regular file: $file" >&2
    exit 1
  fi
done
mkdir -p dist
tar -czf dist/CMCC-feature-local1st-preview-extension-skeleton.tar.gz "$@"
