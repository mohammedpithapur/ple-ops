# timeout: 300
grep -rl -E "recall_floor|wrong_rows|n_wrong_rows" /home/ple --include=*.py 2>/dev/null | grep -v "/runs/" | head -8
F=$(grep -rl "n_wrong_rows" /home/ple --include=*.py 2>/dev/null | grep -v "/runs/" | head -1)
echo "== $F"; [ -n "$F" ] && grep -n -B2 -A20 -E "n_wrong_rows|precision" "$F" | head -100
