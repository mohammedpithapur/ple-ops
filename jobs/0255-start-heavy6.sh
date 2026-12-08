# timeout: 120
# Start heavy6 now (VM nearly idle: only the pre-application retry is running). Move it out of the queue so batchq won't run it twice.
mv ~/queue/0020-heavy6.sh ~/queue/done/0020-heavy6.sh.started-early
tmux new-session -d -s heavy6 "bash ~/queue/done/0020-heavy6.sh.started-early >> ~/queue/0020-heavy6.log 2>&1; bash ~/evidence_pack.sh heavy6a >> ~/plan.log 2>&1"
sleep 5; tmux ls | cut -c1-30; ls ~/queue
