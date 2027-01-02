#!/bin/sh
# Checks when the reminder speaks. sh tests/called.sh
cd "$(dirname "$0")/../hooks" || exit 1; off=$(mktemp -d); on=$(mktemp -d); mkdir "$on/.claude"; echo '{"on": true}' >"$on/.claude/build-loop.json"; no=$(mktemp -d); mkdir "$no/.claude"; echo '{"on": false}' >"$no/.claude/build-loop.json"; aon=$(mktemp -d); mkdir "$aon/.agents"; echo '{"on": true}' >"$aon/.agents/build-loop.json"; both=$(mktemp -d); mkdir "$both/.agents" "$both/.claude"; echo '{"on": false}' >"$both/.agents/build-loop.json"; echo '{"on": true}' >"$both/.claude/build-loop.json"; bad=0; trap 'rm -rf "$off" "$on" "$no" "$aon" "$both"' EXIT
t() { got=$(printf '{"cwd":"/x/build-loop","prompt":"%s"}' "$3" | CLAUDE_PROJECT_DIR=$1 sh called.sh); case "$got" in *"$2"*) [ -n "$2" ] || [ -z "$got" ] || { bad=1; echo "FAIL  spoke: $3"; } ;; *) bad=1; echo "FAIL  $3" ;; esac; }
t "$off" "" "add a dark mode"; t "$off" "" "fix the for loop in main.py"; t "$off" "" "how does the build loop work?"; t "$no" "" "add a dark mode"
t "$off" "" "start the loop animation only on hover"; t "$off" "" "run the loop over the list"; t "$off" "" "use the loop variable instead of i"; t "$off" "" "stop the loop after 3 retries"
t "$off" "" "add a note to the build loop README"; t "$off" "" "add a button to the build loop page"
t "$off" "build-loop/SKILL.md" "Use the build loop: add a dark mode"; t "$off" "build-loop/SKILL.md" "add a dark mode, use the loop"; t "$off" "build-loop/SKILL.md" "run the loop on this change"; t "$off" "project-setup/SKILL.md" "set up the build loop here"; t "$off" "project-setup/SKILL.md" "Setup the build loop in Atlas"
t "$off" "project-setup/SKILL.md" "disable the build loop here"; t "$off" "project-setup/SKILL.md" "remove the build loop here"; t "$off" "project-setup/SKILL.md" "please enable the build loop in this repo"; t "$off" "project-setup/SKILL.md" "turn build loop off"
t "$on" "switched on" "add a dark mode"; t "$on" "switched on" "rename Skip to Pass"
t "$aon" "switched on" "add a dark mode"; t "$both" "" "add a dark mode"
t "$off" "The user's skills" "add my-react-skill to the build loop"; t "$off" "The user's skills" "which skills does the build loop use?"; t "$on" "The user's skills" "swap deslop for my-design-skill in the build loop"; t "$off" "" "add a skill page to the app"; t "$off" "" "add a break to the loop"
t "$on" "switched on" "start the loop animation only on hover"; t "$on" "switched on" "add my-react-skill to the build loop"; t "$on" "project-setup/SKILL.md" "turn off the build loop here"; t "$off" "project-setup/SKILL.md" "turn the build loop on again"; t "$off" "" "turn off the loop animation"
# Combined intents must emit both reminders.
both_got=$(printf '{"cwd":"/x","prompt":"use the build loop: add my-react-skill to the build loop"}' | CLAUDE_PROJECT_DIR=$off sh called.sh)
case "$both_got" in *"build-loop/SKILL.md"*"The user's skills"*) ;; *) bad=1; echo "FAIL  combined intent dropped second reminder" ;; esac
# cwd and transcript_path must never trigger prompt regexes.
cwd_got=$(printf '{"cwd":"/x/add build-loop","prompt":"fix typo"}' | CLAUDE_PROJECT_DIR=$off sh called.sh)
[ -z "$cwd_got" ] || { bad=1; echo "FAIL  cwd triggered hook: $cwd_got"; }
# JSON flag parsing must ignore quoted "on": true inside another field.
note_dir=$(mktemp -d); mkdir "$note_dir/.agents"; printf '{"on": false, "note": "set \\"on\\": true to enable"}\n' >"$note_dir/.agents/build-loop.json"
t "$note_dir" "" "add a dark mode"; rm -rf "$note_dir"
# When CLAUDE_PROJECT_DIR is unset, fall back to cwd from the JSON payload.
env_got=$(printf '{"cwd":"%s","source":"compact","transcript_path":"/none"}' "$aon" | env -u CLAUDE_PROJECT_DIR sh called.sh summarized)
case "$env_got" in *"just summarized"*) ;; *) bad=1; echo "FAIL  summarized ignored JSON cwd" ;; esac
# A chat started in a folder below the switch. Another project inside it is not switched on, and one that says false stays off.
mkdir -p "$on/a/b" "$on/other/.git" "$no/a" "$aon/a/b"; t "$on/a/b" "switched on" "add a dark mode"; t "$aon/a/b" "switched on" "add a dark mode"; t "$on/other" "" "add a dark mode"; t "$no/a" "" "add a dark mode"
# After a summary: speaks when the loop is on or was used in the chat, and is silent otherwise.
echo 'read /x/skills/build-loop/SKILL.md' >"$off/used.jsonl"; echo 'hello' >"$off/plain.jsonl"
s() { got=$(printf '{"source": "compact", "transcript_path": "%s", "cwd": "/x"}' "$3" | CLAUDE_PROJECT_DIR=$1 sh called.sh summarized); case "$got" in *"$2"*) [ -n "$2" ] || [ -z "$got" ] || { bad=1; echo "FAIL  spoke after a summary: $3"; } ;; *) bad=1; echo "FAIL  silent after a summary: $3" ;; esac; }
s "$on" "just summarized" "/none"; s "$aon" "just summarized" "/none"; s "$both" "" "/none"; s "$off" "just summarized" "$off/used.jsonl"; s "$off" "" "$off/plain.jsonl"; s "$no" "" "/none"
# Portability guard: skills/ and agent bodies (after YAML frontmatter) must not hardcode Claude-only tool, model or path names.
p='AskUserQuestion|\bSonnet\b|\bHaiku\b|ToolSearch|\bscratchpad\b|general-purpose|\bExplore\b|Skill tool'
for f in ../skills/*/*.md; do
  grep -nE "$p" "$f" && { bad=1; echo "FAIL  Claude-only term in $f"; }
done
for f in ../agents/*.md; do
  awk 'BEGIN{n=0} /^---$/{n++; next} n>=2{print NR ":" $0}' "$f" | grep -E "$p" && { bad=1; echo "FAIL  Claude-only term in body of $f"; }
done
[ $bad = 0 ] && echo "All good."; exit $bad
