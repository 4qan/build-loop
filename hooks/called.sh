#!/bin/sh
# Runs on every message, and with "summarized" after a long chat was summarized. Says something only when the user asks for the loop or its skills in words, or the project is switched on
# with .agents/build-loop.json (or .claude/build-loop.json): {"on": true}. It never blocks.
said=$(cat)
here="$(CDPATH= cd "$(dirname "$0")/.." && pwd)/skills"
asks() { printf '%s' "$said" | grep -qiE "$1"; }

# The switch is in the project's main folder, and a chat can start in a folder below it. The nearest one counts.
on() {
  d=${CLAUDE_PROJECT_DIR:-$PWD}
  while :; do
    for f in "$d/.agents/build-loop.json" "$d/.claude/build-loop.json"; do
      [ -f "$f" ] && { grep -qE '"on"[[:space:]]*:[[:space:]]*true' "$f"; return; }
    done
    if [ -e "$d/.git" ] || [ "$d" = "$HOME" ] || [ "$d" = "$(dirname "$d")" ]; then return 1; fi
    d=$(dirname "$d")
  done
}

# After a long chat was summarized, the rules are gone from it.
if [ "$1" = summarized ]; then
  chat=$(printf '%s' "$said" | sed -n 's/.*"transcript_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
  if on || { [ -f "$chat" ] && grep -q 'build-loop/SKILL.md' "$chat"; }; then
    echo "This chat was just summarized, so the rules of the build loop are no longer in it. If you are working on a change to software with the build loop, read $here/build-loop/SKILL.md in full again before the next step, and $here/build-loop/prototype.md when it is a prototype. For anything else, ignore this."
  fi
  exit 0
fi

if on; then
  echo "The build loop is switched on for this project. If this message asks for a change to software, however small, or says which connected tool or MCP to use for something, first read $here/build-loop/SKILL.md in full, unless its full text is still in this chat, and follow it. For anything else, ignore this."
fi
if asks '(set ?up|(switch|turn) (on|off)|add|stop) (the |my |our )?build[ -]?loop|(switch|turn) (the |my |our )?build[ -]?loop (on|off)'; then
  echo "If the user is asking to set up the build loop in a project, or to switch it on or off, read $here/project-setup/SKILL.md in full and follow it."
elif ! on && asks '(use|run|start|with|through|follow) (the |my |our )?(build[ -]?)?loop([^a-z-]|$)'; then
  echo "If the user is asking for the build loop, read $here/build-loop/SKILL.md in full and follow it before doing anything else."
elif asks 'skills? [^"]*build[ -]?loop|(add|swap|replace|remove|drop|use|put) [^"]* (to|in|into|from) (the |my |our )?build[ -]?loop'; then
  echo "If the user wants to add, swap or remove a skill in the build loop, read \"The user's skills\" in $here/build-loop/SKILL.md and follow it."
fi
exit 0
