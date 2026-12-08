# Change log (read by every review council)
One row per harness change: what, why (evidence), commit, first round it ran in, expected effect, MEASURED effect (filled after the round; compare the same tasks: fixed core paired, rotating tasks vs their own earlier score), verdict (keep / revert / unclear).

| # | Change | Why (evidence) | Commit | First run | Expected | Measured | Verdict |
|---|---|---|---|---|---|---|---|
| 1 | IFC clash check in gate (PLE_CLASH) | data-hall routing 0 in all arms, ERR_CLASH | 5efcf3a | sub10a | data-hall from 0 to partial | pending | |
| 2 | IFC scale check + clash pair cap | clashes all within 30 mm: 1000x scale bug | c946b8f | sub10a | same | pending | |
| 3 | Requirement scan in the background | scan outran 600 s on mv/heat; flood skipped | c5a1e97 | s29a | flood runs on big tasks | REGRESSION: emptied the requirements brief in every s29a task (lv 0.796 -> 0.250) | fixed by #5 |
| 4 | IFC schema attribute hints on constructor crashes | data-hall offset 0: createIfcBuildingStorey 11 args, gate-fix gave up | 73ba220 | sub10a | offset crash repaired in gate-fix | pending | |
| 5 | Brief waits for the scan / quick foreground scan | #3 regression | 77f0d01 | sub10a | brief > 0 lines in every task | PARTIAL: brief > 0 on 5 of 10 (cooling 68, lv 64, seismic 63, landscape 82); still 0 on mv, heat, div26, data-center, data-hall (300 s scan killed on big folders; data-hall has no text docs). lv 0.247 (no recovery) | superseded by #6 |
| 6 | reqscan time budget, cheap formats first (brief 240 s, register 540 s, flood FLOOD_SCAN_SEC-300) | #5 partial: 5 briefs still empty | 0df42cc | heavy6a, r2 | brief > 0 on every task with text documents | pending | |
| 7 | Task-shipped stub deliverables recorded as starters (count as missing until changed) | s29a data-center: 1 KB stub counted as delivered | a844cec (main) / 4d50367 (strong) | heavy6a? (no), thinsmoke, r2 | data-center flagged [MISSING] while the stub is unchanged | pending | |
| 8 | Placeholder check counts [_____], [...], long underscores; reads Word paragraphs | s29a div26: 63 blanks failed a hard family | a844cec / 4d50367 | thinsmoke, r2 | div26 blanks flagged and filled | pending | |
| 9 | Watchdog also in strong 'deliver' (and thin 'work') | data-center, roof-deck: 100+ min, no main file | a844cec / 4d50367 | thinsmoke, r2 | no deliver phase > 60 min without a deliverable change | pending | |
| 10 | PLE_THIN: one conversation + code gates (forced draft at 25%, 3 gate rounds in the same conversation) | council Dec 8; plain beat strong 8/12; HF minimal 0.273 | 3376c72 | thinsmoke (40 min), r2 (full) | fewer zeros than strong; mean >= strong on the same tasks | pending | |

## #7-#10 (Dec 8, 19:30 IST) — main 0f90b52, strong port
- #7 thin: quick budgeted requirement scan runs before the background flood scan (thinsmoke heat: brief 0 lines). Hypothesis: brief non-empty on every task in r2.
- #8 reqscan budget mode skips PDFs >15 MB (left to the background scan). Both branches.
- #9 thin gate reserve = 15% of budget (floor min(1500 s, budget/3), cap 2700 s); after an empty gate reply, one defect at a time with the model's own "complete" claim quoted back (thinsmoke heat: 3 empty replies).
- #10 IFC spatial-structure gate message carries a minimal ifcopenshell.api recipe (data-center-site-model: no IfcBuilding). Both branches.
- Rolled into r2 (0030 clones main at start, ~22:00 IST) instead of waiting for r3. Measured against thinsmoke + s29a on the same tasks.
- heavy4a attempt1: solar-supplemental-review 0.753, solar-witness-test-package 0.388 (first scores ever); backfeed + PTO healthcheck failures (app never started), retried 18:58 IST.
- #13 (Dec 8 22:00 IST, main) PLE_FLOODNOTE: when the background full scan finishes, requirements it found that the first brief lacked (big PDFs skipped by the quick scan, docs past its budget) are appended once to the next tool result in the thin conversation. Off by default; on in r3 only. Hypothesis: more hard families registered on tasks with large PDFs; check "floodnote: N new lines" in r3 logs.
- heavy4a final: backfeed 0.131, PTO 0.068 (attempt2 after healthcheck retries), solar-supplemental 0.753, solar-witness 0.388.
- r2 started 15:36Z (21:06 IST) on 2428dc7; pre-application healthcheck failed at start (retry expected).
- r2 midpoint (18:16Z): #7 confirmed: requirements brief 75 (les-mesh), 66 (mv), 77 (div26) lines, was 0 in thinsmoke/s29a. Milestone lines present. Scores so far: les-mesh 0.110, mv 0.153 (sub10a 0.161), div26 0.168 (sub10a 0.135). pre-application HealthcheckError at start.
- #14 (main 0ed29ec) thin: background scan start retried once (mv logged "not started", then started late by the final register step). Needed for #13 floodnote in r3.
- Hypothesis (not built): les-mesh submitted at 72 of 180 min with 0 gate defects; 108 min unused. Candidate for r4: when the gate is clean with >40% time left, one round against the requirements brief (check each hard requirement's value in the deliverable). Council said no model self-review, so this needs a code check, not a "review your work" prompt.
- r2 FINAL (thin, 2428dc7, 3 h, 12 tasks): mean 0.204, 9 non-zero. Same 12 in s29a (strong, c5a1e97): 0.188, 8 non-zero. Paired: thin better on foundation .225->.294, lv .25->.301, mv .017->.153, device-takeoff .122->.139, div26 .112->.168, wind 0->.176; worse on les-mesh .341->.110 (stopped at 72/180 min), pre-app 1.0->.923, heat .193->.186; zero in both: data-hall routing, data-center, seismic. +0.016/task, inside run noise (~0.06 for a 12-task mean difference). Verdict: thin is not worse, fewer zeros by 1; keep it as main line; the 3 shared zeros are the biggest lever.
- r3 midpoint (21:31Z): #13 floodnote fires: 42/46/29 new requirement lines sent mid-run (frame, spillway, fire-test). Early finishes again: spillway 55 min 0.27 (s29a 0.568), fire-test 54 min 0.385 (s29a regrade 0.615); frame 120 min 0.352 (s29a 0.323).
- #15 (main) PLE_EARLYGAP: gate clean and >40% of budget left -> code lists brief/floodnote requirements absent from the register (clause or text), one resume round, gate again. Off by default; on in r4 (0050, 8 fixed + les-mesh, fire-test, landscape, eor-review). Hypothesis: early finishers recover register recall; watch "earlygap:" lines and register precision.
