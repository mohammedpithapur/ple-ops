# timeout: 60
date -u; tmux ls; ps aux | grep -E "flood_splice|reqscan|regflood" | grep -v grep | cut -c1-200; wc -c ~/flood-splice.txt; tail -c 600 ~/flood-splice.txt; ls /home/ple/flood-entry/artifacts 2>&1 | head
