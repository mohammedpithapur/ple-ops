# timeout: 60
grep -E " code " ~/plan.log | tail -4 | cut -c1-100; date -u; pgrep -f "eval/run.py /home/ple/ple-dev-kimi" >/dev/null && echo "kimi still running"
