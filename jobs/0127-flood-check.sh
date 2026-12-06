# timeout: 60
tail -3 ~/plan.log | cut -c1-120; tmux ls; grep -v -E "Download|Installed" ~/flood-splice.txt | cut -c1-230 | head -40; tail -3 ~/flood-grade.log 2>/dev/null | cut -c1-200
