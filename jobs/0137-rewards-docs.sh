# timeout: 200
for run in full2 flood2-graded; do printf "%-14s" $run; for t in frame foundation lv-cable heat-rejection mv-conveyance wind-diaphragm; do f=$(ls /home/ple/ple/runs/$run/attempt*/jobs/*/$t*/verifier/reward.txt 2>/dev/null | head -1); printf " %s=%s" ${t%%-*} "$(cat $f 2>/dev/null | head -c 6)"; done; echo; done
source ~/.local/bin/env; uv run --no-project --with openpyxl python - <<'PY'
import zipfile,glob,io,openpyxl,csv
for t in ("mv-conveyance-study","heat-rejection-life-cycle-cost","lv-cable-sizing"):
    zs=glob.glob(f'/home/ple/ple/runs/full2/artifacts/{t}/**/*.zip',recursive=True)
    print("##",t,[z.split('/files/')[-1][-70:] for z in zs])
    for z in zs[:1]:
        zz=zipfile.ZipFile(z); print("   members:", zz.namelist()[:14])
        for m in zz.namelist():
            if m.lower().endswith('.csv') and 'register' in m.lower():
                rows=list(csv.reader(io.StringIO(zz.read(m).decode(errors='replace'))))
                print("  ",m,len(rows),"rows; header",rows[0]); [print("     ",[c[:45] for c in r][:5]) for r in rows[1:4]]
            if m.lower().endswith('.xlsx'):
                wb=openpyxl.load_workbook(io.BytesIO(zz.read(m)),read_only=True)
                for ws in wb.worksheets:
                    if 'register' in ws.title.lower():
                        rows=list(ws.iter_rows(values_only=True)); print("  ",m,ws.title,len(rows),"rows; header",rows[0][:8]); [print("     ",[str(c)[:45] for c in r][:5]) for r in rows[1:4]]
PY
find /home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/mv-conveyance-study/environment/filesystem -path '*/10_criteria/*' | head -8
