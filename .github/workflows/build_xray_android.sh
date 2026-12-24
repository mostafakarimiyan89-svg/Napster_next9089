#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOOLS="$ROOT/.build-tools"
SRC="$TOOLS/AndroidLibXrayLite"

mkdir -p "$TOOLS" "$ROOT/app/libs"

command -v go >/dev/null 2>&1 || { echo "Go is required."; exit 1; }
command -v git >/dev/null 2>&1 || { echo "Git is required."; exit 1; }
command -v java >/dev/null 2>&1 || { echo "JDK is required."; exit 1; }

export PATH="$(go env GOPATH)/bin:$PATH"

# Use the maintained upstream branch rather than fetching an unavailable
# unadvertised commit SHA.
if [ ! -d "$SRC/.git" ]; then
  git clone --depth 1 --branch main https://github.com/2dust/AndroidLibXrayLite.git "$SRC"
else
  git -C "$SRC" fetch --depth 1 origin main
  git -C "$SRC" checkout -B main FETCH_HEAD
fi

cd "$SRC"

# The upstream build generates and copies Xray data assets before gomobile bind.
mkdir -p assets data
bash gen_assets.sh download
shopt -s nullglob
data_files=(data/*.dat)
if [ ${#data_files[@]} -eq 0 ]; then
  echo "No .dat files were generated in AndroidLibXrayLite/data."
  exit 1
fi
cp -v "${data_files[@]}" assets/

go install golang.org/x/mobile/cmd/gomobile@latest
export PATH="$(go env GOPATH)/bin:$PATH"

gomobile init
go mod tidy -v

gomobile bind -v -target=android -androidapi 24 \
  -trimpath -ldflags='-s -w -buildid= -checklinkname=0' \
  -o "$ROOT/app/libs/libv2ray.aar" ./

test -s "$ROOT/app/libs/libv2ray.aar"
echo "Built: $ROOT/app/libs/libv2ray.aar"
