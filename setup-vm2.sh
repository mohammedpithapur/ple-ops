#!/usr/bin/env bash
# One-time setup of the SECOND VM (friend's Azure). Run as the login user after copying the ops deploy key
# to ~/.ssh/ple_ops (same key as VM1, read/write on the private ple-ops repo):
#   bash setup-vm2.sh
# Installs Docker + uv, clones the PLE kit, our harness and ple-ops, and starts runner-vm2 (queue jobs-vm2/).
# No autostop here: stop the VM yourself in the Azure portal when the queue is empty.
set -euo pipefail
sudo apt-get update -q && sudo apt-get install -yq git tmux curl python3 python3-pip unzip ca-certificates
if ! command -v docker >/dev/null; then curl -fsSL https://get.docker.com | sudo sh; sudo usermod -aG docker "$USER"; fi
command -v uv >/dev/null || curl -LsSf https://astral.sh/uv/install.sh | sh
export GIT_SSH_COMMAND="ssh -i $HOME/.ssh/ple_ops -o StrictHostKeyChecking=accept-new"
[ -d ~/ple ] || git clone -q https://github.com/google-research/ple ~/ple
[ -d ~/ple-harness ] || git clone -q https://github.com/mohammedpithapur/ple-harness ~/ple-harness
[ -d ~/ple-ops ] || git clone -q git@github.com:mohammedpithapur/ple-ops.git ~/ple-ops
mkdir -p ~/secrets && chmod 700 ~/secrets
chmod +x ~/ple-ops/runner-vm2.sh
sudo tee /etc/systemd/system/ple-ops-vm2.service >/dev/null <<UNIT
[Unit]
Description=PLE ops job runner (vm2)
After=network-online.target docker.service
[Service]
User=$USER
ExecStart=$HOME/ple-ops/runner-vm2.sh
Restart=always
RestartSec=20
[Install]
WantedBy=multi-user.target
UNIT
sudo systemctl daemon-reload && sudo systemctl enable --now ple-ops-vm2
echo "runner: $(systemctl is-active ple-ops-vm2)"
echo "NEXT: log out and back in (docker group), then: bash ~/ple-harness/dev/add_key.sh  (NVIDIA keys, hidden input)"
