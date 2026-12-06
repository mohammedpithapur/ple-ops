# timeout: 900
for i in $(seq 1 40); do tmux has-session -t flood 2>/dev/null || break; grep -q "re-grade done" <(tail -1 ~/plan.log) && break; sleep 20; done
tail -2 ~/plan.log | cut -c1-120; grep -v -E "Download|Installed" ~/flood-splice.txt | cut -c1-260 | head -40
