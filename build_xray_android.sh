#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOOLS="$ROOT/.build-tools"
SRC="$TOOLS/AndroidLibXrayLite"
mkdir -p "$TOOLS" "$ROOT/app/libs"

command -v go >/dev/null || { echo "Go is required. Install Go 1.27+ and retry."; exit 1; }
command -v git >/dev/null || { echo "Git is required."; exit 1; }

export PATH="$(go env GOPATH)/bin:$PATH"
if ! command -v gomobile >/dev/null; then
  go install golang.org/x/mobile/cmd/gomobile@latest
fi

if [ ! -d "$SRC/.git" ]; then
  git clone --depth 1 https://github.com/2dust/AndroidLibXrayLite.git "$SRC"
fi

# Pin the upstream revision whose gomobile API exposes StartLoop(config, tunFd).
git -C "$SRC" fetch --depth 1 origin 2588aa7d8eb8
git -C "$SRC" checkout --detach FETCH_HEAD

cd "$SRC"
gomobile init
go mod download
gomobile bind -v -target=android -androidapi 24 \
  -trimpath -ldflags='-s -w -buildid= -checklinkname=0' \
  -o "$ROOT/app/libs/libv2ray.aar" . 

echo "Built app/libs/libv2ray.aar"
echo "Now open the project in Android Studio and build the APK."
