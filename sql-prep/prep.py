#!/usr/bin/env python3
"""SQL prep tracker. Needs only Python 3 (sqlite3 is built in).

  python prep.py check          grade every answer you've written in practice/answers/
  python prep.py check 4        grade one problem
  python prep.py stats          progress summary (PROGRESS.md checkboxes + practice results)

Grading works like HackerRank: your query's rows (values and order) must match the
reference output. Column names don't matter; numbers are compared to 2 decimals.
"""
import csv
import datetime as dt
import re
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PRACTICE = ROOT / "practice"
RESULTS = ROOT / "results.csv"
PROGRESS = ROOT / "PROGRESS.md"


def run(sql: str):
    db = sqlite3.connect(":memory:")
    db.executescript((PRACTICE / "schema.sql").read_text())
    rows = db.execute(sql).fetchall()
    db.close()
    return [tuple(round(v, 2) if isinstance(v, float) else v for v in r) for r in rows]


def has_query(sql: str) -> bool:
    body = re.sub(r"--[^\n]*", "", sql)
    return bool(body.strip())


def check(only=None):
    answers = sorted((PRACTICE / "answers").glob("*.sql"))
    if only is not None:
        answers = [a for a in answers if a.stem == f"{int(only):02d}"]
    graded = []
    for ans in answers:
        sql = ans.read_text()
        if not has_query(sql):
            continue
        expected = run((PRACTICE / "solutions" / ans.name).read_text())
        try:
            got = run(sql)
            error = None
        except sqlite3.Error as e:
            got, error = None, str(e)
        ok = got == expected
        graded.append((ans.stem, ok))
        print(f"{'PASS' if ok else 'FAIL'}  problem {ans.stem}")
        if not ok:
            if error:
                print(f"      SQL error: {error}")
            else:
                print(f"      expected {len(expected)} rows: {expected[:6]}{' ...' if len(expected) > 6 else ''}")
                print(f"      got      {len(got)} rows: {got[:6]}{' ...' if len(got) > 6 else ''}")
                if sorted(got, key=repr) == sorted(expected, key=repr):
                    print("      (right rows, wrong order: check your ORDER BY)")
    if not graded:
        print("Nothing to grade yet: write a query in practice/answers/NN.sql first.")
        return
    new = not RESULTS.exists()
    with RESULTS.open("a", newline="") as f:
        w = csv.writer(f)
        if new:
            w.writerow(["timestamp", "problem", "result"])
        now = dt.datetime.now().isoformat(timespec="minutes")
        for prob, ok in graded:
            w.writerow([now, prob, "pass" if ok else "fail"])
    print(f"\n{sum(ok for _, ok in graded)}/{len(graded)} passed. Logged to results.csv.")


def stats():
    section, counts = None, {}
    for line in PROGRESS.read_text().splitlines():
        if line.startswith("## "):
            section = line[3:].strip()
        m = re.match(r"\|\s*\[( |x|X)\]", line.strip())
        if section and m:
            done, total = counts.get(section, (0, 0))
            counts[section] = (done + (m.group(1).lower() == "x"), total + 1)
    print("PROGRESS.md")
    all_done = all_total = 0
    for sec, (done, total) in counts.items():
        all_done += done
        all_total += total
        bar = "#" * round(20 * done / total) if total else ""
        print(f"  {sec[:50]:<50} {done:>3}/{total:<3} {bar:<20}")
    if all_total:
        print(f"  {"TOTAL":<50} {all_done:>3}/{all_total:<3} ({100 * all_done // all_total}%)")

    if RESULTS.exists():
        latest, attempts = {}, {}
        with RESULTS.open() as f:
            for row in csv.DictReader(f):
                latest[row["problem"]] = row["result"]
                attempts[row["problem"]] = attempts.get(row["problem"], 0) + 1
        n_prob = len(list((PRACTICE / "solutions").glob("*.sql")))
        passed = sum(r == "pass" for r in latest.values())
        print(f"\nTelecom practice set: {passed}/{n_prob} passing")
        for p in sorted(latest):
            print(f"  {p}: {latest[p]:<4} ({attempts[p]} attempt{'s' if attempts[p] > 1 else ''})")


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else "stats"
    if cmd == "check":
        check(sys.argv[2] if len(sys.argv) > 2 else None)
    elif cmd == "stats":
        stats()
    else:
        print(__doc__)
