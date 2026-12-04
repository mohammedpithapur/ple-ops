# timeout: 180
cd ~/ple-watch && git add specs && git commit -qm "dev task spec sections"; git pull -q --rebase --autostash origin main && git push -q origin HEAD:main; git log --oneline -2
sudo systemctl restart ple-watch && systemctl is-active ple-watch
