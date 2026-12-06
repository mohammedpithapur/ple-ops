# timeout: 120
# Reusable offline register A/B: bash ~/flood_round.sh N  -> splice full2 packages with the current main, regrade, report rewards
cat > ~/flood_round.sh <<'SH'
#!/usr/bin/env bash
set -u; N=$1; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env; git -C ~/ple-flood pull -q
C=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks
T=frame-extension-method,foundation-strategy,lv-cable-sizing,heat-rejection-life-cycle-cost,mv-conveyance-study,wind-diaphragm-shear
O=/home/ple/flood-entry$N; rm -rf $O
uv run --no-project --with openpyxl --with pdfplumber --with python-docx --with ezdxf python ~/ple-flood/dev/flood_splice.py /home/ple/ple/runs/full2 $C /home/ple/ple-dev-all29 $O $T > ~/flood-splice$N.txt 2>&1
G=/home/ple/ple/runs/flood$N-graded; rm -rf $G
uv run python eval/run.py --artifacts $O --tasks $T --env-file ~/secrets/local.env --out $G > ~/flood-grade$N.log 2>&1
{ echo "### flood round $N ($(git -C ~/ple-flood log --oneline -1 | cut -c1-12))"; grep REGFLOOD ~/flood-splice$N.txt | sed 's#to /tmp/[^ ]*/#to #' | cut -c1-200
  for run in full2 flood$N-graded; do printf "%-16s" $run; for t in frame foundation lv-cable heat-rejection mv-conveyance wind-diaphragm; do f=$(ls /home/ple/ple/runs/$run/attempt*/jobs/*/$t*/verifier/reward.txt 2>/dev/null | head -1); printf " %s=%s" ${t%%-*} "$(head -c 6 $f 2>/dev/null)"; done; echo; done
  for run in full2 flood$N-graded; do echo "-- $run register:"; for t in frame foundation lv-cable heat-rejection mv-conveyance wind-diaphragm; do d=$(ls -d /home/ple/ple/runs/$run/attempt*/jobs/*/$t*/verifier 2>/dev/null | head -1)
    python3 - $d $t <<'PY'
import json,sys,os
d,t=sys.argv[1],sys.argv[2]; out={}
for f in ("grade.json","metrics.json"):
    p=os.path.join(d,f)
    if not os.path.exists(p): continue
    def walk(x):
        if isinstance(x,dict):
            for k,v in x.items():
                kl=k.lower()
                if isinstance(v,(int,float)) and not isinstance(v,bool) and any(s in kl for s in ("recall_hard","precision","wrong_rows","n_matched","mean_gated","mean_objective","recall")) and "floor" not in kl: out.setdefault(k,round(v,3))
                if kl=="unregistered_hard" and isinstance(v,list): out.setdefault("unreg_hard",len(v))
                if isinstance(v,(dict,list)): walk(v)
        elif isinstance(x,list):
            for i in x[:1]: walk(i)
    walk(json.load(open(p)))
print(f"   {t:16s}", out)
PY
  done; done; } > ~/flood_report$N.txt
log "flood round $N graded"
SH
chmod +x ~/flood_round.sh; tmux kill-session -t flood 2>/dev/null; tmux new-session -d -s flood "bash ~/flood_round.sh 3"; sleep 3; tmux ls | grep flood
