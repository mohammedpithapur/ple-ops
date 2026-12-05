# timeout: 300
R=/home/ple/ple/runs/full2
W=$(ls -d $R/attempt1/jobs/*/wind-diaphragm-shear__*/)
echo "## wind test-stdout (reasons)"; grep -av '^\s*$' $W/verifier/test-stdout.txt | grep -ai "G1_\|G12\|G13\|F1_\|D1_\|not found\|missing\|could not\|parse\|sheet\|column\|layer" | head -25 | cut -c1-260
for t in lv-cable foundation frame-ext; do T=$(ls -d $R/attempt1/jobs/*/${t}*__*/ | head -1)
  echo "## $t grade.json"; python3 -c "
import json,sys
d=json.load(open(sys.argv[1]+'/verifier/grade.json'))
def walk(x,p=''):
  if isinstance(x,dict):
    for k,v in x.items(): walk(v,p+'.'+k)
  elif isinstance(x,list): print(p,'list',len(x),json.dumps(x[:3])[:260])
  else: print(p,str(x)[:200])
walk(d)" $T 2>&1 | grep -i "hard\|fail\|pass\|reason\|missing\|score\|register\|precision\|recall\|valid\|error" | head -22; done
