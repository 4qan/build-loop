#!/bin/sh
# Runs on every message. Says something only when the user asks for the loop or its skills in words, or the project is switched on
# with .claude/build-loop.json: {"on": true}. It never blocks.
said=$(cat)
here="$(cd "$(dirname "$0")/.." && pwd)/skills"
asks() { printf '%s' "$said" | grep -qiE "$1"; }

if asks '(set ?up|switch on|turn on|add) (the |my |our )?(build[ -]?)loop'; then
  echo "If the user is asking to set up the build loop in a project, read $here/project-setup/SKILL.md in full and follow it."
elif asks '(use|run|start|with|through|follow) (the |my |our )?(build[ -]?)?loop([^a-z-]|$)'; then
  echo "If the user is asking for the build loop, read $here/build-loop/SKILL.md in full and follow it before doing anything else."
elif asks 'skills? [^"]*build[ -]?loop|(add|swap|replace|remove|drop|use|put) [^"]* (to|in|into|from) (the |my |our )?build[ -]?loop'; then
  echo "If the user wants to add, swap or remove a skill in the build loop, read \"The user's skills\" in $here/build-loop/SKILL.md and follow it."
elif grep -qE '"on"[[:space:]]*:[[:space:]]*true' "${CLAUDE_PROJECT_DIR:-.}/.claude/build-loop.json" 2>/dev/null; then
  echo "The build loop is switched on for this project. If this message asks for a change to software, however small, or says which connected tool or MCP to use for something, first read $here/build-loop/SKILL.md in full, unless you already did in this chat, and follow it. For anything else, ignore this."
fi
exit 0
