#!/bin/sh
# Assemble the extension sources for a target into build/<target>/.
#   production -> manifest.json as is (public AMO listing)
#   prerelease -> manifest.json patched with the prerelease add-on id and the GitHub update_url
set -eu

PRERELEASE_ID="{e5ae7018-948b-48eb-80a6-8f83a855a7d5}"
PRERELEASE_UPDATE_URL="https://raw.githubusercontent.com/LaGregance/firefox-container-reuse/refs/heads/main/update_manifest.json"

TARGET="${1:-}"
case "$TARGET" in
    prerelease|production) ;;
    *) echo "Usage: $0 <prerelease|production>" >&2; exit 1 ;;
esac

cd "$(dirname "$0")/.."

OUT="build/$TARGET"
rm -rf "$OUT"
mkdir -p "$OUT"
cp background.js "$OUT/"
cp -R icons "$OUT/"

if [ "$TARGET" = "prerelease" ]; then
    jq --indent 4 \
        --arg id "$PRERELEASE_ID" \
        --arg update_url "$PRERELEASE_UPDATE_URL" \
        '.browser_specific_settings.gecko.id = $id
         | .browser_specific_settings.gecko.update_url = $update_url' \
        manifest.json > "$OUT/manifest.json"
else
    cp manifest.json "$OUT/manifest.json"
fi

echo "Assembled $OUT"
