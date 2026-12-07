# Forensics: electrical, mechanical and spec tasks under 0.25 in s29a (strong, c5a1e97)

Evidence: results/0235-autopsy/*.txt, STATE.md, `git show strong:harness.py`, serve.py. Paper-rule rewards; one trial per run (±15 pts noise).

## 0. Cross-cutting regression: c5a1e97 emptied the requirements brief on every task

`requirements_brief()` reads `{WORK}/flood/candidates.json` only `if self.flood_scanned`. Otherwise it reads `{WORK}/candidates.json`, which lean mode never writes. Since c5a1e97, `flood_scan()` starts the scan in the background and returns False, so `flood_scanned` stays False through understand and deliver. Result: **"requirements brief: 0 lines" in all 14 s29a logs.** In the three-way run, only the three 3strong tasks whose foreground scan finished got a brief, and all three fell in s29a:

| task | 3strong brief | 3strong | s29a (brief 0) |
|---|---|---|---|
| lv-cable-sizing | 64 lines | 0.796 | 0.250 |
| seismic | 63 lines | 0.190 | 0 |
| wind | 61 lines | 0.141 | 0 |

STATE.md called the lv drop "noise". It isn't: it's a deterministic bug in the harness.

## 1. Per-task root cause chains

**lv-cable-sizing (0.250; 3strong 0.796, 3plain 0.309).** Classification: register completeness (harness bug), plus an engineering rush.
- 3strong: a 64-line brief led understand to write 60 register rows (H1–H53) and a checks.py with "60 PASS / 0 FAIL over all 53 HARD families". The grader gave recall_hard 1.0, hard_pass 0.955 and O' 0.81.
- s29a: no brief, so the model wrote 21 rows. Regflood added 464, but recall_hard reached only 0.88. One unregistered hard requirement forfeits every item, so hard_pass was 0 and the score was 0.4p = 0.25.
- Second defect: deliver ran 118 min and left `wire_schedule.csv` with "a header but no data rows" (B-17 was infeasible). gate-fix rebuilt it in 26 min. The ledger claims $153,018, but the grader re-prices the package at $177,517 (3strong: $151,439 vs $151,439). The files were out of sync.
- 3plain had 92 rows but recall_hard 0.84, so hard_pass was also 0. **lv is register-gated.** The brief is what made the difference.

**mv-conveyance-study (0.017; 3strong 0.058, 3plain 0.182).** Classification: schema/vocabulary error, then engineering, then register.
- s29a grader notes: `canonical: error KeyError`, `S08: KeyError '500AL'`, and H04/H05/H06/H10 = "cable". The cable designation the model wrote could not be looked up, so every cable-dependent family failed on all 5 items.
- Hard engineering misses: "HDD cover 42.0 < 120", "trench within the protection zone of T-201", "structure spacing 414 ft".
- Register: 25 model rows plus 424 flood rows gave recall_hard 0.46 (21 hard IDs missing). Plain's 44 rows gave 0.69.
- Plain passed H04/H05/H09/H10/H11 at 1.0 and had live formulas (S10 `propagates: True`; strong `False`). Flood volume does not buy recall.

**division-26-specifications (0.112; 3strong 0.150, 3plain 0.173).** Classification: document hygiene plus register.
- s29a section 26 05 73: FMT_ISSUABLE (HARD) failed with "63 unresolved: `[_____]`…". FMT_STRUCTURE shows two PART 1/2/3 sets, `length_ratio 2.09` and fidelity 0.717. Plain scored 0.96–1.07 and 0.97.
- Log: gate-fix grew the package from 251 to 488 kB and `keep_best` kept it "(more content)" at equal defects. 3strong kept a gate-fix result with **7 defects vs 3** for the same reason. The ad3a780 "grown" rule rewards bloat.
- The gate's placeholder lint (`PH` in serve.py) does not match `[_____]` and only scans skeleton items, so the spec .docx files were never checked.
- Register: 14 model rows and only 32 flood rows, so recall_hard was 0.29 (3strong 0.65, plain 0.47).

**heat-rejection-life-cycle-cost (0.193; 3strong 0.257, 3plain 0.286).** Classification: engineering, plus a self-inflicted parse break, plus register.
- understand first returned 0 chars and was resumed.
- Hard fails: H04 (cell GPM 1500 ≠ total/cells), H06 (COC 8.5 vs 4.76 allowed; the PSI route was ignored), H07, H08, H10 (pads outside the zone) and H11. Plain passed H04, H06, H08, H10, H11 and H12, and its plants had O' 0.88 and 0.97. Plain was gated by H07 alone.
- The final message reports a gate-fix "parse-risk fix: key/value sheets carry required keys twice". The grader then read `designwetbulb_f='DesignLoad_tons'` and `EvaporationMethod 'AnnualEvaporation_kgal'` (S14 and S16 failed). This was a speculative change, not tied to any defect, and it broke the reader.
- Register: 34 model rows plus 522 flood rows gave recall_hard 0.857 and forfeited R05, R12 and R14. Plain's 69 rows gave recall_hard 1.0.

**eor-review-corrections (0.200; s29a only).** Classification: register plus plan/rubric consistency.
- recall_hard 0.82 gives hard_pass 0 on all 34 items.
- Of 1,296 register rows, 1,249 came from the flood. The flood produced 23 wrong rows (precision 0.94) and also tried to flood `disposition_register.csv`.
- gate-fix tried to repair 5 bad register rows, left 3 defects and was rolled back, losing 38 min.
- The final message claims a $0 delay, but the grader's plan shows 7 delay days. The claimed plan and the graded plan disagree.

## 2. What plain does better than strong

1. **It writes more of its own register rows, after the design.**
   - Plain: lv 92, mv 44, heat 69, div26 40 rows.
   - Strong model rows: lv 21, mv 25, heat 34, div26 14.
   - Plain's recall_hard was higher on mv, heat and div26 (0.69/1.0/0.47 vs 0.46/0.86/0.29).
   - Strong's lean understand writes the register before any design exists (prompt: "write it in this step"). Strong then leans on regflood, which adds volume without the binding rows. On lv, the 3strong run with the brief is the only strong case where model rows were complete.
2. **It applies more hard engineering correctly.**
   - mv hard families: plain 0.8–1.0 vs s29a 0–0.25.
   - heat: plain passed 6 more hard families than s29a.
   - Plain keeps one 3-hour context, using serve.Agent's own compaction. Strong restarts the conversation three times (understand, deliver, gate-fix), passing only brief text. Each restart re-reads documents, and deliver can end with no output (lv's empty CSV, and the data-center stub in STATE).
3. **It makes fewer self-inflicted regressions.**
   - Plain has no gate-fix making speculative edits (heat) and no keep-best keeping bloat (div26).
4. **Strong wins on its safety nets and the brief:** lv (0.796), frame and permission (plain 0 and 0.045).

## 3. Ranked general harness changes

| # | Mechanism | Fixes | Expected gain | Cost/risk | Cheap A/B |
|---|---|---|---|---|---|
| 1 | **Restore the brief.** Wait ≤300 s for the background scan (`flood_ready`), else run the old 600-candidate foreground scan. Recompute the brief before deliver and gate-fix. Fail loudly at 0 lines. | lv, seismic, wind; recall everywhere | lv +0.5, seismic/wind +0.15: ~+0.03 mean | Trivial | Rerun lv/seismic/wind/mv/heat; every log must show brief > 0 |
| 2 | **Register reconcile after deliver (~10 min):** one row per limit that checks.py tests or the build applies, in the task's format. Uncited flood cap 0 once the model has 30+ rows. | recall_hard < 1 (forfeits every item): mv, heat, div26, eor, lv | G=0 → 1 where one requirement is missing | Small; fewer wrong flood rows (eor 23, lv 9) | Splice registers into s29a artifacts and re-grade offline |
| 3 | **Continuous context:** deliver continues understand, gate-fix continues deliver, using serve's compaction. | Plain's engineering edge; empty deliverables; 0-char replies | mv/heat hard families toward plain | Medium | `PLE_LEAN_CONTINUE=1` on 8 tasks |
| 4 | **keep_best:** "grown" never beats fewer defects; flag duplicate structure (repeated headings, >1.5x template length). | div26 bloat | div26 +0.05; protects prose tasks | Trivial | Replay the div26 logs; unit test |
| 5 | **Placeholder lint on every output and archive file:** `[_+]`, `[ ]`, guide-spec option brackets, `****` editor notes. | div26 FMT_ISSUABLE (HARD) | UFGS/template docx tasks | Trivial; [CHECK] to limit false positives | Must flag 63 in the s29a div26 zip |
| 6 | **gate-fix discipline:** fix only listed defects, no "robustness" format changes; each required key once per key/value sheet. | heat S14/S16 parse break | heat +0.03 to 0.05 | Trivial | Unit test on a dual-layout xlsx |
| 7 | **Vocabulary lint:** ID/size values must occur in a task document or table. | mv `KeyError '500AL'` | mv cable families | Low; [CHECK] | Run on the s29a mv xlsx |
| 8 | **Single-source rebuild:** the final step reruns one build script; the gate recomputes ledger totals. | lv ledger vs re-price; eor delay mismatch | Fewer cross-file inconsistencies | Low | Gate run on the s29a lv package |

Ship 1 first: it's a bug fix. Changes 2 and 3 bring plain's advantages into strong mode and keep its protection against zeros.
