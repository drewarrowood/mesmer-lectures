#!/usr/bin/env python3
"""Draw the three diagrams used in the lectures (own work, CC0). Output: docs/img/*.svg and *.png"""
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch
from pathlib import Path

OUT = Path(__file__).resolve().parents[1] / "docs" / "img"
OUT.mkdir(parents=True, exist_ok=True)
INK, PAPER, RED, BLUE, GREY = "#2b2118", "#fbf7ef", "#9c2f2f", "#2f5d8a", "#8a8070"
plt.rcParams["font.family"] = "DejaVu Serif"

def save(fig, name):
    for ext in ("svg", "png"):
        fig.savefig(OUT / f"{name}.{ext}", dpi=170, facecolor=PAPER, bbox_inches="tight")
    plt.close(fig)

# ---------- Plate: the 2x2 table ----------
def table():
    fig, ax = plt.subplots(figsize=(9.2, 6.4)); ax.set_xlim(0, 10); ax.set_ylim(0, 7.2); ax.axis("off")
    fig.patch.set_facecolor(PAPER)
    ax.text(5, 6.95, "The 2×2 design: really magnetized × believed it", ha="center", fontsize=15, color=INK, weight="bold")
    ax.text(5, 6.55, "What each hypothesis predicts, and what the 1784 trials reported (schematic; not a count)", ha="center", fontsize=9.5, color=GREY, style="italic")
    cols = ["Believed magnetism\nwas being applied", "Did not believe\n(blindfolded, unaware)"]
    rows = ["Really\nmagnetized", "Not\nmagnetized\n(sham, or\nunmagnetized\ntree)"]
    x0, y0, w, h = 2.0, 0.5, 3.8, 2.55
    for j, c in enumerate(cols):
        ax.text(x0 + w*j + w/2, y0 + 2*h + 0.25, c, ha="center", va="bottom", fontsize=10.5, color=INK, weight="bold")
    for i, r in enumerate(rows):
        ax.text(x0 - 0.15, y0 + (1-i)*h + h/2, r, ha="right", va="center", fontsize=10.5, color=INK, weight="bold")
    cells = {
      (0,0): ("Fluid: crisis\nImagination: crisis", "Reported: crisis\nordinary session at the baquet", "#e8dcc6"),
      (0,1): ("Fluid: crisis\nImagination: NO crisis", "Reported: often nothing felt\n(magnetized, blindfolded)", "#f1d3d0"),
      (1,0): ("Fluid: NO crisis\nImagination: crisis", "Reported: CRISIS\n(the tree at Passy)", "#f1d3d0"),
      (1,1): ("Fluid: no crisis\nImagination: no crisis", "Baseline: assumed; no trial\ncited for this cell", "#e8dcc6"),
    }
    for (i, j), (pred, obs, col) in cells.items():
        x, y = x0 + w*j, y0 + (1-i)*h
        ax.add_patch(FancyBboxPatch((x+0.06, y+0.06), w-0.12, h-0.12, boxstyle="round,pad=0.02,rounding_size=0.12", fc=col, ec=INK, lw=1.2))
        ax.text(x + w/2, y + h*0.70, pred, ha="center", va="center", fontsize=9.3, color=INK)
        ax.text(x + w/2, y + h*0.27, obs, ha="center", va="center", fontsize=9.3, color=RED if "CRISIS" in obs else BLUE, weight="bold" if "CRISIS" in obs else "normal")
    ax.text(5, 0.12, "Shaded pink = the off-diagonal cells, the only cells where the two hypotheses disagree.\nSources: Rapport des commissaires (1784), 'Septième expérience' and the blindfold trials; Lean: offdiagonal_separates.", ha="center", fontsize=8.2, color=GREY)
    save(fig, "fig-2x2")

# ---------- Plate: confounding diagram ----------
def confound():
    fig, axs = plt.subplots(1, 2, figsize=(10.5, 4.3)); fig.patch.set_facecolor(PAPER)
    def node(ax, xy, text, col=INK):
        ax.add_patch(FancyBboxPatch((xy[0]-1.15, xy[1]-0.32), 2.3, 0.64, boxstyle="round,pad=0.02,rounding_size=0.15", fc="white", ec=col, lw=1.6))
        ax.text(xy[0], xy[1], text, ha="center", va="center", fontsize=9.5, color=col)
    def arrow(ax, a, b, col=INK, ls="-", lw=1.8):
        ax.add_patch(FancyArrowPatch(a, b, arrowstyle="-|>", mutation_scale=16, color=col, lw=lw, linestyle=ls, shrinkA=2, shrinkB=2))
    for ax in axs: ax.set_xlim(0, 6); ax.set_ylim(0, 4.2); ax.axis("off")
    ax = axs[0]; ax.set_title("What I inferred in 1779", fontsize=11.5, color=INK, weight="bold")
    node(ax, (1.2, 1.6), "Magnetizing"); node(ax, (4.8, 1.6), "Crisis")
    arrow(ax, (2.2, 1.6), (3.8, 1.6), RED)
    ax.text(3, 2.1, "regular: crisis follows", ha="center", fontsize=8.5, color=RED)
    ax.text(3, 0.55, "Affirming the consequent:\n'crisis follows magnetizing,\nso crisis shows magnetism'", ha="center", fontsize=8.8, color=GREY, style="italic")
    ax = axs[1]; ax.set_title("What the regularity also allows", fontsize=11.5, color=INK, weight="bold")
    node(ax, (3, 3.5), "Expectation / belief", BLUE); node(ax, (1.2, 1.3), "Magnetizing"); node(ax, (4.8, 1.3), "Crisis")
    arrow(ax, (2.55, 3.15), (1.5, 1.65), BLUE); arrow(ax, (3.45, 3.15), (4.5, 1.65), BLUE)
    arrow(ax, (2.2, 1.3), (3.8, 1.3), GREY, ls="--", lw=1.4)
    ax.text(3, 1.55, "? (untested)", ha="center", fontsize=8.5, color=GREY)
    ax.text(3, 0.35, "Belief travels with the procedure, so belief\nis a confounder until the design separates them", ha="center", fontsize=8.8, color=GREY, style="italic")
    fig.suptitle("A regular effect does not identify its cause", fontsize=14, color=INK, weight="bold", y=1.02)
    save(fig, "fig-confounding")

# ---------- Plate: design with arms ----------
def design():
    fig, ax = plt.subplots(figsize=(9.6, 5.0)); fig.patch.set_facecolor(PAPER); ax.set_xlim(0, 10); ax.set_ylim(0, 5.4); ax.axis("off")
    ax.text(5, 5.1, "A sham-controlled, blinded design (what the arms are for)", ha="center", fontsize=14, color=INK, weight="bold")
    arms = [("Real procedure", "'verum'", BLUE, "Fluid says: crisis.\nImagination says: only if believed."),
            ("Sham procedure", "same gestures, no magnetization\n(the unmagnetized tree)", RED, "Fluid says: no crisis.\nA crisis here refutes the fluid."),
            ("No procedure", "untreated baseline", GREY, "Both say: no crisis.\nTells you the base rate.")]
    for k, (t, sub, col, pred) in enumerate(arms):
        x = 0.4 + k*3.15
        ax.add_patch(FancyBboxPatch((x, 1.5), 2.95, 2.6, boxstyle="round,pad=0.02,rounding_size=0.15", fc="white", ec=col, lw=2))
        ax.text(x+1.475, 3.75, t, ha="center", fontsize=11.5, color=col, weight="bold")
        ax.text(x+1.475, 3.15, sub, ha="center", va="center", fontsize=8.8, color=INK, style="italic")
        ax.text(x+1.475, 2.1, pred, ha="center", va="center", fontsize=8.0, color=INK)
    ax.text(5, 1.0, "Assign arms at random.  Blind the SUBJECT (blindfold; same gestures in every arm).", ha="center", fontsize=9.6, color=INK)
    ax.text(5, 0.6, "Blind the OPERATOR and the SCORER too: an operator who knows the arm can cue the subject (Clever Hans),", ha="center", fontsize=9.6, color=INK)
    ax.text(5, 0.25, "and a scorer who knows the arm can see what they expect.", ha="center", fontsize=9.6, color=INK)
    save(fig, "fig-design")

table(); confound(); design()
print("ok")
