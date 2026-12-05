# PLE state (read this first; keep it short and current)

## Goal now: maximise G (all HARD requirements pass). Score = 0.4p + 0.6·G·O' (official, google-research/ple docs/rules.md).
Plan: A) register by code sweep + per-candidate LLM verdict + missed-family pass + superseded excluded;
B) checks.py from register BEFORE build, each HARD row bound to a deliverable value, mutation-tested on skeleton;
C) done only when all HARD checks pass; fix failing HARD one at a time; snapshot/rollback.
Implement via helpers (model decides content, code guarantees format/units/consistency): 1) facts store fact_set/fact_get with source; 2) add_requirement() validated register writer (exact columns, one clause/value, no superseded/placeholder); 3) check(id, actual, op, limit, unit) with pint, must read a real deliverable value; then writers (write_sheet/csv/md_json/dxf/ifc) and readers (doc_index, find_value, read_table, read_dxf_text). No domain-specific calcs (overfit, rules). Each behind a switch.
Measure with register probe: PLE_STOP_AFTER=register run -> dev/splice_register.py PROBE BASE ENTRY OUT -> `eval/run.py --artifacts OUT` (NOT --regrade: only regrades failed tasks). Metrics: register_recall_hard, hard_pass_rate (metrics.json). No hand labels (rules C4b).

## Repos
- harness (PUBLIC, consider private): github.com/mohammedpithapur/ple-harness, local /home/claude/ple-entry, push `git push github HEAD:main`. Tests: `set -o pipefail; .venv/bin/python -m pytest -q tests` — commit only if green.
- ops (PRIVATE): ple-ops; jobs/NNNN-*.sh run on VM, results/*.log; watcher -> status/live.md, events/<day>/; specs/ = task instruction excerpts (private only).
- Docs: event log project 85d80a4b-ea4a-42e8-a16d-9d0994c6b35b node d9d9bca8-323b ("Overnight analysis" table id mtj7yhkmj9q.7252); ideas tracker project 755fe9e3-72f8-4831-8d96-195f03531c16 node 55dfd4c1-4abc (Experiments table mhv8cw1mh5q.19816). Research report /home/claude/research/reports/PLE harness improvement research.md.

## VM
E4ds_v4 4vCPU/32GB (DASv5 quota 0; fallback E2ds_v4). 3 NVIDIA builder keys (MODEL_API_KEY pooled), judge = Nemotron Ultra on 1 key. KEEP_AWAKE_UNTIL in ple-ops; idle autostop 20 min. Never print keys.

## Runs (run dirs under /home/ple/ple/runs/)
- cf1 verify-gated-engineer-20261204-200452 (5 tasks, older code): frame .249, mv .057 (register_recall_hard 1/13), wind 0, lv 0, fire-test in-run 1.0 but regrades ~0.26.
- hard1 ...-20261204-235032: spillway .649 (regrades .54-.62), foundation .109, data-hall 0, heat 0 (path bugs, fixed).
- full1 ...-20261205-041408 (9 tasks, code daceae3, 3 keys, 9 at once, 3 h cap): fire .312, spillway .324 in-run; constraint tasks end ~07:15 UTC. 0 rate limits.
- Judge: in-run judge grades unreliable; compare judged tasks only via --artifacts regrades.

## Switches (env "0" = off): PLE_CONTRACT PLE_REGLINT PLE_WRITECHECK PLE_DATAFIRST PLE_WEIGHTED PLE_REGSHEET PLE_ANYTIME PLE_APPLY_PATCH; PLE_SCRIBE off by default. PLE_STOP_AFTER=register (probe).

## Open
- Confirm Kaggle Evaluation rubric (no leaderboard; one submission; due 2027-01-06 05:29 IST); allowed models; cost rule.
- Model choice: gpt-oss 3.8% vs Opus 48% on hidden set (Mercor/PLE paper) — biggest lever; 2x2 test.
- Task container in Stage 2: 2 CPU / 4 GB; dev should match.
- Make harness repo private (needs VM deploy key).

## 06:15Z Dec 5
- Committed (harness): 70efab1 B checks-first (PLE_CHECKSFIRST, mutation test on skeleton); d2be1f5 C rollback (PLE_ROLLBACK keep_best; snapshots include archive members); 71e34b3 helpers read_text/find_value/read_table/write_md/write_dxf_table. 69 tests green.
- Queued: chain (0041) probes base/kit/scan after full1 -> ~/probe_report.txt; chain2 (0042) full2 all 9 tasks on new code after full1 -> ~/full2_report.txt.
- TODO when results land: event-log rows (B, C, helpers, full1, probes, full2); compare full2 vs full1 per task.
