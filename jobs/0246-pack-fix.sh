# timeout: 600
sed -i 's|git pull -q --rebase \&\& git add|git pull -q --rebase origin main \&\& git add|' ~/evidence_pack.sh; grep -c "rebase origin main" ~/evidence_pack.sh
grep -o -E "(the evaluator failed|failed:|Error)[^\n]{0,400}" ~/s29a.log | tail -4 | cut -c1-500
for t in backfeed-energization-reply engineers-estimate-check fill-compaction-acceptance permission-to-operate-memo solar-supplemental-review solar-witness-test-package; do
  for d in $(ls -d /home/ple/ple/runs/s29a/attempt*/jobs/*/${t}__*/ 2>/dev/null); do a=$(echo $d | grep -o 'attempt[0-9]'); e=$(cat $d/exception.txt 2>/dev/null | tail -1 | cut -c1-120); echo "$t $a ${e:-no exception file} | $(ls $d | tr '\n' ' ' | cut -c1-80)"; done; done
bash ~/evidence_pack.sh s29a 2>&1 | tail -2
