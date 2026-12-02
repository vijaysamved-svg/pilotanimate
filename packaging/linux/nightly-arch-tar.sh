#!/usr/bin/env bash
# Stage the PilotAnimate Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
mkdir "$stage/bin/.pilotanimate-nightly"
mv "$stage/bin/pilotanimate" "$stage/bin/.pilotanimate-nightly/pilotanimate"
# The launcher every Nightly format installs: it starts the real program with
# --launch-profile nightly-v1 --profile-root <its own profile> -- <arguments>
# (packaging/linux/nightly-package-launch.sh).
# Leave share/ at the canonical com.deskpilot.pilotanimate IDs so arch-package.sh
# derives pkgname=com.deskpilot.pilotanimate.nightly and performs the nightly renames.
cp "$here/nightly-package-launch.sh" "$stage/bin/pilotanimate"
chmod 755 "$stage/bin/pilotanimate"

tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
