# timeout: 120
sudo journalctl --since "2026-12-10 06:05" --until "2026-12-10 06:12" --no-pager | grep -i -E "needrestart|unattended|apt|restart|systemctl|ple-batchq" | head -15 | cut -c1-220
ls /etc/needrestart/conf.d/ 2>/dev/null
