# timeout: 300
cd ~/ple-ops || exit 1
git stash list | head -3
git stash pop 2>&1 | tail -3
git add results/runs
git commit -q -m "evidence packs r11 rerun + r12" && echo committed
git status --short | head -5
du -sh results/runs | tail -1
