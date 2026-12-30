# script runs after the build
#FW_FILE_NAME="$(find padavan-ng/trunk/images -type f -regextype posix-extended -iregex ".*\.(trx|bin)$" \
#                        -printf "%T@\t%f\n" | sort -V | tail -1 | cut -f2)"
#cp "padavan-ng/trunk/images/$FW_FILE_NAME" .
#echo "FW_FILE_NAME=$FW_FILE_NAME" >> $GITHUB_ENV
#stat "padavan-ng/trunk/images/$FW_FILE_NAME"
# ======================================================================

#!/bin/bash
set -euo pipefail

echo "=== Post-build start: $(date) ==="

IMAGES_DIR="padavan-ng/trunk/images"

if [ ! -d "$IMAGES_DIR" ]; then
  echo "ERROR: directory $IMAGES_DIR not found"
  exit 1
fi

FW_PATH="$(find "$IMAGES_DIR" -type f \
  -regextype posix-extended -iregex ".*\.(trx|bin)$" \
  -printf "%T@\t%p\n" | sort -n | tail -1 | cut -f2-)"

if [ -z "$FW_PATH" ]; then
  echo "ERROR: firmware file not found in $IMAGES_DIR"
  ls -la "$IMAGES_DIR"
  exit 1
fi

FW_FILE_NAME="$(basename "$FW_PATH")"
cp "$FW_PATH" .

if [ -n "${GITHUB_ENV:-}" ]; then
  echo "FW_FILE_NAME=$FW_FILE_NAME" >> "$GITHUB_ENV"
fi

echo "Firmware: $FW_FILE_NAME"
stat "$FW_PATH"
