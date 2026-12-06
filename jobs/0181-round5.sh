# timeout: 60
rm -f ~/flood_report5.txt; tmux kill-session -t flood 2>/dev/null; tmux new-session -d -s flood "bash ~/flood_round.sh 5"; sleep 3; tmux ls | grep flood
