# Our agent scored low because of our own checks, not only because of the model

Commit: `<40-character SHA: at freeze>` · Repo: github.com/mohammedpithapur/ple-harness · Stage 2 model: `google-cloud/gemini-4-neon` · Development model and judge: Nemotron 3.5 Super VL 120B (`nvidia/nemotron-3.5-super-vl-120b-a12b`, free NVIDIA endpoint)

## Main finding

We spent weeks adding help to an AI agent that does long engineering tasks: reviewers, requirement lists, file checks. In paired tests, nothing we added clearly beat the simple loop. Then we stopped adding and read the full logs of failed runs line by line. We found that parts of our own harness were causing failures, and no error message had shown it.

- **A check deleted correct work.** It told the agent that most rows of its requirement table were "not requirements". On one task the agent cut its table from 50 rows to 30. After we removed the check, a new run of the same task delivered 152 rows. The mandatory requirements found in the table rose from 20% to 70%, and the share of requirement groups credited rose from 32% to 61% (Figure 3; one run each).
- **A small memory erased what the agent had read.** With a larger memory, a review pass and reminders, the mean score on eight tasks rose from 0.074 to 0.162, and tasks scoring zero fell from five to one.
- **Helpers did the wrong job.** A helper agent that received the plain task text did the task itself instead of reviewing it, then reported no problems.
- **A check failed without saying so.** It needed a library that one task's container lacks, so it skipped the file and reported no defects. That file scored zero.

The lesson for anyone who builds agents: test the checks as hard as the agent. A wrong check does more harm than no check, because the agent obeys it.

## Why one mistake costs so much

Score = 0.4p + 0.6 × G × O′. Here p is the share of requirement groups met, and O′ measures design quality. G is 1 only if every mandatory group passes, and 0 otherwise. A group counts only if the design meets the requirement **and** the agent's requirement table cites it. So a design can be right and still earn nothing for it, and one missed mandatory requirement caps the score at 0.4.

## The harness

[Figure 1. The harness. Blue: the model. Orange: code.]

1. **One work loop.** The model gets the task text unchanged and works in one conversation with file, shell and document tools. Its memory is 200,000 tokens before older steps are shortened.
2. **Readers beside the builder.** Two helper agents read the same files without seeing the builder's work. On documents, one looks for faults in the thing described and the other asks whether the evidence supports the conclusion. On design packages, both list requirements with their exact clause. The builder must confirm each point in the source before using it. `<kept or dropped: run 12>`
3. **Review passes.** The builder goes back over its own work in the time left. A reminder comes at 35%, 50% and 65% of the time if a required file is still missing.
4. **File gate.** Code compares the files with the templates and schemas the task supplies, checks building models against the official rules, and puts citations into full form. Defects go back into the same conversation.

The harness contains no task-specific rules. It never reads graders or reference answers.

## What we tested

[Figure 2. Change in score for each added feature. Each dot is one task.]

| Added feature | Tasks | Mean change | 95% interval | Kept? |
|---|---|---|---|---|
| Starting files, notes, mid-run checks | 12 | −0.036 | ±0.062 | No |
| End-of-run file gate | 17 | +0.025 | ±0.043 | Yes |
| Three reviewers | 12 | −0.018 | ±0.080 | No |
| Requirement list | 6 | −0.027 | ±0.061 | No |
| Requirement list with code checks | 6 | −0.031 | ±0.061 | No |
| Larger memory, review pass, reminders, citation repair | 8 | +0.088 | ±0.059 | Yes |
| Two auditors of the finished files | 8 | −0.010 | ±0.074 | No |
| Two readers, documents only | 6 | +0.276 | ±0.306 | `<run 12>` |
| Readers and requirement lists, all tasks | 29 | `<run 12>` | | |

The first five rows used GLM-5.3-Flash and the others Nemotron, so compare within a row only.

**Several of these results need a warning.** The faulty table check was active in every test on tasks with a requirement table. The auditors, and probably the reviewers and list makers, also had the wrong-job defect. Their weak results do not show that helpers are useless. They show that ours were broken.

**The readers' first result is too good.** Three of the six tasks are ones whose failures we had read before writing the readers' instructions. On the other three the mean rose from 0.208 to 0.316. On the task with the largest gain, a repeat with the readers scored 0.541, not 0.973.

## Why tasks still fail

[Figure 4. Why mandatory requirements failed, 121 earlier trials. The largest cause, missing table rows, was partly our own check.]

- **One rule read slightly wrong, everywhere.** A scaffolding plan passed 24 of 29 groups. Each miss was one misreading, such as a day count that was one day short, repeated on all 31 items.
- **Citations a reader cannot look up.** The agent wrote `451(a)(1)` for `1926.451(a)(1)`. Rewriting only the citations in five finished tables raised the requirements found from 22–25% to 43–53% in three of them, and changed nothing in the other two.
- **Files a program cannot read.** A complete seismic design scored zero because one field held an object where the supplied template has text.
- **The agent trusts its own numbers.** On a cooling design it reported 2,985 thousand gallons of yearly make-up water. The grader recalculated 15,453, above the limit of 12,600.
- **A single check can be gamed.** Asked to remove clashes between pipes, the model moved the pipes out of the room. Clashes fell from 117,855 to 0 and the task still scored zero.
- **Knowledge the record does not contain.** One reply needed three electrical code violations that no document names. Neither the builder nor the readers found them.

`<Figure 5: failure breakdown on the 29 development tasks: run 12>`

## Other models

The harness ran on six models without task or model rules in its code. An early version, on the same four tasks with one trial each, scored 0.193 with GLM-5.3-Flash, 0.112 with Kimi K3.1 Pro, 0.089 with Nemotron 3 Ultra, 0.085 with Step 5 and 0.000 with Mistral Large 4, whose replies our loop could not use. That is too small a test to rank them.

What carried over was the failure types, not the scores. GLM and Nemotron both spent whole replies on hidden reasoning and delivered nothing on the same task, a site model. Both left requirements out of the table.

We declare Gemini 4 Neon for Stage 2. The public leaderboard reports 0.507 for it with its native harness. **We have not run our harness on Neon**, because we had no access to a sponsored model.

## Cost

Over 27 development tasks, one task used on average 27.3 million input tokens, 95% of them cached, and 0.34 million output tokens. On Neon that is about $87 a task without a cache discount, and about $17 if cached input costs a tenth.

The larger memory uses three times as many input tokens as the small one (35.6 against 11.8 million on the same tasks). The new, uncached part fell from 5.7 to 2.1 million, because the agent stopped reading the same files again. Whether the larger memory costs more therefore depends on the price of cached tokens.

`<score against cost figure: run 12>`

## Limits

- All development used free models. Most tasks had one or two trials, and the same task can move by 0.3 or more between identical runs.
- NVIDIA withdrew our first judge model on December 24. Since then the judge is the same model that does the work, which may favour its own style. Scores from the two judges are not comparable.
- The agent could not look at drawings as images. We found the tool switched off on December 23, and the free endpoint has refused images since then. Tasks that need quantities from plan sheets suffer from this.
- We chose fixes after reading failures on the development tasks, so scores on the hidden tasks may be lower.

## What we would do next

Give every check a test of its own: a correct file it must pass, a broken file it must catch, and a loud message when it cannot run. That would have caught the table check and the skipped check before they cost us weeks of tests.
