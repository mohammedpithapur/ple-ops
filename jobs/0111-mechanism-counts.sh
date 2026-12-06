# timeout: 300
# all29 (attempt 1, 19 graded): how often each new mechanism fired, per task (harness log lines only).
R=/home/ple/ple/runs/all29
for T in $R/attempt1/jobs/*/*__*/; do n=$(basename $T | sed 's/__.*//'); L=$T/agent/verify-gated-engineer.txt; [ -f $L ] || continue
  printf "%-34s wd=%s pk=%s trace=%s thin=%s rollback=%s\n" $n $(grep -c "watchdog:" $L) $(grep -c "pokayoke: refused" $L) $(grep -c "traceability:" $L) $(grep -c "THIN MARGIN" $L) $(grep -c "rollback:" $L)
done
tail -3 ~/plan.log | cut -c1-100; tmux ls; df -h / | tail -1
