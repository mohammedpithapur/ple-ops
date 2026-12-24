"""Writeup figures, rebuilt from logged results. Fig 2/4 pick up the 29-task run (results/runs/sub29b*) when it exists."""
import ast, glob, json, os, re, statistics as st
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch
H = os.path.dirname(os.path.abspath(__file__)); RUNS = os.path.join(H, "..", "results", "runs")
INK, MUTE, BLUE, ORANGE, GRID = "#1f2933", "#66727f", "#2563a8", "#c8641b", "#e3e7eb"
plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 11, "text.color": INK, "axes.labelcolor": INK,
  "xtick.color": MUTE, "ytick.color": INK, "axes.edgecolor": GRID, "axes.spines.top": False, "axes.spines.right": False})
def scores(run):
    out = {}
    for f in sorted(glob.glob(f"{RUNS}/{run}/*.txt")):  # a retried task keeps its last attempt
        m = re.search(r'"reward":\s*([-0-9.e]+)', open(f, errors="replace").read())
        if m: out[os.path.basename(f).split(".")[0]] = float(m[1])
    return out
T6 = ["cooling-water-flush-plan","foundation-strategy","frame-extension-method","heat-rejection-life-cycle-cost","lv-cable-sizing","mv-conveyance-study"]
FIRST = {"r11pa1": dict(zip(T6,[.206,.359,.310,.193,.285,.153])), "r11ta1": dict(zip(T6,[.211,.275,.342,.157,.251,.106]))}  # changes.md; packs overwritten by the rerun
def pairs(ps):
    d = []
    for a, b in ps:
        A, B = FIRST.get(a) or scores(a), FIRST.get(b) or scores(b); d += [B[t]-A[t] for t in A if t in B]
    return d
EXP = [("Files, notes and checks added\nto the plain loop", [("r9pa","r9ta"),("r9pb","r9tb")]),
  ("End-of-run file gate", [("r11pa1","r11ta1"),("r11pa","r11ta"),("r11pb","r11tb"),("r11pb1","r11tb1")]),
  ("Independent reviewers", [("r12pa","r12ta"),("r12pb","r12tb")]),
  ("Independent requirement list", [("r13pa","r13ta")]),
  ("Requirement list + code check", [("r14pa","r14ta")])]
DEV = json.load(open(os.path.join(RUNS, "devrun_scores.json")))
def dpair(r1, a, r2, b, drop=()):  # GitHub runs, Nemotron
    A, B = DEV[r1][a], DEV[r2][b]
    return [B[t]["reward"] - A[t]["reward"] for t in sorted(A) if t in B and t not in drop and None not in (A[t]["reward"], B[t]["reward"])]
NEW = [("Larger memory, review pass,\nreminders, citation repair", dpair("5","A","5","E")), ("Two auditors of finished files", dpair("6","S","8","U")),
  ("Two readers, documents only", dpair("6","S","7","R",("eor-review-corrections",)))]
T95 = {6: 2.571, 8: 2.365, 12: 2.201, 17: 2.120}
def half(d): return T95[len(d)]*st.stdev(d)/len(d)**.5
def fig_paired():
    fig, ax = plt.subplots(figsize=(9.4, 6)); ax.axvline(0, color=INK, lw=1)
    ALL = [(n, pairs(ps)) for n, ps in EXP] + NEW
    for i, (name, d) in enumerate(ALL):
        y = -i; m = st.mean(d); e = half(d)
        ax.scatter(d, [y]*len(d), s=26, color=BLUE, alpha=.28, lw=0)
        ax.plot([m-e, m+e], [y, y], color=ORANGE, lw=3, solid_capstyle="round"); ax.scatter([m],[y], s=75, color=ORANGE, zorder=3)
        ax.text(.78, y, f"{m:+.3f}  (n = {len(d)})", va="center", fontsize=10)
    ax.set_yticks([-i for i in range(len(ALL))], [n for n, _ in ALL]); ax.set_xlim(-.33, .75); ax.set_ylim(-len(ALL)+.4, .6); ax.axhline(-4.5, color=MUTE, lw=.8, ls=":")
    ax.set_xlabel("Change in task score when the feature is added (same task, same time budget)")
    ax.set_title("Memory and review helped; most added helpers did not", loc="left", fontsize=13, weight="bold", pad=12)
    ax.grid(axis="x", color=GRID); ax.set_axisbelow(True); ax.tick_params(length=0)
    fig.text(.01, .005, "Dots: single tasks. Orange: mean and 95% interval. Above the dotted line: GLM-5.3-Flash. Below: Nemotron 3.5 Super VL. Our faulty table check was active on design tasks.", fontsize=9, color=MUTE)
    fig.tight_layout(rect=(0,.03,1,1)); fig.savefig(f"{H}/fig2_paired.png", dpi=170, bbox_inches="tight"); plt.close(fig)
def fig_check():
    fig, axs = plt.subplots(1, 3, figsize=(9.4, 3.3)); L = ["With our\nfaulty check", "Check\nremoved"]
    for ax, t, v, f in zip(axs, ("Rows in the requirement table","Mandatory requirements found","Requirement groups credited"), ((30,152),(20,70),(32,61)), ("{}","{}%","{}%")):
        ax.bar(L, v, color=[ORANGE, BLUE], width=.6); ax.set_title(t, fontsize=11, loc="left"); ax.set_yticks([]); ax.spines["left"].set_visible(False); ax.tick_params(length=0); ax.set_ylim(0, max(v)*1.18)
        for i, x in enumerate(v): ax.text(i, x+max(v)*.03, f.format(x), ha="center", fontsize=12, weight="bold")
    fig.suptitle("One wrong check cut the agent's own correct work", x=.01, ha="left", fontsize=13, weight="bold")
    fig.text(.01, .005, "Seismic design task, one run each (Dec 23 and Dec 24). Other harness settings also differed slightly between the runs.", fontsize=9, color=MUTE)
    fig.tight_layout(rect=(0,.05,1,.97)); fig.savefig(f"{H}/fig3_check.png", dpi=170, bbox_inches="tight"); plt.close(fig)
def fig_causes():
    C = [("Required or forbidden text wrong",113),("Requirement missing from the register",117),("Numeric limit broken",85),("Layout or geometry rule broken",42),
         ("Reported value differs from recalculation",39),("Choice not permitted or not in catalogue",20),("Schedule logic wrong",10)]
    C.sort(key=lambda c: c[1]); fig, ax = plt.subplots(figsize=(9, 3.9)); ax.barh([c[0] for c in C],[c[1] for c in C],color=BLUE,height=.62)
    for i,c in enumerate(C): ax.text(c[1]+1.5,i,str(c[1]),va="center",fontsize=10)
    ax.set_xticks([]); ax.spines["bottom"].set_visible(False); ax.spines["left"].set_visible(False); ax.tick_params(length=0)
    ax.set_title("Why mandatory requirements failed", loc="left", fontsize=13, weight="bold", pad=10)
    fig.text(.01,.005,"Approximate counts of failed requirement groups in 121 graded trials (runs r2-r7 and earlier). About 120 more had no logged reason.",fontsize=9,color=MUTE)
    fig.tight_layout(rect=(0,.03,1,1)); fig.savefig(f"{H}/fig4_causes.png",dpi=170,bbox_inches="tight"); plt.close(fig)
def fig_arch():
    fig, ax = plt.subplots(figsize=(11.5, 5)); ax.set_xlim(0,115); ax.set_ylim(0,50); ax.axis("off"); M, C, N = "#dce8f5", "#fbe6d6", "#f2f4f6"
    B = [(1,24,20,"Task text","Exact instruction,\nno hints added",N),(27,24,24,"Builder","One conversation:\nread, calculate, write\nfiles through tools",M),(57,24,24,"Review passes","Same conversation, in\nthe time that is left",M),
         (87,24,27,"File gate","Templates, schemas,\nbuilding-model rules,\ncitations, packing",C),(27,3,24,"Two readers","Same files, do not see\nthe builder's work",M)]
    for x,y,w,t,s,c in B:
        ax.add_patch(FancyBboxPatch((x,y),w,15,boxstyle="round,pad=0,rounding_size=1.6",fc=c,ec=INK,lw=1))
        ax.text(x+w/2,y+12,t,ha="center",va="center",weight="bold",fontsize=12); ax.text(x+w/2,y+5.3,s,ha="center",va="center",fontsize=9.6)
    ar=dict(arrowstyle="-|>",color=INK,lw=1.4)
    for p,q in (((21,31.5),(27,31.5)),((51,31.5),(57,31.5)),((81,31.5),(87,31.5)),((11,24),(27,10.5)),((51,10.5),(66,24))): ax.annotate("",q,p,arrowprops=ar)
    ax.text(62,12.5,"findings, each checked\nagainst the source",fontsize=9.6,color=INK,va="center")
    ax.annotate("",(70,39),(100,39),arrowprops=dict(arrowstyle="-|>",color=ORANGE,lw=1.6,connectionstyle="arc3,rad=.3")); ax.text(85,46.5,"defects go back",ha="center",color=ORANGE,fontsize=10)
    ax.annotate("",(43,39),(35,39),arrowprops=dict(arrowstyle="-|>",color=ORANGE,lw=1.6,connectionstyle="arc3,rad=-1.0")); ax.text(39,46.5,"stall recovery, reminders",ha="center",color=ORANGE,fontsize=10)
    ax.text(114,1,"Blue: model.  Orange: code.",ha="right",fontsize=9,color=MUTE); fig.savefig(f"{H}/fig1_architecture.png",dpi=170,bbox_inches="tight"); plt.close(fig)
def costs():
    rows=[]
    for l in open(os.path.join(H,"..","results","0289-tokens.log")):
        m=re.match(r"^(\S+) (\{.*n_input_tokens.*\})",l)
        if m:
            d=ast.literal_eval(m[2]); rows.append((m[1],d["n_input_tokens"],d["n_cache_tokens"] or 0,d["n_output_tokens"]))
    return rows
if __name__ == "__main__":
    fig_paired(); fig_check(); fig_causes(); fig_arch()
    for n, d in [(n, pairs(ps)) for n, ps in EXP] + NEW: print(n.replace("\n"," "), len(d), f"{st.mean(d):+.3f} +-{half(d):.3f}")
    R=costs(); n=len(R); i,c,o=[sum(r[k] for r in R)/n for k in (1,2,3)]
    print(f"tokens n={n}: in {i/1e6:.2f}M cached {c/1e6:.2f}M ({c/i:.0%}) out {o/1e6:.2f}M")
    print("Neon, no cache discount $%.1f; 3.8 Flash with $0.15 cached $%.1f; Opus with $0.20 cached $%.1f" % (i*3e-6+o*15e-6,(i-c)*1.5e-6+c*.15e-6+o*7.5e-6,(i-c)*4e-6+c*.2e-6+o*20e-6))
