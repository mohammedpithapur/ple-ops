# timeout: 120
for r in lad-glm53 lad-mistral; do for t in heat frame; do d=$(ls -d /home/ple/ple/runs/$r/attempt*/jobs/*/$t*/ 2>/dev/null | head -1); [ -z "$d" ] && continue; echo "== $r $t"
  cat $d/exception.txt 2>/dev/null | grep -v "^ " | tail -2 | cut -c1-200
  python3 -c "import json,sys,re; s=open(sys.argv[1]).read(); print(re.findall(r'\"(?:combined_score|valid|exec_status|judge_status|delivered|parseable_rate|error)\": [^,]{0,80}', s)[:6])" $(ls $d/verifier/grade.json $d/verifier/metrics.json 2>/dev/null | head -1) 2>/dev/null
  tail -c 600 $d/verifier/test-stdout.txt 2>/dev/null | tail -4 | cut -c1-200
  L=$(ls $d/agent/*.txt 2>/dev/null | head -1); [ -n "$L" ] && grep -o -E "harness: \[pipeline\] [^'\"]{0,120}" $L | tail -3 | cut -c1-160; [ -n "$L" ] && grep -o -E "(Error|error)[^'\"]{0,140}" $L | sort | uniq -c | sort -rn | head -3 | cut -c1-180; done; done
