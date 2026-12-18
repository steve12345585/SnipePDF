#!/usr/bin/env bash
# Stage the SnipePDF Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
mkdir "$stage/bin/.snipepdf-nightly"
mv "$stage/bin/snipepdf" "$stage/bin/.snipepdf-nightly/snipepdf"
cp "$here/nightly-arch-launch.sh" "$stage/bin/snipepdf"
chmod 755 "$stage/bin/snipepdf"
# Keep OCR models under share/snipepdf-nightly so the Arch nightly package can install
# side-by-side with stable com.snipebrowser.snipepdf without file conflicts on /usr/share/snipepdf.
if [[ -d "$stage/share/snipepdf" ]]; then
  mv "$stage/share/snipepdf" "$stage/share/snipepdf-nightly"
fi
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
