#!/bin/sh
# Builds a universal (Apple silicon + Intel) Release of LoonieTracker.app in build/release/Build/Products/Release/.
# The app is signed ad hoc, for this Mac only. scripts/release.sh signs it again for release.
set -e
cd "$(dirname "$0")/.."

# The build number is the commit count; the About window shows it with the build date.
BUILD=$(git rev-list --count HEAD)
BUILD_DATE=$(LC_ALL=C date '+%-d %b %Y')

xcodebuild -project App/LoonieTracker.xcodeproj -scheme LoonieTracker -configuration Release \
    -destination "generic/platform=macOS" ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
    CURRENT_PROJECT_VERSION="$BUILD" BUILD_DATE="$BUILD_DATE" \
    -derivedDataPath build/release -quiet build
echo "Built build/release/Build/Products/Release/LoonieTracker.app"
