# timeout: 120
B=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks
for t in wind-diaphragm-shear mv-conveyance-study; do F=$(ls $B/$t/tests/corrino/*/grading/register.py); echo "=== $t"; sed -n 1,30p $F | grep -v "^import\|^from"; grep -n -A12 -E "def (score|precision|is_wrong|_wrong|grade_register)" $F | head -60; done
echo "=== all graders with a register module:"; ls $B/*/tests/corrino/*/grading/register.py $B/*/tests/grading/gradelib/register.py 2>/dev/null | sed 's#.*/tasks/##; s#/tests.*##' | tr '\n' ' '
