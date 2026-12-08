# timeout: 60
sed -e 's/ple-r3/ple-r4/g; s/ple-dev-r3/ple-dev-r4/g; s/runs\/r3a/runs\/r4a/g; s/runs\/r3b/runs\/r4b/g; s/r3a.log/r4a.log/; s/r3b.log/r4b.log/; s/"r3 start/"r4 start/; s/"r3 graded"/"r4 graded"/; s/evidence_pack.sh r3a/evidence_pack.sh r4a/; s/evidence_pack.sh r3b/evidence_pack.sh r4b/' \
 -e 's/PLE_FLOODNOTE=1"/PLE_FLOODNOTE=1 PLE_EARLYGAP=1"/' \
 -e 's/^W1=.*/W1=heat-rejection-life-cycle-cost,data-hall-mep-routing,mv-conveyance-study,lv-cable-sizing,les-mesh-resolution,foundation-strategy/' \
 -e 's/^W2=.*/W2=data-center-site-model,seismic-diaphragm-shear,division-26-specifications,fire-test-validation-memo,landscape-sheet-revision,eor-review-corrections/' \
 ~/queue/0040-r3-thin.sh > ~/queue/0050-r4-thin.sh
bash -n ~/queue/0050-r4-thin.sh && grep -n "W1=\|W2=\|EXTRA_ENV\|evidence" ~/queue/0050-r4-thin.sh; ls ~/queue
