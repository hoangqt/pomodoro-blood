#!/bin/bash
set -euo pipefail

VERSION="${1:-0.1.0}"
if [[ ! "$VERSION" =~ ^[0-9]+(\.[0-9]+){2}$ ]]; then
  echo "version must be numeric semver (for example, 0.1.0)" >&2
  exit 2
fi
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP="$ROOT/dist/Pomodoro.app"
CONTENTS="$APP/Contents"
RESOURCES="$CONTENTS/Resources"
ICONSET="$ROOT/dist/Pomodoro.iconset"

rm -rf "$APP" "$ICONSET"
mkdir -p "$CONTENTS/MacOS" "$RESOURCES/assets" "$ICONSET"
cp "$ROOT/build/pomodoro" "$CONTENTS/MacOS/pomodoro-bin"
cp "$ROOT/assets/chime.wav" "$RESOURCES/assets/chime.wav"
swift "$ROOT/scripts/make-icon.swift" "$ROOT/assets/pomodoro.svg" "$ICONSET"
iconutil -c icns "$ICONSET" -o "$RESOURCES/Pomodoro.icns"
rm -rf "$ICONSET"

cat > "$CONTENTS/MacOS/Pomodoro" <<'LAUNCHER'
#!/bin/sh
set -eu
HERE="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
RESOURCES="$HERE/../Resources"
export POMODORO_CHIME_PATH="$RESOURCES/assets/chime.wav"
cd "$RESOURCES"
exec "$HERE/pomodoro-bin" "$@"
LAUNCHER
chmod 755 "$CONTENTS/MacOS/Pomodoro" "$CONTENTS/MacOS/pomodoro-bin"

cat > "$CONTENTS/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleDevelopmentRegion</key><string>en</string>
    <key>CFBundleExecutable</key><string>Pomodoro</string>
    <key>CFBundleIconFile</key><string>Pomodoro.icns</string>
    <key>CFBundleIdentifier</key><string>dev.hoangqt.pomodoro</string>
    <key>CFBundleName</key><string>Pomodoro</string>
    <key>CFBundlePackageType</key><string>APPL</string>
    <key>CFBundleShortVersionString</key><string>$VERSION</string>
    <key>CFBundleVersion</key><string>$VERSION</string>
    <key>LSMinimumSystemVersion</key><string>15.0</string>
    <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PLIST

plutil -lint "$CONTENTS/Info.plist"
codesign --force --deep --sign - "$APP"
codesign --verify --deep --strict --verbose=2 "$APP"
mkdir -p "$ROOT/dist"
ditto -c -k --sequesterRsrc --keepParent "$APP" "$ROOT/dist/Pomodoro-macos-arm64.zip"
cd "$ROOT/dist"
shasum -a 256 Pomodoro-macos-arm64.zip > Pomodoro-macos-arm64.zip.sha256
