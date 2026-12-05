# Live tasks — 2026-12-05T07:38Z

9 task container(s) running. Finished since watcher start: mv-conveyance-study__wrofdd9_ @04:18, heat-rejection-life-cycle-cost__rkgz2x4_ @04:18, wind-diaphragm-shear__ul4crp8_ @04:18, frame-extension-method__sbzahvq_ @04:18, lv-cable-sizing__4ildq8t_ @04:18, data-hall-mep-routing__gcdj33w_ @04:18, emergency-spillway-check__3mtj7ql_ @04:39, fire-test-validation-memo__97s2q3e_ @04:54, wind-diaphragm-shear__rydue3c_ @06:37, mv-conveyance-study__3otgag8_ @07:02, data-hall-mep-routing__eucad5v_ @07:02, lv-cable-sizing__noqszh6_ @07:07, frame-extension-method__49zwush_ @07:12, heat-rejection-life-cycle-cost__cpswy9v_ @07:12, foundation-strategy__samfrpu_ @07:12, emergency-spillway-check__fncevva_ @07:33

### lv-cable-sizing__7gyqusa_  (25 minutes ago)
- phase: 07:38:04 recon+1: same conversation, 4 min
- turns 72, calls {'read': 52, 'run': 18, 'write': 8}, first write at turn 64, reads since write 0
- outputs: 0 /filesystem/electrical__lv_cable_sizing__blind/output/.keep; 4784 /filesystem/electrical__lv_cable_sizing__blind/output/constraint_register.xlsx; 5890 /filesystem/electrical__lv_cable_sizing__blind/output/calc_book.xlsx; 14030 /filesystem/electrical__lv_cable_sizing__blind/output/submission.zip; 15267 /filesystem/electrical__lv_cable_sizing__blind/output/E-621_wire_schedule.dxf; 293 /filesystem/electrical__lv_cable_sizing__blind/output/wire_schedule.csv; 15 /filesystem/electrical__lv_cable_sizing__blind/output/design_basis.md
- recent errors:
- last turns:
  - `07:36:32 [recon] CALLS bash: {"command": "cat > /tmp/ple_work/build/build.py << 'EOF'\nimport sys, math, json, os, csv\nsys.path.insert(0,'/tmp/ple_work/build')\nfrom data import *\n\nSQRT3 = math.sqrt(3)\nTA_E = AMB['earth']          # 27.446 C earth ambient\nTA_ROOF = AMB['tray`
  - `07:36:39 [recon] CALLS bash: {"command": "cd /tmp/ple_work/build && sed -i 's/row\\[9\\].lower()/row[10].lower()/; s/inst = row\\[9\\]/inst = row[10]/; s/C_by_ckt\\[ckt\\]\\[9\\]/C_by_ckt[ckt][10]/' build.py && timeout 110 python3 build.py 2>&1 | tail -45", "timeout_sec": 120}`
  - `07:37:02 [recon] SAYS: Index errors — let me rewrite build.py with correct column indices. || CALLS bash: {"command": "cat > /tmp/ple_work/build/build.py << 'EOF'\nimport sys, math\nsys.path.insert(0,'/tmp/ple_work/build')\nfrom data import *\n\nSQRT3 = math.sqrt(3)\nTA_E = 27.44`
  - `07:37:33 [recon] CALLS bash: {"command": "cd /tmp/ple_work/build && python3 - << 'EOF'\nimport re\nsrc = open('build.py').read()\nsrc = src.replace(\"TERMS = None\" if \"TERMS\" in src else \"chosen={}\", \n\"TERMS={'T-1':6,'MSB-1':6,'MCC-1':6,'DP-2':6,'DP-3':6,'FP-1':4,'CH-1':4,`
  - `07:37:37 [recon] CALLS bash: {"command": "cd /tmp/ple_work/build && sed -n '78,95p' build.py", "timeout_sec": 30}`
  - `07:37:44 [recon] CALLS bash: {"command": "cd /tmp/ple_work/build && python3 - << 'EOF'\nsrc = open('build.py').read()\nsrc = src.replace(\"    dbpar = DB1 if ckt in ('SE-1','F-10') else DB2\\n                maxsets = 2 if ckt=='SE-1' else (1 if ckt=='F-10' else 6)\\n            `

### mv-conveyance-study__m7rp8n4_  (25 minutes ago)
- phase: 07:37:56 register: start, 24 min
- turns 77, calls {'write': 23, 'read': 62, 'run': 7}, first write at turn 1, reads since write 9
- outputs: 0 /filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/.keep; 6027 /filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/conveyance_study_report.md; 38749 /filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/conveyance_study.xlsx; 39597 /filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/submission.zip
- recent errors:
- last turns:
  - `07:32:55 [recon] SAYS: Deliverable is on disk and verified. Final brief: ## Submittal specification (verbatim) - Write `/filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/submission.zip` containing `conveyance_study.xlsx` and the report (`conveyance_study_`
  - `07:38:00 [register] CALLS bash: {"command": "pwd && ls -la && ls -la /filesystem/final_batch4__electrical_task12_conveyance_study__blind/ 2>/dev/null | head -60"} || CALLS bash: {"command": "ls -la /tmp/ple_work/ 2>/dev/null && echo \"---\" && cat /tmp/ple_work/doc_index.json 2>/`
  - `07:38:04 [register] CALLS read_file: {"path": "/filesystem/final_batch4__electrical_task12_conveyance_study__blind/task.md"} || CALLS bash: {"command": "head -c 3000 /tmp/ple_work/candidates.json; echo; echo \"---SUPERS---\"; cat /tmp/ple_work/superseded.json; echo \"---SKEL---\"`
  - `07:38:12 [register] CALLS read_file: {"path": "/tmp/ple_work/brief.md"} || CALLS read_file: {"path": "/tmp/ple_work/plekit.py"}`
  - `07:38:23 [register] SAYS: Now let me read the contract spec, the requirement scanner, and check the output folder and existing templates. || CALLS read_file: {"path": "/tmp/ple_work/contract.json"} || CALLS read_file: {"path": "/tmp/ple_work/reqscan.py"} || CALLS bash: {"command"`
  - `07:38:30 [register] SAYS: The output folder already has a workbook, report and zip. Let me inspect the existing workbook and analyze the candidates. || CALLS bash: {"command": "cd /tmp/ple_work && python3 -c \"\nimport openpyxl\nwb = openpyxl.load_workbook('/filesystem/final_batc`

### wind-diaphragm-shear__eks9pay_  (25 minutes ago)
- phase: 07:38:07 recon+1: same conversation, 4 min
- turns 75, calls {'read': 64, 'write': 11, 'run': 10}, first write at turn 11, reads since write 0
- outputs: 0 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/.keep; 5034 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/constraint_register.xlsx; 19306 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/submission.zip; 9596 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/lateral_schedule.xlsx; 15 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/design_basis.md; 36647 /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind/output/diaphragm_plan.dxf
- recent errors:
- last turns:
  - `07:37:14 [recon] CALLS bash: {"command": "cd /tmp/ple_work && for f in ahj.txt alta.txt contract.json knc.txt scan.txt topo.txt spec.txt t204.txt; do echo \"===== $f =====\"; cat $f; echo; done"}`
  - `07:37:23 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__structural_task5_wind_diaphragm_shear__blind && ls -laR . | head -100 && echo ====CRITERIA==== && head -c 3500 criteria.txt"}`
  - `07:37:29 [recon] SAYS: Existing outputs exist from a prior attempt (design_basis.md only 15 bytes — needs redo). Reading the full criteria and wind library next: || CALLS bash: {"command": "cd /tmp/ple_work && wc -l criteria.txt && sed -n '1,120p' criteria.txt"}`
  - `07:37:31 [recon] CALLS bash: {"command": "cd /tmp/ple_work && sed -n '120,200p' criteria.txt"}`
  - `07:37:37 [recon] CALLS bash: {"command": "cd /tmp/ple_work && sed -n '200,259p' criteria.txt"}`
  - `07:38:08 [recon] CALLS read_file: {"path": "/tmp/ple_work/notes.md"}`

### heat-rejection-life-cycle-cost__axkwwns_  (25 minutes ago)
- phase: 07:37:57 recon+1: same conversation, 4 min
- turns 113, calls {'read': 91, 'write': 10, 'run': 20}, first write at turn 2, reads since write 0
- outputs: 0 /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind/output/.keep; 15265 /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind/output/CT_SCHEDULE_P.dxf; 8631 /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind/output/submission.zip; 4784 /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind/output/CT_CALC_P.xlsx; 49 /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind/output/constraint_register.csv; 15 /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind/output/design_basis.md
- recent errors:
- last turns:
  - `07:34:08 [recon] SAYS: EC-01 basic design captured (3× CTX-0900-S, 2100 gpm, fixed 85°F, COC 3). Now the NIST economics factors — must read them exactly. || CALLS bash: {"command": "cd /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind && ls -la economics/ standards/ w`
  - `07:34:15 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind && cat economics/README_2025_Annual_Supplement.txt && python3 << 'EOF'\nimport openpyxl\nwb=openpyxl.load_workbook('economics/NISTIR85-3273-40 - V2.xlsx', read_only=True, da`
  - `07:34:41 [recon] SAYS: DOE discount rate 0.03 confirmed. No time to read every doc manually — my build script will extract values at runtime from the files. First, check which Python libraries exist. || CALLS bash: {"command": "python3 -c \"import openpyxl; print('openpyxl OK')\"`
  - `07:36:05 [recon] SAYS: All libraries available. Let me extract DC-02's actual three conflict clauses and design-condition paragraphs from the DOCX (my earlier text extraction missed the conflict list). || CALLS bash: {"command": "cd /filesystem/final_batch4__mechanical_task3_ct_h`
  - `07:36:24 [recon] CALLS bash: {"command": "cd /filesystem/final_batch4__mechanical_task3_ct_heat_lcc__blind && python3 << 'EOF'\nfrom docx import Document\nfor fn in ['specs/DC-02_Mechanical_Design_Criteria_Memorandum_Rev3.docx']:\n    d=Document(fn)\n    print('=== DC02 paras 12-`
  - `07:37:13 [recon] SAYS: I have all the methodology. Now writing the master build script — it reads live values from the project files and runs the full simulation, optimization, and deliverable writing. || CALLS bash: {"command": "mkdir -p /tmp/ple_work/build && cat > /tmp/ple_wor`

### data-hall-mep-routing__byyjqmh_  (25 minutes ago)
- phase: 07:23:44 build: start, 98 min
- turns 106, calls {'read': 28, 'write': 77, 'run': 8}, first write at turn 2, reads since write 0
- outputs: 536 /app/files/dc_model__hall_seed000_d000__mep_routing/output/solution.py; 3 /app/files/dc_model__hall_seed000_d000__mep_routing/output/reconciliation.json; 536 /filesystem/dc_model__hall_seed000_d000__mep_routing/output/solution.py; 3 /filesystem/dc_model__hall_seed000_d000__mep_routing/output/reconciliation.json
- recent errors:
- last turns:
  - `07:36:37 [build] SAYS: I now have a good picture of A-101. Let me quickly survey the other sheets, starting with A-301 (section — heights/elevations). || CALLS bash: {"command": "cd input && ls -la && python3 /tmp/ple_work/drawkit.py info A-301.png 2>&1 | head -20 && python3 /tmp`
  - `07:37:07 [build] CALLS bash: {"command": "cd input && python3 /tmp/ple_work/drawkit.py ascii A-301.png --width 160 --height 66 2>&1 | head -70"}`
  - `07:37:26 [build] CALLS bash: {"command": "cd input && python3 /tmp/ple_work/drawkit.py ascii A-301.png --box 440 200 1280 640 --width 140 --height 80 2>&1 | head -85"}`
  - `07:37:50 [build] SAYS: Let me look at the dimension callouts at the bottom of A-301 and the right-side elevation callouts. || CALLS bash: {"command": "cd input && python3 /tmp/ple_work/drawkit.py ascii A-301.png --box 140 740 1530 960 --width 230 --height 40 2>&1 | head -45"}`
  - `07:38:06 [build] SAYS: The dimension text is small. Let me find text blobs in the dimension area and try to read digits at high zoom. || CALLS bash: {"command": "cd input && cat > /tmp/ple_work/cc3.py <<'EOF'\nimport sys\nsys.path.insert(0,'/tmp/ple_work')\nfrom drawkit import lo`
  - `07:38:26 [build] SAYS: The coordinates were offset — real text rows are at y≈818-940. Let me see the section below the floor band and the dimension structure. || CALLS bash: {"command": "cd input && python3 /tmp/ple_work/drawkit.py ascii A-301.png --box 440 600 1280 1050 --width `

### frame-extension-method__tdnkj76_  (25 minutes ago)
- phase: 07:33:57 register: start, 28 min
- turns 61, calls {'read': 90, 'write': 12, 'run': 6}, first write at turn 11, reads since write 15
- outputs: 0 /filesystem/field_eng__constructability_4d__blind/output/.keep; 2466 /filesystem/field_eng__constructability_4d__blind/output/stability_check.csv; 21966 /filesystem/field_eng__constructability_4d__blind/output/construction_sequence.csv; 11114 /filesystem/field_eng__constructability_4d__blind/output/submission.zip; 3163 /filesystem/field_eng__constructability_4d__blind/output/method_note.md; 62636 /filesystem/field_eng__constructability_4d__blind/output/temporary_works.json; 2927 /filesystem/field_eng__constructability_4d__blind/output/constraint_register.csv; 1757 /filesystem/field_eng__constructability_4d__blind/output/occupancy_report.csv
- recent errors:
- last turns:
  - `07:35:49 [register] CALLS read_file: {"path": "/filesystem/field_eng__constructability_4d__blind/rules/29_CFR_1926_703.md"} || CALLS read_file: {"path": "/filesystem/field_eng__constructability_4d__blind/rules/29_CFR_1926_34.md"}`
  - `07:35:55 [register] CALLS read_file: {"path": "/filesystem/field_eng__constructability_4d__blind/rules/29_CFR_1926_250.md"} || CALLS read_file: {"path": "/filesystem/field_eng__constructability_4d__blind/rules/29_CFR_1926_1408.md"}`
  - `07:36:01 [register] SAYS: Let me check the remaining catalogue files for exact values: || CALLS bash: {"command": "cd /filesystem/field_eng__constructability_4d__blind && cat catalogue/scaffold_duty_classes.csv && echo \"---SHORING---\" && cat catalogue/shoring_catalogue.csv && e`
  - `07:36:46 [register] SAYS: Now let me read plekit.py fully to understand `add_requirement` and `write_register`: || CALLS read_file: {"path": "/tmp/ple_work/plekit.py"}`
  - `07:37:21 [register] SAYS: I now have the full procedure. Let me verify key corpus values (crane max radius, existing occupation, storey heights): || CALLS bash: {"command": "cd /filesystem/field_eng__constructability_4d__blind && echo \"=== standing positions ===\" && cat site/cr`
  - `07:38:30 [register] CALLS bash: {"command": "cd /tmp/ple_work && python3 -m json.tool contract.json | head -120"} || CALLS bash: {"command": "cd /filesystem/field_eng__constructability_4d__blind && cat programme/zone_work_schedule.csv | head -50 && echo \"=== activities sample ==`

### foundation-strategy__3j7qvks_  (26 minutes ago)
- phase: 07:37:05 register: start, 23 min
- turns 89, calls {'read': 74, 'write': 27, 'run': 9}, first write at turn 2, reads since write 8
- outputs: 0 /filesystem/dc_structural__foundation_strategy__blind/output/.keep; 5647 /filesystem/dc_structural__foundation_strategy__blind/output/constraint_register.xlsx; 4784 /filesystem/dc_structural__foundation_strategy__blind/output/foundation_schedule.xlsx; 3 /filesystem/dc_structural__foundation_strategy__blind/output/ground_improvement_plan.json; 10062 /filesystem/dc_structural__foundation_strategy__blind/output/submission.zip; 32 /filesystem/dc_structural__foundation_strategy__blind/output/foundation_feasibility_matrix.md; 3 /filesystem/dc_structural__foundation_strategy__blind/output/foundation_geometry.json; 15 /filesystem/dc_structural__foundation_strategy__blind/output/design_basis.md
- recent errors:
- last turns:
  - `07:37:46 [register] CALLS bash: {"command": "cat /tmp/ple_work/txt/BoD_Rev3.txt | sed -n '100,170p'"} || CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind && python3 -c \"\nimport docx\nd = docx.Document('project/structural/AV-CR-2604_load_combinat`
  - `07:37:53 [register] CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind && python3 -c \"\nimport docx\nd = docx.Document('project/owner/AV-CR-2604_Basis_of_Design_Structural_Rev3.docx')\nprint('=== TABLES ===')\nfor ti, t in enumerate(d.tables):\n   `
  - `07:37:59 [register] CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind && cat project/geotech/regional/NOAA_NCEI_AFI_1981-2010_rtp_tavg_afzndx.txt; echo \"====INVENTORY====\"; cat project/geotech/regional/NOAA_NCEI_AFI_station_inventory.txt"} || CAL`
  - `07:38:08 [register] CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind && grep -n \"444909\" project/geotech/regional/NOAA_NCEI_AFI_station_inventory.txt | head; grep -n \"444909\" project/geotech/regional/NOAA_NCEI_AFI_1981-2010_rtp_tavg_afzndx.txt`
  - `07:38:14 [register] CALLS bash: {"command": "cd /filesystem/dc_structural__foundation_strategy__blind && head -8 project/geotech/regional/NOAA_NCEI_AFI_1981-2010_rtp_tavg_afzndx.txt; echo \"====DOC====\"; cat project/geotech/regional/NOAA_NCEI_AFI_dataset_documentation_DSI-9712D.`
  - `07:38:30 [register] CALLS bash: {"command": "cd /tmp/ple_work/txt && ls -la && head -60 NOAA_NCEI_AFI_dataset_documentation_DSI-9712D.txt; echo \"====RETURN PERIODS====\"; cat NOAA_NCEI_Air_Freezing_Index_return_periods.txt"}`

### mv-conveyance-study__uzeuedk_  (27 minutes ago)
- phase: 07:37:38 register: start, 22 min
- turns 99, calls {'read': 83, 'run': 19, 'write': 23}, first write at turn 21, reads since write 19
- outputs: 0 /filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/.keep; 52 /filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/conveyance_study_report.md; 20850 /filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/conveyance_study.xlsx; 19420 /filesystem/final_batch4__electrical_task12_conveyance_study__blind/output/submission.zip
- recent errors:
- last turns:
  - `07:37:52 [register] SAYS: There's existing scratch work in `/tmp/ple_work`. Let me read the key extracted documents first. || CALLS read_file: {"path": "/tmp/ple_work/rfp.txt"}`
  - `07:37:58 [register] CALLS bash: {"command": "wc -l /tmp/ple_work/rfp.txt && tail -30 /tmp/ple_work/rfp.txt"} || CALLS read_file: {"path": "/tmp/ple_work/transmittal.txt"} || CALLS read_file: {"path": "/tmp/ple_work/brief.md"}`
  - `07:38:07 [register] CALLS read_file: {"path": "/tmp/ple_work/ieds.txt"} || CALLS read_file: {"path": "/tmp/ple_work/skeleton.json"} || CALLS read_file: {"path": "/tmp/ple_work/skeleton.py"}`
  - `07:38:23 [register] CALLS read_file: {"path": "/tmp/ple_work/cable_data.txt"} || CALLS read_file: {"path": "/tmp/ple_work/supplier.txt"}`
  - `07:38:26 [register] CALLS read_file: {"path": "/tmp/ple_work/bond.txt"} || CALLS read_file: {"path": "/tmp/ple_work/hdd.txt"} || CALLS read_file: {"path": "/tmp/ple_work/jb.txt"} || CALLS read_file: {"path": "/tmp/ple_work/rental.txt"}`
  - `07:38:33 [register] CALLS read_file: {"path": "/tmp/ple_work/build.py"} || CALLS bash: {"command": "cd /tmp/ple_work && ls -la && head -50 ep7.txt && echo === && head -60 ufc550.txt"}`

### lv-cable-sizing__hip5zu9_  (27 minutes ago)
- phase: 07:36:09 recon+1: same conversation, 4 min
- turns 67, calls {'read': 45, 'write': 12, 'run': 12}, first write at turn 3, reads since write 0
- outputs: 0 /filesystem/electrical__lv_cable_sizing__blind/output/.keep; 4784 /filesystem/electrical__lv_cable_sizing__blind/output/constraint_register.xlsx; 5890 /filesystem/electrical__lv_cable_sizing__blind/output/calc_book.xlsx; 14028 /filesystem/electrical__lv_cable_sizing__blind/output/submission.zip; 15267 /filesystem/electrical__lv_cable_sizing__blind/output/E-621_wire_schedule.dxf; 293 /filesystem/electrical__lv_cable_sizing__blind/output/wire_schedule.csv; 15 /filesystem/electrical__lv_cable_sizing__blind/output/design_basis.md
- recent errors:
- last turns:
  - `07:37:49 [recon] CALLS bash: {"command": "cd /tmp/ple_work && python3 - << 'PYEOF'\n# Patch build.py price loading to handle comments/CRLF\nsrc=open('build.py').read()\nold='''PRICE={}\nwith open('/filesystem/electrical__lv_cable_sizing__blind/project/vendor/Cascadia_Wire_price_l`
  - `07:37:55 [recon] CALLS bash: {"command": "cd /tmp/ple_work && python3 - << 'PYEOF'\nimport csv,io\nraw=open('/filesystem/electrical__lv_cable_sizing__blind/project/vendor/Cascadia_Wire_price_list_2026.csv',encoding='utf-8-sig').read()\nlines=[l for l in raw.splitlines() if l.stri`
  - `07:38:00 [recon] CALLS bash: {"command": "cd /tmp/ple_work && python3 - << 'PYEOF'\nsrc=open('build.py').read()\nold=\"lines=[l for l in raw.splitlines() if l.strip() and not l.lstrip().startswith('#')]\"\nnew=\"lines=[l for l in raw.splitlines() if l.strip() and not (l.lstrip().`
  - `07:38:26 [recon] SAYS: Now let me write the selection logic and all output generation: || CALLS bash: {"command": "cat >> /tmp/ple_work/build.py << 'PYEOF'\n\n# ============ SELECTION ============\nORDER=['SE-1','F-01','F-02','F-03','F-04','F-05','F-06','F-08','F-09','F-10','F-11`
  - `07:38:32 [recon] CALLS bash: {"command": "cd /tmp/ple_work && python3 - << 'PYEOF'\nsrc=open('build.py').read()\nsrc=src.replace(\"'Rac75_'+material\",\"'Rac75_'+material.lower()\")\nsrc=src.replace(\"raceway90_'+material\",\"raceway90_'+material.lower()\")\nsrc=src.replace(\"rac`
  - `07:38:41 [recon] CALLS bash: {"command": "cd /tmp/ple_work && python3 - << 'PYEOF'\nsrc=open('build.py').read()\n# add material map right after def select_circuit(c):\nold=\"def select_circuit(c):\\n    circ,desc,fr,to,V,phases,ocpd,connA,pf,cont,inst,length,db = c\"\nnew=\"def s`
