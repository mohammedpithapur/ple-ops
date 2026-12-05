# Writeup rewrite process (user rule, Dec 6): every rewrite of the Kaggle writeup uses all three writing plugins.
Time is not a constraint; quality for human judges (Google researchers) is.

0. Content first, from evidence only: event log, STATE.md, graded runs. Every number traceable to a run; no new claims.
1. Writing Skills (partner): plain-language, then orwells-rules, then de-ai (strip AI phrasing), then google-dev-docs
   for headings, lists and figure captions.
2. writing-quality: claim-boundary-checker (each claim no stronger than its evidence; ablations stated as measured,
   with run names and n), then writing-enforcer (final prose validation).
3. Research Desk: paper-critique (review the draft as a referee against the 5 rubric criteria), then citation-check
   on every reference.
4. Revise from steps 2-3; repeat step 1 on changed passages only.
5. Gate: <= 2000 words; headline finding in the first paragraph; 3 required figures + cover; judge model named;
   40-char SHA + repo link at the top; each rubric criterion covered (Insight 25, Eng reasoning 25, Cross-model 15,
   Efficiency 20, Clarity 15).
If a plugin is not installed in the session, stop and tell the user which one is missing; do not skip it silently.
