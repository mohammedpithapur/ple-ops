# timeout: 300
# How often did model scripts hit a missing module, across all past runs? (counts only)
cd ~/ple/runs || exit 0
for m in pandas sympy fpdf formulas scipy numpy; do
  n=$(grep -rlo "No module named '$m'" --include=trajectory.json . 2>/dev/null | wc -l)
  c=$(grep -rho "No module named '$m'" --include=trajectory.json . 2>/dev/null | wc -l)
  echo "$m: $c errors in $n trajectories"
done
echo "trajectories total: $(find . -name trajectory.json | wc -l)"
echo "--- other import errors (top 10)"
grep -rho "No module named '[a-zA-Z0-9_.]*'" --include=trajectory.json . 2>/dev/null | sort | uniq -c | sort -rn | head -10
echo "--- AttributeError / API misuse (top 8)"
grep -rho "AttributeError: [^\\\\\"]\{0,90\}" --include=trajectory.json . 2>/dev/null | sort | uniq -c | sort -rn | head -8
