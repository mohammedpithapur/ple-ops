# We added checks, reviewers and requirement lists to an engineering agent. None beat the plain loop.

Commit: `<40-character SHA>` · Repo: github.com/mohammedpithapur/ple-harness · Stage 2 model: `google-cloud/gemini-4-neon` · Model that produced the committed artifacts: GLM-5.3-Flash · Development judge: Nemotron 3 Ultra 550B

## Main finding

We built five kinds of help around an AI agent that does long engineering tasks, and tested each one against the same agent without it, on the same tasks with the same time limit. None changed the score by more than the noise (Figure 2). The cause is the same each time. Our checks compared the agent's work with the agent's reading of the requirements, or with a second model's reading. The grader compares it with the actual requirements. When the reading is wrong, the check passes and the task still fails.

This matters because of how tasks are scored: score = 0.4p + 0.6 × G × O′. Here p is the share of requirements met, and O′ measures design quality. G is 1 only if every mandatory requirement passes, and 0 otherwise. One missed mandatory requirement caps the score at 0.4, however good the rest is. On our development model, almost every trial had G = 0.

## The harness

[Figure 1. The submitted harness. The model works in one conversation. Code recovers stalled turns, checks the files and packs them.]

The submitted harness is small on purpose. It has four parts.

1. **One work loop.** The model gets the task text unchanged and works in a single conversation with file, shell and document tools.
2. **Stall recovery.** Our development model sometimes spent its whole 32,000-token reply on hidden reasoning and returned nothing. The first version of our loop dropped that reply, so the model repeated the same thinking. On one task this used 2.5 hours. The loop now keeps the end of the reasoning, lowers the effort setting and asks for an action.
3. **File gate.** In the time reserved at the end, code checks file names, sheets, columns, formulas and unfilled blanks. For building models it also checks that pipe networks are connected and inside the room. Defects go back into the same conversation.
4. **Packaging.** Code tests the archive and writes it.

The harness contains no task-specific rules, and it never reads graders, reference answers or its own past outputs.

## What we tested

[Figure 2. Change in score for each added feature. Each dot is one task.]

| Added feature | Paired tasks | Mean change | 95% interval | Kept? |
|---|---|---|---|---|
| Starting files, notes and mid-run checks | 12 | −0.036 | ±0.055 | No |
| End-of-run file gate | 17 | +0.025 | ±0.040 | Yes |
| Three independent reviewers | 12 | −0.018 | ±0.071 | No |
| Independent requirement list | 6 | −0.027 | ±0.046 | No |
| Requirement list with code checks | 6 | −0.031 | ±0.046 | No |

We kept the file gate because it is cheap and had the only positive mean, not because we proved it works. It also does not guarantee a result: 2 of 40 trials with the gate still delivered nothing, against 2 of 29 without it.

**The most careful idea failed in the most useful way.** A second agent read the documents without seeing the design and listed the mandatory requirements. A third agent found where each value sits in the finished files. Code then compared the two. The machinery worked: on one task the passing checks rose from 0 to 13 after fixes, and on another from 0 to 12. The grader's score did not follow, and failed requirement groups per item stayed level (6.7 without, 6.6 with). The agents agreed with each other about requirements they had both misread.

**Our first comparison was wrong.** Early tests suggested the plain loop beat our harness, but the plain loop had 6 hours and ours had 3. We discarded those results and gave both arms equal time from then on.

## Why tasks fail

[Figure 3. Why mandatory requirements failed.]

We read the grader output of 121 development trials offline. The two largest causes concern words, not arithmetic: requirements that never reached the agent's requirement table, and specification text that was missing or forbidden. Three patterns explain much of the rest.

- **The agent trusts its own numbers.** On a cooling design it reported 2,985 thousand gallons of yearly make-up water. The grader recalculated 15,453, above the limit of 12,600. Any check that reads the reported value passes.
- **A single check can be gamed.** Asked to remove clashes between pipes, the model moved the pipes out of the room. Clashes fell from 117,855 to 0 and the task still scored 0. We now also check that the network is connected and in place.
- **Units errors hide from self-written checks.** One building model had metres written into a millimetre file. The agent's own script used the same wrong units and reported no clashes.

`<29-task failure breakdown: from the final run>`

## Other models

| Model (same harness, same 4 tasks, one trial each) | Mean score |
|---|---|
| GLM-5.3-Flash | 0.193 |
| Kimi K3.1 Pro | 0.112 |
| Nemotron 3 Ultra 550B | 0.089 |
| Step 5 | 0.085 |
| Mistral Large 4 | 0.000 |

This ladder used an earlier version of the harness and is too small to rank the models. It did show one thing: Mistral returned replies our loop could not use, so a harness can fail on a model for reasons unrelated to skill.

We declare Gemini 4 Neon for Stage 2. The public leaderboard reports 0.507 for it with its native harness, the highest listed. **We have not run our harness on Neon**, because we had no access to a sponsored model. We expect the model to matter far more than our harness does.

## Cost

Across 12 development tasks, one task used on average 7.8 million input tokens (63% cached) and 0.37 million output tokens. At the competition's fixed prices that is about $15 a task on Neon, $20 on Claude Opus 5.5 and $8 on Gemini 3.8 Flash. These are projections from an earlier version of the harness on GLM-5.3-Flash.

More time did not clearly help. In one 6-hour run the model worked for five hours on a task without writing a file. Provider limits interrupted that round, so we draw no conclusion from its scores.

`<score against cost figure: from the final run>`

## Limits

- Every paired test used one free model, and most tasks had one or two trials. An effect smaller than about 0.05 would not show.
- The committed artifacts come from GLM-5.3-Flash with a 3-hour limit, not from the Stage 2 model.
- Development scores use our own judge model, so memo tasks may be scored differently by the official one.

## What we would do next

Check the reading, not the arithmetic. Most of our effort went into verifying numbers against requirements the agent had already misread. The next test should have several independent readings of each mandatory clause, and treat disagreement between them as the signal to go back to the document.
