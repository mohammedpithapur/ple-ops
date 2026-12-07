# Forensics: structural zeros in s29a (strong mode, c5a1e97)

Evidence: `results/0235-autopsy/*.txt`, STATE.md, code at c5a1e97. Rewards = paper_score.

**Bottom line.** None of the three zeros comes from engineering. Each one is a **validity event** that wipes the 0.4p floor: a grader crash (seismic), a voided register (wind) and an unparseable workbook (roof-deck). Even the "good" runs had G = 0 (hard_pass_rate 0.0 in 3strong and in 3plain for both diaphragm tasks), so these tasks only ever earned 0.4p. Separately, c5a1e97 brought in a **real, systematic regression**: the requirements brief is empty in every s29a task. It lowers p everywhere, but it is not the direct cause of these three zeros.

## 1. Per-task root cause chains

### seismic-diaphragm-shear (3strong 0.190, s29a 0.0)
1. The deliver step wrote `design_record.json` with `collectors` entries as **dicts**. The harness skeleton came from the task's own template (`skeleton: ... design_record.json (temp...`).
2. The grader crashed: `submission.py:162 if v not in truth["collectors"]: TypeError: unhashable type: 'dict'`, so ERR_EXEC, parse_ok false, every item 0.
3. The gate has **no check that the JSON keeps the template's shape**.
4. A latent second failure: the model reported cost **$393,953 vs a $395,000 cap** (0.27% margin), and the cap is a hard family (G12_CAPITAL_CAP). On this task the grader's recomputed cost was higher than the model's own figure: 3strong claimed $316,602 and was graded $324,043 (+2.4%); 3plain claimed $311,260 and was graded $344,284 (+10.6%). So s29a would most likely have failed the cap even without the crash.
5. Contributing: the register had 26 model rows (70 in 3strong), and the flood matched **0 cited documents** (`0 from cited documents, 2 of 723 from uncited`). p would have been low anyway.

Classification: **harness gap (no template-shape check) + model variance (JSON representation)**. The latent cost-cap failure is a **convention** issue (the grader's cost rule).

### wind-diaphragm-shear (3strong 0.141, 3plain 0.229, s29a 0.0)
1. The model's register had 85 rows. The final flood counted **every document as cited** (`803 from cited documents, 0 of 0 from uncited`; 3strong had `31 cited, 9 of 544 uncited`). It then appended 65 rows **in document order** up to the instruction's 150-row cap.
2. The grader found 37 wrong rows out of 71 claimed, so **precision 0.479 < 0.60 and the register was voided**. That gives mean_p 0, so reward 0. The task spec counts superseded revisions and "another building's study" as wrong rows, and the corpus holds both. Once every document counts as cited, the flood's only protection against distractor documents is gone. `is_cited` matches by substring (`d in c or c in d`), which can mark every document as cited when the model writes short or generic document names. That trigger is likely but not verified.
3. Trend: precision 0.87 in 3plain (no flood), 0.646 in 3strong (flood +40), 0.479 in s29a (flood +65); mainflood 0.696. Offline splices (0.94) did not predict real runs.
4. Even with a valid register, G = 0: grader max unit shear **649 plf vs 417 plf** capacity (D22 everywhere; cost under the grader's certified bound) while the model's checks said "31/32 PASS".

Classification: **harness bug (unbounded cited-document flood, citation-match degeneration) + variance (which documents the model cites)**. G = 0 is **model capability** (diaphragm analysis).

### roof-deck-design (s29a 0.0; Nemotron pipeline Dec 6: 0.136)
1. understand: 15k chars of engineering, kept in notes.md.
2. deliver: 110 min ended with a **119-char reply**; deliver+1 (4 min) gave another 119 chars. Defects: 10. Zones, CalcSummary, Diaphragm, BOM and Register stayed **header-only**, and the DXF and markdown stayed starter files.
3. gate-fix (23 min) got all 10 defects together. It did not populate the files: "the run expired during the population step ... a rerun of the build script ... writes all four files".
4. Grader: `no usable rows in sheet Zones`, so valid 0 and every item 0.
5. Harness gaps: `WRITING_PHASES` omits `deliver`, so **the soft watchdog never runs in lean's main writing phase** (only a text milestone note at 30%), and lean has no `write-now` step. Same failure as data-center-site-model (STATE 179).

Classification: **time/process (harness)**: the phase design lets a model analyse for 110 min without writing.

## 2. Variance or regression?

**A regression is proven, but it is not the direct cause of these zeros.** c5a1e97 moved `flood_scan()` to the background and made it return at once. `requirements_brief()` reads `{WORK}/flood/candidates.json` only when `flood_scanned` is True. Otherwise it reads `{WORK}/candidates.json`, which lean mode never writes. The result is **"requirements brief: 0 lines" in all 12 s29a autopsies**. In 3strong, the brief was 61 to 64 lines wherever the scan finished (lv, wind, seismic) and 0 only where the scan timed out (heat, mv, div26). The model wrote fewer register rows without the brief:

| Task | Model register rows, 3strong (with brief) | Model register rows, s29a (no brief) |
|---|---|---|
| lv | 60 | 21 |
| seismic | 70 | 26 |
| wind | 67 | 85 (the one exception) |

Rewards fell with it (lv 0.796 to 0.250).

**The three zeros themselves are variance, made worse by brittle all-or-nothing gates.** Each one is a discrete event: the model chose a different JSON representation, cited documents more broadly, or never got to writing. The harness did not catch any of them, and each event voids the whole score. The size of the swings (19 and 14 points) fits the paper's per-cell range of 15.4 points, with 105 of 595 cells spanning 30 points or more. The distribution is bimodal, not Gaussian noise: the same design either keeps the 0.4p floor or scores zero. Confounder: s29a ran at load ~30, but all three tasks ran every phase.

No hard cost gate or near-miss capacity check caused these zeros. The near-miss is latent: the seismic cost cap would decide G once the validity failures are fixed.

## 3. Ranked general harness changes

| # | Mechanism | Failures addressed | Expected gain | Cost / risk | Cheap test |
|---|---|---|---|---|---|
| 1 | **Restore the brief.** Before understand, call `flood_ready(wait ≤ 300 s)`. If the scan is not ready, run a fast foreground `reqscan … 600` (≤ 240 s) for the brief only, and keep the 3000-candidate scan in the background for the flood. Re-inject the brief into deliver if it arrives late. | Every task (register recall, p), s29a-wide | Back to 3strong levels; on register tasks roughly +0.02–0.05 mean (lv case: 0.25 vs 0.80) | ≤ 5 min wall time; low risk | Unit test that the brief has lines when only `flood/` exists; run the lean start alone on 12 tasks and count brief lines and model rows |
| 2 | **Template-shape gate**, a general [FORMAT] check. For every JSON, CSV or XLSX deliverable with a task template or schema, compare the type shape at each template key path (str/num/list[str]/list[dict]/object), the required keys, and that template sheets are non-empty. A type change on a template key is [FORMAT] and is fixed first. | seismic ERR_EXEC; also partly roof (header-only sheets) | Removes grader crashes, part of the paper's "70% files scored 0" | ~80 lines; risk of false positives on illustrative templates (only *changed* types are [FORMAT]; extra keys are [CHECK]) | Replay the gate on s29a vs 3strong seismic packages: it must flag s29a only |
| 3 | **Precision-safe flood.** (a) Exact document-ID matching for "cited"; if more than 80% of documents count as cited, fall back to uncited rules. (b) Never flood documents the model's own deliverables name as superseded, another building's or not governing. (c) Flood rows ≤ max(model rows, 40), ranked by obligation strength (STRONG + number), never in document order. (d) With a judged-row cap, fill at most half the remaining cap. | wind void; precision near the floor on foundation and wind | Turns voids (0) back into 0.4p (wind ≈ +0.14) | Small recall loss where the flood was harmless (seismic 3strong: +1006 rows, 0 wrong) | Offline: strip flood rows from s29a and 3strong wind/foundation/frame packages, re-flood under the new rules, re-grade (no model calls) |
| 4 | **Lean write discipline.** Add `deliver` to `WRITING_PHASES` (a one-line bug fix). At 35% of deliver, if any deliverable is still the starter file, cut the turn and run a time-boxed `write-now` (notes + brief: "write rough complete files now"), then resume. In gate-fix, when [MISSING]/[FORMAT] defects exist, send only those first (HARDFIRST order). | roof-deck, data-center-site-model (2 zeros of 29) | Each rescued zero is worth ≈ 0.1–0.3; about 2–7% of tasks | Small prompt/flow change; risk of rough early files (keep_best guards) | Count watchdog fires and time-to-first-write in transcripts; A/B on roof-deck, data-center + 4 heavy tasks |
| 5 | **Reserve on budget and cost caps.** Apply PLE_RESERVE to cost or budget caps with ≥ 5% margin (the grader recomputed this task's cost +2.4% to +10.6% above the model's own figure). Also add a gate [CHECK] that the cost sheet total equals the sum of its itemised rows (the cost-agreement family). | Latent seismic G12 cap failure; any capped-cost task | Protects G once validity is fixed | Slightly costlier designs (O' −1–3%) | Re-grade: compare claimed vs graded cost on all 29-task packages |

**Recommendation:** ship 1 to 4 together (all are cheap and offline-testable), then run 3 trials × 12 tasks so variance is measured rather than guessed.
