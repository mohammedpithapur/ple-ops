## Where the Council Agrees
- Architecture: a thin single-conversation loop with deterministic checks. All five reject strong mode's phases, restarts, LLM self-review and keep-best. Plain won 8/12; Hugging Face's minimal Terminus-2 scored 0.273, above both our modes; forensics show plain wins via its own register rows and one continuous context.
- Fix the known bugs as correctness bugs with unit tests, not A/B tests: stubs counted as delivered, "[_____]" placeholders, template shape, a watchdog keyed to real deliverable changes, graded-script dry run after the first draft, forced complete draft by ~30 min, register precision, a done-gate that needs a measured value and margin for every HARD row.
- No 3-task tests (single runs vary ~15 points per task); only 29-task runs count.
- Stage 1 decides whether we play Stage 2. Lead the writeup with the forensics: most zeros came from the harness, not the model's reasoning.

## Where the Council Clashes
- Contrarian vs Expansionist: the Expansionist wanted Hydrogen ("harness matters most there"); every reviewer rejected it. The Contrarian is right that the Stage 2 risk is breakage and that "top 3 by score among frontier entries" is our reading, not quoted rule text. The Expansionist keeps one point: hard compliance (G) is the lever that carries across models.
- First Principles vs Executor: the Executor wanted a 29x2 A/B of thin vs strong-fixed (~40 h). Ruling: drop the strong-fixed arm. The choice turns on Stage 2 portability, not a GLM gain at the noise floor. Spend those hours on portability and final artifacts. (First Principles' "80x" was wrong; it is ~8x, the point stands.)
- The Outsider: our complex harness has not yet beaten a simple one; say so plainly and define p, G, O', register and flood for the judges.

## Blind Spots the Council Caught
1. Register recall: one unregistered HARD requirement zeroes G; a tight precision cap trades a voided register for misses. Measure recall_hard and precision separately; the model's own rows after design bought recall, flood volume did not.
2. Gates need an exit: cap done-gate retries at 2-3, then submit; forced turns cost money on the declared model.
3. Silent regressions: canaries that fail loudly (brief > 0 lines, register has rows, deliverables differ from starters).
4. Stage 2 unknowns: wall-clock/token limits, clean-machine install, endpoint config, tool-call parsing, empty turns cut at the output limit.
5. Overfitting: gates come from the same 29 tasks they are tested on; count false firings per discipline (hidden set weighted to mechanical/electrical).
6. Calendar and writeup time must be booked explicitly.
7. Don't stop s29a: it saves ~3 VM-hours and is a free ablation (empty brief vs restored: lv 0.796 -> 0.250).
8. Ask whether `kaggle b auth` credits allow a few dev tasks on Neon/Opus: that would change the model decision.

## The Recommendation
- Dec 8: let s29a finish. Post forum questions (with the data-terms question): exact prize-ranking rule text; Stage 2 wall-clock/token limits; whether the gateway maps Neon xhigh to high; whether dev credits exist. Write fixes as pure functions with unit tests on real failed artifacts: starter hashing, placeholder regex, template shape, register reconcile (model rows after design; flood off/capped; exact document-ID matching), precision >= 0.6 guard with recall reported separately.
- Dec 9: port to the thin loop: one conversation, checks as tools, watchdog on deliverable changes, graded-script dry run after first draft, 30-min forced draft, done-gate with retry cap and submit fallback, canaries, model-scaled timeouts, tolerant tool-call parsing, empty-turn retry, per-task cost ceiling. Replay gates offline on s29a/3-way artifacts, then a ~3 VM-hour smoke run for breakage only.
- Dec 9 night - Dec 10: thin run 1 (29 tasks, ~10 h); fix crashes and false firings only; start run 2.
- Dec 11: analyse 29x2: zero rate and valid-completion first, then mean vs plain 0.229, strong 0.259, HF 0.273. Ship thin unless clearly worse (more zeros and mean < ~0.22), else revert to frozen strong-fixed. Portability pass on a second free model family (~10 h). Decide the model: default Opus 5.5 (flat harness spread 46-49 suits an untested harness; Neon's 2.4-pt lead is noise); Neon only if organisers confirm full effort and score ranking; Hydrogen only if the rule weights cost and we can test it. Log tokens/turns per task.
- Dec 12: harden the adapter for the declared model; clean-machine install from the exact commit; freeze-candidate 29-task run = submitted artifacts (must pass canaries).
- Dec 13: freeze and tag. Budget ~46 VM-hours (3 s29a + 3 smoke + 20 for 29x2 + 10 portability + 10 final), ~14 h buffer for a second frozen run (error bars).
- Dec 14-20: writeup only; submit Dec 18-19. Experiments: 3-way on 13 tasks; brief-regression ablation; zero-cause taxonomy before/after (offline replays); thin 29x2 with SD, per-task range, zero rate and minimum detectable effect; cross-model GLM vs second model; gate firings vs outcomes; tokens and cost per task with projection; honest limitation that strong was not re-run after fixes. Define every term; run the ple-writeup-rewrite skill.
- Data terms: if NVIDIA says no, every artifact is at risk; have a fallback free dev model by Dec 11.

## The One Thing to Do First
Today, before any coding, post the forum questions (prize-ranking text, Stage 2 limits, Neon effort mapping, dev credits). The answers decide the declared model by Dec 11, and the forum is the one part of the plan we cannot speed up.
