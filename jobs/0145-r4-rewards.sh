# timeout: 60
for run in full2 flood4-graded; do for t in frame foundation lv-cable; do f=$(ls /home/ple/ple/runs/$run/attempt*/jobs/*/$t*/verifier/reward.json | head -1); echo "$run $t $(cat $f)"; done; done
python3 - <<'PY'
import json,glob
g=json.load(open(glob.glob('/home/ple/ple/runs/flood4-graded/attempt*/jobs/*/frame*/verifier/grade.json')[0]))
fe=g['metrics']['field_eng']; print("frame:", {k:fe.get(k) for k in ('score','mean_p','frac_gated','frac_full_compliance','mean_O','O_prime')}, "note:", g.get('paper_score',{}).get('note'))
print("hard fails:", [k for k in fe.get('hard_families',[]) if fe['per_family_pass_rate'].get(k,1)<1])
PY
