# timeout: 120
cat > ~/cleanup_images.sh <<'SH'
#!/usr/bin/env bash
# remove per-trial env images and old serve images that no running container uses (task base images stay cached)
inuse=$(docker ps --format '{{.Image}}' | sort -u)
for img in $(docker images --format '{{.Repository}}:{{.Tag}}' | grep -E '__[a-z0-9]+__env-main:|^plebench-serve:'); do
  echo "$inuse" | grep -qx -e "$img" -e "${img%:latest}" || docker rmi "$img" >/dev/null 2>&1
done
SH
chmod +x ~/cleanup_images.sh
grep -q cleanup_images ~/batchq.sh || sed -i 's|^  docker network prune -f >/dev/null 2>&1$|&\n  bash ~/cleanup_images.sh|' ~/batchq.sh
bash -n ~/batchq.sh && grep -n "cleanup_images" ~/batchq.sh && tmux kill-session -t batchq && tmux new-session -d -s batchq "bash ~/batchq.sh" && echo restarted; tmux ls | cut -c1-30
