# timeout: 60
# r15 (12 containers + parallel spec readers): ~100 HTTP 429s per task, 4/6 A-arm tasks never wrote a submission.
# Slow every container in r13/r14 (both arms alike) from one call per 6 s to one per 9 s.
for f in ~/queue/0170-r13-speclist-paired.sh ~/queue/0180-r14-speclist-replicate.sh; do sed -i 's/MIN_INTERVAL=6/MIN_INTERVAL=9/g' $f; bash -n $f && grep -c "MIN_INTERVAL=9" $f; done
grep -h "^MIN_INTERVAL\|MIN_INTERVAL" ~/ple-r13/dev/make_dev_entry.sh 2>/dev/null | head -3; grep -n "MIN_INTERVAL" ~/ple-r15/dev/make_dev_entry.sh | head -3
