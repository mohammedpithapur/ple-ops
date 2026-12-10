# timeout: 120
sudo tee /etc/needrestart/conf.d/ple.conf >/dev/null <<'CONF'
# Keep long benchmark runs alive: never auto-restart these after unattended upgrades (Dec 10: a 06:10 upgrade
# restarted ple-batchq and containerd mid-round, re-ran the queue item and wiped graded results).
$nrconf{override_rc}{qr(^ple-batchq\.service$)} = 0;
$nrconf{override_rc}{qr(^docker\.service$)} = 0;
$nrconf{override_rc}{qr(^containerd\.service$)} = 0;
CONF
sudo perl -c /etc/needrestart/conf.d/ple.conf && cat /etc/needrestart/conf.d/ple.conf
