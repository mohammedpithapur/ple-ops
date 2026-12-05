# Live tasks — 2026-12-05T04:18Z

9 task container(s) running. Finished since watcher start: mv-conveyance-study__wrofdd9_ @04:18, heat-rejection-life-cycle-cost__rkgz2x4_ @04:18, wind-diaphragm-shear__ul4crp8_ @04:18, frame-extension-method__sbzahvq_ @04:18, lv-cable-sizing__4ildq8t_ @04:18, data-hall-mep-routing__gcdj33w_ @04:18

### emergency-spillway-check__3mtj7ql_  (3 minutes ago)
- phase: 04:16:40 recon: start, 26 min
- turns 15, calls {'read': 13, 'write': 2, 'run': 3}, first write at turn 3, reads since write 0
- outputs: none
- recent errors:
- last turns:
  - `04:18:05 [recon] CALLS bash: {"command": "cd /tmp/ple_work && python3 -c \"\nimport openpyxl\nwb = openpyxl.load_workbook('/filesystem/Design-Drafting/Phase 3/DSR_Ph3_QAQC_Checklist.xlsx', data_only=True)\nfor ws in wb.worksheets:\n    print('=== SHEET:', ws.title)\n    for row i`
  - `04:18:09 [recon] SAYS: QA/QC checklist fully initialled with no open items. Now the Phase 2 comments and FCD acceptance letter. || CALLS bash: {"command": "pdftotext -layout \"/filesystem/Correspondence/Agency/CC-PW_Ph2_Comments_1st_2nd.pdf\" /tmp/ple_work/Ph2_comments.txt && wc `
  - `04:18:16 [recon] CALLS bash: {"command": "pdftotext -layout \"/filesystem/Correspondence/Agency/CC-PW_1stReview_Comments_10092026.pdf\" /tmp/ple_work/CC_PW_1stReview.txt && wc -l /tmp/ple_work/CC_PW_1stReview.txt && grep -n -i \"G-4\\|spillway\\|freeboard\\|weir\\|apron\\|Dale\" `
  - `04:18:19 [recon] SAYS: Found Dale's comment G-4. Let me read the full review comment letter. || CALLS bash: {"command": "cat /tmp/ple_work/CC_PW_1stReview.txt", "timeout_sec": 30}`
  - `04:18:26 [recon] SAYS: Now let me examine the hydrology and storm drain worksheets for spillway/overflow discharge data. || CALLS bash: {"command": "cd /tmp/ple_work && python3 -c \"\nimport openpyxl\nfor f in ['/filesystem/Reports-Studies/DSR_Ph3_Hydrology_Worksheet.xlsx','/file`
  - `04:18:31 [recon] CALLS bash: {"command": "cd /tmp/ple_work && python3 -c \"\nimport openpyxl\nwb = openpyxl.load_workbook('/filesystem/Reports-Studies/DSR_Ph3_Hydrology_Worksheet.xlsx', data_only=True)\nfor ws in wb.worksheets:\n    print('=== SHEET:', ws.title)\n    for row in w`

### frame-extension-method__49zwush_  (3 minutes ago)
- phase: 04:15:26 recon: start, 26 min
- turns 10, calls {'read': 12, 'write': 1}, first write at turn 10, reads since write 0
- outputs: 0 /filesystem/field_eng__constructability_4d__blind/output/.keep; 65 /filesystem/field_eng__constructability_4d__blind/output/stability_check.csv; 122 /filesystem/field_eng__constructability_4d__blind/output/construction_sequence.csv; 1022 /filesystem/field_eng__constructability_4d__blind/output/submission.zip; 14 /filesystem/field_eng__constructability_4d__blind/output/method_note.md; 3 /filesystem/field_eng__constructability_4d__blind/output/temporary_works.json; 51 /filesystem/field_eng__constructability_4d__blind/output/constraint_register.csv; 117 /filesystem/field_eng__constructability_4d__blind/output/occupancy_report.csv
- recent errors:
- last turns:
  - `04:16:46 [recon] CALLS bash: {"command": "cd /filesystem/field_eng__constructability_4d__blind && for f in site/crane_chart.csv site/crane_standing_positions.csv site/overhead_services.csv site/existing_occupation.csv site/power_line_clearance_table_A.csv; do echo \"=== $f ===\";`
  - `04:16:50 [recon] CALLS bash: {"command": "cd /filesystem/field_eng__constructability_4d__blind && for f in programme/activity_list.csv programme/zone_work_schedule.csv programme/precedence_index.csv programme/SUPERSEDED_baseline_programme_revA.csv; do echo \"=== $f ===\"; cat \"$`
  - `04:17:00 [recon] CALLS read_file: {"path": "/filesystem/field_eng__constructability_4d__blind/programme/zone_work_schedule.csv"}`
  - `04:17:06 [recon] CALLS bash: {"command": "cd /filesystem/field_eng__constructability_4d__blind && for f in model/storey_schedule.csv model/zone_schedule.csv model/slab_schedule.csv model/grid_schedule.csv model/column_schedule.csv; do echo \"=== $f ===\"; cat \"$f\"; done", "time`
  - `04:17:09 [recon] CALLS bash: {"command": "cd /filesystem/field_eng__constructability_4d__blind && for f in rules/29_CFR_1926_450_definitions.md rules/29_CFR_1926_703.md rules/29_CFR_1926_250.md rules/29_CFR_1926_1408.md rules/29_CFR_1926_34.md rules/TWP-09_rev_B_SUPERSEDED.md; do`
  - `04:17:14 [recon] CALLS bash: {"command": "cd /filesystem/field_eng__constructability_4d__blind/output && for f in *; do echo \"=== $f ===\"; head -20 \"$f\"; echo; done 2>/dev/null | head -120", "timeout_sec": 30} || CALLS read_file: {"path": "/filesystem/field_eng__constructabil`

### heat-rejection-life-cycle-cost__cpswy9v_  (3 minutes ago)
- phase: 04:15:30 recon: start, 26 min
- turns 17, calls {'read': 16, 'write': 2}, first write at turn 3, reads since write 0
- outputs: 0 /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind/output/.keep; 15265 /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind/output/CT_SCHEDULE_P.dxf; 8632 /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind/output/submission.zip; 4784 /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind/output/CT_CALC_P.xlsx; 49 /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind/output/constraint_register.csv; 15 /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind/output/design_basis.md
- recent errors:
- last turns:
  - `04:17:05 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind && python3 -c \"\nimport openpyxl\nwb = openpyxl.load_workbook('economics/NISTIR85-3273-40 - V2.xlsx', data_only=True)\nprint('sheets:', wb.sheetnames)\nfor ws in wb.workshe`
  - `04:17:18 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind && python3 -c \"\nimport openpyxl\nwb = openpyxl.load_workbook('economics/NISTIR85-3273-40 - V2.xlsx', data_only=True)\nfor name in ['UPV - DOE','UPV - OMB','Indices - Non-E`
  - `04:17:23 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind && python3 -c \"\nimport openpyxl\nwb = openpyxl.load_workbook('economics/NISTIR85-3273-40 - V2.xlsx', data_only=True)\nfor name in wb.sheetnames:\n    ws = wb[name]\n    pr`
  - `04:17:43 [recon] SAYS: Let me look at the UPV sheets compactly and read the site correspondence. || CALLS bash: {"command": "cd /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind && python3 -c \"\nimport openpyxl\nwb = openpyxl.load_workbook('economics/NISTIR85-3273-40`
  - `04:18:21 [recon] SAYS: Now the site correspondence and treatment memo: || CALLS bash: {"command": "cd /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind && ls site correspondence && echo \"---\" && python3 -c \"\nimport docx\nfor f in ['site/PW-LTR-014_Reclaimed_Water_`
  - `04:18:26 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind && python3 -c \"\nimport docx\nfor f in ['site/PW-LTR-019_Amendment_1_ANNEX_Allocation.docx','site/UT-01_Electric_Service_Rate_Confirmation.docx','site/WT-01_Water_Treatment`

### lv-cable-sizing__noqszh6_  (3 minutes ago)
- phase: 04:15:28 recon: start, 26 min
- turns 21, calls {'read': 24, 'write': 4, 'run': 3}, first write at turn 3, reads since write 0
- outputs: 0 /filesystem/electrical__lv_cable_sizing__blind/output/.keep; 4784 /filesystem/electrical__lv_cable_sizing__blind/output/constraint_register.xlsx; 5890 /filesystem/electrical__lv_cable_sizing__blind/output/calc_book.xlsx; 14030 /filesystem/electrical__lv_cable_sizing__blind/output/submission.zip; 15265 /filesystem/electrical__lv_cable_sizing__blind/output/E-621_wire_schedule.dxf; 293 /filesystem/electrical__lv_cable_sizing__blind/output/wire_schedule.csv; 15 /filesystem/electrical__lv_cable_sizing__blind/output/design_basis.md
- recent errors:
- last turns:
  - `04:18:01 [recon] CALLS bash: {"command": "cd /tmp/ple_work/extracted && grep -n -i \"3-6.3.1\\|3-6.3.2\\|3-2.1\\b\" UFC_3-520-01_Interior_Electrical_Systems_2025-01-16.txt | head -30", "timeout_sec": 30} || CALLS bash: {"command": "cd /tmp/ple_work && python3 -c \"\nimport ezdxf\`
  - `04:18:07 [recon] CALLS bash: {"command": "cd /tmp/ple_work/extracted && sed -n '529,560p' UFC_3-520-01_Interior_Electrical_Systems_2025-01-16.txt && echo -------- && sed -n '1518,1620p' UFC_3-520-01_Interior_Electrical_Systems_2025-01-16.txt", "timeout_sec": 30} || CALLS bash: {"`
  - `04:18:15 [recon] CALLS bash: {"command": "cd /tmp/ple_work && python3 -c \"\nimport ezdxf\ndoc = ezdxf.readfile('/filesystem/electrical__lv_cable_sizing__blind/project/drawings/G-001_code_of_record_and_general_notes.dxf')\nmsp = doc.modelspace()\nfor e in msp:\n    if e.dxftype =`
  - `04:18:19 [recon] CALLS bash: {"command": "cd /tmp/ple_work && python3 -c \"\nimport ezdxf\ndoc = ezdxf.readfile('/filesystem/electrical__lv_cable_sizing__blind/project/drawings/G-001_code_of_record_and_general_notes.dxf')\nmsp = doc.modelspace()\nents = list(msp)\nprint(len(ents)`
  - `04:18:26 [recon] CALLS bash: {"command": "cd /tmp/ple_work && python3 -c \"\nimport ezdxf\ndoc = ezdxf.readfile('/filesystem/electrical__lv_cable_sizing__blind/project/drawings/G-001_code_of_record_and_general_notes.dxf')\nfor e in doc.modelspace():\n    if e.dxftype == 'TEXT':\n`
  - `04:18:36 [recon] CALLS bash: {"command": "cd /tmp/ple_work && python3 -c \"\nimport ezdxf\ndoc = ezdxf.readfile('/filesystem/electrical__lv_cable_sizing__blind/project/drawings/G-001_code_of_record_and_general_notes.dxf')\nfor e in doc.modelspace():\n    try: t = e.dxftype()\n   `

### fire-test-validation-memo__97s2q3e_  (3 minutes ago)
- phase: 04:15:24 recon: start, 26 min
- turns 18, calls {'write': 8, 'read': 22, 'run': 3}, first write at turn 1, reads since write 0
- outputs: none
- recent errors:
- last turns:
  - `04:17:46 [recon] CALLS bash: {"command": "ls /tmp/ple_work/ | grep -i -E \"checklist|peer\"; wc -l /tmp/ple_work/CFDME_Validation_Procedure_rev2.txt", "timeout_sec": 20} || CALLS bash: {"command": "cd /tmp/ple_work && sed -n '1,120p' CFDME_Validation_Procedure_rev2.txt", "timeout`
  - `04:17:51 [recon] CALLS bash: {"command": "cd /tmp/ple_work && sed -n '120,192p' CFDME_QA_Verification_Standard_rev3.txt 2>/dev/null; sed -n '120,192p' CFDME_Validation_Procedure_rev2.txt", "timeout_sec": 20}`
  - `04:18:22 [recon] CALLS bash: {"command": "cd /tmp/ple_work && ls | grep -i checklist; cat CFDME-2025-041_peer_review_checklist.txt 2>/dev/null | head -120", "timeout_sec": 20} || CALLS bash: {"command": "cd /tmp/ple_work && sed -n '1,110p' CFDME_QA_Verification_Standard_rev3.txt"`
  - `04:18:26 [recon] CALLS bash: {"command": "cd /tmp/ple_work && libreoffice --headless --convert-to txt --outdir /tmp/ple_work \"/app/files/Projects/CFDME-2025-041_Ocotillo_WUI/Reviews/CFDME-2025-041_peer_review_checklist.docx\" 2>&1 | tail -1; ls -la CFDME-2025-041_peer_review_che`
  - `04:18:31 [recon] CALLS bash: {"command": "cd /app/files/Projects/CFDME-2025-041_Ocotillo_WUI/Reviews && ls -la && file CFDME-2025-041_peer_review_checklist.docx; head -c 400 CFDME-2025-041_peer_review_checklist.docx | xxd | head -5", "timeout_sec": 20}`
  - `04:18:38 [recon] CALLS bash: {"command": "find /app/files -iname \"*checklist*\" -o -iname \"*review*\" | sort; echo ---; find /app/files/Firm/QA -type f | sort", "timeout_sec": 20}`

### foundation-strategy__samfrpu_  (3 minutes ago)
- phase: 04:15:24 recon: start, 26 min
- turns 27, calls {'read': 22, 'write': 5}, first write at turn 5, reads since write 0
- outputs: 0 /filesystem/dc_structural__foundation_strategy__blind/output/.keep; 5647 /filesystem/dc_structural__foundation_strategy__blind/output/constraint_register.xlsx; 4783 /filesystem/dc_structural__foundation_strategy__blind/output/foundation_schedule.xlsx; 3 /filesystem/dc_structural__foundation_strategy__blind/output/ground_improvement_plan.json; 10059 /filesystem/dc_structural__foundation_strategy__blind/output/submission.zip; 32 /filesystem/dc_structural__foundation_strategy__blind/output/foundation_feasibility_matrix.md; 3 /filesystem/dc_structural__foundation_strategy__blind/output/foundation_geometry.json; 15 /filesystem/dc_structural__foundation_strategy__blind/output/design_basis.md
- recent errors:
- last turns:
  - `04:17:57 [recon] CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind/project/structural && python3 -c \"\nimport docx\nd = docx.Document('AV-CR-2604_load_combination_memo.docx')\nfor i,p in enumerate(d.paragraphs):\n    if p.text.strip(): print(f'[{i`
  - `04:18:17 [recon] CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind/project/geotech/lab && python3 -c \"\nimport openpyxl\nwb = openpyxl.load_workbook('AV-CR-2604_laboratory_test_summary.xlsx', data_only=True)\nfor ws in wb.worksheets:\n    print('=`
  - `04:18:22 [recon] CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind/project/civil && python3 -c \"\nimport pdfplumber\nwith pdfplumber.open('AV-CR-2604_grading_and_groundwater_record.pdf') as pdf:\n    print('pages:', len(pdf.pages))\n    for p in p`
  - `04:18:28 [recon] CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind/project/cost && python3 -c \"\nimport openpyxl\nwb = openpyxl.load_workbook('AV-CR-2604_bid_schedule_Rev1.xlsx', data_only=True)\nfor ws in wb.worksheets:\n    print('=== SHEET:', w`
  - `04:18:32 [recon] CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind/project/cost && python3 -c \"\nimport pdfplumber\nwith pdfplumber.open('Kettleridge_Ground_Systems_budget_proposal.pdf') as pdf:\n    print(pdf.pages[0].extract_text())\n\"", "timeo`
  - `04:18:38 [recon] CALLS read_file: {"path": "/filesystem/dc_structural__foundation_strategy__blind/project/owner/AV-CR-2604_BIM_parameter_standard.md"}`

### mv-conveyance-study__3otgag8_  (3 minutes ago)
- phase: 04:15:14 recon: start, 26 min
- turns 29, calls {'read': 21, 'write': 13, 'run': 1}, first write at turn 2, reads since write 0
- outputs: 0 /filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/.keep; 26 /filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/conveyance_study_report.md; 10574 /filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/conveyance_study.xlsx; 9299 /filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/submission.zip
- recent errors:
- last turns:
  - `04:18:06 [recon] SAYS: Site geometry captured. Now E-101 building plan and the file inventory. || CALLS bash: {"command": "cd /filesystem/final_batch4__electrical_task12_conveyance_study__blind && ls -R . | head -120", "timeout_sec": 20} || CALLS bash: {"command": "cd /filesystem`
  - `04:18:11 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__electrical_task12_conveyance_study__blind && sed -i \"s/E-101_MB-1_Electrical_Plan_Rev2.dxf/E-101_MB-1_Level1_Electrical_Plan_Rev2.dxf/\" /tmp/ple_work/e101_dump.py 2>/dev/null; cat > /tmp/ple_work/e101_dump.p`
  - `04:18:17 [recon] CALLS read_file: {"path": "/tmp/ple_work/rfp.txt"}`
  - `04:18:21 [recon] CALLS bash: {"command": "sed -n '214,260p' /tmp/ple_work/rfp.txt; grep -n \"Page\" /tmp/ple_work/rfp.txt | tail -5; wc -l /tmp/ple_work/rfp.txt", "timeout_sec": 20}`
  - `04:18:32 [recon] SAYS: RFP complete. Now inventorying 50_cost and dumping key documents in parallel. || CALLS bash: {"command": "cd /filesystem/final_batch4__electrical_task12_conveyance_study__blind && ls 50_cost/ 50_cost/wage_determinations/ && ls 40_electrical_data/overhead 40`
  - `04:18:35 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__electrical_task12_conveyance_study__blind && pdftotext -layout \"40_electrical_data/cable/TD-15AL-133_Cable_Data_Sheet.pdf\" /tmp/ple_work/cable_data.txt && pdftotext -layout \"40_electrical_data/cable/SUB-33_`

### wind-diaphragm-shear__rydue3c_  (3 minutes ago)
- phase: 04:14:59 recon: start, 26 min
- turns 23, calls {'read': 28, 'write': 1, 'run': 3}, first write at turn 8, reads since write 0
- outputs: 0 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/.keep; 5034 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/constraint_register.xlsx; 19306 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/submission.zip; 9596 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/lateral_schedule.xlsx; 15 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/design_basis.md; 36647 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/diaphragm_plan.dxf
- recent errors:
- last turns:
  - `04:17:33 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind && sed -n '120,259p' /tmp/ple_work/criteria.txt"}`
  - `04:18:12 [recon] SAYS: I now have the full criteria. Let me read the wind study in detail. || CALLS bash: {"command": "cd /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind && sed -n '1,200p' /tmp/ple_work/wind.txt"}`
  - `04:18:15 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind && python3 -c \"\nimport csv\nrows = list(csv.DictReader(open('project/40_wind/WT-2026-07_Cp_by_azimuth.csv')))\nazs = sorted(set(r['azimuth_deg'] for r in rows))\n`
  - `04:18:24 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind && python3 << 'EOF'\nimport ifcopenshell\nm = ifcopenshell.open('project/20_survey/NDDC-A2_Federated_Model_2026.ifc')\nprint('schema', m.schema)\nprint('total entit`
  - `04:18:27 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind && python3 << 'EOF'\nimport ifcopenshell\nm = ifcopenshell.open('project/20_survey/NDDC-A2_Federated_Model_2026.ifc')\nfor t in ['IfcProject','IfcSite','IfcBuilding`
  - `04:18:38 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind && python3 << 'EOF'\nimport ifcopenshell, numpy as np\nm = ifcopenshell.open('project/20_survey/NDDC-A2_Federated_Model_2026.ifc')\nwalls = m.by_type('IfcWall')\nfo`

### data-hall-mep-routing__eucad5v_  (3 minutes ago)
- phase: 04:14:57 recon: start, 26 min
- turns 19, calls {'read': 6, 'write': 16}, first write at turn 2, reads since write 0
- outputs: 536 /app/files/dc_model__hall_seed000_d000__mep_routing/output/solution.py; 536 /filesystem/dc_model__hall_seed000_d000__mep_routing/output/solution.py
- recent errors:
- last turns:
  - `04:17:39 [recon] SAYS: A-301 is a section with levels. Let me systematically list all filled rectangles in each sheet to find racks, columns, CRAHs, PDUs. || CALLS bash: {"command": "cd /app/files/dc_model__hall_seed000_d000__mep_routing && python3 /tmp/ple_work/drawkit.py shapes`
  - `04:17:45 [recon] CALLS bash: {"command": "cd /app/files/dc_model__hall_seed000_d000__mep_routing && python3 -c \"\nimport subprocess,json,collections\nfor c in ['111111','141414','4a4a4a','4c4c4c','d2d2d2','dfe5ee','eaf2fb','fdeeee','1e2a3a','d8dce1','bac1cc','8d949f']:\n    out=`
  - `04:17:59 [recon] SAYS: Racks might be outlined, not filled. Let me examine the grid lines and check pixel colors directly in the plan region. || CALLS bash: {"command": "cd /app/files/dc_model__hall_seed000_d000__mep_routing && python3 /tmp/ple_work/drawkit.py shapes input/A-101.`
  - `04:18:07 [recon] CALLS bash: {"command": "cd /app/files/dc_model__hall_seed000_d000__mep_routing && python3 /tmp/ple_work/drawkit.py ascii input/A-101.png --box 440 180 1330 520 --width 170 --height 40 2>&1 | head -45"}`
  - `04:18:16 [recon] CALLS bash: {"command": "cd /app/files/dc_model__hall_seed000_d000__mep_routing && python3 /tmp/ple_work/drawkit.py ascii input/A-101.png --box 0 0 1600 560 --width 200 --height 34 2>&1 | head -38"}`
  - `04:18:25 [recon] CALLS bash: {"command": "cd /app/files/dc_model__hall_seed000_d000__mep_routing && for s in A-601 A-602 M-101 E-101 F-101; do echo \"##### $s\"; python3 /tmp/ple_work/drawkit.py ascii input/$s.png --width 190 --height 52 2>&1 | head -56; done"}`
