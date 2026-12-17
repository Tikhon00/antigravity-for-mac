#!/bin/bash
set -euo pipefail

root="${AGMAC_HOME:-$HOME/Library/Application Support/Antigravity for Mac}"
bin_dir="${AGMAC_BIN_DIR:-$HOME/.local/bin}"
src="$(cd "$(dirname "$0")" && pwd)"
version=2.3.5

if [[ $(uname -s) != Darwin || $EUID == 0 ]]; then
    echo "Run this installer as your regular user on macOS." >&2
    exit 1
fi

case "$(uname -m)" in
    arm64) arch=arm64; sha=98e889951bf191011fda8e93a34d4e88830b3ef719c7646c2490ad5c4dafe3dc ;;
    x86_64) arch=amd64; sha=dc78277a6b4de8179b8896d5902d86175050878a2d18838e494a91d4aabf7980 ;;
    *) echo "Unsupported Mac architecture." >&2; exit 1 ;;
esac

umask 077
mkdir -p "$root" "$bin_dir"
stage="$(mktemp -d "$root/.install.XXXXXXXX")"
trap 'unlink "$stage/agyconnect" 2>/dev/null || true; rmdir "$stage"' EXIT

if [[ ! -x "$root/agyconnect-$version" ]]; then
    curl -fsSL --retry 2 -o "$stage/agyconnect" \
        "https://github.com/javadSharifi/AgyConnect/releases/download/v$version/agyconnect-darwin-$arch"
    printf '%s  %s\n' "$sha" "$stage/agyconnect" | shasum -a 256 -c
    chmod 700 "$stage/agyconnect"
    mv "$stage/agyconnect" "$root/agyconnect-$version"
fi
printf '%s  %s\n' "$sha" "$root/agyconnect-$version" | shasum -a 256 -c
install -m 755 "$src/antigravity-mac" "$bin_dir/antigravity-mac"
printf 'Installed %s\n' "$bin_dir/antigravity-mac"
printf 'Next: "%s" setup\n' "$bin_dir/antigravity-mac"
