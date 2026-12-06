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

## 06:35Z Dec 5 — official Evaluation tab (user paste)
- Must submit with one of 11 google-cloud/* models (incl. claude-opus-5-5, gemini-3.8-flash, gpt-oss-120b, glm-5.2, gemma-4-26b, llama-4-maverick, gemini-4-*). Google pays Stage 2 inference.
- Prizes: top 3 by MEAN Stage 2 score among entries on the score-vs-cost Pareto frontier; min mean 0.138. The highest-scoring entry is always on the frontier => cost only matters below the top. Target model: Opus 5.5 (OpenAI Chat Completions supported by proxy, docs/models.md).
- Stage 1 = qualification gate (top 100 of ~181 teams): writeup <=2000 words, 5 criteria (Insight 25, Eng reasoning 25, Cross-model 15 (>=2 models on the 29 dev tasks), Efficiency 20 (score vs compute plot), Clarity 15), 3 figures (architecture, score-vs-cost, failure breakdown on 29 dev tasks), cover image.
- Repo: commit SHA + submission.yaml (google-cloud/<id>), serve.py, harness.py, LICENSE, unpacked artifacts/ from eval/run.py on all 29 dev tasks (<=512 MiB, 10k files, no LFS/symlinks); pass kit check + kit artifacts. Dev artifacts may come from any model; document model + judge (JUDGE_MODEL) used.
- Stage 2: 3 runs x 56 hidden tasks, 2 CPU/4 GB, read-only /opt/harness, 1 GB /tmp, 6 h; HTTP 400s and crashes count against us. Live re-run of a random dev sample; hard-coded outputs => DQ.
- TODO: run all 29 dev tasks (we only use 9); small Opus test (needs paid key or sponsored credits — forum thread exists); kit check; figures.
- WRITEUP DRAFT doc: project 2230b9f7-ccaf-4a36-96f2-9fb8f1f4744b, body node 2e790a89-a492, tab file 7c1519f7-86e9, url https://claude.ai/artifact/5DshkPBNPtnJ75XZJDaS6W. Filled: Headline, Architecture (fig 1 widget 0b374d89-9aff), Insight table (results column 'pending'). Still pending blocks: mn0e10xmqgf.37 eng reasoning, .38 cross-model, .39 efficiency, .40 failure breakdown. Update after every graded run.

## STAGE 1 GATE CHECKLIST (user priority: clear Stage 1 at minimum)
- [x] LICENSE, serve.py, harness.py, submission.yaml in repo root
- [ ] submission.yaml model_api -> google-cloud/claude-opus-5-5 (now gpt-oss-120b; switch at final commit)
- [ ] kit check passes (local run here fails only for lack of MODEL_PROXY_URL/KEY: run on VM with a proxy to our dev model)
- [ ] artifacts/ from eval/run.py on ALL 29 dev tasks, unpacked, <=512 MiB, <=10k files, no LFS/symlinks; kit artifacts passes
- [ ] 2 models on the 29 dev tasks (Nemotron + Kimi) -> comparison table
- [ ] Figures: 1 architecture (done in draft), 2 score-vs-cost, 3 failure breakdown on 29 tasks; cover image
- [ ] Writeup <=2000 words, 5 criteria, headline near top, judge model named, 40-char SHA + repo URL
- [ ] Safety-first submission: a complete valid entry SUBMITTED on Kaggle by Dec 20, then improve and re-submit

## PLAN TO FIRST SUBMISSION (agreed with user: submit valid entry by Dec 20)
- Dec 5-6: full2 + probes + Kimi(9) running; read results, keep/kill switches.
- Dec 7-12: harness fixes driven by those results only (no new big features).
- Dec 13: FREEZE v1 code; start Nemotron run on all 29 dev tasks (artifacts for submission).
- Dec 15: Kimi on all 29 (cross-model table).
- Dec 17-19: kit check + kit artifacts on VM, figures 2+3, cover image, finish writeup, switch model_api to claude-opus-5-5, commit SHA.
- Dec 20: SUBMIT on Kaggle. Afterwards: improve, regenerate, re-submit until Jan 5.
- 06:58Z 7d41baa register precision guard (wind voided at precision 0.12): prompt fix (old prompt said extra rows don't hurt!), add_requirement refuses notes, lint [HARD] >25% notes. Pushed before probes/full2 pull, so both include it.
- TODO (user: keep for later, not started): #18 register majority voting, #19 watchdog read-lock, #20 A* routing + AABB clash helper, #21 N-version double calc, #22 unit-typed values, #23 solver for optimisation. Candidates for Dec 7-12 window or after first submission, chosen by full2 results.
- TODO engineering techniques (not started): #24 design margin, #25 traceability matrix at gate, #26 fractional factorial A/B, #27 run-to-run noise measurement, #28 FMEA ranking, #29 more poka-yoke. Recommended first: #24, #25 (Dec 7-12); #26/#27 shape the runs from Dec 13.
- COUNCIL 5 Dec (notes /home/claude/council/meet-techniques/meeting-notes.md): ship before freeze #19 soft watchdog, #20 clash CHECK only (no A*), #25 traceability at gate, #29 poka-yoke, #24 margin as gate FLAG only; #18 voting decided by register-replay test; #27 noise first; #28 FMEA offline; drop/defer #26 factorial, #21 N-version, #22 pint, #23 solver. No hand-labelled gold registers (rule C4b).
- 11:35Z probes ran but splice crashed (openpyxl missing in system python) -> all arms graded full1's originals (identical scores). Job 0059 re-splices with uv --with openpyxl in tmux 'resplice' -> ~/probe_report.txt. Lesson: chain must fail loudly if splice count is 0.
- 11:45Z RULE: after every graded run/finding, update (1) event log 'Dec N events' table (node d9d9bca8-323b, insert rows newest first), (2) writeup draft (node 2e790a89-a492) insight/results, (3) STATE.md. Done for Dec 5 up to full2 partial.
- 11:46Z AWS support case 179647117200186 (Account and billing): Bedrock 'Operation not allowed' on all models, new Free-plan account. Waiting for email reply; then model ID + IAM key + dev/add_aws.sh.
- 11:55Z TONIGHT: chain3 = all29 (29 dev tasks, 9 at once, 3h cap) after full2 (~14:30Z), then Kimi 9. Code: +watchdog (PLE_WATCHDOG, 6e?) + margin flag ba26a39. ETA all29 ~02:30Z Dec 6 (8 am IST). Report ~/all29_report.txt. Not built tonight (council list): clash check (data-hall's own checks already detect clashes; fixing is the gap), traceability gate, poka-yoke.
- 12:25Z added for all29: PLE_TRACE (gate), PLE_POKAYOKE (cbdb102 + log). After Kimi: regrep x3 register-only on mv/lv/wind (noise + offline voting test). Morning: count 'watchdog:' 'pokayoke:' 'traceability' 'THIN MARGIN' in all29 logs/transcripts to judge each mechanism; FMEA from failure types.
- 15:00Z full2 graded mean 0.194 (full1 0.128), 8/9 scored, G=0 all. Keys: 6 in pool (user added 3). all29 spent 3 h downloading 30,530 files + building 20 new task images; tasks not started yet; disk 79% -> job 0066 prunes old build cache. ETA all29 ~04:00Z Dec 6. Event log + writeup updated.
- 15:20Z full2 ANALYSIS (grader outputs on our submissions):
  * p is capped by REGISTER RECALL: lv satisfies 19 families/item but only 5 'engineered' (registered); recall_hard lv 0.36, mv 0.08 (36 hard ids missing), foundation 0.55, wind 0.45; precision now ~1.0 everywhere (fix worked; we are now too strict/too few).
  * Near-miss G: frame fails only F03 shoring 0.13, F06 scaffold 0.0, F07 platform 0.58 (rest 1.0); foundation fails F02,F05,F09,F12 per pad.
  * wind: nearly all G/F checks fail in every scenario incl G12_DXF, G13_PDF -> systemic deliverable-content mismatch, not engineering.
  * Most long tasks hit the 3h cap (~173 min).
  NEXT: (1) post-build register completion (register everything the calcs check; keep precision guard), (2) hard-first fix on near-miss families, (3) read wind grader conventions for DXF/PDF/G checks (conventions only), (4) 6h test.
- 16:45Z all29 STILL building task images (one at a time, ~10 of 20 done after 4.5 h); no task started. Disk 86% -> job 0071 trims build cache to 30 GB. New ETA: tasks start ~20:00Z, 29 results ~08:00Z Dec 6 (1:30 pm IST). Morning check at 02:30Z will find it mid-run.
- Dec 6 00:05 IST: USER OFFLINE Dec 6. Standing request: never let work stop; one notification when all29 is over with all updates; be ready with next steps. Plan: VM chain all29 -> kimi -> regrep x3 -> six-hour test (frame, foundation, spillway; 21600 s). Keep awake to Dec 7 06:00Z. Check-ins: 08:00 IST (morning), 11:00 IST (repeats every 3 h). Develop next steps on branch 'next' (PLE_REGCOMPLETE, PLE_HARDFIRST) without merging to main until the user reviews.
- WRITEUP RULE (user, Dec 6): every writeup rewrite follows WRITEUP_PROCESS.md using all 3 plugins (Writing Skills, writing-quality, Research Desk).
- Dec 6 00:55 IST: plugins installed and visible: writing-skills (plain-language, orwells-rules, de-ai, google-dev-docs), writing-quality (claim-boundary-checker, writing-enforcer), research-desk (paper-critique, citation-check); skill anthropic-skills:ple-writeup-rewrite saved. Use it for every writeup rewrite.
- Dec 6 01:30 IST: writeup rewrite v1 done via ple-writeup-rewrite (all 3 plugins). 959 words with 4 sections pending (~1,040 words left). Critique top fixes: single-switch ablations with repeats; 29-task failure breakdown with lost score by cause; cross-model table. Files: writeup_draft_v9.md, writeup_critique_v1.md, writeup_claim_ledger_v1.json.
- Dec 6 01:05 IST: AWS case 179647117200186 DECLINED (automated): Bedrock model access not approved for new account (regional availability, account history, usage). Opus via AWS is off. Remaining strong-model routes: GCP trial (Gemini on Vertex, user decision on Rs 1000 prepayment), free NVIDIA Kimi / Nemotron Ultra, Opus-in-chat ceiling check.
- Dec 6 06:40 IST (01:10Z): all29 status: 18 graded, lv running, 10 never ran (6 EnvironmentStartTimeout, 2 compose RuntimeError, 2 images not built in 60 min) = VM overload during image builds. Graded 18 mean 0.122, 15/18 nonzero. Known tasks vs full2: frame 0.333 (0.303), fire 0.332 (0.394), heat 0.200 (0.179), foundation 0.106 (0.128), mv 0.057 (0.109), wind 0.014 (0.075), data-hall 0 (0). New: landscape 0.234, shoring 0.246, seismic 0.141, division-26 0.137, roof 0.136, fill 0.093, eor 0.075, cooling 0.069, device-takeoff 0.017, site-model 0, mep-offset 0. Job 0084: missing 10 rerun 5-at-a-time BEFORE kimi (prepended to chain_kimi.sh).
- Dec 6 07:57 IST: user rule: all new development goes on harness branch 'next' (pushed to GitHub), never main. VM runs keep using main. Work items on next: IFC helper + strict IFC validation gate, graded-script clean-copy dry run, register-completion step (PLE_REGCOMPLETE), lean variant (PLE_LEAN: ~250-word prompt, 3-4 merged phases).
- 02:45Z PROBES (register-only, spliced into full1 artifacts, mv-conveyance metrics): base recall_hard 0.128 (7 rows), kit 0.436 (38 rows), scan 0.564 (120 rows); wrong rows 0 in all arms -> A (reqscan) + helpers raise register recall 4.4x with no precision loss. Task scores unchanged (design fixed; G=0). foundation 0.000 in all arms = splice problem to check. lv base .121 / kit .072 / scan .120 (noise or splice). next branch: 176b500 IFC/script checks, f24c328 PLE_REGCOMPLETE, de25b6e PLE_LEAN (off by default). 78 tests.
- 03:00Z queued after six-hour: chain_ab.sh = nextfull (branch next, PLE_LEAN=0) then nextlean (PLE_LEAN=1), 9 known tasks each, one wave. Clone ~/ple-harness-next tracks GitHub next. VM order: lv -> missing10 -> kimi -> regrep -> six-hour -> nextfull -> nextlean (ETA ~Dec 7 10:30Z).
- 03:25Z (user): merged IFC/script checks + PLE_REGCOMPLETE into MAIN (96e119a, 845e4b7); branch next = main + lean only (0d9e0fc, force-pushed). Kimi + six-hour + regrep pinned to ba26a39 (all29 code) for fair comparisons; chain_ab restores ~/ple-harness to main at the end. nextfull arm = new main code.
- 03:55Z PLE_HARDFIRST on MAIN (9412ce1): fix rounds take [MISSING]>[FORMAT]>[HARD], 4 per round, one at a time; skip model re-review while checks.py fails. next = main + lean (e50516f). nextfull arm will include hard-first + regcomplete + IFC checks. Waiting on 29-task analysis (6 pm IST) before discipline-weighted mechanical/electrical fixes.
- 04:05Z dev/failure_map.py on main+next. Trial on all29 (19 graded): mean 0.120, hidden-weighted 0.114; weighted loss: NOT_RUN 0.278 (rerun in progress), HARD_FAIL 0.157, REGISTER_RECALL 0.155 (6 tasks), INVALID_FILE 0.135 (3, all IFC/script), JUDGED/other 0.130. lv final 0.091. Run it again on all29 + all29b when the missing 10 finish (check-ins).
- 04:09Z six-hour test started NOW in tmux sixh (12 envs total: missing10 5 + kimi 4 + six-hour 3); chain_6h.sh now only runs chain_ab. Health check at 04:45Z. New ETAs IST: six-hour ~4:30 pm, missing10+kimi ~6 pm, regrep ~7 pm, nextfull ~10 pm, nextlean ~1 am Dec 7.
- 04:40Z DISK: was 96% (11 GB free). Pruned all unused build cache + 11 finished-trial env-main images + 2 old serve images (>24 h). Now 87%, 34 GB free. Task base images kept (needed for missing10 + freeze). vm_status.sh added (usage + cost ~$7/day).
- 05:20Z PLE_VISION on main+next (off by default; view_image tool, drawkit thumb). Vision smoke on Nemotron VL: correct. Queued vision A/B after lean A/B: vision1 vs vision0 on 6 drawing-heavy tasks (device-takeoff, landscape, data-hall routing, wind, frame, roof-deck). ETA ~7-8 am IST Dec 7. Keep awake to Dec 7 22:00Z.
- 05:00Z HEALTH: eval/run.py retries evaluator faults itself: all29 now on attempt 3 (8 failed tasks, 8 at a time). The separate missing-10 rerun was redundant: removed from chain_kimi (Kimi back to 6 at a time, after all29). Load 32 while 9 env images build (my cache prune forced env-image rebuilds); disk 93%, 20 GB free; memory fine. six-hour running (frame, foundation started; spillway building). failure_map reads all attempts. Recheck at 05:35Z.
- 05:25Z DISK CRITICAL: 99% -> stopped all29 attempt-3 retry (8 huge env builds), pruned partial builds: now 74%, 65 GB free. six-hour still running. chain3 continues to Kimi. The 8 never-run tasks (backfeed, spillway, engineers-estimate, footing, permission, solar-witness, fire-solve, les-mesh; + 2 never built) need a disk-aware rerun: 2-3 at a time with env-image cleanup after each, or a bigger disk (user decision).

## 05:35Z Dec 6 — queue relaunched after disk-full
- The 05:15Z disk-full moment made kimi1, regrep, nextfull/nextlean and vision0/1 fail instantly (empty runs, not results).
- Job 0112: new tmux `day2` = chain_kimi -> chain_regrep -> chain_ab (nextfull, nextlean, then vision). Kimi started 05:32Z (pinned ba26a39). sixh still running. Disk 68%.
- Mechanism counts on all29 attempt 1 (job 0111): watchdog fired on 16/19 tasks (1-9 times); poka-yoke refused 0 writes; traceability 0 (PLE_TRACE off in that run); THIN MARGIN notes on 8 tasks (fire 49, device-takeoff 26); rollback on 6 tasks (data-hall routing 6). Writeup note: watchdog is the mechanism that actually fires; poka-yoke never needed.
- all29 still missing 8 tasks; waiting on user: bigger disk vs 2-3 at a time with cleanup.
- 05:36Z health recheck (job 0114): six-hour attempt 1 lost all 3 trials (frame, foundation: evaluator OSError; spillway: unreadable result.json), almost certainly from the 05:15Z disk-full moment. eval/run.py started attempt 2 on its own (3 tasks), so the 6-hour test restarts from zero and ends about 11:40Z. Disk 70%, 2 env containers, load 42 while Kimi and six-hour build images.

## 05:45Z Dec 6 — USER APPROVED disk grow to 512 GB
- Azure can't grow an OS disk while the VM runs (must Stop/deallocate), so resize waits for a quiet point.
- chain_day2 now: Kimi (9 tasks, 6 at a time) -> regrep -> wait for sixh -> writes ~/READY_FOR_RESIZE and exits. Estimated ready ~12:00-13:00Z (17:30-18:30 IST).
- At READY: PushNotification the user to Stop VM -> Disks -> OS disk -> Size + performance -> 512 GiB (same type) -> Save -> Start.
- After boot: ple-ops.service autostarts the runner; cloud-init growpart grows / automatically. Then: check df shows ~500G, git -C ~/ple-harness checkout main, launch chain_ab (nextfull, nextlean, vision) and the 8 missing tasks (backfeed, spillway, engineers-estimate, footing, permission, solar-witness, fire-solve, les-mesh, solar-supplemental, pre-application — check list) at most 9 environments total.
- Note: /mnt is a 150 GB ephemeral temp disk (wiped on deallocate). Do not store results there.

## 06:20-07:15Z Dec 6 — register flooding (user: "pick up our pace")
- Grader output, all29 + full2: every register task has mean_gated_objective = 0 (the 0.6-weight objective term is gone): register_recall_hard 0.29-0.55, frame 13-14/60 matched, 9-11 hard unregistered, 0 wrong rows, precision 0.93-1.0.
- Dev grader convention (frame gradelib B11, corrino register.py docstrings, task.md "thoroughness is not punished"): only wrong rows count against precision (distractor/superseded docs, fabricated clauses, contradicting values, >3 clauses, >8 numbers). Extra genuine rows are neutral.
- Built regflood.py + PLE_REGFLOOD (OFF until proven), dev/flood_splice.py for offline A/B (re-grade a run's packages with code-filed registers; no model calls).
- Round 1 (full2 packages): foundation 0.128 -> 0.166 (recall_hard 0.545 -> 0.636, precision 0.935 -> 0.847); frame 14 -> 16/60 matched, lv no change. Cause: CFR "(a)(1)(i)" paragraphs not parsed as clauses; items_bound mapped as id column. Fixed in 9063c79; round 2 running (flood2-graded).
- 07:30-08:05Z: round 2 (9063c79 CFR paragraphs) and round 3 (5cf99ce doc-ID citing, symbol definitions) offline re-grades, rewards vs full2: frame 0.303 -> 0.330 (matched 14 -> 43/60, floor met, unreg hard 9 -> 3, 0 wrong), foundation 0.128 -> 0.166 (r2) / 0.153 (r3; precision 0.69 with 666 uncited rows), wind 0.075 -> 0.084 -> 0.095 (recall_hard 0.61, 12 wrong rows, precision 0.73), heat/mv/lv unchanged. Objective term still 0 everywhere.
- 317de3d: PLE_REGFLOOD ON by default; uncited cap 0.20. 600b602: wrapped lines joined into sentences + clause-column CSVs (frame's 3 missing: platform width 18 in, tie intervals, guardrail height, all values on the next wrapped line). Round 4 running (~08:35Z).
- Note: earlier "full2 R" figures for heat/mv/wind are rewards (reward.txt), not the corrino combined_score in metrics.json; compare rewards.
- Disk 79% at 08:05Z (Kimi building); watch for > 90%.
- 08:45Z ROUND 4 (600b602, sentences + clause-column CSVs), rewards vs full2: frame 0.303 -> 0.343 (matched 52/60, recall 0.87, UNREGISTERED HARD 0, register forfeits 31 -> 0 items, 0 wrong rows), foundation 0.128 -> 0.153 (precision 0.71), heat 0.179 -> 0.193, wind 0.075 -> 0.095 (precision 0.85, 6 wrong), mv/lv unchanged. Sum +0.100 over 9 tasks (+0.011 mean); no task lower.
- Frame objective now blocked only by engineering hard fails F03 shoring capacity, F06 scaffold capacity, F07 platform width (frac_gated 0, O' 0.20). NEXT LEVER: hard-requirement engineering failures.
- In-container reqscan finds 396-3545 candidates (all29 logs), same order as offline; one task "did not run" (find which).
- 08:37Z mainflood (bafa820: REGFLOOD on, final-only, early wide scan) started on frame/foundation/wind, 3 at a time, beside Kimi (6) + sixh (3) = 12 envs: allowed because load ~2 (Kimi waits on its API), 27 GB RAM free, images cached. Drop back if load > 6 or start timeouts.
- a46c672: PLE_RESERVE (HARD pass under 5% -> FAIL, counts exempt) and PLE_SUPNOTE (gate: superseded docs must be named in a note), both OFF. From frame flood4 grader details: F06 leg 6000 vs 6098 lb, F03 load 4748 vs 4564 lb, F28 rev B/C note missing on all 31 items, F20 base plates/mud sills not declared, F07 plank geometry.
- hygiene arm (PLE_RESERVE=1 PLE_SUPNOTE=1, same 3 tasks) queued in tmux `hygiene`, starts at "kimi1 graded". READY_FOR_RESIZE now also waits for mainflood + hygiene (resize moves to ~14-15Z, ~20:00 IST).
- 09:00Z HARD-REQUIREMENT FOCUS (user). Inventory: hard_pass_rate 0.0 on every graded task. Kinds: near misses (frame: margins 1.6-4%, base plates/mud sills not declared, superseded-rev note), convention errors (mv: jooh_pct 0.095 vs 9.5, conduit size 0, missing pull rows), real engineering errors (mv: ampacity 280 A x2 vs 640, SC 23.3 vs 16.5 kA, trench in tree zone; wind fails 14 hard families on all 7 scenarios).
- a49efcf PLE_CONVENTIONS (off): gate checks fractions in percent columns + zero sizes. Ultra 550B smoke test: tool calls OK.
- MISTAKE 09:00Z: hygiene/ultra chains waited on "kimi1 graded", which already existed from the 05:15 failed run, so both started at once (18 envs, load 11). Stopped at 09:05 after 2-20 min; requeued to wait on `pgrep -f "eval/run.py /home/ple/ple-dev-kimi"`. Lesson: wait on the process, not on a log line that an earlier run can have written.
- Arms queued after Kimi: hygiene (PLE_RESERVE=1 PLE_SUPNOTE=1 PLE_CONVENTIONS=1), ultra (Nemotron 3 Ultra 550B as solver, main defaults). Both on frame/foundation/wind, vs mainflood (bafa820).
- 09:20Z frame full2 fix-loop autopsy: checks.py reported 0 FAIL in verify0-2 while the grader failed 5 hard families; the register (35 rows) never held the 1926.451 rules, so no check covered them. fix0 and fix2 chased a FALSE gate alarm (dry run of 'zip -r submission.zip <the deliverable files>'), fix1 a register-notes lint (genuine at the time). c34c459: no dry runs of archives/<placeholders>.
- 5941086 PLE_REQBRIEF (off): checks-first gets up to 60 code-found requirement sentences and must register + check the binding ones.
- hygiene arm = PLE_RESERVE + PLE_SUPNOTE + PLE_CONVENTIONS + PLE_REQBRIEF (bundle; ablate if it wins). Code cloned when Kimi's eval exits.
- 10:10Z STRATEGY (user: "many will pass all hard requirements"). PLE paper (arXiv 2610.30537 html): Opus 5.5 + Claude Code 50.6% mean (27M tok, 63 min, $17.18/task); Opus items satisfy 91% of constraints but only 41.3% satisfy every hard one; harness spread for a fixed model 0.7-12.1 pts (median 3.0); Gemini 3.8 Flash + Claude Code 28.2% at $2.55; Kimi K2 Thinking / Qwen3 Coder / MiniMax M2 / Llama 4 Maverick < 7%. Main loss for strong models: hard-constraint violations on complete deliverables.
- Implications: (1) risk that our weak-model pipeline caps Opus below a plain loop -> need a strong-model mode (lean + hard-req mechanisms); (2) test pipeline vs plain loop on the strongest free model: ultrasingle arm (Ultra, PLE_MODE=single) queued after Kimi AND six-hour; (3) calibration: Gemini 3.8 Flash has a published generic-harness score (28.2%) -> recommended the user pay the Rs 1000 GCP trial.
- 10:20Z read the full PLE paper -> paper_notes.md. Plan changes: (1) strong-model mode (plain loop + our requirement/check/delivery add-ons) must be tested vs pipeline (ultra vs ultrasingle); (2) A/B on 3 tasks is noise (per-task range 15 pts over 3 runs): after the resize, evaluate arms on 12+ tasks; (3) mechanical = 41% of hidden tasks and hardest; (4) half the tasks are rubric memos (.docx) judged by Opus: add a rubric self-review (load-bearing numbers stated explicitly); (5) robustness (zero runs) and cost decide the Pareto frontier.
- 10:25Z user approved the MODEL LADDER (free NVIDIA models; smoke tests OK: mistral-large-4-1t-a52b, step-5-preview, glm-5.3-flash, minimax-m3.1-flash). ~/chain_ladder.sh ready: mistral, step5, glm53 on frame/foundation/wind/heat, main harness, 12 envs. LAUNCH AFTER RESIZE (tmux new -s ladder "bash ~/chain_ladder.sh"), then chain_ab + the 8 missing tasks. Kimi (running) and ultra (queued) complete the ladder. Compare per task with the same harness; heat added for mechanical (41% of hidden tasks).
- b6ea85f PLE_RUBRIC (off): rubric-review phase for prose deliverables. A/B after resize on the memo tasks (fire-test-validation-memo, eor-review-corrections, backfeed-energization-reply, permission-to-operate-memo, pre-application...; several are among the 8 never-run tasks), arm PLE_RUBRIC=1 vs main, Nemotron Super or the ladder winner.
- 10:30Z d85a981/5fede04 PLE_SOLVE (off): plekit.choose/choose_each (cheapest catalogue option passing all hard checks, reserve applied, NoFeasible names blockers, solved.json log) + SOLVE_NOTE in package/fix/gate-fix/optimise prompts. MISTAKE: d85a981 pushed with 9 failing tests (literal braces in KIT_NOTE vs str.format -> KeyError 'req_id' in every phase); fixed 2 min later in 5fede04; no run cloned it. Rule: never push with failing tests.
- hygiene arm now = RESERVE + SUPNOTE + CONVENTIONS + REQBRIEF + SOLVE (all hard-requirement measures; ablate on 12+ tasks after the resize if it wins).
- 10:45Z STRONG-MODEL MODE on branch `strong` (0bc2f49 = main 5fede04 + lean + hard-req measures wired into lean). Force-push over `next` was blocked (rewrites history), so `next` is left as is and obsolete; chain_ab not in the queue. Arm ultrastrong (Ultra + strong, PLE_LEAN=1 + REQBRIEF SOLVE RESERVE SUPNOTE CONVENTIONS RUBRIC) queued after Kimi and six-hour. Ultra trio: ultra (pipeline) / ultrasingle (plain loop) / ultrastrong (lean + measures).
