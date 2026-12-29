#!/bin/sh
# Runs on every message. Says something only when the user asks for the loop or its skills in words, or the project is switched on
# with .claude/build-loop.json: {"on": true}. It never blocks.
said=$(cat)
here="$(cd "$(dirname "$0")/.." && pwd)/skills"
asks() { printf '%s' "$said" | grep -qiE "$1"; }

on() { grep -qE '"on"[[:space:]]*:[[:space:]]*true' "${CLAUDE_PROJECT_DIR:-.}/.claude/build-loop.json" 2>/dev/null; }

if on; then
  echo "The build loop is switched on for this project. If this message asks for a change to software, however small, or says which connected tool or MCP to use for something, first read $here/build-loop/SKILL.md in full, unless you already did in this chat, and follow it. For anything else, ignore this."
fi
if asks '(set ?up|(switch|turn) (on|off)|add|stop) (the |my |our )?build[ -]?loop|(switch|turn) (the |my |our )?build[ -]?loop (on|off)'; then
  echo "If the user is asking to set up the build loop in a project, or to switch it on or off, read $here/project-setup/SKILL.md in full and follow it."
elif ! on && asks '(use|run|start|with|through|follow) (the |my |our )?(build[ -]?)?loop([^a-z-]|$)'; then
  echo "If the user is asking for the build loop, read $here/build-loop/SKILL.md in full and follow it before doing anything else."
elif asks 'skills? [^"]*build[ -]?loop|(add|swap|replace|remove|drop|use|put) [^"]* (to|in|into|from) (the |my |our )?build[ -]?loop'; then
  echo "If the user wants to add, swap or remove a skill in the build loop, read \"The user's skills\" in $here/build-loop/SKILL.md and follow it."
fi
exit 0
