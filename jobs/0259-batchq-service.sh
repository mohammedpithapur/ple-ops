# timeout: 300
sudo -n true 2>/dev/null && echo "sudo ok" || echo "NO SUDO"
cat > /tmp/ple-batchq.service <<'UNIT'
[Unit]
Description=PLE run queue (independent of the ops job runner)
After=docker.service network-online.target
[Service]
User=ple
WorkingDirectory=/home/ple
Environment=HOME=/home/ple
ExecStart=/bin/bash /home/ple/batchq.sh
Restart=always
RestartSec=30
KillMode=mixed
[Install]
WantedBy=multi-user.target
UNIT
sudo -n cp /tmp/ple-batchq.service /etc/systemd/system/ple-batchq.service && sudo -n systemctl daemon-reload && sudo -n systemctl enable --now ple-batchq.service && sleep 3 && systemctl is-active ple-batchq.service
# re-queue the 4 heavy tasks that the restart killed, after the thin smoke run
cat > ~/queue/0027-heavy4.sh <<'SH'
#!/usr/bin/env bash
log() { echo "$(date -u +%FT%TZ) $*" >> ~/plan.log; }
cd ~/ple && source ~/.local/bin/env
T=backfeed-energization-reply,permission-to-operate-memo,solar-supplemental-review,solar-witness-test-package
log "heavy4 start (2 at a time) code $(git -C ~/ple-h6 log --oneline -1 | cut -c1-12)"
F=/home/ple/ple/runs/heavy4a; rm -rf $F
uv run python eval/run.py ~/ple-dev-h6 --env-file ~/secrets/local.env --trials 2 --out $F --tasks $T > ~/heavy4a.log 2>&1
log "heavy4 graded"
SH
bash ~/evidence_pack.sh heavy6a 2>&1 | tail -1
ls ~/queue; systemctl status ple-batchq.service --no-pager 2>&1 | head -4
