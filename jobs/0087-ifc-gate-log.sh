# timeout: 120
R=/home/ple/ple/runs/all29/attempt1/jobs
for t in data-hall-mep-routing data-center-site-model data-hall-mep-routing-offset; do T=$(ls -d $R/*/${t}__*/ | head -1)
 echo "== $t"; grep -ahoE "gate: .{0,400}|IFC schema violation[^\"]{0,120}|no validator|ifcopenshell[^\"]{0,80}|\[FORMAT\][^\"]{0,160}|crashes when run[^\"]{0,200}" $T/agent/*.log 2>/dev/null | sort | uniq -c | sort -rn | head -8 | cut -c1-300
done
