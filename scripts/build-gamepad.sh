#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
set -eu
cd "$(dirname "$0")/.."
out=build/guest-gamepad/GamepadOutput.plugin
mkdir -p "$out"
plutil -convert binary1 -o "$out/Info.plist" guest/gamepad/Info.plist
IOS_MIN="${IOS_MIN:-$(xcrun --sdk iphoneos --show-sdk-version)}"
xcrun --sdk iphoneos clang -arch arm64e -miphoneos-version-min="$IOS_MIN" -Os -fobjc-arc -bundle \
    -framework Foundation -framework IOKit -Wl,-undefined,dynamic_lookup \
    guest/gamepad/Output.m -o "$out/GamepadOutput"
codesign -f -s - "$out"
