# timeout: 120
python3 - <<'PY'
import json,glob,collections
g=json.load(open(glob.glob('/home/ple/ple/runs/flood4-graded/attempt*/jobs/*/frame*/verifier/grade.json')[0]))
items=g['metrics']['field_eng']['items']
c=collections.Counter(f for it in items for f in (it.get('failed_families') or []))
print("failed families over", len(items), "items:", c.most_common())
shown=collections.Counter()
for it in items:
    for f in it.get('failed_families') or []:
        if shown[f]<2:
            shown[f]+=1; print(f, it['item_id'], str(it['details'].get(f))[:300])
print("G per item:", collections.Counter(it['G'] for it in items))
PY
