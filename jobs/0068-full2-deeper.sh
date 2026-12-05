# timeout: 300
R=/home/ple/ple/runs/full2
W=$(ls -d $R/attempt1/jobs/*/wind-diaphragm-shear__*/); echo "## wind verifier files:"; ls $W/verifier
grep -ah -m8 -i "G1_FOOTPRINT\|G3_PIERS\|scenario" $W/verifier/test-stdout.txt $W/verifier/verifier.log 2>/dev/null | cut -c1-300 | head -12
python3 - "$W" <<'PY'
import json,sys
m=json.load(open(sys.argv[1]+'/verifier/metrics.json'))
sc=m.get('scenarios',{}); k=next(iter(sc),None)
if k: print('scenario keys:',list(sc[k].keys())); print(json.dumps(sc[k])[:1500])
PY
for t in spillway fire-test foundation frame lv; do T=$(ls -d $R/attempt1/jobs/*/${t}*__*/ | head -1); echo "## $t: $(ls $T/verifier | tr '\n' ' ')"; done
T=$(ls -d $R/attempt1/jobs/*/lv-cable*__*/); python3 -c "
import json,sys
for f in ['paper_score.json','client_metrics.json']:
  try: d=json.load(open(sys.argv[1]+'/verifier/'+f)); print(f, json.dumps(d)[:1800])
  except Exception as e: print(f,e)
" $T
