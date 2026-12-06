# timeout: 240
python3 - <<'PY'
import json,glob,os
rows=[]
for g in sorted(glob.glob('/home/ple/ple/runs/all29/attempt1/jobs/*/*/verifier/grade.json')):
    d=json.load(open(g)); fe=d.get('metrics',{}).get('field_eng') or {}
    t=d.get('task_id'); r=d.get('reward')
    if not fe: print(f"{t:34s} reward={r} (no field_eng: judged or other)"); continue
    reg=fe.get('register',{}); pf=fe.get('per_family_pass_rate',{})
    rr=[v for k,v in pf.items() if 'register' in k]
    hard_fail=[k for k in fe.get('hard_families',[]) if pf.get(k,1)<1]
    print(f"{t:34s} reward={r} p={fe.get('mean_p'):.2f} O'={fe.get('O_prime')} gated={fe.get('frac_gated')} regfam={rr} hardfail={hard_fail}")
    print("    register:", {k:(v if not isinstance(v,(list,dict)) else f'len{len(v)}') for k,v in reg.items()})
    print("    note:", d.get('paper_score',{}).get('note','')[:120])
PY
bash ~/ple-ops/vm_status.sh 2>&1 | tail -6 || ls ~ | head -30
