# timeout: 60
sed -e 's/ple-r2/ple-r3/g; s/ple-dev-r2/ple-dev-r3/g; s/runs\/r2a/runs\/r3a/g; s/runs\/r2b/runs\/r3b/g; s/r2a.log/r3a.log/; s/r2b.log/r3b.log/; s/"r2 start/"r3 start/; s/"r2 graded"/"r3 graded"/; s/evidence_pack.sh r2b/evidence_pack.sh r3a >> ~\/plan.log 2>\&1; bash ~\/evidence_pack.sh r3b/' \
 -e 's/^W1=.*/W1=heat-rejection-life-cycle-cost,data-hall-mep-routing,mv-conveyance-study,lv-cable-sizing,frame-extension-method,foundation-strategy/' \
 -e 's/^W2=.*/W2=data-center-site-model,seismic-diaphragm-shear,division-26-specifications,cooling-water-flush-plan,emergency-spillway-check,fire-test-validation-memo/' \
 ~/queue/0030-r2-thin.sh > ~/queue/0040-r3-thin.sh
bash -n ~/queue/0040-r3-thin.sh && grep -n "W1=\|W2=\|clone\|runs/\|evidence" ~/queue/0040-r3-thin.sh; ls ~/queue
