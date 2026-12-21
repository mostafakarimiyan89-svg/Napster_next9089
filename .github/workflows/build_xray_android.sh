

#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOOLS="$ROOT/.build-tools"
SRC="$TOOLS/AndroidLibXrayLite"

mkdir -p "$TOOLS" "$ROOT/app/libs"

command -v go >/dev/null || {
  echo "ERROR: Go is required. Install Go 1.26 or newer."
  exit 1
}

command -v git >/dev/null || {
  echo "ERROR: Git is required."
  exit 1
}

GO_VERSION="$(go env GOVERSION)"
echo "Using $GO_VERSION"

export PATH="$(go env GOPATH)/bin:$PATH"

if ! command -v gomobile >/dev/null; then
  go install golang.org/x/mobile/cmd/gomobile@latest
fi

# Get the official AndroidLibXrayLite main branch.
rm -rf "$SRC"
git clone --depth 1 --branch main \
  https://github.com/2dust/AndroidLibXrayLite.git "$SRC"

cd "$SRC"

gomobile init
go mod download

gomobile bind -v \
  -target=android \
  -androidapi 24 \
  -trimpath \
  -ldflags='-s -w -buildid= -checklinkname=0' \
  -o "$ROOT/app/libs/libv2ray.aar" .

test -f "$ROOT/app/libs/libv2ray.aar"

echo "SUCCESS: app/libs/libv2ray.aar was built."
