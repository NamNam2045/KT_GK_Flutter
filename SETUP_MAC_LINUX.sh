#!/usr/bin/env bash
set -e

SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)"
OUTPUT_DIR="$SOURCE_DIR/news_app_midterm_ready"

echo "=============================================="
echo "  NEWS APP FLUTTER - AUTO SETUP PROJECT"
echo "=============================================="

if ! command -v flutter >/dev/null 2>&1; then
  echo "[ERROR] Flutter command not found. Please install Flutter SDK first."
  exit 1
fi

rm -rf "$OUTPUT_DIR"

echo "[1/4] Creating base Flutter project..."
flutter create "$OUTPUT_DIR"

echo "[2/4] Copying source files..."
cp -R "$SOURCE_DIR/lib" "$OUTPUT_DIR/"
cp -R "$SOURCE_DIR/test" "$OUTPUT_DIR/"
cp "$SOURCE_DIR/pubspec.yaml" "$OUTPUT_DIR/pubspec.yaml"
cp "$SOURCE_DIR/.gitignore" "$OUTPUT_DIR/.gitignore"
cp "$SOURCE_DIR/README.md" "$OUTPUT_DIR/README.md"

echo "[3/4] Installing packages..."
cd "$OUTPUT_DIR"
flutter pub get

echo "[4/4] Done."
echo "Open this folder in VS Code:"
echo "$OUTPUT_DIR"
echo "Then run: flutter run"
