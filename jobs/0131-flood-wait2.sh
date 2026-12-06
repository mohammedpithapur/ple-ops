# timeout: 1200
for i in $(seq 1 55); do pgrep -f flood_splice.py >/dev/null || break; sleep 20; done
date -u; tail -2 ~/plan.log | cut -c1-120; grep -v -E "Download|Installed" ~/flood-splice.txt | cut -c1-260 | head -40
