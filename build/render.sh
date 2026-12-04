#!/bin/sh
# Render build/page.html to build/raw.png at exactly 1024x1024 with headless Microsoft Edge.
set -e
cd "$(dirname "$0")/.."
EDGE="/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"
ROOT="$(cygpath -m "$PWD")"
PROFILE="$(cd .. && cygpath -m "$PWD")/.edge-render-profile"
"$EDGE" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
  --window-size=1024,1024 --user-data-dir="$PROFILE" \
  --screenshot="$ROOT/build/raw.png" "file:///$ROOT/build/page.html"
ls -l build/raw.png
