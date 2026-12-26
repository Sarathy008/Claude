#!/usr/bin/env bash
# Installs the game art tools described in README.md. Safe to run again.
#   bash install-game-skills.sh      TOOLS_DIR=/path bash install-game-skills.sh
# MCP for Blender is installed by install-tools.sh.
set -euo pipefail

TOOLS_DIR=${TOOLS_DIR:-$HOME/claude-tools}
SKILLS=$HOME/.claude/skills
mkdir -p "$TOOLS_DIR" "$SKILLS"
say() { printf '\n== %s\n' "$*"; }
command -v git >/dev/null || { echo "Missing: git. Install it first, then run this again."; exit 1; }

get() { # get <owner/repo> <folder>
  if [ -d "$2/.git" ]; then git -C "$2" pull -q --ff-only
  else git clone -q --depth 1 "https://github.com/$1" "$2"; fi
}

say "Game Assets Enhancer skill"
get adamlyttleapps/claude-skill-game-assets-enhancer "$SKILLS/game-assets-enhancement"

say "LYGIA shader library"
get patriciogonzalezvivo/lygia "$TOOLS_DIR/lygia"

say "GTAV-Claude-MCP (downloaded only)"
get TabbedScamper/GTAV-CLAUDE-MCP "$TOOLS_DIR/gtav-claude-mcp"

say "Checks"
[ -f "$SKILLS/game-assets-enhancement/SKILL.md" ] && echo "game-assets-enhancement ok"
[ -f "$TOOLS_DIR/lygia/color/mixOklab.glsl" ] && echo "lygia ok"
[ -f "$TOOLS_DIR/gtav-claude-mcp/INSTALL.md" ] && echo "gtav-claude-mcp downloaded"
[ -d "$HOME/.claude/plugins/marketplaces/mcp-for-blender" ] && echo "mcp-for-blender ok" || echo "mcp-for-blender not found: run install-tools.sh"
say "Done. Restart Claude Code to load the skill."
