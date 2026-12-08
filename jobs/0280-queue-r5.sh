# timeout: 60
sed -e 's/ple-r4/ple-r5/g; s/ple-dev-r4/ple-dev-r5/g; s/runs\/r4a/runs\/r5a/g; s/runs\/r4b/runs\/r5b/g; s/r4a.log/r5a.log/; s/r4b.log/r5b.log/; s/"r4 start/"r5 start/; s/"r4 graded"/"r5 graded"/; s/evidence_pack.sh r4a/evidence_pack.sh r5a/; s/evidence_pack.sh r4b/evidence_pack.sh r5b/' \
 -e 's/PLE_EARLYGAP=1"/PLE_EARLYGAP=1 PLE_EARLYGATE=1 PLE_GATEMORE=1"/' \
 -e 's/^W1=.*/W1=heat-rejection-life-cycle-cost,data-hall-mep-routing,mv-conveyance-study,lv-cable-sizing,frame-extension-method,foundation-strategy/' \
 -e 's/^W2=.*/W2=data-center-site-model,seismic-diaphragm-shear,division-26-specifications,cooling-water-flush-plan,wind-diaphragm-shear,data-hall-device-takeoff/' \
 ~/queue/0050-r4-thin.sh > ~/queue/0060-r5-thin.sh
bash -n ~/queue/0060-r5-thin.sh && grep -n "W1=\|W2=\|EXTRA_ENV" ~/queue/0060-r5-thin.sh; ls ~/queue | grep sh
