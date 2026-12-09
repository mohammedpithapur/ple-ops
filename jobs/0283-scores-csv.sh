# timeout: 300
python3 - <<'PY'
import json,glob,os,csv,sys
w=csv.writer(sys.stdout); w.writerow(["run","attempt","task","started","finished","minutes","reward","exception"])
for p in sorted(glob.glob('/home/ple/ple/runs/*/attempt*/jobs/*/*__*/result.json')):
    t=os.path.dirname(p); run=p.split('/runs/')[1].split('/')[0]; a=p.split('/attempt')[1].split('/')[0]
    try: r=json.load(open(p))
    except Exception: continue
    v=(r.get('verifier_result') or {}).get('rewards',{}).get('reward'); e=(r.get('exception_info') or {}).get('exception_type','')
    s,f=r.get('started_at') or '',r.get('finished_at') or ''
    from datetime import datetime
    try: m=round((datetime.fromisoformat(f.replace('Z','+00:00'))-datetime.fromisoformat(s.replace('Z','+00:00'))).total_seconds()/60)
    except Exception: m=''
    w.writerow([run,a,os.path.basename(t).split('__')[0],s[:16],f[:16],m,'' if v is None else round(v,4),e])
PY
