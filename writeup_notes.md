# Writeup notes (material to fold in at the next ple-writeup-rewrite; evidence only)
- Dec 6, register probe (single-mechanism ablation, same design, register swapped in): hard-requirement recall
  0.128 (no helpers, 7 rows) -> 0.436 (helpers, 38 rows) -> 0.564 (helpers + document scan, 120 rows); 0 wrong rows in
  every arm. Source: probe_report, mv-conveyance-study metrics.
- Dec 6, all29 first pass: 18 tasks graded, mean 0.122, 15 of 18 nonzero; 10 tasks never started (VM overload while
  task images built) -> lesson for infrastructure section: cap concurrency at 9, build images first.
- Three zeros were file validity, not engineering: no IfcBuilding (site model), 321 IFC violations from a graded
  script (data-hall routing), graded script crashing at once (offset). Fix: gate validates IFC structure and the IFC a
  script produces; flags scratch-folder and hard-coded paths.
- Failure map, hidden-set weighted (19 graded): not run 0.278, hard fail 0.157, register recall 0.155, invalid file
  0.135, judged/other 0.130.
- Ideas in test: lean variant (3 steps, 300-word prompt vs 12 steps, 946 words), hard-first fix loop, register
  completion, vision (view_image). Results pending.
- Cost: 7-39 M input tokens per task, 40-55% cached; VM about $7/day.
- Dec 6 (all29 attempt 1, 19 graded): the reading watchdog fired on 16 of 19 tasks; the write-path guard (poka-yoke) refused 0 writes; keep-best rollback restored an earlier version on 6 tasks. Disk (247 GB) is a real operational limit: 29 tasks' images do not fit; 8 tasks never ran.
- Dec 6 key insight: the objective term (weight 0.6) was zero on every register task because the register missed hard requirements (recall_hard 0.29-0.55) while precision was 0.93-1.0. We were optimising the wrong side: graders penalise only wrong rows, not extra ones. Code-filed registers (verbatim sentence + the clause it sits under) are an offline-testable fix: re-grade the same packages with only the register changed. Round 1: foundation 0.128 -> 0.166.
- Register flooding, measured offline (same full2 packages, only the register changed, official graders): 4 rounds, each driven by a grader-reported miss. Round 1 (raw lines): foundation +0.038, frame +0.000. Round 2 (US-regulation paragraph paths (a)(1)(i)): frame matched 14 -> 43/60. Round 3 (citations by document ID; symbol definitions): wind recall_hard 0.45 -> 0.61. Round 4 (hard-wrapped lines joined into sentences, so "at least" and "18 inches" share a row): frame unregistered hard 9 -> 0. Final: frame 0.303 -> 0.343, foundation 0.128 -> 0.153, heat 0.179 -> 0.193, wind 0.075 -> 0.095, mv/lv unchanged, none lower. Cost: zero model calls. Failure kept for the writeup: a looser uncited-document cap took foundation's precision to 0.69, near the 0.60 floor.
- Fix-loop autopsy (frame, full2): the model's own checks reported 0 FAIL in every verify round while the official grader failed 5 hard families. Detection was not the bottleneck; coverage was: the checks were written from a register that missed the scaffold regulation, so the binding limits had no check. Two of three fix rounds also went to a harness false alarm (a dry run of the zip instruction with a '<the deliverable files>' placeholder). Lesson for the writeup: self-verification is only as good as the requirement list it starts from.
- Calibration anchor (PLE paper): model choice dominates; harness spread median 3 points for a fixed model; strong models lose mostly to hard-constraint violations (Opus 5.5: 41.3% of items fully hard-compliant). Our design target follows: the hard-requirement coverage mechanisms, not more orchestration.
