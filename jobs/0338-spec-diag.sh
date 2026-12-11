# timeout: 120
tail -8 ~/plan.log
d=/home/ple/ple/runs/specsmoke
grep -rl "spec: start" $d 2>/dev/null | head -3
f=$(grep -rl "|spec" $d 2>/dev/null | head -1); echo "transcript: $f"
[ -n "$f" ] && grep -n "|spec" "$f" | tail -25 | cut -c1-300
grep -rh "spec\b\|spec:" $d --include=*.log 2>/dev/null | grep -v CALLS | tail -10 | cut -c1-300
