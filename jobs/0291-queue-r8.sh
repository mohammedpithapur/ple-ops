# timeout: 60
sed -e 's/ple-r7/ple-r8/g; s/ple-dev-r7/ple-dev-r8/g; s/runs\/r7a/runs\/r8a/g; s/runs\/r7b/runs\/r8b/g; s/r7a.log/r8a.log/; s/r7b.log/r8b.log/; s/"r7 start/"r8 start/; s/"r7 graded"/"r8 graded"/; s/evidence_pack.sh r7a/evidence_pack.sh r8a/; s/evidence_pack.sh r7b/evidence_pack.sh r8b/' \
 -e 's/^W1=.*/W1=heat-rejection-life-cycle-cost,data-hall-mep-routing,mv-conveyance-study,lv-cable-sizing,les-mesh-resolution,foundation-strategy/' \
 -e 's/^W2=.*/W2=data-center-site-model,seismic-diaphragm-shear,division-26-specifications,emergency-spillway-check,landscape-sheet-revision,pre-application-capacity-response/' \
 ~/queue/0080-r7-thin.sh > ~/queue/0090-r8-thin.sh
bash -n ~/queue/0090-r8-thin.sh && grep -n "W1=\|W2=\|EXTRA_ENV" ~/queue/0090-r8-thin.sh; ls ~/queue | grep sh
