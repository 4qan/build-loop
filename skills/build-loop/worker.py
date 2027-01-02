"""What has a worker been doing? python3 worker.py <its output file> [minutes]
Prints only its last commands, how long each took, and the sum of fixed pauses. The file itself is too big to read."""
import json, re, sys
from datetime import datetime, timedelta, timezone

UNIT_SECONDS = {"": 1, "s": 1, "m": 60, "h": 3600, "d": 86400}
FIXED_PAUSE_MIN_SECONDS = 5
SHELL_SLEEP_RE = re.compile(r"(?:^|[;&|(\n]|\bdo|\bthen)\s*sleep\s+(\d+(?:\.\d+)?)([smhd]?)\b", re.M)
CODE_SLEEP_RE = re.compile(r"\b(?:time|asyncio)\.sleep\(\s*(\d+(?:\.\d+)?)\s*\)")

def when(s):
    s = s.replace("Z", "+00:00")
    # Normalize fractional seconds to 6 digits so Python 3.9/3.10 fromisoformat handles any precision.
    m = re.match(r"^(.*T\d{2}:\d{2}:\d{2})\.(\d+)([+-]\d{2}:\d{2})?$", s)
    if m:
        frac = (m.group(2) + "000000")[:6]
        s = f"{m.group(1)}.{frac}{m.group(3) or ''}"
    return datetime.fromisoformat(s)

def has_fixed_pause(command):
    if not isinstance(command, str):
        return False
    for amount, unit in SHELL_SLEEP_RE.findall(command):
        if float(amount) * UNIT_SECONDS[unit] >= FIXED_PAUSE_MIN_SECONDS:
            return True
    for amount in CODE_SLEEP_RE.findall(command):
        if float(amount) >= FIXED_PAUSE_MIN_SECONDS:
            return True
    return False

def main():
    if len(sys.argv) < 2:
        print("Usage: python3 worker.py <output file> [minutes]", file=sys.stderr)
        sys.exit(2)
    path = sys.argv[1]
    try:
        minutes = float(sys.argv[2]) if len(sys.argv) > 2 else 10
    except ValueError:
        print("Minutes must be a number.", file=sys.stderr)
        sys.exit(2)
    if minutes <= 0:
        print("Minutes must be greater than zero.", file=sys.stderr)
        sys.exit(2)
    try:
        f = open(path, encoding="utf-8", errors="replace")
    except OSError as e:
        print(f"Could not open {path}: {e.strerror or e}", file=sys.stderr)
        sys.exit(1)

    now = datetime.now(timezone.utc)
    since, open_, rows, seen = now - timedelta(minutes=minutes), {}, [], False
    with f:
        for line in f:
            try: d = json.loads(line)
            except ValueError: continue
            c = d["message"].get("content") if isinstance(d, dict) and isinstance(d.get("message"), dict) and "timestamp" in d else None
            if isinstance(c, list): seen = True
            for x in c if isinstance(c, list) else []:
                if not isinstance(x, dict): continue
                if x.get("type") == "tool_use" and "id" in x:
                    try: ts = when(d["timestamp"])
                    except (TypeError, ValueError): continue
                    given = x.get("input") if isinstance(x.get("input"), dict) else {}
                    open_[x["id"]] = (ts, x.get("name", ""), given)
                if x.get("type") == "tool_result" and x.get("tool_use_id") in open_:
                    try: ts = when(d["timestamp"])
                    except (TypeError, ValueError): continue
                    rows.append((*open_.pop(x["tool_use_id"]), ts))
    if not seen:
        print("No recognized worker tool events in this file; skipping.")
        sys.exit(0)
    rows += [(*o, None) for o in open_.values()]
    paused = []
    for start, name, given, end in sorted(rows, key=lambda r: r[0]):
        if (end or now) < since: continue
        what = re.sub(r"\s+", " ", str(given.get("description") or "") + " | " + str(given.get("command") or given.get("file_path") or ""))
        if has_fixed_pause(given.get("command")) and not given.get("run_in_background"):
            paused.append((max(start, since), end or now))
        print("%s %5ds%s %s %s" % (start.astimezone().strftime("%H:%M:%S"), ((end or now) - start).total_seconds(), "" if end else " still running", name, what[:170]))
    total, last = 0, None
    for a, b in sorted(paused):
        a = max(a, last) if last else a
        total += max(0, (b - a).total_seconds()); last = max(last, b) if last else b
    print("In fixed pauses: %.1f of the last %g minutes" % (total / 60, minutes))

if __name__ == "__main__":
    main()
