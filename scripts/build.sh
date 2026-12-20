#!/bin/sh
# Build the zip to upload to AMO for a target:
#   prerelease -> self-distributed build, updated through update_manifest.json
#   production -> build for the public AMO listing
set -eu

TARGET="${1:-}"

cd "$(dirname "$0")/.."
scripts/assemble.sh "$TARGET"

VERSION="$(jq -r '.version' "build/$TARGET/manifest.json")"

web-ext build \
    --source-dir "build/$TARGET" \
    --artifacts-dir web-ext-artifacts \
    --filename "container_reuse-$TARGET-$VERSION.zip" \
    --overwrite-dest
