# timeout: 300
tail -5 ~/heavy6a.log | cut -c1-200; ls -la /tmp | grep tmux; last -x 2>/dev/null | head -3
journalctl --since "05:00" --no-pager 2>/dev/null | grep -i -E "tmux|kill|oom|session|ple-ops" | tail -10 | cut -c1-200
systemctl cat ple-ops.service 2>/dev/null | grep -E "KillMode|ExecStart|Restart" 
