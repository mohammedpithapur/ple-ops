# timeout: 180
for r in r15pa r15ta; do for d in /home/ple/ple/runs/$r/attempt1/jobs/dev/*/; do f=$d/agent/verify-gated-engineer.txt; [ -f $f ] || continue
 n=$(grep -ac "429" $f); first=$(grep -an "429" $f | head -1 | cut -d: -f1)
 ts=""; [ -n "$first" ] && ts=$(head -n $first $f | grep -aoE "printf '%s\\\\n' '[0-9]{2}:[0-9]{2}:[0-9]{2}" | tail -1 | grep -oE "[0-9:]{8}")
 echo "$r $(basename $d | cut -c1-22) 429s=$n first_at=$ts"; done; done
grep -h "key\|KEY" ~/ple-dev-r15p/submission.yaml 2>/dev/null | sed 's/=.*/=***/' | head -3
grep -c "NVIDIA_API_KEY" ~/secrets/local.env
