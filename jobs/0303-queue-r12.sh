# timeout: 120
src=~/queue/0120-r11-paired.sh
sed -e 's/r11/r12/g' \
 -e 's|EXTRA_ENV="" MIN_INTERVAL=6 bash ~/ple-r12/dev/make_dev_entry.sh ~/ple-dev-r12p $M single 10800|EXTRA_ENV="PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0" MIN_INTERVAL=6 bash ~/ple-r12/dev/make_dev_entry.sh ~/ple-dev-r12p $M pipeline 10800|' \
 -e 's|EXTRA_ENV="PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0" MIN_INTERVAL=6 bash ~/ple-r12/dev/make_dev_entry.sh ~/ple-dev-r12t|EXTRA_ENV="PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0 PLE_CHECKERS=requirements,recompute,statements" MIN_INTERVAL=6 bash ~/ple-r12/dev/make_dev_entry.sh ~/ple-dev-r12t|' \
 -e 's/^# r12: .*/# r12: paired, 3 h, same 12 tasks: A = plain start + end gate, B = A + independent checkers/' $src > ~/queue/0130-r12-checkers-paired.sh
bash -n ~/queue/0130-r12-checkers-paired.sh && grep -n "EXTRA_ENV\|^# r12" ~/queue/0130-r12-checkers-paired.sh; ls ~/queue | grep sh
