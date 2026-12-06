# timeout: 300
# Offline A/B for register flooding: all29 packages vs the same packages with code-filed registers. Grading only.
ls -d /home/ple/ple/runs/all29/artifacts /home/ple/ple-dev-all29 2>&1 | head
ls /home/ple/ple/runs/all29/artifacts | head -30 | tr '\n' ' '; echo
C=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks; ls $C/frame-extension-method/environment | head
rm -rf ~/ple-flood && git clone -q https://github.com/mohammedpithapur/ple-harness ~/ple-flood && git -C ~/ple-flood log --oneline -1
cat > ~/flood_ab.sh <<'SH'
#!/usr/bin/env bash
set -u; log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
C=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks
T=frame-extension-method,foundation-strategy,lv-cable-sizing,eor-review-corrections,seismic-diaphragm-shear,roof-deck-design,heat-rejection-life-cycle-cost,mv-conveyance-study,wind-diaphragm-shear
O=/home/ple/flood-entry; rm -rf $O
uv run --no-project --with openpyxl --with pdfplumber --with python-docx --with ezdxf python ~/ple-flood/dev/flood_splice.py /home/ple/ple/runs/all29 $C /home/ple/ple-dev-all29 $O $T > ~/flood-splice.txt 2>&1
log "flood splice done: $(grep -c REGFLOOD ~/flood-splice.txt) registers flooded"
G=/home/ple/ple/runs/flood-graded; rm -rf $G
uv run python eval/run.py --artifacts $O --tasks $T --env-file ~/secrets/local.env --out $G > ~/flood-grade.log 2>&1
log "flood re-grade done"
SH
chmod +x ~/flood_ab.sh; tmux kill-session -t flood 2>/dev/null; tmux new-session -d -s flood "bash ~/flood_ab.sh"; sleep 60; cat ~/flood-splice.txt 2>/dev/null | cut -c1-200 | head -40
