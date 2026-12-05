#!/usr/bin/env python3
"""Event watcher (runs on the VM, no model calls).

Every PERIOD seconds it reads each live task container's pipeline.log and
transcript.log, keeps a full copy per task under events/<day>/, classifies every
model turn (read / write / run / other), raises flags for known bad patterns,
and writes status/live.md: one block per task with phase, counts, flags and the
latest events. It pushes from its own clone (~/ple-watch) so it never fights
the job runner over the same working tree.
"""
import json, os, re, subprocess, sys, time
from collections import Counter

PERIOD = int(os.environ.get("WATCH_PERIOD", "300"))
REPO = os.path.expanduser("~/ple-watch")
WORK = "/tmp/ple_work"
CAP = 3_000_000  # bytes kept per raw log

WRITE_NAMES = ("write", "edit", "create", "save", "patch", "workbook", "append", "put")
READ_NAMES = ("read", "list", "glob", "grep", "search", "view", "find", "stat", "head", "tail", "ls", "cat", "open_file", "drawkit", "info")
WRITE_SHELL = re.compile(r"(>\s*\S|\.save\(|to_excel|to_csv|write\(|open\([^)]*['\"][wa]['\"]|ifcopenshell\.file\(|ezdxf\.new|cp |mv |zip )")
READ_SHELL = re.compile(r"\b(cat|head|tail|ls|grep|find|less|wc|pdftotext|drawkit|file)\b")

def sh(cmd, timeout=60):
    try:
        return subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout).stdout
    except Exception as exc:  # noqa: BLE001
        return f"(failed: {exc})"

def containers():
    out = sh("docker ps --format '{{.Names}}|{{.RunningFor}}'")
    return [l.split("|", 1) for l in out.splitlines() if "env-main" in l]

def task_name(container):
    return re.sub(r"(__[A-Za-z0-9]+)?[-_]env-main.*$", "", container) or container

def kind_of(call):
    name, _, args = call.partition(":")
    n = name.strip().lower()
    a = args.lower()
    if any(w in n for w in WRITE_NAMES):
        return "write"
    if any(w in n for w in ("bash", "shell", "exec", "run", "python", "command")):
        if WRITE_SHELL.search(a):
            return "write"
        if re.search(r"python3?\s+-c|<<|pdfplumber|openpyxl\.load|read_csv|print\(", a):
            return "read"  # inline analysis that writes nothing
        if READ_SHELL.search(a):
            return "read"
        return "run"
    if any(w in n for w in READ_NAMES):
        return "read"
    return "other"

def analyse(transcript, pipeline, outputs, idle_min):
    turns = [l for l in transcript.splitlines() if l.strip()]
    kinds = Counter(); flags = []; streak = 0; worst = 0; empties = 0; max_empty = 0
    recent_calls = []; first_write = None; phase_turns = 0
    for i, line in enumerate(turns):
        label = (re.search(r"\[([^\]]+)\]", line) or [None, ""])[1]
        survey = label.split(":")[0] == "recon"  # the read-only survey step
        if not survey:
            phase_turns += 1
        if "(empty turn)" in line:
            empties += 1; max_empty = max(max_empty, empties)
        else:
            empties = 0
        for call in re.findall(r"CALLS (.*?)(?= \|\| |$)", line):
            k = kind_of(call); kinds[k] += 1
            recent_calls.append((call, k))
            if k == "write":
                streak = 0
                if first_write is None:
                    first_write = i + 1
            elif k == "read" and not survey:
                streak += 1; worst = max(worst, streak)
    if streak >= 20:
        flags.append(f"READING-PARALYSIS: {streak} reads since the last write")
    elif worst >= 30:
        flags.append(f"long read streak earlier ({worst})")
    if first_write is None and phase_turns >= 15:
        flags.append(f"NO WRITE YET after {phase_turns} turns outside recon")
    if max_empty >= 3:
        flags.append(f"EMPTY TURNS: {max_empty} in a row")
    # a loop is the same call repeated with no write in between (rerunning a script
    # after editing it is iteration, not a loop)
    tail = recent_calls[-12:]
    since = []
    for c, kd in tail:
        since = [] if kd == "write" else since + [c]
    rep = Counter(since).most_common(1)
    if rep and rep[0][1] >= 3:
        flags.append(f"LOOP: identical call x{rep[0][1]} in last 12: {rep[0][0][-140:]}")
    errs = [l for l in pipeline.splitlines() if re.search(r"error|fail|429|timed out|timeout|defect|missing|gate", l, re.I)]
    if any("429" in l for l in errs[-10:]):
        flags.append("RATE-LIMITED recently")
    if idle_min is not None and idle_min >= 10:
        flags.append(f"STALL: no new turn for {idle_min} min")
    phases = [l for l in pipeline.splitlines() if re.search(r"phase|step|round|recon|register|build|verify|fix|gate|final|package|scribe|facts", l, re.I)]
    return {
        "turns": len(turns), "kinds": dict(kinds), "first_write_turn": first_write,
        "read_streak": streak, "flags": flags, "phase": phases[-1][:160] if phases else "?",
        "errors": errs[-6:], "last_turns": [t[:300] for t in turns[-6:]], "outputs": outputs,
    }

def main():
    os.makedirs(REPO, exist_ok=True)
    seen_len = {}; last_change = {}; finished = {}
    while True:
        day = time.strftime("%Y-%m-%d", time.gmtime())
        evdir = os.path.join(REPO, "events", day); os.makedirs(evdir, exist_ok=True)
        live = containers(); report = []; summary = {}
        for name, age in live:
            t = task_name(name)
            pipe = sh(f"docker exec {name} sh -c 'tail -c 200000 {WORK}/pipeline.log 2>/dev/null'")
            tran = sh(f"docker exec {name} sh -c 'tail -c {CAP} {WORK}/transcript.log 2>/dev/null'")
            outs = sh(f"docker exec {name} sh -c 'for d in /output /app/output /app/files/*/output /filesystem/[a-zA-Z0-9_]*/output; do [ -d $d ] && find $d -maxdepth 3 -type f -printf \"%s %p\\n\"; done 2>/dev/null | head -40'")
            for suffix, body in (("pipeline.log", pipe), ("transcript.log", tran)):
                with open(os.path.join(evdir, f"{t}.{suffix}"), "w") as fh:
                    fh.write(body[-CAP:])
            n = len(tran)
            if seen_len.get(name) != n:
                seen_len[name] = n; last_change[name] = time.time()
            idle = int((time.time() - last_change.get(name, time.time())) / 60)
            a = analyse(tran, pipe, outs.strip().splitlines(), idle)
            a["container"] = name; a["age"] = age
            summary[t] = a
            report.append(
                f"### {t}  ({age})\n- phase: {a['phase']}\n- turns {a['turns']}, calls {a['kinds']}, first write at turn {a['first_write_turn']}, reads since write {a['read_streak']}\n"
                + "".join(f"- **FLAG** {f}\n" for f in a["flags"])
                + "- outputs: " + ("; ".join(a["outputs"][:12]) or "none") + "\n"
                + "- recent errors:\n" + "".join(f"  - `{e[:200]}`\n" for e in a["errors"])
                + "- last turns:\n" + "".join(f"  - `{x[:280]}`\n" for x in a["last_turns"])
            )
        for name in list(seen_len):
            if name not in [n for n, _ in live] and name not in finished:
                finished[name] = time.strftime("%H:%M", time.gmtime())
        stamp = time.strftime("%Y-%m-%dT%H:%MZ", time.gmtime())
        body = f"# Live tasks — {stamp}\n\n{len(live)} task container(s) running. Finished since watcher start: " \
               + (", ".join(f"{task_name(k)} @{v}" for k, v in finished.items()) or "none") + "\n\n" + "\n".join(report)
        os.makedirs(os.path.join(REPO, "status"), exist_ok=True)
        with open(os.path.join(REPO, "status", "live.md"), "w") as fh:
            fh.write(body)
        with open(os.path.join(evdir, "snapshots.jsonl"), "a") as fh:
            fh.write(json.dumps({"t": stamp, "tasks": {k: {x: v[x] for x in ("turns", "kinds", "first_write_turn", "read_streak", "flags", "phase")} for k, v in summary.items()}}) + "\n")
        sh(f"cd {REPO} && git pull -q --rebase --autostash origin main; git add events specs status/live.md && git commit -q -m 'watch {stamp}' && (git push -q origin HEAD:main || (git pull -q --rebase --autostash origin main && git push -q origin HEAD:main))", 120)
        time.sleep(PERIOD)

if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "--self-test":
        demo = "\n".join(["00 [b] CALLS read_file: {\"p\":1}"] * 22)
        r = analyse(demo, "12:00 phase build\n12:01 429 rate limit", [], 12)
        print(json.dumps(r["flags"])); assert any("PARALYSIS" in f for f in r["flags"]); print("ok")
    else:
        main()
