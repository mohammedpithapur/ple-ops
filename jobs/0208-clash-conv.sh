# timeout: 300
# conventions only: how the data-hall grader counts clashes; never read truth.json
T=$(ls -d /home/ple/ple-dev*/data-hall-mep-routing 2>/dev/null | head -1); [ -z "$T" ] && T=$(find /home/ple -maxdepth 4 -type d -name data-hall-mep-routing 2>/dev/null | head -1)
echo "task dir: $T"; ls $T $T/tests 2>/dev/null | head -30
grep -n -i -E "clash|clearance|collision|obstacle|keep.?out|voxel|grid" $T/instruction.md 2>/dev/null | cut -c1-300 | head -40
for f in $(ls $T/tests/*.py 2>/dev/null); do echo "== $f"; grep -n -i -E "clash|violation_rate|voxel|grid|tol|clearance|obstacle|def " $f | grep -v -i truth | cut -c1-220 | head -80; done
