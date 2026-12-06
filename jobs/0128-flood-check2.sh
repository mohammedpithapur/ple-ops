# timeout: 60
tail -3 ~/plan.log | cut -c1-120; grep -v -E "Download|Installed" ~/flood-splice.txt | cut -c1-230 | head -40; tail -4 ~/flood-grade.log 2>/dev/null | cut -c1-200
