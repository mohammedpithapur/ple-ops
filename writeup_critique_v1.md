# Referee critique of draft_v7 (research-desk:paper-critique)

Given: headline, architecture, failure analysis and run table. Not given: engineering reasoning, cross-model, efficiency, 29-task failure breakdown (about 60 of 100 rubric points), so those criteria cannot be judged.

## How it reads
The draft claims an agent's lost score on engineering tasks is mostly bookkeeping, and that moving bookkeeping into code raised the dev mean from 0.128 to 0.194. It matters because it says where harness effort pays. The reader cannot yet tell which change caused the gain.

## Claims against evidence
| Claim | Where | Evidence | Verdict | Fix |
|---|---|---|---|---|
| Much of the lost score went on bookkeeping | Main finding | register recall 0.08 to 0.55; voided wind register; invalid deliveries | partly | Quantify: score if every met family were recorded, per task |
| Mean 0.128 to 0.194 after moving bookkeeping into code | Main finding | full1 vs full2, n=1 per task | partly | Already hedged; add repeats and per-switch ablations |
| Precision fix took wind from 0 to 0.075 | Failure table | precision 0.12 to 1.00 on the same task | supported | Keep; strongest causal story |
| Checks-first and rollback help | Failure table | none isolated | unsupported (stated as such) | Single-switch ablation |
| No constraint-graded task passes every hard requirement | Main finding | hard pass rate 0 | supported | none |

## Major issues (ranked)
1. No single-change ablations. The rubric asks for "we added X, the score went from A to B"; the table says "not measured on its own" twice. Fix: switch-off runs on the same 9 tasks, one change at a time.
2. One run per task with swings up to about 0.2. Fix: report the queued repeat runs as mean and spread; state the smallest difference treated as real.
3. Scope: all numbers come from 9 of the 29 dev tasks. Fix: say so in the first paragraph until the 29-task run is in.

## Minor issues
- Switch names such as PLE_REGSCAN mean nothing to an ML reader. Fix: drop them from the table; keep them in the repo README.
- "families" appears before its definition only in the scoring paragraph; fine after the plain-language pass.

## Questions a reviewer will ask
1. How much of the 0.066 gain survives repeat runs?
2. What share of lost score is bookkeeping versus wrong engineering, in numbers?
3. Do these changes help a stronger model, or do they compensate for Nemotron?
4. What does a run cost, in tokens and dollars?
5. Why do the judged memo tasks score above 0.4 when constraint tasks cannot?

## What is strong
The wind register story: one mechanism, one task, a before/after on precision (0.12 to 1.00) and score (0 to 0.075), caused by our own prompt. Protect it.

## If you change three things
1. Run single-switch ablations with repeats.
2. Add the 29-task failure breakdown with lost score split by cause.
3. Add the cross-model table (Nemotron, Kimi, plus a stronger model if possible).
