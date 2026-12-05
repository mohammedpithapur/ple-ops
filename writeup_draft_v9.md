# PLE harness writeup (draft)

Commit: `<40-character SHA>` · Benchmark: PLE [1] · Target model: `google-cloud/claude-opus-5-5` · Dev models: Nemotron 3.5 Super (NVIDIA API), Kimi K3.1 Pro (NVIDIA API) · Dev judge: Nemotron 3 Ultra 550B

## Main finding

Much of the score our agent lost on the dev tasks went on bookkeeping. The grader could not find files, the agent met requirements but never recorded them, and the agent's own checks passed wrong work. We moved that bookkeeping out of the model and into code. On the same 9 of the 29 public dev tasks, the mean score rose from 0.128 (run full1) to 0.194 (run full2), and 8 of the 9 tasks now score. Several changes landed together, and single tasks vary by up to about 0.2 between runs, so we treat the gain as real but not yet attributed. None of the constraint-graded tasks passes every hard requirement yet, and that is where 60% of their score sits.

How a constraint-graded task is scored (memo tasks get a rubric score from 0 to 1 from an LLM judge instead): score = 0.4 × p + 0.6 × G × O′ [2]. The grader groups requirements into families. p is the share of families the design meets and also records in a constraint register: a table that cites the document, clause and value of each requirement. G is 1 only if every hard (mandatory) requirement passes. O′ measures how close the design comes to the best known design, for example on cost. One failed hard requirement therefore caps a task at 0.4. Our design attacks that limit first.

## How the harness works

[Figure 1. The harness pipeline. Tinted steps run as code; plain steps are model phases held to code checks.]

Code reads the required deliverables from the task text and creates empty files at minute zero. At the end, code checks file names and archives and packs the result. The model reads the project, fills the register, computes and writes, and is held to checks it cannot loosen.

## Where the score went: failures and fixes

Six failure modes cost us most of the score on the dev tasks. Each led to one change, which we can turn on or off for comparisons. Register precision is the share of register rows the grader accepts; recall is the share of the grader's hard requirements that appear in the register.

| Failure seen on dev tasks | Example | Change (switch) | Result |
|---|---|---|---|
| The model reads for hours and never writes | 7 of 15 early attempts delivered nothing | Code-built empty deliverables at minute zero; write-first work packages | In full2, all 9 tasks delivered files the grader accepted |
| Harness path bugs | Archive written to the wrong folder; template paths copied from the model's notes | Code that resolves file paths; a test unpack of the archive at the gate | 5 of 9 tasks scored after the fix (cf1, hard1) |
| Register rows that are not requirements | wind-diaphragm-shear: 50 of 57 rows were inputs or notes; precision 0.12, below the grader's 0.60 floor, so the task scored 0 | Prompt corrected; register helper refuses rows without requirement wording; gate flags note-heavy registers | Next run: precision 1.00, hard-requirement recall 0.15 → 0.45, score 0 → 0.075 |
| Requirements met but not recorded | lv-cable-sizing, first circuit: grader counted 19 families met, 5 recorded | Requirement scan of every document; register helper | Recall 0.08 to 0.55 on the 4 tasks that report it in full2; the main open gap |
| Self-written checks that pass wrong work | frame-extension-method: every model check passed; grader 0.249 | Checks written before the design and run on the empty files; any check that passes there is rewritten | In full2 with other changes; not measured on its own yet |
| Fixes that break good work | Risk we guard against: a fix round can break a file that already passed | Keep the version with the fewest defects; roll back regressions | In full2 with other changes; not measured on its own yet |

The register failure was our own prompt. It told the model that extra rows do no harm, but the grader counts every row that is not a requirement as wrong.

| Run | Code | Tasks scored | Mean score (9 tasks) |
|---|---|---|---|
| first runs | phased pipeline | 3 of 15 attempts | not comparable |
| cf1 / hard1 | path fixes | 5 of 9 | about 0.15 (two runs combined) |
| full1 | contract, empty files at minute zero, write-first packages | 6 of 9 | 0.128 |
| full2 | checks first, rollback, helpers, precision fix | 8 of 9 | 0.194 |

Single tasks move a lot between runs. Between full1 and full2, lv-cable-sizing fell from 0.101 to 0.046 and emergency-spillway-check rose from 0.324 to 0.514. With one run per task, we do not trust per-task differences of this size.

Ideas that failed or that we dropped:
- Hand-labelling dev answers: not allowed under the rules. We grade register-only runs with the official grader instead.
- Best-of-N attempts: too costly while most failures are missing or invalid files.
- Our first register experiment graded three variants with identical scores. A missing spreadsheet library made the step that swaps each register into the submission fail silently. The scripts now stop on that error.

Method note: the in-run judge was unreliable. fire-test-validation-memo scored 1.000 in-run and about 0.26 when re-graded the way the server grades. Every comparison here uses that re-grade (`eval/run.py --artifacts`).

## References

1. Han, R., et al. (2026). PLE: Physical-Engineering's Last Exam. arXiv:2610.30537. https://arxiv.org/abs/2610.30537
2. google-research/ple, docs/rules.md (scoring rules).
