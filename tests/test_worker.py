"""Checks for skills/build-loop/worker.py. python3 tests/test_worker.py"""
import json
import subprocess
import sys
import tempfile
import unittest
from datetime import datetime, timedelta, timezone
from pathlib import Path

WORKER = Path(__file__).resolve().parent.parent / "skills" / "build-loop" / "worker.py"
sys.path.insert(0, str(WORKER.parent))
import worker  # noqa: E402


def run_worker(events, minutes="10"):
    with tempfile.NamedTemporaryFile("w", suffix=".jsonl", encoding="utf-8") as f:
        for ev in events:
            f.write(json.dumps(ev) + "\n")
        f.flush()
        return subprocess.run(
            [sys.executable, str(WORKER), f.name, minutes],
            capture_output=True,
            text=True,
            check=True,
        ).stdout


def event_pair(start_offset_s, end_offset_s, cmd, tool_id="1", background=False):
    now = datetime.now(timezone.utc)
    t0 = (now - timedelta(seconds=start_offset_s)).isoformat().replace("+00:00", "Z")
    t1 = (now - timedelta(seconds=end_offset_s)).isoformat().replace("+00:00", "Z")
    tool_input = {"description": "run", "command": cmd}
    if background:
        tool_input["run_in_background"] = True
    return [
        {"timestamp": t0, "message": {"content": [{"type": "tool_use", "id": tool_id, "name": "Bash", "input": tool_input}]}},
        {"timestamp": t1, "message": {"content": [{"type": "tool_result", "tool_use_id": tool_id}]}},
    ]


class WorkerTests(unittest.TestCase):
    def test_detects_fixed_pauses(self):
        self.assertTrue(worker.has_fixed_pause("while true; do sleep 5; done"))
        self.assertTrue(worker.has_fixed_pause("sleep 10"))
        self.assertTrue(worker.has_fixed_pause("sleep 1m"))
        self.assertTrue(worker.has_fixed_pause("sleep 2h"))
        self.assertTrue(worker.has_fixed_pause("python3 -c 'import time; time.sleep(15)'"))
        self.assertTrue(worker.has_fixed_pause("await asyncio.sleep(5)"))

    def test_ignores_short_polling_sleeps(self):
        self.assertFalse(worker.has_fixed_pause("until ready; do sleep 1; done"))
        self.assertFalse(worker.has_fixed_pause("while true; do check && break; sleep 2; done"))
        self.assertFalse(worker.has_fixed_pause("sleep 0.5"))
        self.assertFalse(worker.has_fixed_pause("python3 -c 'import time; time.sleep(1)'"))

    def test_reports_fractional_minutes_and_sleep_5(self):
        out = run_worker(event_pair(120, 1, "while true; do sleep 5; done"))
        self.assertIn("In fixed pauses: 2.0 of the last 10 minutes", out)

    def test_ignores_background_sleep(self):
        out = run_worker(event_pair(120, 1, "sleep 60", background=True))
        self.assertIn("In fixed pauses: 0.0 of the last 10 minutes", out)

    def test_handles_non_dict_input_and_short_timestamp(self):
        now = datetime.now(timezone.utc)
        t0 = (now - timedelta(seconds=60)).strftime("%Y-%m-%dT%H:%M:%S.1Z")
        t1 = (now - timedelta(seconds=1)).strftime("%Y-%m-%dT%H:%M:%S.1234567Z")
        events = [
            {"timestamp": t0, "message": {"content": [{"type": "tool_use", "id": "x", "name": "Bash", "input": "bad"}]}},
            {"timestamp": t1, "message": {"content": [{"type": "tool_result", "tool_use_id": "x"}]}},
        ]
        out = run_worker(events)
        self.assertIn("In fixed pauses: 0.0 of the last 10 minutes", out)

    def test_unrecognized_format(self):
        out = run_worker([{"hello": "world"}])
        self.assertIn("No recognized worker tool events", out)

    def test_cli_validation(self):
        p = subprocess.run([sys.executable, str(WORKER)], capture_output=True, text=True)
        self.assertEqual(p.returncode, 2)
        p = subprocess.run([sys.executable, str(WORKER), "file.jsonl", "abc"], capture_output=True, text=True)
        self.assertEqual(p.returncode, 2)
        p = subprocess.run([sys.executable, str(WORKER), "/nonexistent/worker.jsonl"], capture_output=True, text=True)
        self.assertEqual(p.returncode, 1)


if __name__ == "__main__":
    unittest.main()
