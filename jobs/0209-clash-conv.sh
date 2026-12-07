# timeout: 300
# conventions only: how the data-hall grader counts clashes; never read truth.json
T=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/data-hall-mep-routing
ls $T $T/tests $T/environment/filesystem | head -40
grep -n -i -E "clash|clearance|collision|obstacle|keep.?out|voxel|grid|tolerance|route" $T/instruction.md | cut -c1-300 | head -40
for f in $(find $T/tests -name "*.py" | grep -v -i truth); do echo "== $f $(wc -l <$f)"; grep -n -i -E "clash|violation_rate|voxel|tol|clearance|obstacle|bbox|aabb|def |ERR_" $f | cut -c1-220 | head -80; done
