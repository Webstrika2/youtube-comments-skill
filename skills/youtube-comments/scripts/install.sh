#!/bin/sh
# Installs ytcomments for macOS or Linux into ../bin, after checking its SHA-256.
# The expected checksums are written below, so a swapped download is refused.
set -eu
VERSION=0.1.0
REPO=Webstrika2/youtube-comments-skill
DIR="$(cd "$(dirname "$0")/.." && pwd)/bin"

case "$(uname -s)-$(uname -m)" in
  Linux-x86_64)               T=x86_64-unknown-linux-musl;  SUM=__SHA_x86_64-unknown-linux-musl__ ;;
  Linux-aarch64|Linux-arm64)  T=aarch64-unknown-linux-musl; SUM=__SHA_aarch64-unknown-linux-musl__ ;;
  Darwin-x86_64)              T=x86_64-apple-darwin;        SUM=__SHA_x86_64-apple-darwin__ ;;
  Darwin-arm64)               T=aarch64-apple-darwin;       SUM=__SHA_aarch64-apple-darwin__ ;;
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
