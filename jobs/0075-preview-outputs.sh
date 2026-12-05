# timeout: 900
# Copy full2's own deliverables (model outputs, not dataset files) for 3 tasks into the PRIVATE ops repo for viewing.
# Size cap 8 MB per task; DXF drawings rendered to PNG on the VM.
R=/home/ple/ple/runs/full2; O=~/ple-ops/preview/full2; rm -rf $O; mkdir -p $O
cd ~/ple && source ~/.local/bin/env
for t in emergency-spillway-check frame-extension-method data-hall-mep-routing; do
  T=$(ls -d $R/attempt1/jobs/*/${t}__*/ | head -1); Z=$(find $T -name submission.zip -size -8M | head -1)
  [ -n "$Z" ] || { echo "$t: no zip under 8 MB"; continue; }
  mkdir -p $O/$t && cd $O/$t && unzip -oq "$Z" && cd - >/dev/null
  echo "== $t"; (cd $O/$t && find . -type f -printf '%P %s\n' | head -30)
done
uv run --no-project --with ezdxf --with matplotlib python - "$O" <<'PY'
import sys, glob, os
import ezdxf, matplotlib; matplotlib.use("Agg")
from ezdxf.addons.drawing import matplotlib as dm
for f in glob.glob(sys.argv[1] + "/**/*.dxf", recursive=True):
    try:
        dm.qsave(ezdxf.readfile(f).modelspace(), f[:-4] + "_render.png", bg="#FFFFFF", dpi=110)
        print("rendered", os.path.relpath(f, sys.argv[1]))
    except Exception as e:
        print("render failed", f, e)
PY
du -sh $O
cd ~/ple-ops && git add preview && git commit -qm "preview: full2 deliverables for 3 tasks" && git push -q && echo pushed
