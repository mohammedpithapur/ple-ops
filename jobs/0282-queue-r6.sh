# timeout: 60
sed -e 's/ple-r5/ple-r6/g; s/ple-dev-r5/ple-dev-r6/g; s/runs\/r5a/runs\/r6a/g; s/runs\/r5b/runs\/r6b/g; s/r5a.log/r6a.log/; s/r5b.log/r6b.log/; s/"r5 start/"r6 start/; s/"r5 graded"/"r6 graded"/; s/evidence_pack.sh r5a/evidence_pack.sh r6a/; s/evidence_pack.sh r5b/evidence_pack.sh r6b/' \
 -e 's/^W1=.*/W1=heat-rejection-life-cycle-cost,data-hall-mep-routing,mv-conveyance-study,lv-cable-sizing,les-mesh-resolution,foundation-strategy/' \
 -e 's/^W2=.*/W2=data-center-site-model,seismic-diaphragm-shear,division-26-specifications,fire-test-validation-memo,emergency-spillway-check,landscape-sheet-revision/' \
 ~/queue/0060-r5-thin.sh > ~/queue/0070-r6-thin.sh
bash -n ~/queue/0070-r6-thin.sh && grep -n "W1=\|W2=\|EXTRA_ENV" ~/queue/0070-r6-thin.sh; ls ~/queue | grep sh
