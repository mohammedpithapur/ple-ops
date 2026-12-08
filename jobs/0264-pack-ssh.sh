# timeout: 300
grep -q GIT_SSH_COMMAND ~/evidence_pack.sh || sed -i '2i export GIT_SSH_COMMAND="ssh -i $HOME/.ssh/ple_ops -o StrictHostKeyChecking=accept-new"' ~/evidence_pack.sh
sed -n 1,3p ~/evidence_pack.sh; bash ~/evidence_pack.sh thinsmoke 2>&1 | tail -1
