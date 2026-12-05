# timeout: 120
B=~/.cache/plebench/tasks; ls $B | head -3
for f in $(find $B -maxdepth 6 -name task.toml 2>/dev/null); do
  n=$(basename $(dirname $f)); m=$(grep -iE '^\s*(discipline|domain|category|subdomain|tags)\s*=' $f | tr '\n' ' ' | cut -c1-110); echo "$n | $m"
done | sort -u | head -45
find $B -maxdepth 5 -type d -name "final_batch*" 2>/dev/null | xargs -n1 basename 2>/dev/null | sort -u | head -45
