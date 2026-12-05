# timeout: 300
# Copy a few full2 deliverables (our own outputs, private repo) for the user to look at.
R=/home/ple/ple/runs/full2; D=~/ple-ops/preview/full2; rm -rf $D; mkdir -p $D
for t in data-hall-mep-routing wind-diaphragm-shear frame-extension-method emergency-spillway-check; do
  Z=$(find $R/attempt1/jobs/*/${t}__*/ -name submission.zip 2>/dev/null | head -1); [ -z "$Z" ] && Z=$(find $R/attempt1/jobs/*/${t}__*/ -path '*submission*' -type f 2>/dev/null | head -1)
  echo "== $t: $Z"; [ -n "$Z" ] || continue
  mkdir -p $D/$t; (cd $D/$t && unzip -oq "$Z" 2>/dev/null); find $D/$t -type f -printf '%s %P\n' | sort -k2 | head -30
done
# keep only viewable/small files
find $D -type f -size +8M -delete; du -sh $D
cd ~/ple-ops && git add preview && git commit -qm "preview: full2 deliverables" && git push -q 2>&1 | tail -1
