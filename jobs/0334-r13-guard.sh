# timeout: 60
# r13 runs only if the smoke shows the spec reader produced a list and the closure round ran
f=~/queue/0140-r13-speclist-paired.sh
grep -q "SPECGUARD" $f || sed -i '2a\
# SPECGUARD\
if ! grep -rqE "spec: [1-9][0-9]* requirement" /home/ple/ple/runs/specsmoke 2>/dev/null || ! grep -rqE "closure [0-9]+:" /home/ple/ple/runs/specsmoke 2>/dev/null; then echo "$(date -u +%FT%TZ) r13 skipped: speclist smoke did not show a spec list and closure round" >> ~/plan.log; exit 0; fi' $f
bash -n $f && sed -n 1,6p $f
