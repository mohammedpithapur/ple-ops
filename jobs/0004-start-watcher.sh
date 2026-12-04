# timeout: 300
# Start the event watcher as its own service, pushing from its own clone.
set -x
cd ~ && { [ -d ple-watch/.git ] || GIT_SSH_COMMAND="ssh -i $HOME/.ssh/ple_ops -o StrictHostKeyChecking=accept-new" git clone -q "$(git -C ~/ple-ops remote get-url origin)" ple-watch; }
cd ~/ple-watch && git config user.name ple-watch && git config user.email ple-watch@localhost && git config core.sshCommand "ssh -i $HOME/.ssh/ple_ops -o StrictHostKeyChecking=accept-new" && git pull -q --rebase origin main
python3 ~/ple-ops/watch.py --self-test
if sudo -n true 2>/dev/null; then
  sudo tee /etc/systemd/system/ple-watch.service >/dev/null <<UNIT
[Unit]
Description=PLE event watcher
After=docker.service network-online.target
[Service]
User=ple
Environment=WATCH_PERIOD=300
ExecStart=/usr/bin/python3 /home/ple/ple-ops/watch.py
Restart=always
RestartSec=30
[Install]
WantedBy=multi-user.target
UNIT
  sudo systemctl daemon-reload && sudo systemctl enable --now ple-watch && sleep 20 && systemctl --no-pager status ple-watch | head -8
else
  tmux kill-session -t watch 2>/dev/null; tmux new -d -s watch "python3 ~/ple-ops/watch.py"; sleep 20; tmux ls
fi
echo "$(date -d '+8 hours' +%s)" > ~/ple-ops/KEEP_AWAKE_UNTIL
docker ps --format '{{.Names}} {{.RunningFor}}' | grep env-main
