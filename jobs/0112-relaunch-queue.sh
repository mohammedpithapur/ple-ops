# timeout: 300
# The disk-full moment made kimi, regrep, nextfull/nextlean and vision fail instantly (05:15). Re-launch them in order,
# Kimi now (6) beside the six-hour test (3) = 9 environments. Stale entry folders removed first.
rm -rf ~/ple-dev-kimi ~/ple-dev-regrep ~/ple-dev-nextfull ~/ple-dev-nextlean ~/ple-dev-vision1 ~/ple-dev-vision0
git -C ~/ple-harness fetch -q && git -C ~/ple-harness checkout -q ba26a39 && git -C ~/ple-harness log --oneline -1 | cut -c1-50
sed -i '/^bash ~\/chain_missing.sh/d' ~/chain_kimi.sh
sed -i 's#^while tmux has-session -t chain2.*##' ~/chain_kimi.sh
cat > ~/chain_day2.sh <<'SH'
#!/usr/bin/env bash
bash ~/chain_kimi.sh
bash ~/chain_regrep.sh
bash ~/chain_ab.sh        # nextfull, nextlean, then vision1/vision0 (chain_ab calls chain_vision)
SH
chmod +x ~/chain_day2.sh
tmux kill-session -t day2 2>/dev/null; tmux new-session -d -s day2 "bash ~/chain_day2.sh"; sleep 5; tmux ls
grep -c "" ~/chain_kimi.sh; tail -3 ~/chain_ab.sh
