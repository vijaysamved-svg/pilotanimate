PilotAnimate is part of DeskPilot Studio. It is a modified version of AniCraft by the ArtCraft team
(https://github.com/storytold/anicraft), used under the MIT OR Apache-2.0 licence. The ArtCraft name and
logos have been removed; nothing here is made, sponsored or endorsed by the ArtCraft Team.

<p align="center">
  <a href="https://github.com/storytold">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="docs/brand/deskpilot-logo-white.svg">
      <img alt="DeskPilot" src="docs/brand/deskpilot-logo.svg" width="200">
    </picture>
  </a>
</p>


<p align="center">
  <img src="assets/app-icon/hicolor/256x256/apps/com.deskpilot.pilotanimate.png" width="128" height="128" alt="PilotAnimate icon: an engraved rabbit on a yellow tile">
</p>

<h1 align="center">PilotAnimate</h1>

<p align="center">
  <b>2D vector animation studio; an open-source, clean-room reimplementation of Adobe Animate, rebuilt in pure Rust.</b>
</p>

<p align="center">
  A native 2D vector animation editor with timeline, layers, keyframes, classic and shape tweens,
  onion skinning, and an egui stage. It runs natively on macOS, Windows, Linux and FreeBSD,
  and in the browser via WebAssembly. Built by the upstream authors.
</p>

<p align="center">
  <img alt="Status: early alpha" src="https://img.shields.io/badge/status-early%20alpha-dac604?style=flat-square">
  <img alt="Written in pure Rust" src="https://img.shields.io/badge/pure-Rust-b7410e?style=flat-square&logo=rust&logoColor=white">
  <img alt="Runs on macOS, Windows, Linux, FreeBSD and the web" src="https://img.shields.io/badge/runs%20on-macOS%20%C2%B7%20Windows%20%C2%B7%20Linux%20%C2%B7%20FreeBSD%20%C2%B7%20Web-555555?style=flat-square">
  <img alt="MCP server for agents" src="https://img.shields.io/badge/agents-MCP%20server-555555?style=flat-square">
  <img alt="License: MIT OR Apache-2.0" src="https://img.shields.io/badge/license-MIT%20OR%20Apache--2.0-555555?style=flat-square">
  <br>
  <a href="https://sonarcloud.io/project/overview?id=storytold_pilotanimate"><img alt="Scanned by SonarCloud" src="https://img.shields.io/badge/Scanned_by-SonarCloud-4b9fd5?style=flat-square&logo=sonarqubecloud&logoColor=white"></a>
  <a href="https://coderabbit.ai"><img alt="Reviewed by CodeRabbit" src="https://img.shields.io/coderabbit/prs/github/storytold/pilotanimate?style=flat-square&label=Reviewed%20by%20CodeRabbit&logo=coderabbit"></a>
</p>

<p align="center">
  <a href="https://github.com/storytold"><img alt="Join the DeskPilot community on Discord" src="https://img.shields.io/badge/Join%20us%20on%20Discord-5865F2?style=for-the-badge&logo=discord&logoColor=white" height="40"></a>
</p>

<p align="center">
  <a href="https://github.com/storytold/anicraft"><b>PilotAnimate on github.com/storytold</b></a> ·
  <a href="https://github.com/storytold">DeskPilot</a> ·
  <a href="https://github.com/storytold">All DeskPilot apps</a>
</p>

<br>

<p align="center">
  <img src="docs/images/shot-1-stage.png" alt="PilotAnimate with the sample animation open: the stage shows a ball, a star and a sun over hills at dusk; the timeline below has five layers with violet classic-tween spans, and the Properties panel shows the selected tween's easing curve" width="100%">
  <br><sub><b>The sample animation</b>: stage, tools, timeline with classic tweens, and Properties with the easing curve · <code>cargo run</code></sub>
</p>

> [!NOTE]
> **DeskPilot is a community of artists from all walks of life.** Painters, animators, filmmakers,
> illustrators, game makers &mdash; if you make things, you're one of us. **[Come say hi on Discord](https://github.com/storytold).**

<p align="center">
  <a href="#a-look-around">A look around</a> ·
  <a href="#made-in-pilotanimate">Made in PilotAnimate</a> ·
  <a href="#why-pilotanimate">Why PilotAnimate</a> ·
  <a href="#features">Features</a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="#status">Status</a> ·
  <a href="#downloads">Downloads</a> ·
  <a href="#the-crafting-apps">The DeskPilot apps</a> ·
  <a href="#license-and-credits">License</a>
</p>

## A look around

<table>
<tr>
<td width="50%" valign="top">
  <img src="docs/images/shot-2-subselection.png" alt="The Subselection tool showing anchor points and Bézier handles on a blue shape, next to a wavy line drawn with the Pencil; the Properties panel shows the shape's position, scale, fill and stroke" width="100%">
  <p align="center"><sub><b>Subselection, Pen and Pencil</b>: real Bézier anchors and handles, curve-fitted freehand lines</sub></p>
</td>
<td width="50%" valign="top">
  <img src="docs/images/shot-3-frames.png" alt="A block of frames selected across three layers in the timeline, with the ball squashed mid-tween on the stage" width="100%">
  <p align="center"><sub><b>Timeline</b>: frame ranges across layers, keyframes you drag, classic and shape tweens</sub></p>
</td>
</tr>
<tr>
<td width="50%" valign="top">
  <img src="docs/images/shot-4-transform.png" alt="Free Transform on the ball with corner and edge handles; the Properties panel shows the symbol instance's position, scale, rotation, alpha and looping" width="100%">
  <p align="center"><sub><b>Free Transform and symbols</b>: scale, rotate and move instances with nested timelines</sub></p>
</td>
<td width="50%" valign="top">
  <img src="docs/images/shot-5-palette.png" alt="The command palette open over the stage, searching for key and listing the keyframe commands with their shortcuts" width="100%">
  <p align="center"><sub><b>Command palette</b>: every engine command, one search away (<code>Ctrl+K</code>)</sub></p>
</td>
</tr>
<tr>
<td width="50%" valign="top">
  <img src="docs/images/shot-6-shortcuts.png" alt="The Keyboard Shortcuts editor listing essentials and tools with their keys, a filter box and reset buttons" width="100%">
  <p align="center"><sub><b>Shortcut editor</b>: rebind, add or clear the key for any command or tool (<code>F1</code>)</sub></p>
</td>
<td width="50%" valign="top">
  <img src="docs/images/shot-7-preferences.png" alt="The Preferences window with interface and data fonts, interface scale, stage rendering mode, timeline, file dialog and safety settings" width="100%">
  <p align="center"><sub><b>Preferences</b>: fonts, interface scale, stage rendering and confirmations</sub></p>
</td>
</tr>
</table>

## Made in PilotAnimate

The sample animation, exported as an animated GIF by PilotAnimate's own renderer from the command line
(`pilotanimate-cli gif --sample --out sample.gif --scale 0.5`).

<p align="center">
  <img src="docs/images/sample-animation.gif" alt="The sample animation: a ball bounces and squashes across hills at dusk while a star spins and the sun pulses" width="640">
  <br><sub><b>Sample animation</b>: classic tweens with easing, symbols with their own timelines, 48 frames at 24 fps</sub>
</p>

## Why PilotAnimate

- **Familiar.** Stage, tools, timeline, layers, keyframes, Properties and Library are where your hands
  expect them. If you know Adobe Animate or Flash, you already know PilotAnimate.
- **Fast.** A pure Rust engine with a deterministic, analytic anti-aliasing CPU renderer, band-parallel
  rendering, a tiled stage and a background render worker. No Electron, no webview, no waiting.
- **Robust.** No `unsafe` code (`unsafe_code = "forbid"`), no panics on input, every command fuzzed, and
  undo with structural sharing (`Arc`), so history stays instant and memory-proportional.
- **Time is a function.** The document is plain data, and the picture at a frame is a pure function,
  `evaluate(doc, frame)`. Classic tweens with easing presets and shape tweens with contour morphing.
- **Open.** A documented native format (`.pilotanimate`, JSON). Opens Adobe Animate documents (`.fla`,
  `.xfl`, XFL folders), imports SVG to the stage, and exports PNG frames and sequences, animated GIF,
  SVG frames, sprite sheets, Lottie, and WebM/MP4 through your own ffmpeg.
- **Agent-native.** Every action is an engine command. Drive the same engine from the UI, the CLI, a
  JSON-lines channel or the **MCP server**, so Claude and other agents can draw, animate and export.

## Features

### Stage and drawing tools
* **Selection & Subselection**: select, move, nudge with arrow keys, anchor and Bézier handle editing on paths (`Subselection (A)`), add and delete points.
* **Vector drawing**: Pen (`P`) with smooth handles and corner conversion, Pencil (`Shift+Y`) with Schneider curve fitting and smoothing, Rectangle (with corner radii), Oval, PolyStar, Line and Text (`T`).
* **Merge drawing**: shapes on a layer cut and join each other as in Animate (fills replace or join, lines split where they cross), with click-a-segment selection, double-click for connected parts, and Object Drawing (`J`) to keep shapes separate.
* **Free Transform (`Q`)**: interactive scaling, corner/edge handles with proportional Shift and centre Alt modifiers, and rotation with 15° snapping.
* **Fills and strokes**: Paint Bucket (`K`) with gap closing, Ink Bottle (`S`), solid colours, linear/radial gradients, bitmap fills and stroke styling.
* **Arrangement & alignment**: align left/center/right/top/middle/bottom (with stage alignment), distribute, rotate 90° CW/CCW, and horizontal/vertical flipping.

### Timeline and animation
* **Layers & organization**: normal, guide, motion-guide and mask layers, and nestable layer folders.
* **Frame management**: keyframes (`F6`), blank keyframes (`F7`), frame insertion (`F5`), span dragging, multi-frame selection across layers, and cut/copy/paste frames.
* **Classic & shape tweens**: classic tweens with 8 easing presets and custom ease curves; shape tweens morphing between arbitrary vector contours.
* **Onion skinning**: a visual range before and after the playhead for in-betweening.
* **Symbols & instances**: graphic symbols with nested timelines and loop modes (Loop, Play Once, Single Frame), movie clips, filters and blend modes, and scenes.

### Workflow and customization
* **Shortcut editor (`F1`)**: interactive keymap editor to customize, rebind or clear any tool or command shortcut.
* **Command palette (`Ctrl+K`)**: quick fuzzy search and execution of all engine commands.
* **Safety & recovery**: tiered confirmation for destructive actions, unsaved-changes guards, crash-recovery autosave, and non-overwriting untitled imports.

## Quick start

```sh
git clone https://github.com/storytold/anicraft
cd pilotanimate

cargo run --release                                     # desktop app with the sample animation
cargo run --release -- --screenshot shots/now.png       # draw ~120 frames, save the window, exit
cargo run --release -p pilotanimate-cli -- info --sample
cargo run --release -p pilotanimate-cli -- render --sample --frame 12 --out frame12.png
cargo run --release -p pilotanimate-cli -- render-seq --sample --out-dir frames --scale 0.5
cargo run --release -p pilotanimate-cli -- gif --sample --out animation.gif
cargo run --release -p pilotanimate-cli -- commands         # the command registry as JSON
cargo run --release -p pilotanimate-cli -- guide --out guide  # the user guide as HTML pages
cargo run --release -p pilotanimate-cli -- exec --sample draw.rect '{"x":10,"y":10,"w":80,"h":40}' --save out.pilotanimate
cargo run --release -p pilotanimate-cli -- serve --sample   # JSON-lines on stdin/stdout
cargo test                                              # all crates
```

The interface typefaces (Inter and JetBrains Mono) come from [storytold/craft-fonts](https://github.com/storytold/craft-fonts),
an optional build input: `CRAFT_FONTS_DIR="$PWD/../craft-fonts" cargo run --release` (an absolute path). Without it, PilotAnimate
uses egui's built-in fonts. See [`docs/development.md`](docs/development.md).

The `serve` protocol takes one JSON request per line, `{"id": 1, "cmd": "timeline.insert_keyframe", "params": {"frame": 10}}`,
and answers with its status, `{"id": 1, "ok": true, "result": {}, "revision": 7, "frame": 0}`. Send `{"cmd": "quit"}` to exit.

### Use it from Claude Code and other agents

Register the MCP server with Claude Code:

```sh
claude mcp add pilotanimate -- /path/to/pilotanimate-cli mcp \
  --automation-read-root /path/to/project --automation-write-root /path/to/project
```

The two folders are required: the assistant's commands read files only inside the first and
write only inside the second.

The details, including the server entry for other MCP clients, are in [`docs/mcp.md`](docs/mcp.md).

## Status

> [!IMPORTANT]
> **Early alpha: not yet for production animation work.** The core document model, vector renderer,
> egui shell, classic and shape tweens, and the first XFL and SVG imports work; much is still to come.

[**docs/roadmap.md**](docs/roadmap.md) has the prioritised backlog, where every open pull request fits, and the honest status by dimension; [**docs/parity.md**](docs/parity.md) compares PilotAnimate with the reference app feature by feature.

**What's missing:** ActionScript beyond the timeline subset (frame scripts are kept, and those
that control the timeline run; ADR 0013), and motion tweens from XFL.

**Workspace:** strict downward-only layering, checked by `cargo test`:

```text
crates/geom     L0  Vec2, Affine (decompose/compose), Rect, Path, flattening, hit testing
crates/xml      L0  Bounded XML element reader shared by the importers (XFL, SVG)
crates/doc      L1  Document model, easing, timeline evaluation, sample scene
crates/text     L1  Fonts on this computer, shaping and line layout into outlines (ADR 0012)
crates/render   L2  CPU oracle renderer (coverage accumulation, paints, strokes, PNG)
crates/xfl      L2  XFL/FLA import: own XML + zip readers, edges → paths (ADR 0009)
crates/svg      L2  SVG import: shapes, groups, use, styles, transforms, gradients → shapes
crates/engine   L3  Session, undo (with gesture coalescing), command registry, .pilotanimate format
crates/cli      L4  pilotanimate-cli: info/render/render-seq/commands/exec/run/new/serve/mcp
src/            L5  egui shell (app, menus, stage, timeline, panels, theme)
```

No code below `src/` depends on egui, eframe or windowing libraries.

**New to PilotAnimate?** The [**user guide**](docs/guide/index.md) is written for artists: getting started, every
workflow, a chapter for people [coming from Animate](docs/guide/coming-from-animate.md), and generated
[command](docs/guide/reference/commands.md) and [shortcut](docs/guide/reference/shortcuts.md) references. It also
opens offline from **Help › User Guide**.

Agent and contributor rules (clean room, the asset policy, no panics in shipped code) are in [`AGENTS.md`](AGENTS.md).
[`docs/requirements.md`](docs/requirements.md) has the scope, [`docs/architecture.md`](docs/architecture.md) the design,
[`docs/product-principles.md`](docs/product-principles.md) the design and user experience principles,
[`docs/accessibility.md`](docs/accessibility.md) keyboard, screen-reader, high-contrast and scaling support, and
[`docs/development.md`](docs/development.md) the setup, testing and build hygiene. Every bundled asset is listed
with its licence in [`ATTRIBUTION.md`](ATTRIBUTION.md).

## Downloads

**New to PilotAnimate?** Download it from the [PilotAnimate page on github.com/storytold](https://github.com/storytold/anicraft). That's the easiest way to install it.

**Want a specific build or format?** On GitHub, the [latest release](https://github.com/storytold/anicraft/releases/latest) has the desktop packages listed below. Browse [all releases](https://github.com/storytold/anicraft/releases) for earlier versions and their notes. `<ver>` in the file names is the version number, and `SHA256SUMS.txt` lists a checksum for every file.

### Windows

| Build | Installer | Portable |
|---|---|---|
| x64 (64-bit Intel/AMD) | `pilotanimate-<ver>-windows-x64.msi` | `pilotanimate-<ver>-windows-x64-portable.zip` |
| arm64 (Snapdragon and other ARM PCs) | `pilotanimate-<ver>-windows-arm64.msi` | `pilotanimate-<ver>-windows-arm64-portable.zip` |

Installers and executables are code-signed.

### macOS

| Build | File | Notes |
|---|---|---|
| App, universal (Apple silicon + Intel) | `pilotanimate-<ver>-macos-universal.dmg` | Signed and notarized |
| Command-line tool, universal | `pilotanimate-cli-<ver>-macos-universal.zip` | Signed and notarized |

### Linux

| Format | x86_64 | aarch64 (ARM64) | Notes |
|---|---|---|---|
| AppImage | `pilotanimate-<ver>-linux-x86_64.AppImage` | `pilotanimate-<ver>-linux-aarch64.AppImage` | Runs anywhere; updates itself with [AppImageUpdate](https://github.com/AppImageCommunity/AppImageUpdate) (`.zsync` files) |
| Flatpak | `pilotanimate-<ver>-linux-x86_64.flatpak` | `pilotanimate-<ver>-linux-aarch64.flatpak` | Sandboxed; `flatpak install --user <file>` |
| Debian/Ubuntu | `pilotanimate-<ver>-linux-x86_64.deb` | `pilotanimate-<ver>-linux-aarch64.deb` | |
| Fedora/RHEL/openSUSE | `pilotanimate-<ver>-linux-x86_64.rpm` | `pilotanimate-<ver>-linux-aarch64.rpm` | |
| Arch Linux | `pilotanimate-<ver>-linux-x86_64.pkg.tar.zst` | `pilotanimate-<ver>-linux-aarch64.pkg.tar.zst` | |
| Tarball | `pilotanimate-<ver>-linux-x86_64.tar.gz` | `pilotanimate-<ver>-linux-aarch64.tar.gz` | Unpack anywhere |

RISC-V (riscv64) packages are `pilotanimate-<ver>-linux-riscv64.deb`,
`pilotanimate-<ver>-linux-riscv64.rpm`, and `pilotanimate-<ver>-linux-riscv64.tar.gz`.

### FreeBSD

| Build | File |
|---|---|
| x86_64 | `pilotanimate-<ver>-freebsd-x86_64.tar.gz` |
| aarch64 (ARM64) | `pilotanimate-<ver>-freebsd-aarch64.tar.gz` |

### Web (WebAssembly)

| Build | File | Notes |
|---|---|---|
| Static site | `pilotanimate-web-<ver>.zip` | Not in the releases yet: build it yourself with `packaging/web/package.sh` ([docs/web.md](docs/web.md)), then host it on any static server |

## The DeskPilot apps

PilotAnimate is one of the **DeskPilot apps**: free, open-source creative tools from the
[DeskPilot](https://github.com/storytold) team, each written from scratch in Rust and each able to
stand on its own.

| | App | What it's for | Code | Learn more |
|:-:|---|---|---|---|
| <img src="https://raw.githubusercontent.com/storytold/pilotphoto/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotphoto.png" alt="" width="32" height="32"> | **PilotPhoto** | Image editing: layers, masks, type and real PSD files | [GitHub](https://github.com/storytold/photocraft) | [Website](https://github.com/storytold/photocraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotvector/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotvector.png" alt="" width="32" height="32"> | **PilotVector** | Vector illustration | [GitHub](https://github.com/storytold/vectorcraft) | [Website](https://github.com/storytold/vectorcraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotfilm/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotfilm.png" alt="" width="32" height="32"> | **PilotFilm** | Video editing, color and sound | [GitHub](https://github.com/storytold/filmcraft) | [Website](https://github.com/storytold/filmcraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotlight/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotlight.png" alt="" width="32" height="32"> | **PilotLight** | Photo library and raw development | [GitHub](https://github.com/storytold/lightcraft) | [Website](https://github.com/storytold/lightcraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotpdf/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotpdf.png" alt="" width="32" height="32"> | **PilotPDF** | Reading, organizing and protecting PDFs | [GitHub](https://github.com/storytold/pdfcraft) | [Website](https://github.com/storytold/pdfcraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotfx/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotfx.png" alt="" width="32" height="32"> | **PilotFX** | Motion graphics and visual effects | [GitHub](https://github.com/storytold/effectcraft) | [Website](https://github.com/storytold/effectcraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotdesign/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotdesign.png" alt="" width="32" height="32"> | **PilotDesign** | Page layout and publishing | [GitHub](https://github.com/storytold/designcraft) | [Website](https://github.com/storytold/designcraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotframe/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotframe.png" alt="" width="32" height="32"> | **PilotFrame** | Interface design and prototyping | [GitHub](https://github.com/storytold/figcraft) | [Website](https://github.com/storytold/figcraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotword/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotword.png" alt="" width="32" height="32"> | **PilotWord** | Word processing and documents | [GitHub](https://github.com/storytold/wordcraft) | [Website](https://github.com/storytold/wordcraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotsound/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotsound.png" alt="" width="32" height="32"> | **PilotSound** | Audio recording and editing | [GitHub](https://github.com/storytold/soundcraft) | [Website](https://github.com/storytold/soundcraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotdeck/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotdeck.png" alt="" width="32" height="32"> | **PilotDeck** | Presentations and slide decks | [GitHub](https://github.com/storytold/deckcraft) | [Website](https://github.com/storytold/deckcraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotcad/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotcad.png" alt="" width="32" height="32"> | **PilotCAD** | Computer-aided design | [GitHub](https://github.com/storytold/cadcraft) | [Website](https://github.com/storytold/cadcraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotgrid/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotgrid.png" alt="" width="32" height="32"> | **PilotGrid** | Spreadsheets and data | [GitHub](https://github.com/storytold/gridcraft) | [Website](https://github.com/storytold/gridcraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilottexture/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilottexture.png" alt="" width="32" height="32"> | **PilotTexture** | 3D texture painting | [GitHub](https://github.com/storytold/texturecraft) | [Website](https://github.com/storytold/texturecraft) |
| <img src="https://raw.githubusercontent.com/storytold/pilotinspect/main/assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotinspect.png" alt="" width="32" height="32"> | **PilotInspect** | See how any software works, then build your own | [GitHub](https://github.com/storytold/craft-anything) | [Website](https://github.com/storytold/craft-anything) |
| <img src="assets/app-icon/hicolor/64x64/apps/com.deskpilot.pilotanimate.png" alt="" width="32" height="32"> | **PilotAnimate** | **2D vector animation · you are here** | [GitHub](https://github.com/storytold/anicraft) | [Website](https://github.com/storytold/anicraft) |
| <img src="https://raw.githubusercontent.com/tangency-labs/pilotsolid/main/assets/icons/app/linux/exports/hicolor/64x64/apps/io.tangencylabs.pilotsolid.png" alt="" width="32" height="32"> | **PilotSolid** | Parametric 3D CAD by Tangency Labs (community app) | [GitHub](https://github.com/tangency-labs/pilotsolid) | |

And [**DeskPilot**](https://github.com/storytold) itself, our AI image and video studio for artists who want real control.

<br>

<p align="center">
  <a href="https://github.com/storytold"><img alt="Join the DeskPilot community on Discord" src="https://img.shields.io/badge/Join%20us%20on%20Discord-5865F2?style=for-the-badge&logo=discord&logoColor=white" height="40"></a>
</p>

<h3 align="center">Come make things with us</h3>

<p align="center">
  Our Discord is where artists of every kind hang out: people who paint, shoot, draw, cut film,
  set type, and people still figuring out what they like to make. Share what you're working on,
  ask for help, tell us what's broken, or tell us what you wish these tools could do.
  Whatever your medium and however long you've been at it, you're welcome here.
</p>

<p align="center">
  <a href="https://github.com/storytold"><b>discord.gg/deskpilot</b></a> ·
  <a href="https://github.com/storytold">github.com/storytold</a> ·
  <a href="https://github.com/storytold">The DeskPilot apps</a> ·
  <a href="https://github.com/storytold/anicraft">PilotAnimate</a>
</p>

## Star history

[![Star History Chart](https://api.star-history.com/svg?repos=storytold/pilotanimate&type=Date&legend=top-left)](https://www.star-history.com/?repos=storytold%2Fpilotanimate&type=date&legend=top-left)

## License and credits

PilotAnimate is dual-licensed under [MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE), at your option.
Copyright (c) 2026 ArtCraft Team and the AniCraft contributors. Required notices are in [NOTICE](NOTICE).

Bundled fonts, icons, images and other assets keep their own open licenses; each one is listed
with its author, source and license in [ATTRIBUTION.md](ATTRIBUTION.md).

The app icon (an engraved rabbit on PilotAnimate yellow, `#dac604`) is the owner's original artwork; its
palette and files are in [`assets/app-icon/`](assets/app-icon/README.md).

The DeskPilot name, wordmark and logos in [`docs/brand/`](docs/brand/) are trademarks of the
upstream authors and are not covered by this license. They may be used only unmodified, and only as
part of this repository and PilotAnimate, under [`docs/brand/LICENSE-brand.txt`](docs/brand/LICENSE-brand.txt).
Forks and modified versions must remove them.

<sub>Adobe, Animate and Flash are trademarks or registered trademarks of Adobe Inc. in the United States and/or other countries. PilotAnimate is an independent, open-source project and is not affiliated with, sponsored by or endorsed by Adobe Inc.; these names are used only to describe the workflows and file formats it is compatible with.</sub>

<p align="center">
  <a href="https://github.com/storytold"><img alt="DeskPilot" src="docs/brand/deskpilot-mark.svg" width="28"></a><br>
  <sub>Made by the <a href="https://github.com/storytold">DeskPilot</a> team and community.</sub>
</p>
