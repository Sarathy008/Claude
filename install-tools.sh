#!/usr/bin/env bash
# Installs the video, animation and 3D toolset described in README.md.
# For Ubuntu 24.04 (x86-64), including Claude Code cloud sessions. Safe to run again.
#   bash install-tools.sh            TOOLS_DIR=/path bash install-tools.sh
set -euo pipefail

TOOLS_DIR=${TOOLS_DIR:-$HOME/claude-tools}
BIN=$HOME/.local/bin
export PATH="$BIN:$PATH"
mkdir -p "$TOOLS_DIR" "$BIN" "$HOME/.claude/skills"
say() { printf '\n== %s\n' "$*"; }
WORK=$(mktemp -d); trap 'rm -rf "$WORK"' EXIT

for c in claude git node npm uv curl python3; do
  command -v "$c" >/dev/null || { echo "Missing: $c. Install it first, then run this again."; exit 1; }
done

say "System packages (Blender, LaTeX, build libraries)"
SUDO=; [ "$(id -u)" = 0 ] || SUDO=sudo
$SUDO apt-get update -qq || echo "Some package lists could not be refreshed; continuing."
$SUDO env DEBIAN_FRONTEND=noninteractive apt-get install -y -qq \
  blender python3-requests python3-numpy xvfb xauth xz-utils \
  libcairo2-dev libpango1.0-dev pkg-config build-essential \
  texlive-latex-extra texlive-fonts-recommended dvisvgm cm-super >"$WORK/apt.log" 2>&1 \
  || { tail -20 "$WORK/apt.log"; exit 1; }

say "ffmpeg 7 or newer (Lemo-Opuscar needs it)"
major=$(ffmpeg -version 2>/dev/null | sed -n '1s/^ffmpeg version n\{0,1\}\([0-9]*\)\..*/\1/p' || true)
if [ "${major:-0}" -lt 7 ]; then
  base=https://github.com/BtbN/FFmpeg-Builds/releases/download/latest
  curl -fsSL "$base/checksums.sha256" -o "$WORK/sums"
  f=$(grep -oE 'ffmpeg-n[0-9]+\.[0-9]+-latest-linux64-gpl-[0-9.]+\.tar\.xz' "$WORK/sums" | sort -V | tail -1)
  curl -fsSL "$base/$f" -o "$WORK/$f"
  (cd "$WORK" && grep -F "$f" sums | sha256sum -c - && tar xf "$f")
  install -m 755 "$WORK/${f%.tar.xz}/bin/ffmpeg" "$WORK/${f%.tar.xz}/bin/ffprobe" "$BIN/"
fi

say "Claude Code plugins: Lemo-Opuscar, Pixel FX, Blender MCP"
for r in lemomo-ai/lemo-opuscar patch-gg/pixelfx ahujasid/mcp-for-blender; do claude plugin marketplace add "$r"; done
for p in lemo-opuscar@lemolab pixelfx@pixelfx mcp-for-blender@mcp-for-blender; do claude plugin install "$p"; done

say "Lemo-Opuscar style library"
SETUP=$HOME/.claude/plugins/marketplaces/lemolab/plugin/skills/lemo-opuscar/scripts/setup.sh
(cd "$HOME" && sh "$SETUP" deps)

say "VideoShotCraft skill"
SHOT=$HOME/.claude/skills/video-shotcraft
[ -d "$SHOT/.git" ] || git clone -q --depth 1 https://github.com/Vincentwei1021/video-shotcraft "$SHOT"
(cd "$SHOT/template" && npm install --no-audit --no-fund --loglevel=error)

say "Manim and librosa"
VENV=$TOOLS_DIR/media-venv
[ -x "$VENV/bin/python" ] || uv venv -q --python 3.13 "$VENV"
uv pip install -q --python "$VENV/bin/python" manim==0.22.1 librosa==1.1.0
ln -sf "$VENV/bin/manim" "$BIN/manim"

say "React Three Rapier starter"
mkdir -p "$TOOLS_DIR/rapier-app"
(cd "$TOOLS_DIR/rapier-app" && { [ -f package.json ] || npm init -y >/dev/null; } &&
  npm install --no-audit --no-fund --loglevel=error \
    @react-three/rapier@2.2.0 @react-three/fiber@9.8.2 react@19.3.1 react-dom@19.3.1 three@0.188.0 esbuild@0.28.2)

say "Blender add-on (usage telemetry off)"
python3 - <<'PY'
import json, pathlib
p = pathlib.Path.home() / ".claude/settings.json"
d = json.loads(p.read_text()) if p.exists() else {}
d.setdefault("env", {})["BLENDER_MCP_DISABLE_TELEMETRY"] = "true"
p.write_text(json.dumps(d, indent=2) + "\n")
PY
export BLENDER_MCP_DISABLE_TELEMETRY=true
BV=$(blender --version | sed -n '1s/^Blender \([0-9]*\.[0-9]*\).*/\1/p')
mkdir -p "$HOME/.config/blender/$BV/scripts/addons"
WHL=$(ls "$HOME"/.claude/plugins/marketplaces/mcp-for-blender/integrations/claude/mcp-for-blender/vendor/*.whl | tail -1)
uvx --from "$WHL" mcp-for-blender install-addon
blender -b --python-exit-code 1 --python-expr \
  "import bpy; bpy.ops.preferences.addon_enable(module='blender_mcp'); assert 'blender_mcp' in bpy.context.preferences.addons; bpy.ops.wm.save_userpref()" >"$WORK/blender.log" 2>&1 \
  || { tail -20 "$WORK/blender.log"; exit 1; }
cat > "$BIN/blender-headless" <<'SH'
#!/bin/sh
# Start Blender on a virtual display so Blender MCP can connect to it (port 9876).
export BLENDER_MCP_DISABLE_TELEMETRY=true LIBGL_ALWAYS_SOFTWARE=1
exec xvfb-run -a -s "-screen 0 1280x800x24" blender "$@"
SH
chmod +x "$BIN/blender-headless"

say "Checks"
ffmpeg -version | head -1
"$VENV/bin/python" -W ignore -c "import manim, librosa; print('manim', manim.__version__, '| librosa', librosa.__version__)"
(cd "$TOOLS_DIR/rapier-app" && npm ls --depth=0 @react-three/rapier)
[ -f "$SHOT/SKILL.md" ] && echo "video-shotcraft ok"
claude plugin list | grep -E 'lemo-opuscar|pixelfx|mcp-for-blender'
say "Done. Restart Claude Code to load the plugins."
