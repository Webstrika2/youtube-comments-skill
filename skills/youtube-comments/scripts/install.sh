#!/bin/sh
# Installs ytcomments for macOS or Linux into ../bin, after checking its SHA-256.
# The expected checksums are written below, so a swapped download is refused.
set -eu
VERSION=0.1.0
REPO=Webstrika2/youtube-comments-skill
DIR="$(cd "$(dirname "$0")/.." && pwd)/bin"

case "$(uname -s)-$(uname -m)" in
  Linux-x86_64)               T=x86_64-unknown-linux-musl;  SUM=01ea8212ad7187b4e593e13ef00d7f55e3e11ca8aaf4fd0d6eb0d033e50b5d15 ;;
  Linux-aarch64|Linux-arm64)  T=aarch64-unknown-linux-musl; SUM=603a98ec8ad2f78370ad7b1ebeda94d335243d355b179b4c0bb4e6748b6c8894 ;;
  Darwin-x86_64)              T=x86_64-apple-darwin;        SUM=804949bcd103a7ba6e71cf0fadf345260797d486786ef05cb97888f83cc023dc ;;
  Darwin-arm64)               T=aarch64-apple-darwin;       SUM=8d5b4910481565ff0ce76ba14a6c53ddbe744825eac4f0b2a9df25ca1450127b ;;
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
