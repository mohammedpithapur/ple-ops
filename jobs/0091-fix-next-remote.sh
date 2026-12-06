# timeout: 120
git -C ~/ple-harness-next remote set-url origin https://github.com/mohammedpithapur/ple-harness
git -C ~/ple-harness-next fetch -q origin next && git -C ~/ple-harness-next checkout -q -B next origin/next && git -C ~/ple-harness-next log --oneline -1
