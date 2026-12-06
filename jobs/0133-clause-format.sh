# timeout: 120
D=/home/ple/.cache/plebench/tasks/9ca4de831267dd81750f958c6c6c58df6407104b/tasks/frame-extension-method/environment/filesystem/field_eng__constructability_4d__blind
ls $D/rules | head -40 | tr '\n' ' '; echo
F=$(ls $D/rules/*1926*451* 2>/dev/null | head -1); [ -z "$F" ] && F=$(ls $D/rules/*.md | head -1); echo "== $F"; grep -n -E "shall|must|not exceed|at least" $F | head -12 | cut -c1-200
echo "== headings"; grep -n -E "^#|^\(|^[0-9]+\.|^§" $F | head -15 | cut -c1-120
echo "== instruction rules on register"; grep -i -n -E "register|clause|row" $D/handover/instruction_to_engineer.md $D/task.md 2>/dev/null | head -20 | cut -c1-260
echo "== our flooded rows (sample)"; grep "S0" ~/flood-splice.txt | head -2
python3 - <<'PY'
import zipfile,glob,io,csv
z=glob.glob('/home/ple/flood-entry/artifacts/frame-extension-method/**/*.zip',recursive=True)[0]
zz=zipfile.ZipFile(z); n=[m for m in zz.namelist() if 'register' in m.lower()][0]
rows=list(csv.reader(io.StringIO(zz.read(n).decode())))
for r in rows[:6]+rows[36:42]: print([c[:60] for c in r])
PY
