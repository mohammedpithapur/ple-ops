# timeout: 120
# Prepare for OS-disk resize: Azure needs the VM deallocated (stopped) to grow an OS disk, which kills running tests.
# So day2 now stops after Kimi + regrep, waits for the six-hour run to end, then writes ~/READY_FOR_RESIZE and exits.
cat > ~/chain_day2.sh <<'SH'
#!/usr/bin/env bash
bash ~/chain_kimi.sh
bash ~/chain_regrep.sh
while tmux has-session -t sixh 2>/dev/null; do sleep 120; done
date -u +%FT%TZ > ~/READY_FOR_RESIZE; echo "$(date -u +%FT%TZ) READY_FOR_RESIZE (kimi, regrep, six-hour done)" >> ~/plan.log
SH
echo "chain_day2 rewritten (running bash reads the file lazily; kimi still in progress)"
systemctl is-enabled ple-runner 2>/dev/null || systemctl list-unit-files | grep -i -E 'ple|runner' ; crontab -l 2>/dev/null | grep -i reboot
lsblk -o NAME,SIZE,TYPE,MOUNTPOINT | head; grep -c growpart /etc/cloud/cloud.cfg 2>/dev/null
ls /home/ple/ple/runs/kimi1/attempt1/jobs/*/ 2>/dev/null | head; tail -c 300 ~/kimi1.log | tr '\r' '\n' | grep -v '^\s*$' | tail -2 | cut -c1-150
