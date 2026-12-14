#!/bin/sh
# Builds a universal (Apple silicon + Intel) Release of LoonieTracker and
# packages it as a .dmg (drag to Applications to install) in build/dist/, ready to attach to a GitHub
# Release. The app is ad-hoc signed, not notarized.
#
# Usage: scripts/package-release.sh
set -e
cd "$(dirname "$0")/.."

xcodebuild -project App/LoonieTracker.xcodeproj -scheme LoonieTracker -configuration Release \
    -destination "generic/platform=macOS" ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
    -derivedDataPath build/release -quiet build

APP=build/release/Build/Products/Release/LoonieTracker.app
VERSION=$(/usr/libexec/PlistBuddy -c "Print CFBundleShortVersionString" "$APP/Contents/Info.plist")
DIST=build/dist
rm -rf "$DIST" && mkdir -p "$DIST/dmg"

codesign --force --deep --sign - "$APP"

cp -R "$APP" "$DIST/dmg/"
ln -s /Applications "$DIST/dmg/Applications"
mkdir "$DIST/dmg/.background"
cp dmg/background.tiff "$DIST/dmg/.background/"
cp dmg/DS_Store "$DIST/dmg/.DS_Store" # the saved window layout
hdiutil create -volname LoonieTracker -fs HFS+ -srcfolder "$DIST/dmg" -ov -format UDZO \
    "$DIST/LoonieTracker-$VERSION.dmg" >/dev/null
rm -rf "$DIST/dmg"
cp "$DIST/LoonieTracker-$VERSION.dmg" "$DIST/LoonieTracker.dmg"

(cd "$DIST" && shasum -a 256 LoonieTracker*.dmg > SHA256SUMS.txt)
ls -lh "$DIST"
