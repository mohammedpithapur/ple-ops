# timeout: 300
G=/home/ple/ple/runs/flood2-graded; grep -E "heat|mv-conv|wind" $G/attempt1/harbor.log 2>/dev/null | tail -5 | cut -c1-250; ls $G/attempt1/jobs/*/ | tr '\n' ' '; echo
for t in heat-rejection mv-conveyance wind-diaphragm; do d=$(ls -d $G/attempt1/jobs/*/$t*/ 2>/dev/null | head -1); echo "== $t $d"; ls $d/verifier 2>/dev/null; tail -c 500 $d/verifier/test-stdout.txt 2>/dev/null; cat $d/exception.txt 2>/dev/null | tail -3; done
python3 - <<'PY'
import zipfile,glob,io,openpyxl,csv
for t,sheet in (("mv-conveyance-study","Register"),("heat-rejection-life-cycle-cost",None),("lv-cable-sizing","constraint_register")):
    zs=glob.glob(f'/home/ple/flood-entry2/artifacts/{t}/**/*.zip',recursive=True)
    print("##",t,[z.split('/files/')[-1] for z in zs])
    for z in zs[:1]:
        zz=zipfile.ZipFile(z); print("   members:", [m for m in zz.namelist()][:12])
        for m in zz.namelist():
            if m.lower().endswith('.csv') and 'register' in m.lower():
                rows=list(csv.reader(io.StringIO(zz.read(m).decode(errors='replace'))))
                print("  ",m,len(rows),"rows; docs:",sorted({r[1][:50] for r in rows[1:40] if len(r)>1})[:8])
            if m.lower().endswith('.xlsx'):
                wb=openpyxl.load_workbook(io.BytesIO(zz.read(m)),read_only=True)
                for ws in wb.worksheets:
                    if 'register' in ws.title.lower():
                        rows=list(ws.iter_rows(values_only=True)); print("  ",m,ws.title,len(rows),"rows; header",rows[0][:8] if rows else None); print("     sample", [str(c)[:40] for c in rows[1]][:6] if len(rows)>1 else None)
PY
ls /home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/mv-conveyance-study/environment/filesystem/*/ | head -20
