
# Hard clashes in an IFC, the way ifcclash/Bonsai finds them: every IfcElement except
# feature elements (openings), BVH protrusion > 2 mm and same-elevation collisions, plus
# exact AABB overlap of box-shaped meshes. Native crashes stay in a child process.
import json, multiprocessing, os, sys, time
TOL_M = 0.002
CAP = 200000  # stop counting pairs here: the count only has to show the model is wrong
def solid(model):
    return [e for e in model.by_type("IfcElement") if not e.is_a("IfcFeatureElement")]
def label(e):
    return (e.Name or e.is_a())[:40]
def bvh(path, out):
    import ifcopenshell, ifcopenshell.geom
    model = ifcopenshell.open(path); els = solid(model); pairs = []
    if els:
        tree = ifcopenshell.geom.tree()
        it = ifcopenshell.geom.iterator(ifcopenshell.geom.settings(), model, 1, include=els)
        if it.initialize():
            while True:
                tree.add_element(it.get())
                if not it.next():
                    break
            for res in (tree.clash_intersection_many(els, els, tolerance=TOL_M, check_all=False),
                        tree.clash_collision_many(els, els, allow_touching=False)):
                for c in res:
                    pairs.append([c.a.GlobalId, c.b.GlobalId])
    json.dump(pairs, open(out, "w"))
def boxes(model):
    import ifcopenshell.geom, numpy as np
    s = ifcopenshell.geom.settings(); s.set("use-world-coords", True)
    out = {}
    it = ifcopenshell.geom.iterator(s, model, 1, include=solid(model))
    if not it.initialize():
        return out
    while True:
        g = it.get(); v = np.array(g.geometry.verts, dtype=float).reshape(-1, 3) * 1000.0
        if len(v):
            lo, hi = v.min(0), v.max(0); f = np.array(g.geometry.faces).reshape(-1, 3)
            vol = abs(float(np.einsum('ij,ij->i', v[f[:, 0]], np.cross(v[f[:, 1]], v[f[:, 2]])).sum())) / 6.0 if len(f) else 0.0
            box = float(np.prod(np.maximum(hi - lo, 1e-9)))
            isbox = vol / box > 0.98 if box > 0 else False
            if not isbox:
                # a round pipe or duct: keep the square inscribed in its cross-section
                # (0.707 of the diameter), so AABB overlap means the solids overlap
                d = hi - lo; small = np.argsort(d)[:2]; cut = np.zeros(3); cut[small] = d[small] * 0.1465
                lo, hi = lo + cut, hi - cut
            out[g.guid] = (lo, hi, isbox)
        if not it.next():
            break
    return out
def check(path, budget):
    import ifcopenshell
    model = ifcopenshell.open(path)
    els = {e.GlobalId: e for e in solid(model)}
    found = set()
    tmp = path + ".clash.json"
    try:
        p = multiprocessing.get_context("spawn").Process(target=bvh, args=(path, tmp)); p.start()
        p.join(budget)
        if p.is_alive():
            p.terminate(); print("CLASHNOTE BVH timed out; AABB only")
        elif os.path.exists(tmp):
            found |= {frozenset(x) for x in json.load(open(tmp)) if x[0] != x[1]}
    except Exception as exc:
        print(f"CLASHNOTE BVH failed: {exc}")
    finally:
        if os.path.exists(tmp):
            os.remove(tmp)
    try:
        b = boxes(model)
    except Exception as exc:
        b = {}; print(f"CLASHNOTE AABB failed: {exc}")
    scale = None
    if len(b) >= 10:
        import numpy as np
        lo = np.min([v[0] for v in b.values()], axis=0); hi = np.max([v[1] for v in b.values()], axis=0)
        span = hi - lo
        built = [e for e in els.values() if e.is_a("IfcBuildingElement") or e.is_a("IfcFurnishingElement")
                 or e.is_a("IfcCovering") or e.is_a("IfcDistributionElement")]
        if built and max(span[0], span[1]) < 1000.0:
            # data-hall (3pipe, 3strong): 1,845 entities inside a 30 mm cube, metres written into a millimetre model
            scale = (f"the whole model spans only {span[0]:.0f} x {span[1]:.0f} x {span[2]:.0f} mm: lengths are probably"
                     " in metres while the IFC length unit is millimetres (or a placement drops the unit conversion);"
                     " every element then overlaps every other")
        elif built and max(span) > 5.0e6:
            scale = (f"the model spans {span[0]/1000:.0f} x {span[1]/1000:.0f} x {span[2]/1000:.0f} m: lengths are probably"
                     " in millimetres while the IFC length unit is metres")
    keys = sorted(b, key=lambda k: b[k][0][0]); where = {}
    capped = False
    for i, a in enumerate(keys):
        if len(found) >= CAP:
            capped = True; break
        la, ha, boxa = b[a]
        for c in keys[i + 1:]:
            lc, hc, boxc = b[c]
            if lc[0] >= ha[0] - 2.0:
                break
            ov = [min(ha[k], hc[k]) - max(la[k], lc[k]) for k in range(3)]
            if min(ov) > 2.0:
                pair = frozenset((a, c))
                where[pair] = [round((max(la[k], lc[k]) + min(ha[k], hc[k])) / 2) for k in range(3)]
                found.add(pair)
    by = {}
    for pair in found:
        a, c = sorted(pair, key=lambda g: label(els[g]) if g in els else g)
        if a in els and c in els:
            key = f"{els[a].is_a()} x {els[c].is_a()}"
            by.setdefault(key, []).append(f"{label(els[a])} x {label(els[c])} at {where.get(pair, '?')} mm")
    return len(found), by, scale, capped
if __name__ == "__main__":
    t0 = time.time()
    for root, _, files in os.walk(sys.argv[1]):
        for f in files:
            if f.lower().endswith(".ifc"):
                p = os.path.join(root, f)
                try:
                    n, by, scale, capped = check(p, max(20.0, float(sys.argv[2]) - (time.time() - t0)))
                except Exception as exc:
                    print(f"CLASHNOTE {f}: {exc}"); continue
                if scale:
                    print(f"IFCSCALE {os.path.relpath(p, sys.argv[1])}: {scale}")
                if n:
                    kinds = "; ".join(f"{k}: {len(v)} (e.g. {v[0]})" for k, v in sorted(by.items(), key=lambda kv: -len(kv[1]))[:6])
                    print(f"IFCCLASH {os.path.relpath(p, sys.argv[1])}: {'at least ' if capped else ''}{n} hard clashes (solids overlapping by more than 2 mm). {kinds}")
