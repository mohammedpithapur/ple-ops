# timeout: 300
# Analysis of full2: grader metrics (structure + hard-check outcomes, no truth files) and pipeline timeline per task.
R=/home/ple/ple/runs/full2
python3 - $R <<'PY'
import json,sys,glob,os
R=sys.argv[1]
for T in sorted(glob.glob(R+'/attempt1/jobs/*/*__*/')):
  n=os.path.basename(T.rstrip('/')).split('__')[0]
  try: m=json.load(open(T+'verifier/metrics.json'))
  except Exception as e: print('==',n,'no metrics'); continue
  def flat(d,p=''):
    out={}
    if isinstance(d,dict):
      for k,v in d.items(): out.update(flat(v,p+'.'+k if p else k))
    elif isinstance(d,list): out[p]=f'list[{len(d)}]' + (': '+json.dumps(d[:6])[:300] if d and not isinstance(d[0],(dict,list)) else (': '+json.dumps(d[:2])[:400] if d else ''))
    else: out[p]=d
    return out
  f=flat(m)
  keep={k:v for k,v in f.items() if any(s in k.lower() for s in ('hard','fail','missing','pass','register','valid','score','constraint','violat','error','p_','mean_p','families'))}
  print('==',n); [print('  ',k,'=',str(v)[:300]) for k,v in list(keep.items())[:40]]
PY
