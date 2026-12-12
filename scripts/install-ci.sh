#!/usr/bin/env bash
set -euo pipefail

# CI와 Vercel에서 같은 Linux 바이너리를 검증한다. Bun을 올릴 때 두 SHA-256도 갱신한다.
version=$(node -p 'require("./package.json").packageManager.replace(/^bun@/, "")')
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Invalid Bun version: $version" >&2; exit 1; }
case "$(uname -m)" in
  x86_64) arch=x64; sha=94559b3b528995a49452f9f2404cec74f2efd7d06e0a000a8cd214b02c3666eb ;;
  aarch64) arch=aarch64; sha=18656a3bf0ea5641f5796ae4213b75255579a70a0fded2f337933785568cdf84 ;;
  *) echo "Unsupported architecture" >&2; exit 1 ;;
esac

archive=$(mktemp)
trap 'rm -f "$archive"' EXIT
asset="bun-linux-$arch"
curl -fsSL --proto '=https' --retry 3 --max-time 90 \
  "https://github.com/oven-sh/bun/releases/download/bun-v$version/$asset.zip" -o "$archive"
echo "$sha  $archive" | sha256sum --check
mkdir -p .build-tools
unzip -oj "$archive" "$asset/bun" -d .build-tools
test "$(.build-tools/bun --version)" = "$version"
.build-tools/bun ci --ignore-scripts
