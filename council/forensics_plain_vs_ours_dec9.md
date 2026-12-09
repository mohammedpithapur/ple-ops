# Forensics: kit plain loop (3plain) vs our thin rounds (r2-r5), Dec 9

Sources: VM jobs 0320 (sub-metrics, tokens, time for every trial: `results/0320-plainvsours/metrics.jsonl`), 0321 (configs, plain logs, families, our phase lines), 0324 (request timing from egress.log). Graders' own outputs only. truth.json was not read.

## 0. The main finding: the comparison is confounded by time budget
- **3plain ran with the full 6 h budget.** Its log says `task sent: ... 21600 s left`, and it stopped by itself on `serve stop condition: done`. **Our rounds run with `PLE_BUDGET_SEC` = 3 h** (`work: start, 144 min` plus the gate reserve).
- On the 9 heavy tasks, plain used **251-336 min** of agent time. Ours used 120-180 min, and many ended at 131-166 min with budget still unused.
- By minute 180, plain had made only **56-79 % of its traffic** (bytes_down) on those tasks. 21-44 % of plain's work came after the point where our runs stop.
- The same confound applies to the Dec 6-7 three-way test: 3pipe and 3strong ran ~180 min, 3plain ran 250-340 min. **"Plain beat strong on 8 of 12" was plain with 2x the time.**
- Stage 2 gives 6 h. **The thin loop has never been measured at the budget it will be graded at.**
- Within the first 180 min, the two loops run at about the same speed. Requests by min 180: foundation plain 555 vs r3a 375, heat 235 vs 349, lv 307 vs 419, seismic 222 vs 225. Plain is not faster per minute; it just keeps going for longer.

## 1. Sub-metrics per task (plain = 1 run; thin = r2-r5 runs)
| task | plain | thin mean (n) | where the gap is |
|---|---|---|---|
| seismic | .287 | .071 (4) | 2 of 4 thin runs invalid (r2b grader crash ERR_EXEC dict, r4b valid 0). On the valid runs: p .72 vs .35; register hard recall .73 (72 rows) vs .27-.37 (196-1064 rows, 152-980 of them flood); unregistered families 6 vs 13. hard_pass 0 for both. |
| fire-test memo | .611 | .344 (2) | Rubric judge, 127 vs 80/208 points. Runs with no brief or floodnote also scored about .6 (s29a .615, 3strong .58). Plain wrote 2 files (30.6 k chars), r3b wrote 4 (42 k). |
| heat | .286 | .164 (4) | r5a invalid (DXF schedule layer). On the valid runs: plain register 69 rows with recall_hard 1.0 and agreement .98; thin had 53-84 rows, recall_hard .81-.90, agreement .72-.87, and 2-4 forfeited IDs. Plain also passed more hard families (H04/H06/H08/H10/H11). |
| foundation | .359 | .271 (4) | p .898 vs .48-.82. Register: plain 56 rows, recall_hard 1.0, **precision 1.0**. Thin: 1421-2080 rows (1360-2028 from flood), recall_hard .77-.95, **precision .77-.81**. |
| cooling | .261 | .099 (2) | r5b: the model stalled (0-char turns), the CSVs had headers only, and flood put 2659 rows into an empty register (1257 wrong rows) -> valid 0. r3b (valid) .197. |
| wind | .229 | .167 (2) | p .571 vs .39-.44. Register precision .87 vs .83-.85 (+38-40 flood rows). In s29a, flood pushed precision to .479 and voided the register (score 0). |
| mv | .182 | .136 (4) | p .47 vs .25-.43. recall_hard .69 (44 rows) vs .62-.72 (401-1596 rows). Flood rows do not raise recall. |
| div26 | .173 | .145 (4) | p .45 vs .27-.43. recall_hard .47 in both. About a tie. |
| lv | .309 | .427 (4) | **Thin wins.** recall_hard 1.0 in every thin run vs .84 for plain. r3a reached hard_pass .95 (.807). The other 3 thin runs had hard_pass 0 (.28-.32), so the win rests on one run. |
| frame | 0 | .347 (2) | **Thin wins.** Plain declared "done" after 23 requests (43 min) and never wrote submission.zip (ERR_NO_SUBMISSION). Thin's files check and gate prevent this. p .85-.91. |
| data-hall | 0 | 0 (4) | 0 in every run of both (CLASH, VALIDATE, CONNECTIVITY). |

- Means on these 11 tasks: plain **.245**, thin **.197**.
- If each of the 4 thin validity zeros is replaced by that task's valid-run mean, thin is **.218**.
- So roughly 0.02 of the gap is validity events and about 0.03 is quality on valid runs.

**Answer to Q1:**
- **The gap is mostly in p, not in hard_pass.** hard_pass_rate is 0 for both on every valid run except lv r3a.
- **Register effect (feeds p through forfeits and recall):**
  - Plain's small registers, written by the model after the design (44-92 rows), match or beat thin on hard recall: foundation, seismic and heat higher; mv and div26 equal.
  - Plain loses only on lv, where the brief helps.
  - Precision costs us on foundation (1.0 vs ~.79) and slightly on wind.
- **Engineering families** (heat, mv, seismic, wind) are better in plain's single run. Some of that is plausibly the extra 1.5-2.5 h.
- **Validity zeros:**
  - 4 of 32 thin runs: seismic x2, heat r5a, cooling r5b.
  - 0 of 11 plain runs, apart from frame, which was a packaging failure.

## 2. Time and tokens
- **Plain is not cheaper.**
  - Averaged over the 11 tasks: input 25.5 M (19.0 M cached) vs thin 9.8 M (6.2 M cached); output 589 k vs 375 k.
  - Heavy tasks: 30.9 M vs 10.5 M input.
- **Plain is slower on heavy tasks** (4.2-5.6 h vs our 3 h cap). It is faster on short memo tasks, because it stops as soon as the model says done: fire-test 27 min vs 37-50, PTO 19 min, fire-solve 67 min.
- That early stop is also how frame failed: done at 43 min with no file.

## 3. Components: evidence only
**Plausibly hurt**
- **REGFLOOD:**
  - Precision: foundation .77-.81 vs 1.0 without flood.
  - Voided wind's register in s29a (.479 < .6 -> 0).
  - Filled cooling r5b's empty register with 1257 wrong rows.
  - Never shown to raise hard recall above a model-written register: seismic .37 with 980 flood rows vs .73; mv about equal with 30x the rows.
  - Only plausible benefit: rescuing a near-empty model register (3strong mv: 25 rows, recall .31).
- **EARLYGATE + GATEMORE (r5):** the worst round (.139, 3 zeros). heat r5a failed on a DXF format defect that the gate rounds did not fix. When defects do not change (r3a heat: 4 -> 4 -> 4 defects), extra gate rounds do nothing.
- **FLOODNOTE:** weak signal only. Both fire-test runs with a floodnote (.385, .303) are below every run without one (.58-.615). n = 2, and the rubric judge is noisy. r3 (first round with FLOODNOTE) had the best round mean, so there is no net evidence either way.
- **3 h dev budget (`PLE_BUDGET_SEC`) plus a 144-min work phase:** not a component, but the largest measured difference between the arms.

**Plausibly help**
- **Files check / format gate:**
  - frame: thin .34-.35 in 4 of 4 runs (3strong and s29a similar) vs plain 0 (no zip). That is the single largest per-task swing in our favour.
  - The gate does not catch everything: the r5a DXF and seismic JSON-shape defects got through.
- **REQBRIEF:** lv hard recall 1.0 in every brief run vs .84 plain and .88 in s29a (brief empty). lv's two big scores (.796, .807) both had the brief.
- **Clash/scale checks:** no score effect yet (data-hall 0 in every run).

**No evidence**
- EARLYGAP: did not run in r4 (bug).
- HARDBIND: first run is r8.
- Milestone forced draft at 25 % and the "write early" THIN_NOTE: no ablation. Plain does neither and has higher p, but that could be time.

## 4. Recommended next paired test (r9)
1. **Equal budget, Stage-2 condition.** Run both arms at 6 h (do not set `PLE_BUDGET_SEC` for ours).
   - If credit only allows 3 h, cap both through the same harbor agent timeout, so that plain's log also shows `10800 s left`.
   - Check the `s left` line in both arms' logs before reading any score.
2. **Two arms only:**
   - A = kit single-loop-baseline.
   - B = minimal thin: contract and skeleton, the same conversation, files-complete check, code gate at the end (default THIN_GATE_ROUNDS = 3, stop when nothing changes), clash/scale checks, REQBRIEF on.
   - **Off in B:** REGFLOOD, FLOODNOTE, EARLYGAP, EARLYGATE, GATEMORE, HARDBIND, milestone/forced-draft.
   - Optional C = B + REGFLOOD, only if a third arm fits. Two replicates of A/B are better value than three arms run once.
3. **Same 12 tasks, interleaved:** start A and B on the same task together, 6 per arm per wave, so that load and API conditions match.
   - Tasks: the 11 shared tasks minus data-hall (0 in every run), plus fire-solve and permission memo (both have plain history).
4. **Replicates:**
   - One run per task has about ±0.15 noise per task, so the SE of a 12-task paired mean difference is about 0.04.
   - One round can only resolve differences of about 0.09 or more. Run 2 attempts per arm if the budget allows.
5. **Decision rule, written down before the run:**
   - Keep B only if its paired mean is at least A's and it has no more validity zeros.
   - Otherwise submit A with only the files-complete check and format gate added (the frame lesson).
   - Log reward, valid, mean_p, hard_pass, register rows/recall_hard/precision, minutes and tokens for every trial (reuse job 0320's extractor).

Caveats: plain has 1 run per task. lv's thin win rests on one run (r3a). The fire-test rubric judge is noisy. Thin runs came from different code versions (r2-r5 differ in flags).
