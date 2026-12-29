#!/bin/sh
# Checks when the reminder speaks. sh tests/called.sh
cd "$(dirname "$0")/../hooks" || exit 1; off=$(mktemp -d); on=$(mktemp -d); mkdir "$on/.claude"; echo '{"on": true}' >"$on/.claude/build-loop.json"; no=$(mktemp -d); mkdir "$no/.claude"; echo '{"on": false}' >"$no/.claude/build-loop.json"; bad=0
t() { got=$(printf '{"cwd":"/x/build-loop","prompt":"%s"}' "$3" | CLAUDE_PROJECT_DIR=$1 sh called.sh); case "$got" in *"$2"*) [ -n "$2" ] || [ -z "$got" ] || { bad=1; echo "FAIL  spoke: $3"; } ;; *) bad=1; echo "FAIL  $3" ;; esac; }
t "$off" "" "add a dark mode"; t "$off" "" "fix the for loop in main.py"; t "$off" "" "how does the build loop work?"; t "$no" "" "add a dark mode"
t "$off" "build-loop/SKILL.md" "Use the build loop: add a dark mode"; t "$off" "build-loop/SKILL.md" "add a dark mode, use the loop"; t "$off" "project-setup/SKILL.md" "set up the build loop here"; t "$off" "project-setup/SKILL.md" "Setup the build loop in Atlas"
t "$on" "switched on" "add a dark mode"; t "$on" "switched on" "rename Skip to Pass"
t "$off" "The user's skills" "add my-react-skill to the build loop"; t "$off" "The user's skills" "which skills does the build loop use?"; t "$on" "The user's skills" "swap deslop for my-design-skill in the build loop"; t "$off" "" "add a skill page to the app"; t "$off" "" "add a break to the loop"
t "$on" "switched on" "start the loop animation only on hover"; t "$on" "switched on" "add my-react-skill to the build loop"; t "$on" "project-setup/SKILL.md" "turn off the build loop here"; t "$off" "project-setup/SKILL.md" "turn the build loop on again"; t "$off" "" "turn off the loop animation"
[ $bad = 0 ] && echo "All good."; exit $bad
