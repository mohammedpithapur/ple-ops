# timeout: 900
# Forensics plain vs thin: grader sub-metrics, tokens, timing for 3plain/3strong/r2-r5. Grader outputs on our own submissions only; never truth.json.
OUT=~/ple-ops/results/0320-plainvsours; mkdir -p $OUT
python3 - > $OUT/metrics.jsonl 2> $OUT/errors.txt <<'PY'
import json, glob, os
runs = ["3plain","3strong","r2a","r2b","r3a","r3b","r4a","r4b","r5a","r5b","r6a","r6b","r7a","r7b"]
for run in runs:
    for d in sorted(glob.glob(f"/home/ple/ple/runs/{run}/attempt*/jobs/*/*__*/")):
        rec = {"run": run, "dir": d.split("/runs/")[1]}
        rec["task"] = os.path.basename(d.rstrip("/")).split("__")[0]
        try:
            r = json.load(open(d + "result.json"))
            ai = r.get("agent_result") or {}
            for k in ("n_input_tokens","n_cache_tokens","n_output_tokens"): rec[k] = ai.get(k)
            vr = r.get("verifier_result") or {}
            rec["reward"] = (vr.get("rewards") or {}).get("reward") if isinstance(vr, dict) else None
            ae = r.get("agent_execution") or {}
            rec["agent_start"] = ae.get("started_at"); rec["agent_end"] = ae.get("finished_at")
            ex = r.get("exception_info")
            rec["exc"] = (ex or {}).get("exception_type") if isinstance(ex, dict) else ex
        except Exception as e: rec["result_err"] = str(e)[:200]
        for f in ("metrics.json","grade.json"):
            p = d + "verifier/" + f
            if not os.path.exists(p): continue
            try: m = json.load(open(p))
            except Exception as e: rec["m_err"] = str(e)[:100]; continue
            if isinstance(m.get("container_log"), str):
                try: m = {**m, **json.loads(m.pop("container_log"))}
                except Exception: pass
            mm = m.get("metrics") if isinstance(m.get("metrics"), dict) else m
            for k, v in mm.items():
                if isinstance(v, (int, float, str, bool)) and len(str(v)) < 80 and "truth" not in k.lower(): rec["m_" + k] = v
            reg = mm.get("register")
            if isinstance(reg, dict):
                for k in ("rows","recall","hard_recall","wrong_rows","precision"):
                    if k in reg: rec["reg_" + k] = reg[k]
            uf = mm.get("unregistered_families")
            if isinstance(uf, dict): rec["n_unreg_fam"] = len(uf)
            pe = mm.get("parse_errors")
            if pe: rec["parse_errors"] = str(pe)[:300]
            if mm.get("traceback"): rec["traceback_tail"] = mm["traceback"][-200:]
        # agent log stats
        logs = glob.glob(d + "agent/*.txt") + glob.glob(d + "agent/*.log") + glob.glob(d + "agent/*.jsonl")
        rec["agent_files"] = [os.path.basename(x) + ":" + str(os.path.getsize(x)) for x in logs][:8]
        if logs:
            L = max(logs, key=os.path.getsize); t = open(L, errors="replace").read()
            rec["n_tool_calls_approx"] = t.count('"tool_use"') or t.count("tool_call")
            import re
            rec["regflood_lines"] = re.findall(r"REGFLOOD added \d+ rows[^\"]{0,120}", t)[-3:]
            rec["gate_lines"] = re.findall(r"harness: \[[a-z]+\] (?:gate[^\"\\]{0,100})", t)[-8:]
            rec["phase_lines"] = len(re.findall(r"harness: \[", t))
            for key in ("floodnote","earlygap","earlygate","milestone","brief","compaction","watchdog","keep_best","restored"):
                rec["cnt_" + key] = len(re.findall(key, t, re.I))
        # deliverable register row counts (own output)
        print(json.dumps(rec))
PY
wc -l $OUT/metrics.jsonl; head -c 3000 $OUT/errors.txt
# 3plain agent log structure for one task
d=$(ls -d /home/ple/ple/runs/3plain/attempt*/jobs/*/seismic-diaphragm-shear__*/ | head -1); ls -la $d $d/agent | head -40 > $OUT/plain_layout.txt
cd ~/ple-ops && git add results/0320-plainvsours && git commit -qm "0320 plain vs ours metrics" && git push -q && echo pushed
