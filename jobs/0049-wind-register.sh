# timeout: 120
# Why 50 of 57 wind register rows were judged wrong: register file head + the grader's per-row verdict structure (scalar fields only, no truth file).
T=$(ls -d /home/ple/ple/runs/verify-gated-engineer-20261205-041408/attempt1/jobs/*/wind-diaphragm-shear__*/ | head -1)
python3 - "$T" <<'PY'
import json,sys,glob,os
T=sys.argv[1]; m=json.load(open(T+'/verifier/metrics.json'))
def find(d,k,path=''):
  if isinstance(d,dict):
    for a,b in d.items():
      if a==k: yield path+'/'+a,b
      yield from find(b,k,path+'/'+a)
for p,v in find(m,'register'):
  print(p, {a:(b if not isinstance(b,(list,dict)) else type(b).__name__+str(len(b))) for a,b in v.items()} if isinstance(v,dict) else type(v))
  for a,b in (v.items() if isinstance(v,dict) else []):
    if isinstance(b,list) and b: print(' ',a,'example:',json.dumps(b[0])[:400])
    if isinstance(b,dict) and b: print(' ',a,'keys:',list(b)[:12])
PY
Z=$(find $T -name submission.zip | head -1); mkdir -p /tmp/wz && cd /tmp/wz && rm -rf * && unzip -oq "$Z" && ls; f=$(ls | grep -i register | head -1); echo "== $f"; head -c 2500 "$f" 2>/dev/null || python3 -c "import openpyxl,sys;wb=openpyxl.load_workbook(sys.argv[1]);ws=wb.worksheets[0];[print(r) for r in list(ws.iter_rows(values_only=True))[:12]]" "$f"
