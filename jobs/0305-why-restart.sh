# timeout: 60
grep -n "2026-12-10" ~/plan.log | tail -30 | cut -c1-200; uptime; systemctl status ple-batchq --no-pager | head -8; journalctl -u ple-batchq --since "2026-12-10 01:00" --no-pager | tail -15 | cut -c1-200; last -x | head -5
