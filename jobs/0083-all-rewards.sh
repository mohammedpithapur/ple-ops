# timeout: 120
R=/home/ple/ple/runs/all29/attempt1/jobs
for T in $R/*/*__*/; do python3 - "$T" <<'PY'
import json,sys,os
T=sys.argv[1]; n=os.path.basename(T.rstrip('/')).split('__')[0]
try: d=json.load(open(T+'result.json'))
except Exception: print(f"{n} | running"); sys.exit()
v=(d.get('verifier_result') or {}).get('rewards',{}).get('reward'); e=(d.get('exception_info') or {}).get('exception_type','')
a=d.get('agent_result') or {}
print(f"{n} | {v if v is not None else '-'} | {e} | in={a.get('n_input_tokens')} cache={a.get('n_cache_tokens')} out={a.get('n_output_tokens')}")
PY
done
