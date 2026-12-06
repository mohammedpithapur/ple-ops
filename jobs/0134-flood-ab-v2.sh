# timeout: 2700
echo "== why heat/mv/wind had no grade in round 1:"; ls /home/ple/ple/runs/flood-graded/; grep -E "heat|mv-conv|wind" /home/ple/ple/runs/flood-graded/attempt*/harbor.log 2>/dev/null | grep -i -E "error|fail|timeout" | tail -4 | cut -c1-220
git -C ~/ple-flood pull -q && git -C ~/ple-flood log --oneline -1 | cut -c1-60
sed -i 's#^O=/home/ple/flood-entry; rm -rf $O#O=/home/ple/flood-entry2; rm -rf $O#; s#> ~/flood-splice.txt#> ~/flood-splice2.txt#; s#G=/home/ple/ple/runs/flood-graded;#G=/home/ple/ple/runs/flood2-graded;#; s#> ~/flood-grade.log#> ~/flood-grade2.log#; s#flood splice done: $(grep -c REGFLOOD ~/flood-splice.txt)#flood2 splice done: $(grep -c REGFLOOD ~/flood-splice2.txt)#; s#log "flood re-grade done"#log "flood2 re-grade done"#' ~/flood_ab.sh
grep -E "^O=|^G=|flood2" ~/flood_ab.sh | cut -c1-120
tmux kill-session -t flood 2>/dev/null; tmux new-session -d -s flood "bash ~/flood_ab.sh"
sleep 30; for i in $(seq 1 120); do tmux has-session -t flood 2>/dev/null || break; sleep 20; done
date -u; grep -v -E "Download|Installed" ~/flood-splice2.txt | cut -c1-230
python3 - <<'PY'
import json,glob
def walk(x):
    if isinstance(x,dict):
        for k,v in x.items():
            if any(s in k.lower() for s in ("recall","n_wrong","precision","n_rows","n_matched","n_expected","mean_gated","floor_met","o_prime","mean_p")) and not isinstance(v,(dict,list)): yield k,v
            if k.lower()=="unregistered_hard" and isinstance(v,list): yield k, len(v)
            if isinstance(v,(dict,list)): yield from walk(v)
    elif isinstance(x,list):
        for i in x[:1]: yield from walk(i)
for run in ("full2","flood2-graded"):
    print("=====", run)
    for g in sorted(glob.glob(f'/home/ple/ple/runs/{run}/attempt*/jobs/*/*/verifier/grade.json')):
        d=json.load(open(g)); name=g.split('/')[-3].split('__')[0]; h={}
        for k,v in walk(d.get('metrics',{})): h.setdefault(k,v)
        print(f"{name:32s} {g.split('/')[6]} R={d.get('reward') or 0:.3f}", {k:(round(v,3) if isinstance(v,float) else v) for k,v in h.items()})
PY
