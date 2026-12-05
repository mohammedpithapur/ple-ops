# timeout: 120
T=$(ls -d /home/ple/ple/runs/verify-gated-engineer-20261205-041408/attempt1/jobs/*/wind-diaphragm-shear__*/ | head -1)
Z=$(find $T -name submission.zip | head -1)
~/ple-harness/.venv/bin/python 2>/dev/null -V; PY=$(ls ~/ple-harness/.venv/bin/python 2>/dev/null || echo python3); pip list 2>/dev/null | grep -i openpyxl; cd ~/ple && source ~/.local/bin/env && uv run --with openpyxl python - "$Z" <<'PY'
import zipfile,sys,io,openpyxl
wb=openpyxl.load_workbook(io.BytesIO(zipfile.ZipFile(sys.argv[1]).read('constraint_register.xlsx')))
for ws in wb.worksheets:
  rows=list(ws.iter_rows(values_only=True)); print('==',ws.title,len(rows))
  for r in rows[:16]: print([str(c)[:60] for c in r])
PY
