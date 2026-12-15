#!/bin/sh
# Installs ytcomments for macOS or Linux into ../bin, after checking its SHA-256.
# The expected checksums are written below, so a swapped download is refused.
set -eu
VERSION=0.2.0
REPO=Webstrika2/youtube-comments-skill
DIR="$(cd "$(dirname "$0")/.." && pwd)/bin"

case "$(uname -s)-$(uname -m)" in
  Linux-x86_64)               T=x86_64-unknown-linux-musl;  SUM=d4fa669e5ac0a057b1a5dbb12ecb700020adb9f711093afd52c28800a59b7642 ;;
  Linux-aarch64|Linux-arm64)  T=aarch64-unknown-linux-musl; SUM=178223f7ef2ca885ae87f9db51d53dd857fd5de3af06493254efa93e3310fbda ;;
  Darwin-x86_64)              T=x86_64-apple-darwin;        SUM=4f33b20e59816161a457761338d357498d43acce862dbc0bb02bcbf4fdb72d81 ;;
  Darwin-arm64)               T=aarch64-apple-darwin;       SUM=8d4304d0d9ab0f21ac364f7d856acfa58dcbb2c5d965b6318690a1e6ae907692 ;;
  *) echo "No prebuilt binary for $(uname -s) $(uname -m). With Rust installed:" >&2
     echo "  cargo install --git https://github.com/$REPO --tag v$VERSION" >&2
     exit 1 ;;
esac

mkdir -p "$DIR"
tmp="$DIR/ytcomments.download"
curl -fsSL "https://github.com/$REPO/releases/download/v$VERSION/ytcomments-$T" -o "$tmp"
got=$( (sha256sum "$tmp" 2>/dev/null || shasum -a 256 "$tmp") | cut -d' ' -f1)
if [ "$got" != "$SUM" ]; then
  rm -f "$tmp"
  echo "Checksum mismatch (got $got): refusing to install." >&2
  exit 1
fi
chmod +x "$tmp"
mv "$tmp" "$DIR/ytcomments"
"$DIR/ytcomments" --version
