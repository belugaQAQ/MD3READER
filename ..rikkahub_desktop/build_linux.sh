#!/bin/bash
# RikkaHub Desktop - Linux Build Script
# Usage: ./build_linux.sh [--release] [--clean]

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
echo "  RikkaHub Desktop - Linux Build"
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

echo "[5/6] Building Linux ($BUILD_MODE)..."
flutter build linux $BUILD_FLAGS

# Package
echo "[6/6] Packaging..."
BUILD_PATH="build/linux/x64/$BUILD_MODE"
OUTPUT_PATH="dist/rikkahub-desktop-linux-x64"

rm -rf "$OUTPUT_PATH"
mkdir -p "$OUTPUT_PATH"
cp -r "$BUILD_PATH"/* "$OUTPUT_PATH/"

echo ""
echo "========================================"
echo "  Build completed successfully!"
echo "========================================"
echo ""
echo "Output: $OUTPUT_PATH"
echo "Executable: $OUTPUT_PATH/rikkahub_desktop"
echo ""

# Create tarball
TAR_PATH="dist/rikkahub-desktop-linux-x64.tar.gz"
tar -czf "$TAR_PATH" -C dist "rikkahub-desktop-linux-x64"
echo "Tarball: $TAR_PATH"
