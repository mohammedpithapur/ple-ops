#!/usr/bin/env bash
# One-time setup on the VM: the ops runner as a service, and the self-stop
# watcher taught to stay up while KEEP_AWAKE_UNTIL (epoch seconds) is in the future.
set -euo pipefail
chmod +x "$HOME/ple-ops/runner.sh"
sudo tee /etc/systemd/system/ple-ops.service >/dev/null <<UNIT
[Unit]
Description=PLE ops job runner
After=network-online.target docker.service
[Service]
User=$USER
ExecStart=$HOME/ple-ops/runner.sh
Restart=always
RestartSec=20
[Install]
WantedBy=multi-user.target
UNIT
cat > "$HOME/autostop.sh" <<'STOP'
#!/bin/bash
# deallocate this VM after 20 idle minutes: no eval run active or queued, no
# ~/no-autostop, and ~/ple-ops/KEEP_AWAKE_UNTIL (epoch seconds) not in the future
idle=0
while true; do
  until=$(cat /home/ple/ple-ops/KEEP_AWAKE_UNTIL 2>/dev/null || echo 0)
  if pgrep -f "eval/run.py" >/dev/null || [ -e /home/ple/no-autostop ] || [ "$(date +%s)" -lt "${until:-0}" ]; then idle=0; else idle=$((idle+1)); fi
  if [ "$idle" -ge 20 ]; then
    az login --identity -o none && az vm deallocate -g ple -n ple-vm --no-wait
    idle=0
  fi
  sleep 60
done
STOP
chmod +x "$HOME/autostop.sh"
sudo systemctl daemon-reload
sudo systemctl enable --now ple-ops
sudo systemctl restart ple-autostop
sleep 3
echo "ple-ops: $(systemctl is-active ple-ops)   ple-autostop: $(systemctl is-active ple-autostop)"
