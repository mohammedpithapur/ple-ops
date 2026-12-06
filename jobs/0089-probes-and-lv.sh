# timeout: 120
cat ~/probe_report.txt 2>/dev/null | cut -c1-230 | head -40
tail -4 ~/plan.log | cut -c1-120
python3 -c "import json,glob;[print(f.split('/')[-3][:40], json.load(open(f)).get('verifier_result')) for f in glob.glob('/home/ple/ple/runs/all29/attempt1/jobs/*/lv-cable*/result.json')]" 2>/dev/null
