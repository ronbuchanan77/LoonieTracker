#!/bin/sh
# Builds the LoonieTracker app (Debug) into ./build and opens it.
# Quits a copy that is already running first, so you always get the new build.
set -e
cd "$(dirname "$0")/.."

# The build number is the commit count; the About window shows it with the build date.
BUILD=$(git rev-list --count HEAD)
BUILD_DATE=$(LC_ALL=C date '+%-d %b %Y')

xcodebuild -project App/LoonieTracker.xcodeproj -scheme LoonieTracker \
    -configuration Debug -destination "platform=macOS,arch=$(uname -m)" \
    CURRENT_PROJECT_VERSION="$BUILD" BUILD_DATE="$BUILD_DATE" \
    -derivedDataPath build -quiet build

if pgrep -xq LoonieTracker; then
    osascript -e 'quit app id "app.loonietracker.LoonieTracker"' || true
    while pgrep -xq LoonieTracker; do sleep 0.2; done
fi
open build/Build/Products/Debug/LoonieTracker.app
