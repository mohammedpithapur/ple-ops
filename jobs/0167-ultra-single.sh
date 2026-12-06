# timeout: 60
# Arm "ultrasingle": Ultra 550B in the plain reference agent loop (PLE_MODE=single), same 3 tasks. Pipeline vs plain loop on a strong model.
sed -e 's#ple-ult\b#ple-ults#g; s#~/ple-ult #~/ple-ults #g; s#ple-dev-ultra#ple-dev-ultrasingle#g; s#runs/ultra;#runs/ultrasingle;#; s#pipeline 10800#single 10800#; s#~/ultra.log#~/ultrasingle.log#; s#"ultra code#"ultrasingle code#; s#"ultra start"#"ultrasingle start"#; s#"ultra graded"#"ultrasingle graded"#' ~/chain_ultra.sh > ~/chain_ultrasingle.sh
sed -i 's#^sleep 60; while pgrep -f "eval/run.py /home/ple/ple-dev-kimi" >/dev/null; do sleep 120; done#sleep 60; while pgrep -f "eval/run.py /home/ple/ple-dev-kimi" >/dev/null || pgrep -f "eval/run.py /home/ple/ple-dev-6h" >/dev/null; do sleep 120; done#' ~/chain_ultrasingle.sh
grep -n "single\|pgrep\|ple-ults" ~/chain_ultrasingle.sh | cut -c1-150
tmux new-session -d -s ultrasingle "bash ~/chain_ultrasingle.sh"
sed -i 's#|| tmux has-session -t ultra 2>/dev/null; do#|| tmux has-session -t ultra 2>/dev/null || tmux has-session -t ultrasingle 2>/dev/null; do#' ~/chain_day2.sh; grep -c ultrasingle ~/chain_day2.sh; tmux ls
