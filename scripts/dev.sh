#!/bin/sh
# Run the extension in a temporary Firefox profile.
set -eu

cd "$(dirname "$0")/.."
scripts/assemble.sh production

web-ext run --source-dir build/production
