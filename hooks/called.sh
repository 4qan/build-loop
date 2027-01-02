#!/bin/sh
# Runs on every message, and with "summarized" after a long chat was summarized. Says something only when the user asks for the loop or its skills in words, or the project is switched on
# with .agents/build-loop.json (or .claude/build-loop.json): {"on": true}. It never blocks.
said=$(cat)
here="$(CDPATH= cd "$(dirname "$0")/.." && pwd)/skills"

if command -v python3 >/dev/null 2>&1; then
  json_field() {
    printf '%s' "$said" | python3 -c 'import json,sys
try: d = json.loads(sys.stdin.read())
except Exception: d = {}
v = d.get(sys.argv[1], "") if isinstance(d, dict) else ""
if isinstance(v, str): sys.stdout.write(v)' "$1" 2>/dev/null
  }
  is_on_file() {
    python3 -c 'import json,sys
try:
    with open(sys.argv[1], encoding="utf-8") as f: d = json.load(f)
except Exception:
    sys.exit(1)
sys.exit(0 if isinstance(d, dict) and d.get("on") is True else 1)' "$1" 2>/dev/null
  }
else
  json_field() {
    printf '%s' "$said" | sed -n 's/.*"'"$1"'"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p'
  }
  is_on_file() {
    grep -qE '"on"[[:space:]]*:[[:space:]]*true' "$1"
  }
fi

json_cwd=$(json_field cwd)
asks() { printf '%s' "$prompt" | grep -qiE "$1"; }

# The switch is in the project's main folder, and a chat can start in a folder below it. The nearest one counts.
on() {
  d=${CLAUDE_PROJECT_DIR:-${json_cwd:-$PWD}}
  while :; do
    for f in "$d/.agents/build-loop.json" "$d/.claude/build-loop.json"; do
      [ -f "$f" ] && { is_on_file "$f"; return; }
    done
    if [ -e "$d/.git" ] || [ "$d" = "$HOME" ] || [ "$d" = "$(dirname "$d")" ]; then return 1; fi
    d=$(dirname "$d")
  done
}

# After a long chat was summarized, the rules are gone from it.
if [ "$1" = summarized ]; then
  chat=$(json_field transcript_path)
  if on || { [ -n "$chat" ] && [ -f "$chat" ] && grep -q 'build-loop/SKILL.md' "$chat"; }; then
    echo "This chat was just summarized, so the rules of the build loop are no longer in it. If you are working on a change to software with the build loop, read $here/build-loop/SKILL.md in full again before the next step, and $here/build-loop/prototype.md when it is a prototype. For anything else, ignore this."
  fi
  exit 0
fi

prompt=$(json_field prompt)
if on; then
  echo "The build loop is switched on for this project. If this message asks for a change to software, however small, or says which connected tool or MCP to use for something, first read $here/build-loop/SKILL.md in full, unless its full text is still in this chat, and follow it. For anything else, ignore this."
fi
if asks '(set ?up|(switch|turn) (on|off)|enable|disable|remove|add|stop) (the |my |our )?build[ -]?loop|(switch|turn) (the |my |our )?build[ -]?loop (on|off)'; then
  echo "If the user is asking to set up the build loop in a project, or to switch it on or off, read $here/project-setup/SKILL.md in full and follow it."
fi
if ! on && asks '(use|run|start|with|through|follow) (the |my |our )?build[ -]?loop([^a-z-]|$)|(use|run|start|with|through|follow) (the |my |our )?loop([[:space:]]*[:,.;!?)]|[[:space:]]*$|[[:space:]]+(for|on|to)[[:space:]]+(this|that|it|my|the)[[:space:]]+(change|feature|fix|bug|request|app|page|task))'; then
  echo "If the user is asking for the build loop, read $here/build-loop/SKILL.md in full and follow it before doing anything else."
fi
if asks 'skills?([^a-z].*)?build[ -]?loop|build[ -]?loop.*skills?([^a-z]|$)'; then
  echo "If the user wants to add, swap or remove a skill in the build loop, read \"The user's skills\" in $here/build-loop/SKILL.md and follow it."
fi
exit 0
