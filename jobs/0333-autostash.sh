# timeout: 60
# Dec 11: the runner hung for 9 h because evidence packs left tracked files modified and `git pull --rebase` refused.
# autostash makes the runner's pull carry such changes over instead of failing.
git -C ~/ple-ops config rebase.autoStash true && git -C ~/ple-ops config --get rebase.autoStash
git -C ~/ple-ops status --short | head -5
