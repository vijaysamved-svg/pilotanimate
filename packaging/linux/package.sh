#!/usr/bin/env bash
# Build and package PilotAnimate for Linux (<arch> is x86_64, aarch64 or riscv64):
#
#   $DIST/pilotanimate-<version>-linux-<arch>.AppImage        any distro with glibc >= the build host's
#   $DIST/pilotanimate-<version>-linux-<arch>.AppImage.zsync  delta updates (needs zsyncmake)
#   $DIST/pilotanimate-<version>-linux-<arch>.deb             Debian, Ubuntu, Mint, Pop!_OS, ...
#   $DIST/pilotanimate-<version>-linux-<arch>.rpm             Fedora, openSUSE, RHEL, ...
#   $DIST/pilotanimate-<version>-linux-<arch>.tar.gz          plain FHS-style tree (bin/, share/), portable
#
# Every format installs the desktop entry, the AppStream metainfo, the hicolor icons and the
# MIME types (.pilotanimate is PilotAnimate's; .fla and .xfl open as an untitled import).
#
# Usage: packaging/linux/package.sh [--skip-build] [--formats "appimage deb rpm tar"] [--arch-tar-dir DIRECTORY]
#
# Needs: cargo; nfpm for deb/rpm (https://nfpm.goreleaser.com). AppImage tooling is downloaded
# at verified pins into $CARGO_TARGET_DIR. Build on an old distro (CI: Ubuntu 22.04, glibc 2.35)
# so the binaries run on newer ones. Optional: desktop-file-validate, appstreamcli, zsyncmake.
#
# Cross builds (CI: riscv64, deb/rpm/tar only): set CROSS_ARCH (riscv64), CROSS_TARGET (the Rust
# triple), CROSS_COMPILE (binutils prefix, for strip) and optionally EMULATOR (e.g. qemu-riscv64)
# to smoke-test the CLI. GLIBC_FLOOR (default 2.35) is the glibc the deb declares.
set -euo pipefail
# shellcheck source=../env.sh
. "$(dirname "${BASH_SOURCE[0]}")/../env.sh"
HERE="$ROOT/packaging/linux"
# shellcheck source=verified-download.sh
. "$HERE/verified-download.sh"

SKIP_BUILD=0
FORMATS="appimage deb rpm tar"
ARCH_TAR_DIR=
while [[ $# -gt 0 ]]; do
  case "$1" in
    --skip-build) SKIP_BUILD=1; shift ;;
    --formats) FORMATS="$2"; shift 2 ;;
    --arch-tar-dir)
      [[ -n "${2:-}" ]] || { echo "error: --arch-tar-dir needs a directory" >&2; exit 2; }
      ARCH_TAR_DIR="$2"
      shift 2
      ;;
    -h | --help) sed -n '2,21p' "$0"; exit 0 ;;
    *) echo "unknown argument: $1" >&2; exit 2 ;;
  esac
done

ARCH="${CROSS_ARCH:-$(uname -m)}"
case "$ARCH" in
  riscv64) DEB_ARCH=riscv64 ;;
  x86_64) DEB_ARCH=amd64 ;;
  aarch64 | arm64) ARCH=aarch64; DEB_ARCH=arm64 ;;
  *) echo "unsupported architecture $ARCH" >&2; exit 2 ;;
esac
export PILOTANIMATE_MAINTAINER="${PILOTANIMATE_MAINTAINER:-PilotAnimate maintainers <pilotanimate@storyteller.ai>}"
IS_NIGHTLY=0
BASENAME_VERSION="$VERSION"
if [[ "${PILOTANIMATE_BUILD_CHANNEL:-}" == nightly-v1 || "$VERSION" == *-nightly* ]]; then
  IS_NIGHTLY=1
  export PILOTANIMATE_BUILD_CHANNEL=nightly-v1
  export PILOTANIMATE_OVERRIDE_VERSION="$VERSION"
  if [[ "$BASENAME_VERSION" != *-nightly* ]]; then
    BASENAME_VERSION="$VERSION-nightly"
  fi
fi
BASENAME="pilotanimate-$BASENAME_VERSION-linux-$ARCH"

if [[ -n "$ARCH_TAR_DIR" && "$IS_NIGHTLY" != 1 ]]; then
  echo "error: --arch-tar-dir is only for Nightly builds" >&2
  exit 2
fi

echo "==> PilotAnimate $VERSION for Linux $ARCH ($FORMATS, channel=${PILOTANIMATE_BUILD_CHANNEL:-stable})"

if [[ "$SKIP_BUILD" = 0 ]]; then
  (cd "$ROOT" && cargo build --release --locked -p pilotanimate -p pilotanimate-cli --bins ${CROSS_TARGET:+--target "$CROSS_TARGET"})
  # The man-and-completions example writes pilotanimate-cli's man pages and shell completions below.
  # It is built in its own cargo run: built with the binaries, its dev-dependencies' features would
  # be unified into them. A cross build cannot run it, so it is built for the host.
  if [[ "$IS_NIGHTLY" != 1 ]]; then
    (cd "$ROOT" && cargo build --release --locked -p pilotanimate-cli --example man-and-completions)
  fi
fi
BIN="$CARGO_TARGET_DIR/${CROSS_TARGET:+$CROSS_TARGET/}release"
# Host-built: the example is run here, so a cross build finds it in the host's release directory.
HOST_BIN="$CARGO_TARGET_DIR/release"
WORK="$CARGO_TARGET_DIR/linux-package"
STAGE="$WORK/root"
rm -rf "$WORK"

# ---- stage an FHS tree (shared by every format) -------------------------------------------------
install -Dm755 "$BIN/pilotanimate" "$STAGE/usr/bin/pilotanimate"
install -Dm755 "$BIN/pilotanimate-cli" "$STAGE/usr/bin/pilotanimate-cli"
"${CROSS_COMPILE:-}strip" "$STAGE/usr/bin/pilotanimate" "$STAGE/usr/bin/pilotanimate-cli" 2>/dev/null || true
# pilotanimate-cli's man pages and shell completions (RFC-0018 rule 1.9), from its clap definition,
# written by the example built above (a --skip-build run needs it built too). zsh reads
# site-functions on Fedora and openSUSE; the deb also links the completion into Debian's
# vendor-completions (nfpm.yaml). A Nightly build renames the CLI to pilotanimate-nightly-cli, so it
# ships none: pages and completions for pilotanimate-cli would document a command it lacks.
if [[ "$IS_NIGHTLY" != 1 ]]; then
  CLI_DOCS="$HOST_BIN/examples/man-and-completions"
  if [[ ! -x "$CLI_DOCS" ]]; then
    echo "error: $CLI_DOCS is not built (cargo build --release -p pilotanimate-cli --example man-and-completions)" >&2
    exit 1
  fi
  "$CLI_DOCS" "$WORK/cli-docs"
  install -Dm644 -t "$STAGE/usr/share/man/man1" "$WORK"/cli-docs/*.1
  install -Dm644 "$WORK/cli-docs/pilotanimate-cli.bash" "$STAGE/usr/share/bash-completion/completions/pilotanimate-cli"
  install -Dm644 "$WORK/cli-docs/_pilotanimate-cli" "$STAGE/usr/share/zsh/site-functions/_pilotanimate-cli"
  install -Dm644 "$WORK/cli-docs/pilotanimate-cli.fish" "$STAGE/usr/share/fish/vendor_completions.d/pilotanimate-cli.fish"
fi
install -Dm644 "$HERE/$APP_ID.desktop" "$STAGE/usr/share/applications/$APP_ID.desktop"
if [[ "$IS_NIGHTLY" = 1 ]]; then
  sed -e 's|^StartupWMClass=.*|StartupWMClass=com.deskpilot.pilotanimate.nightly-v1|' \
      "$STAGE/usr/share/applications/$APP_ID.desktop" >"$STAGE/usr/share/applications/$APP_ID.desktop.tmp"
  mv "$STAGE/usr/share/applications/$APP_ID.desktop.tmp" "$STAGE/usr/share/applications/$APP_ID.desktop"
fi
install -Dm644 "$HERE/$APP_ID.mime.xml" "$STAGE/usr/share/mime/packages/$APP_ID.xml"
mkdir -p "$STAGE/usr/share/metainfo"
sed -e "s/@VERSION@/$VERSION/g" -e "s/@DATE@/$PILOTANIMATE_BUILD_DATE/g" \
  "$HERE/$APP_ID.metainfo.xml.in" >"$STAGE/usr/share/metainfo/$APP_ID.metainfo.xml"
mkdir -p "$STAGE/usr/share/icons"
cp -R "$ROOT/assets/app-icon/hicolor" "$STAGE/usr/share/icons/"
mkdir -p "$STAGE/usr/share/doc/pilotanimate"
copy_docs "$STAGE/usr/share/doc/pilotanimate"

if command -v desktop-file-validate >/dev/null; then
  desktop-file-validate "$STAGE/usr/share/applications/$APP_ID.desktop"
fi
if command -v appstreamcli >/dev/null; then
  appstreamcli validate --no-net --explain "$STAGE/usr/share/metainfo/$APP_ID.metainfo.xml"
fi

has() { case " $FORMATS " in *" $1 "*) return 0 ;; *) return 1 ;; esac; }

# ---- .tar.gz ------------------------------------------------------------------------------------
# Unpacks to pilotanimate-<version>-linux-<arch>/{bin,share}; the Flatpak and Arch packages are made
# from this tarball by the shared release workflow (they copy bin/ and share/ only). The
# pilotanimate-portable marker at its top makes the unpacked folder a portable copy (ADR 0094):
# settings go to data/ beside bin/.
if has tar; then
  mkdir -p "$WORK/tar"
  cp -R "$STAGE/usr" "$WORK/tar/$BASENAME"
  printf '%s\n' "This copy of PilotAnimate is portable: it keeps its settings in the data folder here (ADR 0094)." \
    "Delete this file to use ~/.config/pilotanimate instead." >"$WORK/tar/$BASENAME/pilotanimate-portable"
  tar -C "$WORK/tar" -czf "$DIST/$BASENAME.tar.gz" "$BASENAME"
  echo "wrote $DIST/$BASENAME.tar.gz"
fi

# The Arch handoff keeps the same basename as the plain tarball in a separate directory.
# Flatpak, OCI and direct tar consumers still get the original binary, not this launcher.
if [[ -n "$ARCH_TAR_DIR" ]]; then
  mkdir -p "$ARCH_TAR_DIR"
  if [[ "$(cd "$ARCH_TAR_DIR" && pwd -P)" == "$(cd "$DIST" && pwd -P)" ]]; then
    echo "error: the Arch tar directory must differ from the release directory" >&2
    exit 2
  fi
  bash "$HERE/nightly-arch-tar.sh" "$STAGE/usr" "$WORK/arch-tar" "$ARCH_TAR_DIR" "$BASENAME"
fi

# ---- .deb / .rpm --------------------------------------------------------------------------------
if has deb || has rpm; then
  command -v nfpm >/dev/null || { echo "error: nfpm not found (https://nfpm.goreleaser.com/install/)" >&2; exit 1; }
  export VERSION
  export NFPM_ARCH="$DEB_ARCH"
  NFPM_STAGE="$STAGE"
  export NFPM_NAME="pilotanimate"
  export NFPM_BIN="pilotanimate"
  export NFPM_CLI="pilotanimate-cli"
  if [[ "$IS_NIGHTLY" = 1 ]]; then
    NIGHTLY_DESK_ID="$APP_ID.nightly-v1"
    export NFPM_NAME="pilotanimate-nightly"
    export NFPM_BIN="pilotanimate-nightly"
    export NFPM_CLI="pilotanimate-nightly-cli"
    NFPM_STAGE="$WORK/nfpm-root"
    rm -rf "$NFPM_STAGE"
    cp -R "$STAGE" "$NFPM_STAGE"
    install -Dm755 "$NFPM_STAGE/usr/bin/pilotanimate" "$NFPM_STAGE/usr/lib/pilotanimate-nightly/pilotanimate"
    # The nightly package launcher (packaging/linux/nightly-package-launch.sh): the real program in
    # usr/lib/pilotanimate-nightly, started with --launch-profile nightly-v1 --profile-root <its own
    # profile> -- <arguments>, so no format can start it without a private profile.
    install -Dm755 "$HERE/nightly-package-launch.sh" "$NFPM_STAGE/usr/bin/$NFPM_BIN"
    rm -f "$NFPM_STAGE/usr/bin/pilotanimate"
    install -Dm755 "$NFPM_STAGE/usr/bin/pilotanimate-cli" "$NFPM_STAGE/usr/lib/pilotanimate-nightly/pilotanimate-cli"
    cat >"$NFPM_STAGE/usr/bin/$NFPM_CLI" <<'CLI_WRAPPER'
#!/bin/sh
set -eu
if [ "${1:-}" = "--version" ] || [ "${1:-}" = "-V" ]; then
  exec /usr/lib/pilotanimate-nightly/pilotanimate-cli "$@"
fi
profile_base="${XDG_DATA_HOME:-${HOME:?HOME is required}/.local/share}"
export XDG_CONFIG_HOME="$profile_base/pilotanimate-nightly"
exec /usr/lib/pilotanimate-nightly/pilotanimate-cli "$@"
CLI_WRAPPER
    chmod 755 "$NFPM_STAGE/usr/bin/$NFPM_CLI"
    rm -f "$NFPM_STAGE/usr/bin/pilotanimate-cli"
    mv "$NFPM_STAGE/usr/share/doc/pilotanimate" "$NFPM_STAGE/usr/share/doc/$NFPM_NAME"
    sed -e "s#^Exec=pilotanimate\([[:space:]]\|$\)#Exec=$NFPM_BIN\1#" \
        -e "s|^TryExec=pilotanimate$|TryExec=$NFPM_BIN|" \
        -e "s|^Icon=$APP_ID$|Icon=$NIGHTLY_DESK_ID|" \
        -e "s|^Name=PilotAnimate$|Name=PilotAnimate Nightly|" \
        -e '/^MimeType=/d' \
        "$NFPM_STAGE/usr/share/applications/$APP_ID.desktop" >"$NFPM_STAGE/usr/share/applications/$NIGHTLY_DESK_ID.desktop"
    rm -f "$NFPM_STAGE/usr/share/applications/$APP_ID.desktop"
    sed -e "s|<id>$APP_ID</id>|<id>$NIGHTLY_DESK_ID</id>|g" \
        -e "s|<name>PilotAnimate</name>|<name>PilotAnimate Nightly</name>|g" \
        -e "s|<launchable type=\"desktop-id\">$APP_ID.desktop</launchable>|<launchable type=\"desktop-id\">$NIGHTLY_DESK_ID.desktop</launchable>|g" \
        -e "s|<icon type=\"stock\">$APP_ID</icon>|<icon type=\"stock\">$NIGHTLY_DESK_ID</icon>|g" \
        -e "s|<binary>pilotanimate</binary>|<binary>$NFPM_BIN</binary>|g" \
        -e "s|<binary>pilotanimate-cli</binary>|<binary>$NFPM_CLI</binary>|g" \
        -e '/<mediatype>/d' \
        "$NFPM_STAGE/usr/share/metainfo/$APP_ID.metainfo.xml" >"$NFPM_STAGE/usr/share/metainfo/$NIGHTLY_DESK_ID.metainfo.xml"
    rm -f "$NFPM_STAGE/usr/share/metainfo/$APP_ID.metainfo.xml"
    rm -rf "$NFPM_STAGE/usr/share/mime"
    NIGHTLY_ICON="$ROOT/assets/app-icon/pilotanimate-nightly.png"
    if [[ ! -f "$NIGHTLY_ICON" ]]; then
      NIGHTLY_ICON="$ROOT/assets/app-icon/hicolor/256x256/apps/$APP_ID.png"
    fi
    rm -rf "$NFPM_STAGE/usr/share/icons/hicolor"
    install -Dm644 "$NIGHTLY_ICON" \
      "$NFPM_STAGE/usr/share/icons/hicolor/256x256/apps/$NIGHTLY_DESK_ID.png"
  fi
  # nfpm expands env vars in fields like `version` and `arch`, but not in `contents[].src`.
  DROP_LIB_TREE=
  # shellcheck disable=SC2016
  [[ -d "$NFPM_STAGE/usr/lib" ]] || DROP_LIB_TREE='\|^  - src: \${STAGE}/usr/lib/|,+2d;'
  # The zsh link into Debian's vendor-completions is for the stable CLI's completion; a Nightly has none.
  DROP_ZSH_LINK=
  # shellcheck disable=SC2016
  [[ "$IS_NIGHTLY" != 1 ]] || DROP_ZSH_LINK='\|^  - src: /usr/share/zsh/site-functions/_pilotanimate-cli|,+3d;'
  # shellcheck disable=SC2016
  sed "${DROP_LIB_TREE}${DROP_ZSH_LINK}s|\${STAGE}|$NFPM_STAGE|g;s|\${NFPM_BIN}|$NFPM_BIN|g;s|\${NFPM_CLI}|$NFPM_CLI|g;s|@GLIBC_FLOOR@|${GLIBC_FLOOR:-2.35}|g" "$HERE/nfpm.yaml" >"$WORK/nfpm.yaml"
  for fmt in deb rpm; do
    if has "$fmt"; then (cd "$ROOT" && nfpm package -f "$WORK/nfpm.yaml" -p "$fmt" -t "$DIST/$BASENAME.$fmt"); fi
  done
fi

# ---- AppImage -----------------------------------------------------------------------------------
if has appimage; then
  APPDIR="$WORK/PilotAnimate.AppDir"
  cp -R "$STAGE" "$APPDIR"
  if [[ "$IS_NIGHTLY" = 1 ]]; then
    APPIMAGE_ID="$APP_ID.nightly-v1"
    # AppRun is the shared launcher (not a symlink): from $APPDIR it finds usr/bin/pilotanimate and
    # starts it with the flavor's protocol and a profile of its own.
    install -Dm755 "$HERE/nightly-package-launch.sh" "$APPDIR/AppRun"
    sed -e "s|^Icon=$APP_ID$|Icon=$APPIMAGE_ID|" \
        -e "s|^Name=PilotAnimate$|Name=PilotAnimate Nightly|" \
        -e '/^MimeType=/d' \
        "$APPDIR/usr/share/applications/$APP_ID.desktop" >"$APPDIR/usr/share/applications/$APPIMAGE_ID.desktop"
    rm -f "$APPDIR/usr/share/applications/$APP_ID.desktop"
    cp "$APPDIR/usr/share/applications/$APPIMAGE_ID.desktop" "$APPDIR/$APPIMAGE_ID.desktop"
    NIGHTLY_ICON="$ROOT/assets/app-icon/pilotanimate-nightly.png"
    if [[ ! -f "$NIGHTLY_ICON" ]]; then
      NIGHTLY_ICON="$ROOT/assets/app-icon/hicolor/256x256/apps/$APP_ID.png"
    fi
    rm -rf "$APPDIR/usr/share/icons/hicolor"
    install -Dm644 "$NIGHTLY_ICON" \
      "$APPDIR/usr/share/icons/hicolor/256x256/apps/$APPIMAGE_ID.png"
    cp "$NIGHTLY_ICON" "$APPDIR/$APPIMAGE_ID.png"
    ln -s "$APPIMAGE_ID.png" "$APPDIR/.DirIcon"
  else
    ln -s usr/bin/pilotanimate "$APPDIR/AppRun"
    cp "$HERE/$APP_ID.desktop" "$APPDIR/$APP_ID.desktop"
    cp "$ROOT/assets/app-icon/hicolor/256x256/apps/$APP_ID.png" "$APPDIR/$APP_ID.png"
    ln -s "$APP_ID.png" "$APPDIR/.DirIcon"
  fi

  # Digests from the official GitHub release asset metadata (the same pins as the other DeskPilot apps):
  # https://github.com/AppImage/appimagetool/releases/tag/1.9.1
  # https://github.com/AppImage/type2-runtime/releases/tag/20251108
  # Keep both pins together: appimagetool otherwise downloads the mutable latest type2 runtime.
  TOOL_VERSION=1.9.1
  RUNTIME_VERSION=20251108
  case "$ARCH" in
    x86_64)
      TOOL_SHA256=ed4ce84f0d9caff66f50bcca6ff6f35aae54ce8135408b3fa33abfc3cb384eb0
      RUNTIME_SHA256=2fca8b443c92510f1483a883f60061ad09b46b978b2631c807cd873a47ec260d
      ;;
    aarch64)
      TOOL_SHA256=f0837e7448a0c1e4e650a93bb3e85802546e60654ef287576f46c71c126a9158
      RUNTIME_SHA256=00cbdfcf917cc6c0ff6d3347d59e0ca1f7f45a6df1a428a0d6d8a78664d87444
      ;;
    *) echo "no pinned AppImage tooling for $ARCH; leave appimage out of --formats" >&2; exit 2 ;;
  esac
  mkdir -p "$CARGO_TARGET_DIR"
  TOOL="${APPIMAGETOOL:-$CARGO_TARGET_DIR/appimagetool-$TOOL_VERSION-$ARCH.AppImage}"
  if [[ -n "${APPIMAGETOOL:-}" ]]; then
    verify_appimagetool_override "$TOOL" "$TOOL_SHA256" "$TOOL_VERSION" "$ARCH"
  else
    download_verified \
      "https://github.com/AppImage/appimagetool/releases/download/$TOOL_VERSION/appimagetool-$ARCH.AppImage" \
      "$TOOL" "$TOOL_SHA256" true
  fi
  RUNTIME="$CARGO_TARGET_DIR/type2-runtime-$RUNTIME_VERSION-$ARCH"
  download_verified \
    "https://github.com/AppImage/type2-runtime/releases/download/$RUNTIME_VERSION/runtime-$ARCH" \
    "$RUNTIME" "$RUNTIME_SHA256"
  # Absolute, because appimagetool runs in $DIST below.
  OUT="$(cd "$DIST" && pwd)/$BASENAME.AppImage"
  APPDIR="$(cd "$APPDIR" && pwd)"
  TOOL="$(cd "$(dirname "$TOOL")" && pwd)/$(basename "$TOOL")"
  RUNTIME="$(cd "$(dirname "$RUNTIME")" && pwd)/$(basename "$RUNTIME")"
  # A .zsync left by an earlier run would hide a missing zsyncmake and describe another file.
  rm -f "$OUT.zsync"
  # Update information: AppImageUpdate and the like read it from the file and fetch only the
  # blocks that changed in a newer release, through the .zsync published next to each AppImage.
  # A fork's builds point at its own releases through GITHUB_REPOSITORY.
  REPO="${GITHUB_REPOSITORY:-vijaysamved-svg/pilotanimate}"
  UPDATE_ARGS=()
  if [[ "$IS_NIGHTLY" = 0 ]]; then
    UPDATE_INFO="gh-releases-zsync|${REPO%%/*}|${REPO#*/}|latest|pilotanimate-*-linux-$ARCH.AppImage.zsync"
    UPDATE_ARGS=(-u "$UPDATE_INFO")
  else
    # Nightly releases are GitHub pre-releases (`latest` only selects stable releases), so point
    # zsync update metadata at pre-release tags matching `-nightly` rather than stable `latest`.
    UPDATE_INFO="gh-releases-zsync|${REPO%%/*}|${REPO#*/}|latest-pre|pilotanimate-*-nightly*-linux-$ARCH.AppImage.zsync"
    UPDATE_ARGS=(-u "$UPDATE_INFO")
  fi
  # Extract-and-run: works without FUSE (containers, CI). The output embeds the static runtime,
  # so users don't need libfuse2 either.
  (cd "$DIST" && ARCH="$ARCH" APPIMAGE_EXTRACT_AND_RUN=1 "$TOOL" --no-appstream \
    --runtime-file "$RUNTIME" "${UPDATE_ARGS[@]}" "$APPDIR" "$OUT")
  echo "wrote $OUT"
  if [[ -s "$OUT.zsync" ]]; then
    echo "wrote $OUT.zsync"
  else
    warn "zsyncmake not found, so $OUT.zsync was not written; AppImage delta updates need it"
  fi
fi

if [[ -z "${CROSS_TARGET:-}" ]]; then
  "$STAGE/usr/bin/pilotanimate-cli" --version
elif [[ -n "${EMULATOR:-}" ]]; then
  "$EMULATOR" "$STAGE/usr/bin/pilotanimate-cli" --version
fi
echo "==> done"
ls -lh "$DIST"
