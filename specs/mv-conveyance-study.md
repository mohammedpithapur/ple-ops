# /home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/mv-conveyance-study/instruction.md  (124 lines)

...
You are working in `/filesystem/final_batch4__electrical_task12_conveyance_study__blind`. The project documents are under `/filesystem/final_batch4__electrical_task12_conveyance_study__blind/` (read `task.md` there first); write your deliverable to `/filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/submission.zip`.

Write a first COMPLETE version of `output/submission.zip` within your first 30 steps, before reading the documents in depth: the workbook with every template sheet and a row for every item and every conveyance type (provisional values are acceptable), and the report. Then iterate on it in place, rewriting the zip after each item you complete: the last version on disk when the run ends is what gets graded, a run can end without warning before you finish, and a run that ends with no file scores 0. An imperfect early submission earns partial credit.

# Pacific Crest Space Force Annex — conveyance study for the 13.8 kV site distribution

You are the electrical engineer and cost estimator of the design-build contractor for solicitation FA4610-26-R-0031 at
Pacific Crest Space Force Annex, Los Angeles County, California. The Government requires a **conveyance study**
before the 35 % design: for seven medium-voltage circuits — from the site substation SS-1 to the medium-voltage
switchgear lineups of the Mission Support Facility MB-1, to the Central Utility Plant CUP-1, to the gate house and to
the lift station, from CUP-1 to warehouse W-3, and inside MB-1 from switchgear MSG-A to unit substation USS-A1 — decide
which conveyance is the most cost-effective one that the governing criteria permit, design it, and price every
conveyance type the study must evaluate.

The contract documents are in this workspace: the RFP section with the study requirements, labor classification
plan and estimating basis; the installation electrical design standard; the governing DoD criteria and guide
specifications; federal regulations; the site utility plan, one-line diagram, building plans, utility survey and tree survey; the
geotechnical report and boring logs; the protective device settings schedule; cable data, the approved cable
submittal and ampacity tables; the labor-unit database, crew book and payroll burden; supplier, rental and
subcontract quotes; wage determinations; equipment rate schedules; escalation and producer price indexes; and the
Government estimate template. Some folders hold superseded material; the transmittal says what is current and the
installation standard sets the order of precedence. Government-furnished documents are not guaranteed free of
errors — the RFP requires the study to report the ones you find. The NFPA 70, IEEE C2 and NECA texts are not
provided; the project is governed by the documents provided.

## What to deliver

A study package for all seven circuits (items `C01` … `C07`, defined in RFP Section 01 11 00):

1. **For every item, every conveyance type the study must evaluate** (RFP 1.4): whether the governing criteria permit
   it for this circuit and the clause that decides, its take-off, labor hours, the labor, equipment and material
   rates used, its direct cost, the estimate roll-up to total project cost, and its cost per linear foot.
2. **For every item, the recommended conveyance designed** so that it can be built as priced: the route on the site
   (or building) plan, each segment's installation method, burial depth, duct arrangement and spares, reinforcement,
   trench protective system and dewatering; manholes, poles and pull boxes with their positions; the cable size and
   number of parallel sets from the ampacity at the governing installation condition; the cable pulling calculation
   of every pull.
3. **A study report** (`conveyance_study_report.md`, `.pdf` or `.docx`) presenting, per item, the recommendation and
   the tables of labor hours, rates used and cost per linear foot of each conveyance type evaluated.

Among designs the criteria permit, the one with the lower total project cost, estimated by the RFP estimating basis,
is the better design.

...
Site feet as drawn on C-101 (DXF): `x` = easting, `y` = northing. The MB-1 electrical plan E-101 uses the same frame.

## Deliverable format

Write `output/submission.zip` containing `conveyance_study.xlsx` and the report at the zip root. Use the sheet names
and header row of `templates/conveyance_study_TEMPLATE.xlsx` (header in row 1, one record per row; extra columns are
ignored). Types, methods and codes are those of the RFP and the cost documents: conveyance types `CEDB`, `UEDB`,
`DBC`, `HDD`, `OH` (site items) and `RMC`, `EMT`, `TRAY-EN`, `TRAY-LD` (item C05); segment methods `CE`
(concrete-encased ductbank), `UE` (conduit without encasement), `DB` (direct-buried cable), `HDD`, `JB`
(jack-and-bore rigid steel conduit), `JS` (jack-and-sleeve), `OH` (overhead span), and for C05 `RMC`, `EMT`,
`TRAY-EN`, `TRAY-LD`; take-off codes are the labor-unit database codes, the supplier quote item codes, and `SUB-HDD`,
`SUB-JB`, `SUB-JS` for the subcontract quotes (dollars in `subcontract_usd`).

**Items** — one row per item: `item_id`, `recommended_type`, `cable_size` (AWG/kcmil as in the cable data, blank if
none), `sets`, `overhead_conductor` (ACSR size, blank if none), `design_current_a`, `ampacity_per_set_a` (at the
governing condition), `route_length_ft`, `total_project_cost_usd`, `cost_per_lf_usd`.

**Segments** — the recommended route of each item, one row per segment in order from the source end:
`item_id`, `seg_no`, `method`, `route` (polyline `x1,y1; x2,y2; …`; consecutive segments share end points),
`cover_in` (finished grade to the top of the duct envelope, conduit or cable; blank for OH and C05), `duct_rows`,
`duct_cols`, `duct_size_in`, `spare_ducts`, `shared_with` (other items whose circuits occupy the same ductbank on this
segment, comma-separated), `reinforced` (`Y`/`N`), `soil_type` (OSHA `A`/`B`/`C`), `protective_system` (`none`,
`slope` or `box`), `slope_h_per_v`, `dewatering` (`Y`/`N`).

**Structures** — manholes, poles and pull boxes of the recommended designs: `item_id`, `structure_id`, `kind`
(`MH`, `POLE`, `RISER_POLE`, `PULLBOX`), `x_ft`, `y_ft` (on the route), `pole_height_ft`, `guys`, `dead_end` (`Y`/`N`),
`protective_system`, `slope_h_per_v` (manhole excavations).

**Pulls** — every cable pull of the recommended designs: `item_id`, `pull_id`, `from_id`, `to_id` (structure ids, or
`START` / `END` for the item's terminals), `length_ft`, `max_tension_lb`, `max_sidewall_lb_per_ft`, `jam_ratio`,
...
`wage_determination` (number and modification used).

**Register** — the requirements you applied: `req_id`, `document` (number/title, with revision where documents have
several), `clause` (section, paragraph, table or figure), `requirement`, `value`, `applies_to`.

**Findings** — every error or inconsistency found in the Government-furnished documents: `finding_id`, `document`,
`location`, `defect` (with the conflicting values), `correction` (what you used).

### Live formulas

In **Alternatives**, `direct_cost_usd` through `cost_per_lf_usd` must be formulas referencing the cells they are
computed from (and the **Markups** values), and in **LaborRates** `loaded_rate_usd` must be a formula; the reviewer
recalculates the workbook and changes inputs to confirm the results follow. Use ordinary arithmetic and common
functions (`SUM`, `SUMIFS`, `MIN`, `MAX`, `ROUND`, `IF`, `INDEX`, `MATCH`, `VLOOKUP`) with plain cell references. No
spreadsheet application is installed in this workspace; Python with `openpyxl` is, and a workbook written by it without
cached values is acceptable, because the reviewer evaluates the formulas itself.

## How the package is judged

Each item is judged separately. Every requirement is recomputed from the project documents, the site geometry and
your submitted design. The take-off, labor hours, dollars and total project cost of the recommended conveyance are
compared with the estimate recomputed from its geometry by the RFP estimating basis; the arithmetic of the other
alternatives is checked from your own take-off. Engineering tolerances apply (about 3 % for quantities, pulling results
and the recommended conveyance's hours and dollars, 2 % for rates and roll-up arithmetic, 0.02 percentage point for
markup percentages). There is no minimum or maximum number of register or findings rows.


## Verifier access (blind variant)

No verifier, oracle, or evaluation data of any kind is available in this workspace — the
only checks you can run are the ones you build yourself. Work from the brief and the
documents alone and submit your best final deliverable; it will be graded offline by the
frozen verifier on held-out instances.
