# timeout: 60
sed -i "s|bash ~/evidence_pack.sh r2b|bash ~/evidence_pack.sh r2a >> ~/plan.log 2>\&1; bash ~/evidence_pack.sh r2b|" ~/queue/0030-r2-thin.sh && bash -n ~/queue/0030-r2-thin.sh && grep -n evidence ~/queue/0030-r2-thin.sh
