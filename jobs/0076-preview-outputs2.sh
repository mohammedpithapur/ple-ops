# timeout: 900
# Retry: python zipfile (no unzip on VM); spillway delivers a folder, not a zip. Files over 5 MB skipped.
R=/home/ple/ple/runs/full2; O=~/ple-ops/preview/full2; rm -rf $O; mkdir -p $O
cd ~/ple && source ~/.local/bin/env
uv run --no-project --with ezdxf --with matplotlib --with openpyxl python - "$R" "$O" <<'PY'
import sys, glob, os, zipfile, shutil
R, O = sys.argv[1], sys.argv[2]
CAP = 5_000_000
def take(task):
    T = glob.glob(f"{R}/attempt1/jobs/*/{task}__*/")[0]
    out = os.path.join(O, task); os.makedirs(out, exist_ok=True)
    zips = glob.glob(T + "verifier/submission/**/submission.zip", recursive=True) + glob.glob(T + "artifacts/**/output/submission.zip", recursive=True)
    if zips:
        with zipfile.ZipFile(zips[0]) as z:
            for i in z.infolist():
                if not i.is_dir() and i.file_size <= CAP:
                    z.extract(i, out)
                elif not i.is_dir(): print("  skipped (big)", i.filename, i.file_size)
    else:
        src = T + "verifier/submission"
        for p in glob.glob(src + "/**/*", recursive=True):
            if os.path.isfile(p) and os.path.getsize(p) <= CAP:
                d = os.path.join(out, os.path.relpath(p, src)); os.makedirs(os.path.dirname(d), exist_ok=True); shutil.copy(p, d)
    print("==", task); [print("  ", os.path.relpath(p, out), os.path.getsize(p)) for p in glob.glob(out + "/**/*", recursive=True) if os.path.isfile(p)]
for t in ("emergency-spillway-check", "frame-extension-method", "wind-diaphragm-shear"):
    try: take(t)
    except Exception as e: print("fail", t, e)
import ezdxf, matplotlib; matplotlib.use("Agg")
from ezdxf.addons.drawing import matplotlib as dm
for f in glob.glob(O + "/**/*.dxf", recursive=True):
    try: dm.qsave(ezdxf.readfile(f).modelspace(), f[:-4] + "_render.png", bg="#FFFFFF", dpi=110); print("rendered", os.path.relpath(f, O))
    except Exception as e: print("render failed", f, e)
PY
du -sh $O
cd ~/ple-ops && git add preview && git commit -qm "preview: full2 deliverables" -q && git pull -q --rebase && git push -q && echo pushed
