#!/usr/bin/env bash
# Installs the Power BI plugins, server and agent, and the borghei skills library, listed in README.md for Claude Code.
# Safe to run again.
#   bash install-powerbi-skills.sh
#   BORGHEI_ON="data-analytics-skills pm-skills" bash install-powerbi-skills.sh    chooses which borghei sets are on
set -euo pipefail

TOOLS_DIR=${TOOLS_DIR:-$HOME/claude-tools}
REPOS=$TOOLS_DIR/powerbi-repos
BORGHEI_ON=${BORGHEI_ON:-pm-skills data-analytics-skills finance-skills business-operations-skills documents-skills}
mkdir -p "$REPOS" "$HOME/.claude/agents" "$HOME/.claude/commands"
say() { printf '\n== %s\n' "$*"; }

for c in claude git uv curl python3; do
  command -v "$c" >/dev/null || { echo "Missing: $c. Install it first, then run this again."; exit 1; }
done

plugins_of() {  # plugins_of <marketplace>: the plugin names it lists
  python3 - "$1" <<'PY'
import json, pathlib, sys
known = json.loads((pathlib.Path.home() / ".claude/plugins/known_marketplaces.json").read_text())
root = pathlib.Path(known[sys.argv[1]]["installLocation"])
for p in json.loads((root / ".claude-plugin/marketplace.json").read_text())["plugins"]:
    print(p["name"])
PY
}
add_marketplace() {  # add_marketplace <owner/repo> <marketplace>
  claude plugin marketplace add "$1" || claude plugin marketplace update "$2"
}

say "Power BI plugins (data-goblin)"
add_marketplace data-goblin/power-bi-agentic-development power-bi-agentic-development
for p in $(plugins_of power-bi-agentic-development); do
  claude plugin install "$p@power-bi-agentic-development" </dev/null
done

say "borghei skills library (all sets installed, a few switched on)"
add_marketplace borghei/Claude-Skills claude-code-skills
for p in $(plugins_of claude-code-skills); do
  claude plugin install "$p@claude-code-skills" </dev/null
  case " $BORGHEI_ON " in
    *" $p "*) claude plugin enable "$p@claude-code-skills" </dev/null >/dev/null 2>&1 || true ;;   # already on
    *) claude plugin disable "$p@claude-code-skills" </dev/null >/dev/null 2>&1 || true ;;  # already off
  esac
done

say "Power BI server and report commands (Proxuma)"
PX=$REPOS/proxuma-powerbi
if [ -d "$PX/.git" ]; then git -C "$PX" pull -q --ff-only
else git clone -q --depth 1 https://github.com/Proxuma/powerbi-claude-skills "$PX"; fi
[ -x "$PX/.venv/bin/python" ] || uv venv -q --python 3.13 "$PX/.venv"
uv pip install -q --python "$PX/.venv/bin/python" -r "$PX/requirements.txt"
for f in "$PX"/prompts/*.md; do   # the prompts name files in the repository, so give them the full path
  sed -E "s#(^|[^A-Za-z0-9_/.-])((templates|tools)/)#\1$PX/\2#g" "$f" > "$HOME/.claude/commands/$(basename "$f")"
done
claude mcp get proxuma-powerbi >/dev/null 2>&1 ||
  claude mcp add --scope user proxuma-powerbi -- bash -c "cd '$PX' && exec .venv/bin/python -m server.server"

say "Power BI visualization expert agent"
AGENT=$HOME/.claude/agents/power-bi-visualization-expert.md
curl -fsSL https://raw.githubusercontent.com/davila7/claude-code-templates/main/cli-tool/components/agents/expert-advisors/power-bi-visualization-expert.md -o "$AGENT.new"
# the original lists VS Code tool names, which Claude Code does not have
sed -i.bak '1,/^---$/{/^tools: /s/.*/tools: Read, Grep, Glob, Edit, Write, WebFetch, WebSearch/;}' "$AGENT.new"
rm -f "$AGENT.new.bak"
mv "$AGENT.new" "$AGENT"

say "Checks"
claude plugin list | grep -cE '@power-bi-agentic-development' | sed 's/$/ Power BI plugins/'
claude plugin list | grep -cE '@claude-code-skills' | sed 's/$/ borghei sets/'
grep '^tools:' "$AGENT"
say "Done. Restart Claude Code. To connect your Power BI account: cd '$PX' && .venv/bin/python -m server.wizard"
