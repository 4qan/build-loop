"""What does a brand-new chat do with a request? It only plans, so nothing is changed. Each run uses the Claude plan.

python3 tests/ask.py <project folder> "<request>" [turns]
"""
import json, subprocess, sys

folder, request, turns = sys.argv[1], sys.argv[2], sys.argv[3] if len(sys.argv) > 3 else "3"
p = subprocess.run(["perl", "-e", "alarm 80; exec @ARGV", "claude", "-p", "--model", "opus", "--permission-mode", "plan", "--no-session-persistence", "--max-turns", turns, "--output-format", "stream-json", "--verbose"], input=request, cwd=folder, capture_output=True, text=True)
for line in p.stdout.splitlines():
    try:
        m = json.loads(line)
    except ValueError:
        continue
    c = m["message"].get("content") if isinstance(m.get("message"), dict) else None
    for x in c if m.get("type") == "assistant" and isinstance(c, list) else []:
        if x.get("type") == "tool_use":
            print("DID ", x["name"], json.dumps(x["input"])[:140])
        if x.get("type") == "text":
            print("SAID", x["text"][:900])
