# timeout: 120
# Conventions only: how the dev graders define register precision / wrong rows (no truth files read).
D=$(ls -d /home/ple/ple-dev* 2>/dev/null | head -1); echo "search roots: /home/ple/ple /home/ple/ple-bench* "
grep -rln --include=*.py -E "wrong_rows|precision_floor|recall_floor" /home/ple/ple /home/ple/ple-bench* 2>/dev/null | grep -v runs/ | head -8
F=$(grep -rln --include=*.py -E "wrong_rows" /home/ple/ple /home/ple/ple-bench* 2>/dev/null | grep -v runs/ | head -1)
echo "== $F"; grep -n -B3 -A25 "def .*wrong\|wrong_rows *=" "$F" | head -90
