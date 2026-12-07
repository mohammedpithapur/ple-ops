# Live tasks — 2026-12-07T05:15Z

10 task container(s) running. Finished since watcher start: frame-extension-method__woawvis_ @21:12, foundation-strategy__dvzyaxi_ @21:28, heat-rejection-life-cycle-cost__jaggdjg_ @21:28, frame-extension-method__oznajpc_ @21:28, frame-extension-method__h7gs87o_ @21:28, emergency-spillway-check__h8pjmcz_ @21:28, wind-diaphragm-shear__n4ms4zy_ @21:33, heat-rejection-life-cycle-cost__p7lkwoc_ @21:33, wind-diaphragm-shear__cddtscf_ @21:33, foundation-strategy__rnwpgum_ @21:38, foundation-strategy__rut2gi2_ @21:43, heat-rejection-life-cycle-cost__bskdt3g_ @21:43, wind-diaphragm-shear__8hbhhqn_ @21:43, permission-to-operate-memo__rnvnxb5_ @22:50, les-mesh-resolution__grdxaas_ @23:00, backfeed-energization-reply__z4jh6u7_ @23:22, fire-solve-convergence__kcf8ycp_ @23:22, fire-solve-convergence__vkkzu5i_ @23:34, permission-to-operate-memo__9ygezwc_ @23:45, fire-solve-convergence__8otbu5t_ @23:50, fire-test-validation-memo__furt9wb_ @00:06, fire-test-validation-memo__ec5hngd_ @00:12, fire-solve-convergence__bt6uzpm_ @00:32, fire-test-validation-memo__kxdjrvx_ @00:53, data-hall-mep-routing__len9dyl_ @02:01, heat-rejection-life-cycle-cost__bqvw7d9_ @02:01, cooling-water-flush-plan__oxypbml_ @02:06, heat-rejection-life-cycle-cost__6nldjhg_ @02:16, cooling-water-flush-plan__judxsya_ @02:22, data-hall-mep-routing__hvqvnjq_ @02:22, mv-conveyance-study__jdas5y8_ @02:33, permission-to-operate-memo__klfklxa_ @02:38, lv-cable-sizing__4ovxnmo_ @03:14, permission-to-operate-memo__3uftjjn_ @03:25, mv-conveyance-study__3srsxae_ @03:35, cooling-water-flush-plan__gitzcgm_ @03:51, lv-cable-sizing__mdgdtng_ @03:57, mv-conveyance-study__7yv2bnc_ @04:02, data-hall-mep-routing__zbwwtqo_ @04:13, frame-extension-method__hqeotrx_ @04:34, permission-to-operate-memo__rja5kwg_ @04:34, lv-cable-sizing__cuyt96z_ @04:39, division-26-specifications__eqjndb9_ @05:00, frame-extension-method__reabr9f_ @05:00, heat-rejection-life-cycle-cost__va7idz9_ @05:10, frame-extension-method__eef53ht_ @05:10, division-26-specifications__ykgndbn_ @05:15

### seismic-diaphragm-shear__v27tloh_  (17 minutes ago)
- phase: ?
- turns 0, calls {}, first write at turn None, reads since write 0
- **FLAG** STALL: no new turn for 15 min
- outputs: 0 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/.keep
- recent errors:
- last turns:

### wind-diaphragm-shear__4scev6t_  (36 minutes ago)
- phase: ?
- turns 0, calls {}, first write at turn None, reads since write 0
- **FLAG** STALL: no new turn for 36 min
- outputs: 0 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/.keep
- recent errors:
- last turns:

### foundation-strategy__thzw6zz_  (41 minutes ago)
- phase: ?
- turns 0, calls {}, first write at turn None, reads since write 0
- **FLAG** STALL: no new turn for 36 min
- outputs: 0 /filesystem/dc_structural__foundation_strategy__blind/output/.keep
- recent errors:
- last turns:

### seismic-diaphragm-shear__xjh27hv_  (About an hour ago)
- phase: 05:12:05 package:task.md: start, 9 min
- turns 123, calls {'write': 63, 'read': 79, 'run': 13}, first write at turn 1, reads since write 3
- outputs: 0 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/.keep; 6090 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/task.md; 9067 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/constraint_register.xlsx; 10696 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/seismic_calculations.xlsx; 8444 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/design_record.json; 32447 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/submission.zip; 6108 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/design_basis.md; 53051 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/diaphragm_plan.dxf
- recent errors:
  - `04:46:05 checks-first: 0 FAIL on the skeleton, lenient: ['H1', 'H2', 'H3', 'H3b', 'H4', 'H5', 'H6', 'H7', 'H7max', 'H8', 'H9', 'H10', 'H11', 'H12', 'H13', 'H14', 'H15', 'H16', 'H17', 'H17b', 'H18', 'H`
  - `04:50:16 checks-first: 0 FAIL on the skeleton, lenient: ['H1', 'H2', 'H3', 'H3b', 'H4', 'H5', 'H6', 'H7', 'H7max', 'H8', 'H9', 'H10', 'H11', 'H12', 'H13', 'H14', 'H15', 'H16', 'H17', 'H17b', 'H18', 'H`
- last turns:
  - `05:07:45 [package:seismic_calculations.xlsx] SAYS: Template headers differ from the step spec (`item/basis/value`). The step specification is explicit for this file, so I'll rebuild to it. First, let me check how build.py computed the erection cases and zone shears so my basis st`
  - `05:09:28 [package:seismic_calculations.xlsx] (empty turn)`
  - `05:12:10 [package:task.md] CALLS bash: {"command": "cat /tmp/ple_work/notes.md 2>/dev/null | tail -100; echo \"=== FACTS ===\"; ls -la /tmp/ple_work/ 2>/dev/null"} || CALLS bash: {"command": "ls -la /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/ /files`
  - `05:12:20 [package:task.md] CALLS bash: {"command": "cat /tmp/ple_work/pipeline.log; echo \"=== untouched ===\"; cat /tmp/ple_work/untouched.py"} || CALLS bash: {"command": "head -50 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/task.md"}`
  - `05:12:37 [package:task.md] CALLS bash: {"command": "cat /tmp/ple_work/contract.json; echo; ls -la /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/templates/; echo \"=== zip members ===\"; cd /filesystem/final_batch4__structural_task6_seismic_diaphragm_sh`
  - `05:14:53 [package:task.md] CALLS bash: {"command": "cd /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind && echo \"--- word counts (wc -w) ---\" && for f in task.md output/task.md output/design_record.json output/diaphragm_plan.dxf output/seismic_calculati`

### division-26-specifications__qs99kua_  (About an hour ago)
- phase: ?
- turns 0, calls {}, first write at turn None, reads since write 0
- **FLAG** STALL: no new turn for 83 min
- outputs: 0 /filesystem/final_batch4__electrical_task8_electrical_specs__blind/output/.keep
- recent errors:
- last turns:

### wind-diaphragm-shear__7crktxh_  (2 hours ago)
- phase: 05:14:05 package:design_basis.md: start, 5 min
- turns 152, calls {'write': 67, 'read': 114, 'run': 12}, first write at turn 1, reads since write 1
- outputs: 0 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/.keep; 13800 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/constraint_register.xlsx; 50685 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/submission.zip; 21921 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/lateral_schedule.xlsx; 7310 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/calculations.pdf; 15 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/design_basis.md; 75862 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/diaphragm_plan.dxf
- recent errors:
- last turns:
  - `05:14:43 [package:design_basis.md] CALLS bash: {"command": "python3 << 'EOF'\nimport json\nf=json.load(open('/tmp/ple_work/fem_all_results.json'))\nL2=f['L2']\nr=L2['W01']['reac']\nprint(type(r)); \nif isinstance(r,dict):\n    for k,v in list(r.items())[:8]: print(k, v)\nEOF"}`
  - `05:14:56 [package:design_basis.md] CALLS bash: {"command": "python3 << 'EOF'\nimport json\nf=json.load(open('/tmp/ple_work/fem_all_results.json'))\nL2=f['L2']\nbest_r={}; best_l={}\nfor sc,d in L2.items():\n    for ln,v in d['reac'].items():\n        if abs(v)>abs(best_r.get(ln,(`
  - `05:15:08 [package:design_basis.md] CALLS bash: {"command": "python3 << 'EOF'\nimport json\nf=json.load(open('/tmp/ple_work/fem_all_results.json'))\nL2=f['L2']\nprint('chosen_deck', f.get('chosen_deck'))\nprint('installed_cost', f.get('installed_cost'))\nprint('sections', f.get('s`
  - `05:15:17 [package:design_basis.md] CALLS bash: {"command": "python3 << 'EOF'\nimport json\nf=json.load(open('/tmp/ple_work/facts.json'))\nprint(json.dumps(f['scenarios'],indent=1)[:1800])\nprint(json.dumps(f['acceptance'],indent=1)[:900])\nprint(json.dumps(f['costs'],indent=1)[:9`
  - `05:15:26 [package:design_basis.md] CALLS bash: {"command": "python3 << 'EOF'\nimport json\nf=json.load(open('/tmp/ple_work/fem_all_results.json'))\nL2=f['L2']\nmxd=(0,None); mxy=(0,None)\nfor sc,d in L2.items():\n    if abs(d.get('dx',0))>abs(mxd[0]): mxd=(d['dx'],sc)\n    if abs`
  - `05:15:33 [package:design_basis.md] CALLS bash: {"command": "python3 -c \"\nimport json\ns=json.load(open('/tmp/ple_work/superseded.json')); print(json.dumps(s,indent=1)[:1200])\nd=json.load(open('/tmp/ple_work/doc_index.json')); print(json.dumps(d,indent=1)[:1200])\n\""}`

### foundation-strategy__useczsg_  (2 hours ago)
- phase: 05:09:45 verify0: start, 18 min
- turns 182, calls {'read': 125, 'write': 105, 'run': 21}, first write at turn 1, reads since write 0
- outputs: 0 /filesystem/dc_structural__foundation_strategy__blind/output/.keep; 5618 /filesystem/dc_structural__foundation_strategy__blind/output/constraint_register.xlsx; 8600 /filesystem/dc_structural__foundation_strategy__blind/output/foundation_schedule.xlsx; 207 /filesystem/dc_structural__foundation_strategy__blind/output/ground_improvement_plan.json; 24089 /filesystem/dc_structural__foundation_strategy__blind/output/submission.zip; 14900 /filesystem/dc_structural__foundation_strategy__blind/output/foundation_feasibility_matrix.md; 21369 /filesystem/dc_structural__foundation_strategy__blind/output/foundation_geometry.json; 14331 /filesystem/dc_structural__foundation_strategy__blind/output/design_basis.md
- recent errors:
  - `04:23:56 checks-first: 92 FAIL on the skeleton, lenient: ['REG.H1', 'REG.H2', 'REG.H3', 'REG.H4', 'REG.H5', 'REG.H6', 'REG.H7', 'REG.H8', 'REG.H9', 'REG.H10', 'REG.H11', 'REG.H12', 'REG.H13', 'REG.H14`
  - `04:24:57 checks-first: 111 FAIL on the skeleton, lenient: []`
  - `05:09:43 best: 77 defect(s), 83496 bytes after round0 (fewer defects), snapshot kept`
- last turns:
  - `05:07:48 [package:design_basis.md] CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind/output && grep -n \"%d\\|%.2f\\|TODO\\|TBD\" design_basis.md; head -20 design_basis.md"}`
  - `05:08:10 [package:design_basis.md] CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind/output && python3 - <<'EOF'\ns=open('design_basis.md').read()\ns=s.replace(\"worst attempted qg at CR-P1 = %d psf\",\"worst attempted qg at CR-P1 = 41,881 psf\")\n`
  - `05:10:11 [verify0] CALLS bash: {"command": "cat /tmp/ple_work/notes.md 2>/dev/null | head -150"} || CALLS bash: {"command": "ls -la /tmp/ple_work/ /filesystem/dc_structural__foundation_strategy__blind/ /filesystem/dc_structural__foundation_strategy__blind/output/ 2>/dev/null"}`
  - `05:12:36 [verify0] (empty turn)`
  - `05:13:33 [verify0] CALLS read_file: {"path": "/tmp/ple_work/checks.py"} || CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind/output && unzip -l submission.zip && echo ---- && python3 -c \"\nimport json\ng=json.load(open('foundation_geometry.json'))`
  - `05:15:06 [verify0] CALLS bash: {"command": "cd /tmp/ple_work && grep -n \"def check\\b\\|def check(\\|def check_read\\|def cell\\|def write_register\\|def requirements\\|RESERVE\\|reserve\" plekit.py | head -30 && sed -n \"/def check(/,/^def /p\" plekit.py | head -80"} || CALLS b`

### seismic-diaphragm-shear__yhwyczm_  (2 hours ago)
- phase: 03:14:42 packed 6 file(s) into /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/submission.zip
- turns 121, calls {'read': 78, 'write': 54, 'run': 14}, first write at turn 1, reads since write 0
- outputs: 0 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/.keep; 6090 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/task.md; 9656 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/constraint_register.xlsx; 12647 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/seismic_calculations.xlsx; 8919 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/design_record.json; 41507 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/submission.zip; 9473 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/design_basis.md; 71587 /filesystem/final_batch4__structural_task6_seismic_diaphragm_shear__blind/output/diaphragm_plan.dxf
- recent errors:
- last turns:
  - `05:13:13 [deliver] CALLS bash: {"command": "cd /tmp/ple_work && python3 - <<'EOF'\ns=open('build.py').read()\n# brace demand: erection cantilever braced at 20 ft: F = coef_erc x q x H^2/(2 h_brace) x spacing\ns=s.replace('brace_dem = ERC * FP_PLF * 20.0 / 1000.0     # 20 ft spaci`
  - `05:13:26 [deliver] CALLS bash: {"command": "cd /tmp/ple_work && python3 - <<'EOF'\ne=open('emit.py').read()\ne=e.replace(\"| H4 | Deck pattern capacity every zone | min margin P1 zone: 333 vs 331.6 plf; all zones sized | phi Sn >= v_design | PASS | BDS-2026-DT Table 4, phi=0.60 |`
  - `05:13:50 [deliver] CALLS bash: {"command": "cd /tmp/ple_work && python3 - <<'EOF'\ne=open('emit.py').read()\ne=e.replace('txt(-66, -66, \"REV  A   2026-11-XX   Delegated lateral design - first issue: SFRS intermediate precast shear wall, R=5, Omega0=2.0, Cd=4.5\", \"TITLE\", 4.5)`
  - `05:14:24 [deliver] CALLS bash: {"command": "cd /tmp/ple_work && python3 - <<'EOF'\ns=open('build.py').read()\ns=s.replace(\"res = dict(basis=\",\n\"\"\"WPX_ER = {d: wpx_case(d, \"base\", \"erection\") / (KDIAPH_COEF * ERC) for d in \"XY\"}\nFPX_ER = {d: wpx_case(d, \"base\", \"er`
  - `05:14:42 [deliver] CALLS bash: {"command": "cd /tmp/ple_work && python3 - <<'EOF'\ne=open('emit.py').read()\ne=e.replace(''' (\"Erection-stage wall cantilever on raking braces\", \"ERC-07\", \"S2/S4\", \"brace 12 kip at 20 ft spacing\", \"unfastened panels (S11/S12)\", \"hard\"),`
  - `05:15:06 [deliver] CALLS write_file: {"path": "/tmp/ple_work/notes.md", "content": "# Task 6 \u2014 Building B seismic diaphragm shears + shear wall loads (blind) \u2014 FINAL NOTES\n\nDeliverables (all validated, 69/69 self-checks PASS):\n/filesystem/final_batch4__structural_tas`

### wind-diaphragm-shear__azawkbb_  (3 hours ago)
- phase: 04:54:14 gate-fix: start, 36 min
- turns 164, calls {'write': 54, 'read': 121, 'run': 11}, first write at turn 1, reads since write 5
- outputs: 0 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/.keep; 12299 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/constraint_register.xlsx; 68121 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/submission.zip; 23215 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/lateral_schedule.xlsx; 28479 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/calculations.pdf; 9024 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/design_basis.md; 64353 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/diaphragm_plan.dxf
- recent errors:
  - `04:54:05 best: 2 defect(s), 193192 bytes after deliver (fewer defects), snapshot kept`
  - `04:54:14 gate: ["[CHECK] /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/constraint_register.xlsx: 20 placeholder cell(s)/line(s), counted as missing by graders: ['Regist`
  - `04:54:14 gate-fix: start, 36 min`
- last turns:
  - `05:13:49 [gate-fix] CALLS bash: {"command": "cd /tmp/ple_work && timeout 1500 python3 a2_run.py 2>&1 | tail -30", "timeout_sec": 1500}`
  - `05:14:38 [gate-fix] CALLS bash: {"command": "cd /tmp/ple_work && python3 - <<'EOF'\nimport json\nR=json.load(open('a2_results.json'))\nbad=[p for p in R['panels'] if not p.get('base_ok')]\nprint('B1 violations:', [(p['panel'],round(p['V_asd_kips'],2),p['base_cap']) for p in bad])`
  - `05:14:41 [gate-fix] CALLS bash: {"command": "cd /tmp/ple_work && head -40 build_deliverables.py; echo ...; tail -25 build_deliverables.py"}`
  - `05:14:50 [gate-fix] CALLS bash: {"command": "cd /tmp/ple_work && python3 -c \"\nimport json; R=json.load(open('a2_results.json'))\nprint('chords keys:', list(R['chords'].keys())[:3], type(R['chords']))\nimport pprint; pprint.pprint(R['chords'] if not isinstance(R['chords'],dict) `
  - `05:15:10 [gate-fix] CALLS bash: {"command": "cd /tmp/ple_work && grep -n \"chord_sel\\|ch_sel\\|json.dump\\|out = \\|out\\[\" a2_run.py | head; sed -n \"$(grep -n 'json.dump' a2_run.py | cut -d: -f1 | head -1),+8p\" a2_run.py"}`
  - `05:15:12 [gate-fix] CALLS bash: {"command": "cd /tmp/ple_work && sed -n \"$(($(grep -n 'json.dump' a2_run.py | cut -d: -f1 | head -1)-10)),$(grep -n 'json.dump' a2_run.py | cut -d: -f1 | head -1)p\" a2_run.py"}`

### foundation-strategy__rt67ar5_  (3 hours ago)
- phase: 04:47:14 gate-fix: start, 42 min
- turns 153, calls {'write': 59, 'read': 96, 'run': 15}, first write at turn 1, reads since write 1
- outputs: 0 /filesystem/dc_structural__foundation_strategy__blind/output/.keep; 10295 /filesystem/dc_structural__foundation_strategy__blind/output/constraint_register.xlsx; 8716 /filesystem/dc_structural__foundation_strategy__blind/output/foundation_schedule.xlsx; 806 /filesystem/dc_structural__foundation_strategy__blind/output/ground_improvement_plan.json; 29939 /filesystem/dc_structural__foundation_strategy__blind/output/submission.zip; 9547 /filesystem/dc_structural__foundation_strategy__blind/output/foundation_feasibility_matrix.md; 21227 /filesystem/dc_structural__foundation_strategy__blind/output/foundation_geometry.json; 17796 /filesystem/dc_structural__foundation_strategy__blind/output/design_basis.md
- recent errors:
  - `04:47:03 best: 1 defect(s), 87986 bytes after deliver (fewer defects), snapshot kept`
  - `04:47:14 gate: ['[CHECK] register /filesystem/dc_structural__foundation_strategy__blind/output/constraint_register.xlsx: 2 of 42 rows break the one-requirement-per-row rule or lack a source (5%; grade`
  - `04:47:14 gate-fix: start, 42 min`
- last turns:
  - `05:08:32 [gate-fix] CALLS bash: {"command": "cd /tmp/ple_work && sed -n 141,168p build.py; grep -n \"reinforcement_ratio\\|rho\\b\" out.py | head -8; grep -n -i \"presumptive\" out/x/design_basis.md 2>/dev/null || python3 -c \"\nimport zipfile,re\nz=zipfile.ZipFile('/filesystem/d`
  - `05:10:17 [gate-fix] CALLS bash: {"command": "cd /tmp/ple_work && grep -n \"2-4.5.2\\|2-4.6 \" \"dumps/project__criteria__UFC_3-220-01_Geotechnical_Engineering_2012_c3.pdf.txt\" | head -4; grep -n \"presumptive\\|2-4.6\" out.py | head -8"}`
  - `05:11:55 [gate-fix] CALLS bash: {"command": "cd /tmp/ple_work && python3 - <<'EOF'\nsrc = open('out.py').read()\n# correct clause for the presumptive prohibition: UFC 3-220-01 2-4.5.2 deletes IBC 1806.2\nsrc = src.replace(\"2-4.7.7 (1808.8.7) for thick-footing reinforcement, 2-4.`
  - `05:12:03 [gate-fix] CALLS bash: {"command": "cd /tmp/ple_work && python3 - <<'EOF'\nc = open('checks.py').read()\nc = c.replace(\n\"check('H39', [Value(abs(REC[(p, t)]['settlement_in'] - _imp_s(p, t)[0][0]) / max(_imp_s(p, t)[0], 1e-9),\",\n\"check('H39', [Value(abs(REC[(p, t)]['`
  - `05:12:40 [gate-fix] CALLS bash: {"command": "cd /tmp/ple_work && timeout 300 python3 checks.py 2>&1 | grep -E \"FAIL|Traceback|Error|UNBOUND\" | head; echo ===TAIL; timeout 300 python3 checks.py 2>&1 | tail -4; echo; timeout 300 python3 checks.py 2>&1 | grep -c PASS"}`
  - `05:12:50 [gate-fix] CALLS bash: {"command": "cd /tmp/ple_work && python3 - <<'EOF'\nc = open('checks.py').read()\nold = \"\"\"check('H31', [Value(geo['pads'][p]['dewatering_days'] / _dw_days(p)\n                    if abs(geo['pads'][p]['dewatering_days'] - _dw_days(p)) < 1e-6 el`
