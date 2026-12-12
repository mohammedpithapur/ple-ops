# timeout: 60
# r14: A = plain start + end gate, B = A + PLE_SPECLIST + PLE_BINDER (fresh agent writes closure bindings); 3 h, 12 tasks
src=~/queue/0170-r13-speclist-paired.sh
sed -e 's/r13/r14/g' -e 's/PLE_SPECLIST=1"/PLE_SPECLIST=1 PLE_BINDER=1"/' -e 's/^# r14: .*/# r14: A = plain start + end gate, B = A + PLE_SPECLIST + PLE_BINDER, 3 h, same 12 tasks/' $src > ~/queue/0190-r14-binder-paired.sh
bash -n ~/queue/0190-r14-binder-paired.sh && grep -n "EXTRA_ENV\|KEYGUARD\|MIN_INTERVAL" ~/queue/0190-r14-binder-paired.sh | cut -c1-170; ls ~/queue | grep sh
