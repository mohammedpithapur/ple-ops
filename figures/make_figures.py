"""Writeup figures, rebuilt from logged results. Fig 2/4 pick up the 29-task run (results/runs/sub29b*) when it exists."""
import ast, glob, os, re, statistics as st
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
def fig_paired():
    fig, ax = plt.subplots(figsize=(9, 4.3)); ax.axvline(0, color=INK, lw=1)
    for i, (name, ps) in enumerate(EXP):
        d = pairs(ps); y = -i; m = st.mean(d); e = 1.96*st.stdev(d)/len(d)**.5
        ax.scatter(d, [y]*len(d), s=26, color=BLUE, alpha=.28, lw=0)
        ax.plot([m-e, m+e], [y, y], color=ORANGE, lw=3, solid_capstyle="round"); ax.scatter([m],[y], s=75, color=ORANGE, zorder=3)
        ax.text(.345, y, f"{m:+.3f}  (n = {len(d)})", va="center", fontsize=10)
    ax.set_yticks([-i for i in range(len(EXP))], [n for n, _ in EXP]); ax.set_xlim(-.33, .33); ax.set_ylim(-4.6, .6)
    ax.set_xlabel("Change in task score when the feature is added (same task, same time budget)")
    ax.set_title("No added feature moved the score by more than the noise", loc="left", fontsize=13, weight="bold", pad=12)
    ax.grid(axis="x", color=GRID); ax.set_axisbelow(True); ax.tick_params(length=0)
    fig.text(.01, .005, "Dots: single tasks. Orange: mean and 95% interval. GLM-5.3-Flash, 3 h per task.", fontsize=9, color=MUTE)
    fig.tight_layout(rect=(0,.03,1,1)); fig.savefig(f"{H}/fig2_paired.png", dpi=170, bbox_inches="tight"); plt.close(fig)
def fig_causes():
    C = [("Required or forbidden text wrong",113),("Requirement missing from the register",117),("Numeric limit broken",85),("Layout or geometry rule broken",42),
         ("Reported value differs from recalculation",39),("Choice not permitted or not in catalogue",20),("Schedule logic wrong",10)]
    C.sort(key=lambda c: c[1]); fig, ax = plt.subplots(figsize=(9, 3.9)); ax.barh([c[0] for c in C],[c[1] for c in C],color=BLUE,height=.62)
    for i,c in enumerate(C): ax.text(c[1]+1.5,i,str(c[1]),va="center",fontsize=10)
    ax.set_xticks([]); ax.spines["bottom"].set_visible(False); ax.spines["left"].set_visible(False); ax.tick_params(length=0)
    ax.set_title("Why mandatory requirements failed", loc="left", fontsize=13, weight="bold", pad=10)
    fig.text(.01,.005,"Approximate counts of failed requirement groups in 121 graded trials (runs r2-r7 and earlier). About 120 more had no logged reason.",fontsize=9,color=MUTE)
    fig.tight_layout(rect=(0,.03,1,1)); fig.savefig(f"{H}/fig3_causes.png",dpi=170,bbox_inches="tight"); plt.close(fig)
def fig_arch():
    fig, ax = plt.subplots(figsize=(11, 3.7)); ax.set_xlim(0,110); ax.set_ylim(0,37); ax.axis("off")
    B = [(1,"Task text","Exact instruction,\nno hints added","#f2f4f6"),(24,"Work loop","One conversation:\nread, calculate, write\nfiles through tools","#dce8f5"),
         (53,"File gate","Code checks names,\nsheets, formulas,\nIFC networks","#fbe6d6"),(82,"Package","Code tests and\npacks the final\ndeliverables","#fbe6d6")]
    for x,t,s,c in B:
        ax.add_patch(FancyBboxPatch((x,13),21,15,boxstyle="round,pad=0,rounding_size=1.6",fc=c,ec=INK,lw=1))
        ax.text(x+10.5,25,t,ha="center",va="center",weight="bold",fontsize=12); ax.text(x+10.5,18.2,s,ha="center",va="center",fontsize=9.6)
    ar=dict(arrowstyle="-|>",color=INK,lw=1.4)
    for a,b in ((22,24),(45,53),(74,82)): ax.annotate("",(b,20.5),(a,20.5),arrowprops=ar)
    ax.annotate("",(34.5,13),(63.5,13),arrowprops=dict(arrowstyle="-|>",color=ORANGE,lw=1.6,connectionstyle="arc3,rad=-.32"))
    ax.text(49,4.6,"defects go back to the same conversation",ha="center",color=ORANGE,fontsize=10)
    ax.annotate("",(38,28),(31,28),arrowprops=dict(arrowstyle="-|>",color=ORANGE,lw=1.6,connectionstyle="arc3,rad=-1.1"))
    ax.text(34.5,35,"stall recovery: keep the last reasoning, lower the effort, ask for an action",ha="center",color=ORANGE,fontsize=10)
    ax.text(109,1,"Blue: model.  Orange: code.",ha="right",fontsize=9,color=MUTE)
    fig.savefig(f"{H}/fig1_architecture.png",dpi=170,bbox_inches="tight"); plt.close(fig)
def costs():
    rows=[]
    for l in open(os.path.join(H,"..","results","0289-tokens.log")):
        m=re.match(r"^(\S+) (\{.*n_input_tokens.*\})",l)
        if m:
            d=ast.literal_eval(m[2]); rows.append((m[1],d["n_input_tokens"],d["n_cache_tokens"] or 0,d["n_output_tokens"]))
    return rows
if __name__ == "__main__":
    fig_paired(); fig_causes(); fig_arch()
    R=costs(); n=len(R); i,c,o=[sum(r[k] for r in R)/n for k in (1,2,3)]
    print(f"tokens n={n}: in {i/1e6:.2f}M cached {c/1e6:.2f}M ({c/i:.0%}) out {o/1e6:.2f}M")
    print("Neon, no cache discount $%.1f; 3.8 Flash with $0.15 cached $%.1f; Opus with $0.20 cached $%.1f" % (i*3e-6+o*15e-6,(i-c)*1.5e-6+c*.15e-6+o*7.5e-6,(i-c)*4e-6+c*.2e-6+o*20e-6))
