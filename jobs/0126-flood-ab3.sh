# timeout: 400
for d in /home/ple/ple/runs/*/artifacts; do echo "$(stat -c %y $d | cut -c1-16) $(ls $d | wc -l) $d"; done | sort | tail -8
B=$(for d in /home/ple/ple/runs/*/artifacts; do [ $(ls $d | wc -l) -ge 8 ] && echo "$(stat -c %Y $d) $(dirname $d)"; done | sort | tail -1 | cut -d' ' -f2)
echo "BASE=$B"; ls $B/artifacts | tr '\n' ' '; echo
sed -i "s#flood_splice.py /home/ple/ple-dev-all29 #flood_splice.py $B #; s#^T=.*#T=frame-extension-method,foundation-strategy,lv-cable-sizing,heat-rejection-life-cycle-cost,mv-conveyance-study,wind-diaphragm-shear#" ~/flood_ab.sh
tmux kill-session -t flood 2>/dev/null; tmux new-session -d -s flood "bash ~/flood_ab.sh"; sleep 200; cut -c1-230 ~/flood-splice.txt | grep -v -E "Download|Installed" | head -45
