#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
set -- README.md package.json scripts/pack.sh
for file do
  if [ ! -f "$file" ] || [ -L "$file" ]; then
    echo "Expected regular file: $file" >&2
    exit 1
  fi
done
mkdir -p dist
tar -czf dist/CMCC-feature-local1st-preview-extension-skeleton.tar.gz "$@"
