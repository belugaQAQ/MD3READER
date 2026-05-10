#!/bin/bash
# RikkaHub Desktop - macOS Build Script
# Usage: ./build_macos.sh [--release] [--clean]

set -e

RELEASE=false
CLEAN=false

for arg in "$@"; do
    case $arg in
        --release) RELEASE=true ;;
        --clean) CLEAN=true ;;
    esac
done

echo "========================================"
echo "  RikkaHub Desktop - macOS Build"
echo "========================================"
echo ""

# Check Flutter
echo "[1/6] Checking Flutter installation..."
if ! command -v flutter &> /dev/null; then
    echo "ERROR: Flutter not found. Please install Flutter first."
    exit 1
fi
flutter --version | head -1

# Clean if requested
if [ "$CLEAN" = true ]; then
    echo "[2/6] Cleaning build artifacts..."
    flutter clean
    flutter pub get
else
    echo "[2/6] Getting dependencies..."
    flutter pub get
fi

# Generate code
echo "[3/6] Running build_runner..."
flutter pub run build_runner build --delete-conflicting-outputs

# Run tests
echo "[4/6] Running tests..."
flutter test --reporter compact || echo "WARNING: Some tests failed, continuing build..."

# Build
BUILD_MODE="debug"
BUILD_FLAGS=""
if [ "$RELEASE" = true ]; then
    BUILD_MODE="release"
    BUILD_FLAGS="--release"
fi

echo "[5/6] Building macOS ($BUILD_MODE)..."
flutter build macos $BUILD_FLAGS

# Package
echo "[6/6] Packaging..."
BUILD_PATH="build/macos/Build/Products/$BUILD_MODE"
OUTPUT_PATH="dist/rikkahub-desktop-macos.app"

rm -rf "$OUTPUT_PATH"
cp -r "$BUILD_PATH/rikkahub_desktop.app" "$OUTPUT_PATH"

echo ""
echo "========================================"
echo "  Build completed successfully!"
echo "========================================"
echo ""
echo "Output: $OUTPUT_PATH"
echo ""

# Create DMG (requires create-dmg or hdiutil)
if [ "$RELEASE" = true ]; then
    DMG_PATH="dist/rikkahub-desktop-macos.dmg"
    echo "Creating DMG..."
    hdiutil create -volname "RikkaHub Desktop" -srcfolder "$OUTPUT_PATH" -ov -format UDZO "$DMG_PATH"
    echo "DMG: $DMG_PATH"
fi
