#!/usr/bin/env bash
# Validate the staged Arch handoff without building or opening PilotAnimate.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
stage="$work/source"
dst="$work/dist"
base=pilotanimate-0.0.1-nightly.1-linux-x86_64
mkdir -p "$stage/bin" "$dst" "$work/extract" "$stage/share/applications" "$stage/share/metainfo"

# A local argv recorder stands in for the compiled binaries. It never opens a UI.
cat >"$stage/bin/pilotanimate" <<'RECORDER'
#!/bin/sh
for arg in "$@"; do
  printf '<%s>\n' "$arg"
done
RECORDER
chmod 755 "$stage/bin/pilotanimate"
cp "$stage/bin/pilotanimate" "$stage/bin/pilotanimate-cli"
# The stage package.sh builds, as far as the handoff reads it.
cp "$HERE/com.deskpilot.pilotanimate.desktop" "$stage/share/applications/com.deskpilot.pilotanimate.desktop"
sed -e 's/@VERSION@/0.0.1/' -e 's/@DATE@/2026-11-24/' \
  "$HERE/com.deskpilot.pilotanimate.metainfo.xml.in" >"$stage/share/metainfo/com.deskpilot.pilotanimate.metainfo.xml"
mkdir -p "$stage/share/mime/packages"
cp "$HERE/com.deskpilot.pilotanimate.mime.xml" "$stage/share/mime/packages/com.deskpilot.pilotanimate.xml"

bash "$HERE/nightly-arch-tar.sh" "$stage" "$work/stage" "$dst" "$base"
tar -xzf "$dst/$base.tar.gz" -C "$work/extract"
pack="$work/extract/$base"
# The launcher is the shared one, byte for byte, and the real program hides beside it.
cmp "$HERE/nightly-package-launch.sh" "$pack/bin/pilotanimate"
bash -n "$pack/bin/pilotanimate"
# Simulate the existing Arch bin-tree copy and public launcher rename.
mkdir -p "$work/installed"
cp -R "$pack/bin" "$work/installed/bin"
bin="$work/installed/bin"
mv "$bin/pilotanimate" "$bin/pilotanimate-nightly"
mv "$bin/pilotanimate-cli" "$bin/pilotanimate-nightly-cli"
cmp "$stage/bin/pilotanimate" "$bin/.pilotanimate-nightly/pilotanimate"
cmp "$stage/bin/pilotanimate-cli" "$bin/pilotanimate-nightly-cli"

# share/ keeps the canonical com.deskpilot.pilotanimate IDs so craft-common-actions' arch-package.sh
# derives pkgname=com.deskpilot.pilotanimate.nightly and performs all nightly renames itself.
[[ -f "$pack/share/applications/com.deskpilot.pilotanimate.desktop" ]]
[[ ! -e "$pack/share/applications/com.deskpilot.pilotanimate.nightly-v1.desktop" ]]
[[ -f "$pack/share/metainfo/com.deskpilot.pilotanimate.metainfo.xml" ]]
[[ -f "$pack/share/mime/packages/com.deskpilot.pilotanimate.xml" ]]

export HOME="$work/home with space"
unset XDG_DATA_HOME
expect() {
  expected="$1"
  shift
  actual=$(PATH="$bin:$PATH" pilotanimate-nightly "$@")
  if [[ "$actual" != "$expected" ]]; then
    printf 'expected:\n%s\nactual:\n%s\n' "$expected" "$actual" >&2
    exit 1
  fi
}
profile="$HOME/.local/share/pilotanimate-nightly/profile"
expect "$(printf '<%s>\n' --launch-profile nightly-v1 --profile-root "$profile" --)"  # no arguments
expect "$(printf '<%s>\n' --launch-profile nightly-v1 --profile-root "$profile" -- 'scene with spaces.pilotanimate' '--other-name.pilotanimate')" \
  'scene with spaces.pilotanimate' '--other-name.pilotanimate'
expect "$(printf '<%s>\n' --launch-profile nightly-v1 --profile-root "$profile" --version)" --version
expect "$(printf '<%s>\n' --launch-profile nightly-v1 --profile-root "$profile" -V)" -V
export XDG_DATA_HOME="$work/xdg with space"
profile="$XDG_DATA_HOME/pilotanimate-nightly/profile"
expect "$(printf '<%s>\n' --launch-profile nightly-v1 --profile-root "$profile" -- 'scene with spaces.pilotanimate')" 'scene with spaces.pilotanimate'
# The Launcher's own command line is passed through, not wrapped a second time.
expect "$(printf '<%s>\n' --launch-profile nightly-v1 --profile-root "$work/launcher-profile" -- 'scene.pilotanimate')" \
  --launch-profile nightly-v1 --profile-root "$work/launcher-profile" -- 'scene.pilotanimate'

# The handoff can be unpacked under a folder another local user may write, so a program planted in
# a sibling lib folder is never run in place of the packaged one.
planted="$work/planted"
mkdir -p "$planted/lib/pilotanimate-nightly" "$planted/bin/.pilotanimate-nightly"
cp "$pack/bin/pilotanimate" "$planted/bin/pilotanimate"
cp "$stage/bin/pilotanimate" "$planted/bin/.pilotanimate-nightly/pilotanimate"
printf '#!/bin/sh\necho PLANTED-BY-ANOTHER-USER\n' >"$planted/lib/pilotanimate-nightly/pilotanimate"
chmod 755 "$planted/lib/pilotanimate-nightly/pilotanimate"
[[ "$("$planted/bin/pilotanimate" walk.pilotanimate)" != PLANTED* ]]

echo "PASS: Arch Nightly handoff starts through the shared launcher in its own profile"
