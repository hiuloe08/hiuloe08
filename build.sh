#!/usr/bin/env bash
# Build 8Ball tweak trên máy local (macOS hoặc Linux có Theos + iOS SDK).
#   chmod +x build.sh && ./build.sh
set -euo pipefail

: "${THEOS:=$HOME/theos}"
export THEOS

if [ ! -d "$THEOS/makefiles" ]; then
  echo ">> Chưa có Theos, cài vào $THEOS ..."
  git clone --depth 1 https://github.com/theos/theos.git "$THEOS"
  git -C "$THEOS" submodule update --init --depth 1 --recursive
fi

echo ">> Theos: $THEOS"
echo ">> Bắt đầu build ..."
make clean || true
make package FINALPACKAGE=1 DEBUG=0 "$@"

echo
echo ">> Xong. File .deb:"
ls -lh packages/*.deb
