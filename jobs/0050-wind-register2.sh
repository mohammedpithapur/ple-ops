# timeout: 120
T=$(ls -d /home/ple/ple/runs/verify-gated-engineer-20261205-041408/attempt1/jobs/*/wind-diaphragm-shear__*/ | head -1)
Z=$(find $T -name submission.zip | head -1)
python3 - "$Z" <<'PY'
import zipfile,sys,io,csv
z=zipfile.ZipFile(sys.argv[1]); print(z.namelist())
n=[x for x in z.namelist() if 'register' in x.lower()]
for x in n:
  data=z.read(x)
  if x.endswith('.csv'):
    rows=list(csv.reader(io.StringIO(data.decode('utf-8','replace'))))
    print(x,len(rows)); [print(r) for r in rows[:14]]
  else: print(x,'(binary',len(data),')')
PY
grep -n -i "register" ~/ple-dev-full/../ple/runs/verify-gated-engineer-20261205-041408/attempt1/jobs/dev/wind*/config.json 2>/dev/null | head -3
