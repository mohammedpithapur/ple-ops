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
