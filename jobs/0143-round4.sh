# timeout: 60
rm -f ~/flood_report4.txt; tmux kill-session -t flood 2>/dev/null; tmux new-session -d -s flood "bash ~/flood_round.sh 4"; sleep 3; tmux ls | grep flood; df -h / | tail -1; tail -2 ~/plan.log | cut -c1-100
