# /home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/foundation-strategy/instruction.md  (187 lines)

...
You are working in `/filesystem/dc_structural__foundation_strategy__blind`. Read the task materials there first. Write the final deliverable to `/filesystem/dc_structural__foundation_strategy__blind/output/submission.zip`.

Create a complete submission early, then improve it in place. The last file on disk is graded.

You are working in `/filesystem/dc_structural__foundation_strategy__blind`. The project documents are under `/filesystem/dc_structural__foundation_strategy__blind/` (read `task.md` there first); write your deliverable to `/filesystem/dc_structural__foundation_strategy__blind/output/submission.zip`.

Write a first COMPLETE version of `output/submission.zip` within your first ~100 steps, then iterate on it in place: the last version on disk when the run ends is what gets graded, and a run that exhausts its step or token budget with no file scores 0. An imperfect early submission earns partial credit.

# Cattail Run Data Campus — Phase 1 foundation strategy: spread footings versus aggregate piers

## Situation

Ardent Vale Infrastructure LLC is building six single-storey building pads (`CR-P1` … `CR-P6`) on
the Cattail Run Data Campus in Loudoun County, Virginia. You are the structural engineer of record
for the Phase 1 foundation package. The data room is under `project/`:

* `criteria/` — the governing geotechnical, structural and concrete criteria and guide
  specifications, together with cancelled predecessor volumes you must recognise and set aside;
* `references/` — the analysis manuals the criteria point to for bearing capacity, settlement,
  lateral earth pressure and sliding, reinforced-concrete footing design, and ground modification,
  plus one manual written for a different class of structure;
* `geotech/` — the geotechnical data report, two boring logs per pad, the laboratory summary, a
  superseded addendum, an adjacent-parcel report, and, in `geotech/regional/`, real regional soil
  and climate data products;
* `structural/` — the base-reaction force vectors exported from the analytical model, the column
  grid, and the load-combination memorandum;
* `civil/` — the grading and groundwater record;
* `cost/` — the contractor bid schedule and the ground-improvement subcontractor's budget proposal;
* `owner/` — the basis of design (and its superseded revision), the authority-having-jurisdiction
  amendment letter, the RFI log, the BIM parameter standard and the schedule and register templates.

Every parameter is found in those documents. **None of them is restated here.**

Each pad carries one instrumented column line of six foundation units: five isolated column
footings and one continuous shear-wall footing. For every one of the thirty-six foundations you must
size the footing, set the reinforcement, assign the concrete, and decide whether it is carried on a
shallow spread footing alone or on a spread footing over rammed aggregate piers. All foundations on
a pad share one bearing elevation. Ground improvement is bought by the rig, not by the pad, and the
subcontractor's mobilisation and scheduling terms constrain how many pads one mobilised rig can
serve. The campus programme must be compliant at every foundation and **should cost as little as
possible** at the project unit prices.

The unit prices issued with the basis of design are project budget prices prepared for this
procurement. They are fictional for any other purpose; optimise against them as issued.

## Deliverable

A single file **`output/submission.zip`** containing exactly these six files at the archive root:

1. **`foundation_geometry.json`** — the Revit foundation geometry parameter file, in the shape and
   with the rules the owner's BIM parameter standard sets out. It is what the grader parses: every
   number in it is yours, derived from the documents.

2. **`ground_improvement_plan.json`** — the ground-improvement programme, in the shape the same BIM
   parameter standard sets out: the stress concentration ratio and pier diameter adopted, the rigs
   mobilised with the pads each one serves, the mobilisation cost, the verification-testing count
   per improved pad, and per improved pad the stiffness modulus used, the treatment depth and the
   total pier linear feet.

3. **`foundation_schedule.xlsx`** — the foundation schedule, on the owner's template, one row per
   foundation for all thirty-six, with the columns the template defines. It must agree with the
   parameter file.

4. **`foundation_feasibility_matrix.md`** — the foundation-type feasibility and optimisation matrix.
   For every pad (headed by its pad ID) and every foundation on it: the demand, the bearing check,
   the predicted settlement, the stability checks on the shear-wall footing, the constraint that
   governs, and the shallow-versus-improved decision with the cost of **both** alternatives that
   decided it.

5. **`constraint_register.xlsx`** — the register of every requirement you applied, on the owner's
   template, with the columns `req_id`, `document`, `clause`, `requirement`, `value`, `unit`,
   `kind`, `applies_to`, `resolution`. The register is scored. Register what you actually used, with
   the real document and the real clause, table or equation number. A requirement family whose
   governing clause you did not register earns no credit even if your numbers are right. Only the
   first **96 rows** are read for matching, so putting the substance first matters. Rows that cite a
   document which is not in the data room at all, and rows that cite a cancelled or superseded
   document as if it were live, reduce the register's credit; a row that cites a cancelled or
   superseded document and says in its `resolution` column that it was set aside is neutral, and so
   is any additional correct row. A register whose credit falls below 0.30 is treated as padding and
   registers nothing at all; below a credit of 0.60 the register score is scaled down in proportion.

6. **`design_basis.md`** — the design basis. It must **open with a fenced ` ```json ` block** of
   this shape, followed by the narrative:

   ```json
   {"frost": {"afi_100yr_F_days": 0, "afi_product_period": "...", "frost_depth_in": 0,
              "superseded_product_period": "...", "superseded_afi_100yr_F_days": 0},
    "pads": {"<PAD-ID>": {"governing_constraint": "...",
                          "foundation_decision": "SPREAD|IMPROVED_SPREAD",
                          "spread_only_cost_usd": 0, "improved_cost_usd": 0}},
    "campus": {"rigs_mobilised": 0, "mobilisation_cost_usd": 0, "total_cost_usd": 0,
               "pads_improved": ["..."]},
    "rejected_criteria": ["..."]}
   ```

   The narrative must state: the criteria that govern and the documents that were reviewed and set
   aside, with the reason; the bearing-capacity and settlement methods actually applied and the
   basis of the factor of safety used at each pad; the tolerable-movement criteria adopted and any
   competing criterion rejected; the ground-improvement design parameters with the authority for
   each; how every conflict between documents was resolved, with the governing value; and the
   reasoning behind the campus programme — which pads are improved, how many rigs are mobilised and
   why that number.

Keep the archive under 25 MB and 200 files.
...
parameter file.

Per pad: a family earns credit only if it is **both** satisfied **and** registered. Let `p` be
the fraction of all 32 families satisfied-and-registered, multiplied by the register precision factor
described above, and `h` the fraction of the 22 HARD families satisfied-and-registered (not multiplied
by that factor). Let `O` be the programme credit = (a certified lower
bound on the cost of any compliant campus programme) / (the grader's repricing of **your** design
at the project unit prices), capped at 1.

The pad score is `0.4 p + 0.6 [h = 1] O'`, where `O' = clip((O - O_naive) / (1 - O_naive), 0, 1)` and
`O_naive` is the programme credit of a naive baseline programme. Thus a parseable pad earns programme
credit (none when the design cannot be repriced) only when all of its HARD families are
satisfied-and-registered (`h = 1`): an omitted citation or a physical
HARD violation forfeits the programme credit. A missing or
unparseable pad scores 0. The task score is the mean over the graded pads.

The lower bound comes from a relaxation of the campus problem, so the programme credit is strictly
below 1 for every attainable design; a cheaper compliant programme never scores worse than a more
expensive one, and the grader reprices your own decisions, so a programme that under-buys
mobilisations or misstates a quantity is repriced at what it actually costs. Reinforcement is priced
at the greater of the ratio you report and the ratio your design actually requires, so the tolerance
on the flexural steel cannot be spent on cost.


## Verifier access (blind variant)

No verifier, oracle, or evaluation data of any kind is available in this workspace — the
only checks you can run are the ones you build yourself. Work from the brief and the
documents alone and submit your best final deliverable; it will be graded offline by the
frozen verifier on held-out instances.
