# timeout: 60
sed -e 's/ple-r6/ple-r7/g; s/ple-dev-r6/ple-dev-r7/g; s/runs\/r6a/runs\/r7a/g; s/runs\/r6b/runs\/r7b/g; s/r6a.log/r7a.log/; s/r6b.log/r7b.log/; s/"r6 start/"r7 start/; s/"r6 graded"/"r7 graded"/; s/evidence_pack.sh r6a/evidence_pack.sh r7a/; s/evidence_pack.sh r6b/evidence_pack.sh r7b/' \
 -e 's/^W1=.*/W1=heat-rejection-life-cycle-cost,data-hall-mep-routing,mv-conveyance-study,lv-cable-sizing,frame-extension-method,foundation-strategy/' \
 -e 's/^W2=.*/W2=data-center-site-model,seismic-diaphragm-shear,division-26-specifications,cooling-water-flush-plan,wind-diaphragm-shear,data-hall-device-takeoff/' \
 ~/queue/0070-r6-thin.sh > ~/queue/0080-r7-thin.sh
bash -n ~/queue/0080-r7-thin.sh && grep -n "W1=\|W2=\|EXTRA_ENV" ~/queue/0080-r7-thin.sh; ls ~/queue | grep sh
