# timeout: 300
uptime; df -h / | tail -1; lsblk -o NAME,SIZE,MOUNTPOINT | grep -E "sda" | head -3
docker info 2>/dev/null | grep -i -A3 "Default Address Pools" | head -4
docker network create ple-pooltest >/dev/null && docker network inspect ple-pooltest -f '{{(index .IPAM.Config 0).Subnet}}'; docker network rm ple-pooltest >/dev/null
systemctl is-active docker ple-ops; tmux ls 2>&1 | head -3; free -g | head -2
