# timeout: 60
f=~/queue/0130-r12-checkers-paired.sh
sed -i -e 's|^EXTRA_ENV="PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0" MIN_INTERVAL=6 bash ~/ple-r12/dev/make_dev_entry.sh ~/ple-dev-r12p $M pipeline 10800|EXTRA_ENV="" MIN_INTERVAL=6 bash ~/ple-r12/dev/make_dev_entry.sh ~/ple-dev-r12p $M single 10800|' \
 -e 's|PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0 PLE_CHECKERS=requirements,recompute,statements"|PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0 PLE_THINGATE=0 PLE_CHECKERS=requirements,recompute,statements"|' \
 -e 's|^# r12: .*|# r12: paired, 3 h, same 12 tasks: A = plain loop, B = plain loop + independent checkers (no gate rounds)|' $f
bash -n $f && grep -n "EXTRA_ENV\|^# r12" $f; ls ~/queue | grep sh; tail -3 ~/plan.log
