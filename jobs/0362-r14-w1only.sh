# timeout: 60
# NVIDIA free quota covers about one 12-container wave per day (blocked mid-wave-2 on Dec 11 and Dec 12). r14 = wave 1 only; runs on next boot after its key check.
sed -e '19d' ~/queue/done/0190-r14-binder-paired.sh > ~/queue/0200-r14-binder-w1.sh
bash -n ~/queue/0200-r14-binder-w1.sh && sed -n 17,20p ~/queue/0200-r14-binder-w1.sh
