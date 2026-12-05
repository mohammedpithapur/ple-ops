# timeout: 120
# Discipline of each dev task, from the dataset's task folder names / task.toml metadata (no answer files read).
D=$(ls -d ~/.cache/ple*/**/ ~/ple/.cache/* 2>/dev/null | head -3); echo "$D"
for f in $(find / -name task.toml -path "*dev*" 2>/dev/null | head -60); do
  n=$(basename $(dirname $f)); d=$(grep -m1 -iE '^\s*(discipline|domain|category)\s*=' $f | cut -c1-60)
  echo "$n | $d"
done | sort -u | head -40
grep -rhoE "final_batch[0-9]+__[a-z]+_task[0-9]+_[a-z_]+" /home/ple/ple/runs/*/attempt1/jobs/*/*/config.json 2>/dev/null | sort -u | head -40
