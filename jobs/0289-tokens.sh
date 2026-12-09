# timeout: 180
for t in $(ls -d /home/ple/ple/runs/r5a/attempt1/jobs/*/*__* /home/ple/ple/runs/r5b/attempt1/jobs/*/*__*); do
python3 - "$t" <<'PY'
import json,sys,os,glob
t=sys.argv[1]
try:
  r=json.load(open(t+'/result.json'))
  ai=r.get('agent_result') or {}
  print(os.path.basename(t).split('__')[0], {k:ai.get(k) for k in ('n_input_tokens','n_cache_tokens','n_output_tokens','cost_usd')})
except Exception as e: print(t,e)
PY
done
