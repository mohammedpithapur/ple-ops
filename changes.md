# Change log (read by every review council)
One row per harness change: what, why (evidence), commit, first round it ran in, expected effect, MEASURED effect (filled after the round; compare the same tasks: fixed core paired, rotating tasks vs their own earlier score), verdict (keep / revert / unclear).

| # | Change | Why (evidence) | Commit | First run | Expected | Measured | Verdict |
|---|---|---|---|---|---|---|---|
| 1 | IFC clash check in gate (PLE_CLASH) | data-hall routing 0 in all arms, ERR_CLASH | 5efcf3a | sub10a | data-hall from 0 to partial | pending | |
| 2 | IFC scale check + clash pair cap | clashes all within 30 mm: 1000x scale bug | c946b8f | sub10a | same | pending | |
| 3 | Requirement scan in the background | scan outran 600 s on mv/heat; flood skipped | c5a1e97 | s29a | flood runs on big tasks | REGRESSION: emptied the requirements brief in every s29a task (lv 0.796 -> 0.250) | fixed by #5 |
| 4 | IFC schema attribute hints on constructor crashes | data-hall offset 0: createIfcBuildingStorey 11 args, gate-fix gave up | 73ba220 | sub10a | offset crash repaired in gate-fix | pending | |
| 5 | Brief waits for the scan / quick foreground scan | #3 regression | (main+strong, Dec 8) | sub10a | brief > 0 lines in every task; lv back toward 0.5-0.8 | pending (canary: brief lines) | |
