# timeout: 200
uptime; last -x reboot shutdown 2>/dev/null | head -4; systemctl is-active ple-batchq ple-ops docker
tail -8 ~/plan.log | cut -c1-160; ls ~/queue; docker ps -q | wc -l; free -g | sed -n 2p; df -h / | tail -1
journalctl -b -1 --no-pager 2>/dev/null | tail -15 | cut -c1-180
journalctl -b -1 --no-pager 2>/dev/null | grep -i -E "out of memory|oom|killed process|hung|panic" | tail -5 | cut -c1-200
tail -3 ~/thinsmoke.log 2>/dev/null | cut -c1-200
