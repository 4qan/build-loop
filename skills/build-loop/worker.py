"""What has a worker been doing? python3 worker.py <its output file> [minutes]
Prints only its last commands, how long each took, and the sum of fixed pauses. The file itself is too big to read."""
import json, re, sys
from datetime import datetime, timedelta, timezone

def when(s): return datetime.fromisoformat(s.replace("Z", "+00:00"))

now, minutes = datetime.now(timezone.utc), float(sys.argv[2]) if len(sys.argv) > 2 else 10
since, open_, rows, seen = now - timedelta(minutes=minutes), {}, [], False
for line in open(sys.argv[1], errors="replace"):
    try: d = json.loads(line)
    except ValueError: continue
    c = d["message"].get("content") if isinstance(d.get("message"), dict) and "timestamp" in d else None
    if isinstance(c, list): seen = True
    for x in c if isinstance(c, list) else []:
        if x.get("type") == "tool_use": open_[x["id"]] = (when(d["timestamp"]), x["name"], x["input"])
        if x.get("type") == "tool_result" and x.get("tool_use_id") in open_: rows.append((*open_.pop(x["tool_use_id"]), when(d["timestamp"])))
if not seen:
    print("No recognized worker tool events in this file; skipping.")
    sys.exit(0)
rows += [(*o, None) for o in open_.values()]
paused = []
for start, name, given, end in sorted(rows, key=lambda r: r[0]):
    if (end or now) < since: continue
    what = re.sub(r"\s+", " ", str(given.get("description") or "") + " | " + str(given.get("command") or given.get("file_path") or ""))
    if re.search(r"(^|[;&|]|\bdo|\bthen)\s*sleep\s+\d{2,}", str(given.get("command") or ""), re.M) and not given.get("run_in_background"): paused.append((max(start, since), end or now))
    print("%s %5ds%s %s %s" % (start.astimezone().strftime("%H:%M:%S"), ((end or now) - start).total_seconds(), "" if end else " still running", name, what[:170]))
total, last = 0, None
for a, b in sorted(paused):
    a = max(a, last) if last else a
    total += max(0, (b - a).total_seconds()); last = max(last, b) if last else b
print("In fixed pauses: %d of the last %d minutes" % (total / 60, minutes))
