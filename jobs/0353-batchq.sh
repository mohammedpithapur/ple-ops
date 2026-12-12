# timeout: 60
systemctl cat ple-batchq | head -20
cat $(systemctl cat ple-batchq | grep -oE "ExecStart=[^ ]+ ?[^ ]*" | sed "s/ExecStart=//" | awk "{print \$NF}") 2>/dev/null | head -40
ls ~/queue ~/queue/done 2>/dev/null | tail -8
