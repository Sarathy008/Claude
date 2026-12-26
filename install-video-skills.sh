#!/usr/bin/env bash
# Installs the video editing, shorts, motion graphics and Power BI skills listed in README.md for Claude Code.
# For Ubuntu 24.04 (x86-64). Safe to run again: it updates each repository and refreshes its skills.
#   bash install-video-skills.sh            TOOLS_DIR=/path bash install-video-skills.sh
set -euo pipefail

TOOLS_DIR=${TOOLS_DIR:-$HOME/claude-tools}
REPOS=$TOOLS_DIR/video-repos
SKILLS=$HOME/.claude/skills
BIN=$HOME/.local/bin
export PATH="$BIN:$PATH"
mkdir -p "$REPOS" "$SKILLS" "$BIN"
say() { printf '\n== %s\n' "$*"; }
warn() { WARNINGS+=("$*"); echo "warning: $*"; }
WARNINGS=()

for c in git node npm uv curl python3; do
  command -v "$c" >/dev/null || { echo "Missing: $c. Install it first, then run this again."; exit 1; }
done

say "System packages"
need=()
for c in ffmpeg rsync jq unzip; do command -v "$c" >/dev/null || need+=("$c"); done
if [ ${#need[@]} -gt 0 ]; then
  SUDO=; [ "$(id -u)" = 0 ] || SUDO=sudo
  $SUDO apt-get update -qq || echo "Some package lists could not be refreshed; continuing."
  $SUDO env DEBIAN_FRONTEND=noninteractive apt-get install -y -qq "${need[@]}"
fi

say "Repositories"
fetch() {  # fetch <owner/repo> <folder>
  if [ -d "$REPOS/$2/.git" ]; then
    git -C "$REPOS/$2" pull -q --ff-only || warn "$1 was not updated"
  else
    GIT_LFS_SKIP_SMUDGE=1 git clone -q --depth 1 "https://github.com/$1" "$REPOS/$2"
  fi
  echo "$1 $(git -C "$REPOS/$2" log -1 --format='%h %cs')"
}
fetch yt-dlp/yt-dlp yt-dlp
fetch openai/whisper whisper
fetch kajisho5/ffmpeg-skill ffmpeg-skill
fetch ychoi-kr/claude-ffmpeg-skill claude-ffmpeg-skill
fetch AgriciDaniel/claude-shorts claude-shorts
fetch mromidev/claude-animated-shorts claude-animated-shorts
fetch heygen-com/hyperframes hyperframes
fetch iart-ai/motion-skills motion-skills
fetch Barty-Bart/motion-graphics motion-graphics
fetch mattypark/Motion-graphics-skill motion-graphics-skill
fetch artemnovitckii/claude-animation-skills claude-animation-skills
fetch CloudAI-X/threejs-skills threejs-skills
fetch LPengYang/MotionClone MotionClone
fetch zhuyansen/awesome-claude-video-skills awesome-claude-video-skills
fetch lukasreese/powerbi-claude-skills powerbi-claude-skills

say "Skills"
link() {  # link <skill folder> <name>; a real folder of the same name is left alone
  if [ -e "$SKILLS/$2" ] && [ ! -L "$SKILLS/$2" ]; then warn "kept your own $2 skill"; return; fi
  ln -sfn "$1" "$SKILLS/$2"
}
link "$REPOS/ffmpeg-skill/skills/ffmpeg-skill" ffmpeg-skill
link "$REPOS/claude-ffmpeg-skill" ffmpeg-usage
link "$REPOS/claude-animated-shorts" cartoon-3d-short
for r in motion-skills motion-graphics motion-graphics-skill threejs-skills hyperframes claude-animation-skills; do
  while IFS= read -r f; do d=$(dirname "$f"); link "$d" "$(basename "$d")"; done \
    < <(find "$REPOS/$r/skills" -name SKILL.md)
done
for d in pbi-requirements-gathering pbir-report-builder pbip-dependency-analyzer; do
  link "$REPOS/powerbi-claude-skills/$d" "$d"
done
# the report builder's instructions say references/examples, but its folder is named example
PBIR=$REPOS/powerbi-claude-skills/pbir-report-builder/references
[ -e "$PBIR/examples" ] || ln -s example "$PBIR/examples"
GHOST=$SKILLS/ghost-editor
if [ -d "$GHOST/.git" ]; then git -C "$GHOST" pull -q --ff-only || warn "ghost-editor was not updated"
else git clone -q --depth 1 https://github.com/kurbaitaev/ghost-editor "$GHOST"; fi
bash "$GHOST/scripts/link_skills.sh"
bash "$REPOS/claude-shorts/install.sh" >/dev/null

say "yt-dlp, Whisper and the Python video packages"
VENV=$TOOLS_DIR/video-venv
[ -x "$VENV/bin/python" ] || uv venv -q --python 3.13 "$VENV"
if ! command -v nvidia-smi >/dev/null; then
  uv pip install -q --python "$VENV/bin/python" torch torchvision torchaudio \
    --index-url https://download.pytorch.org/whl/cpu || echo "CPU-only PyTorch is not reachable; using the standard build."
fi
uv pip install -q --python "$VENV/bin/python" "$REPOS/yt-dlp[default]" "$REPOS/whisper" \
  faster-whisper mediapipe numpy opencv-python pillow google-genai
ln -sf "$VENV/bin/yt-dlp" "$VENV/bin/whisper" "$BIN/"
[ -e "$HOME/.shorts-skill" ] || ln -s "$VENV" "$HOME/.shorts-skill"

say "Node packages"
(cd "$SKILLS/shorts/remotion" && npm install --no-audit --no-fund --loglevel=error)
bash "$REPOS/claude-animation-skills/kit/setup.sh" || warn "the animation kit setup did not finish"

say "Sound effects and music for ghost-editor"
"$VENV/bin/python" "$GHOST/scripts/library_restore.py" || warn "ghost-editor sounds were not downloaded"

say "Checks"
echo "yt-dlp $(yt-dlp --version)"
whisper --help >/dev/null && echo "whisper ok"
echo "$(find -L "$SKILLS" -maxdepth 2 -name SKILL.md | wc -l) skills in $SKILLS"
[ ${#WARNINGS[@]} -eq 0 ] || printf 'needs attention: %s\n' "${WARNINGS[@]}"
say "Done. Restart Claude Code to load the skills."
