# timeout: 300
# Resize prep: ultrastrong rerun (45 min in, 3 tasks) is stopped; strong mode gets its real test on 12+ tasks after the resize.
tmux kill-session -t ultrastrong2 2>/dev/null; pkill -f "ple-dev-ultrastrong"; sleep 20
docker ps --format '{{.Names}}' | grep -E "__" | xargs -r docker rm -f >/dev/null 2>&1; docker network prune -f >/dev/null 2>&1
echo "envs now: $(docker ps --format '{{.Names}}' | grep -c env-main), containers: $(docker ps -q | wc -l)"
echo "$(date -u +%FT%TZ) ultrastrong rerun stopped for the resize (strong mode -> 12-task test after the resize)" >> ~/plan.log
echo "== docker daemon.json before:"; cat /etc/docker/daemon.json 2>/dev/null || echo "(none)"
python3 - <<'PY' > /tmp/daemon.json
import json,os
p="/etc/docker/daemon.json"
d=json.load(open(p)) if os.path.exists(p) else {}
d["default-address-pools"]=[{"base":"10.200.0.0/16","size":24}]
print(json.dumps(d,indent=2))
PY
sudo -n cp /tmp/daemon.json /etc/docker/daemon.json && echo "daemon.json written (applies at the reboot)"; cat /etc/docker/daemon.json
systemctl is-enabled docker ple-ops 2>&1 | tr '\n' ' '; echo
lsblk -o NAME,SIZE,MOUNTPOINT | grep -E "sda|root" | head -3
