# timeout: 300
ls /home/ple/ple-dev-all29/artifacts | tr '\n' ' '; echo
sed -i 's#flood_splice.py /home/ple/ple/runs/all29 #flood_splice.py /home/ple/ple-dev-all29 #' ~/flood_ab.sh; grep flood_splice ~/flood_ab.sh | cut -c1-200
tmux kill-session -t flood 2>/dev/null; tmux new-session -d -s flood "bash ~/flood_ab.sh"; sleep 150; cut -c1-230 ~/flood-splice.txt | grep -v -E "Download|Installed" | head -45
