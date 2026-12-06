# timeout: 60
ls ~/READY_FOR_RESIZE 2>/dev/null; date -u; tail -4 ~/plan.log | cut -c1-110; tmux ls | cut -c1-30; df -h / | tail -1; uptime
pgrep -f "eval/run.py /home/ple/ple-dev-kimi" >/dev/null && echo "kimi running"; tail -c 300 ~/kimi1.log | tr '\r' '\n' | grep -v '^\s*$' | tail -1 | cut -c1-140
ls /home/ple/ple/runs/kimi1/attempt1/jobs/*/*/verifier/reward.* 2>/dev/null | wc -l; ls /home/ple/ple/runs/mainflood/attempt1/jobs/*/*/verifier/reward.* 2>/dev/null | wc -l
