# timeout: 60
f=~/queue/0140-r13-speclist-paired.sh
sed -i -e 's|^EXTRA_ENV="" MIN_INTERVAL=6 bash ~/ple-r13/dev/make_dev_entry.sh ~/ple-dev-r13p $M single 10800|EXTRA_ENV="PLE_THIN=1 PLE_PLAINSTART=1 PLE_REGFLOOD=0" MIN_INTERVAL=6 bash ~/ple-r13/dev/make_dev_entry.sh ~/ple-dev-r13p $M pipeline 10800|' \
 -e 's| PLE_THINGATE=0 PLE_SPECLIST=1"| PLE_SPECLIST=1"|' $f
bash -n $f && grep -n "EXTRA_ENV" $f
tail -4 ~/plan.log; docker ps --format '{{.Names}}' | sed 's/__.*//' | sort | uniq -c
