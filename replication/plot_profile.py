"""Illustrative quadrature for the figure; the theorem uses the interval verifiers."""
import argparse
from math import exp, log, log1p, pi
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from scipy.integrate import quad


def profile(delta):
    b = 1 + delta
    def integrand(t, prime_step):
        w = exp(t)
        g = log(2*pi) + prime_step - (1+w) + (t+log(2+w))/2-log1p(w)
        return g**4*w
    left = quad(integrand, log(delta), 0, args=(0,), epsabs=2e-13)[0]
    right = quad(integrand, 0, log(2*b-1), args=(log(2),), epsabs=2e-13)[0]
    return (left+right)/b**3


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("output", type=Path)
    out = ap.parse_args().output
    ds = np.geomspace(2**-20, 1/3, 160)
    ys = [profile(d) for d in ds]
    plt.rcParams.update({"font.size": 9, "font.family": "DejaVu Sans", "svg.hashsalt": "prime-moment-profile"})
    fig, ax = plt.subplots(figsize=(6.45, 2.1))
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.plot(ds, ys, linewidth=2.2, color="#126569")
    ax.scatter([ds[0],ds[-1]],[ys[0],ys[-1]],s=28,color="#994825",zorder=3)
    for i,tag,offset in [(0,r"$b_H$",(5,-11)),(-1,r"$b_L$",(-20,6))]:
        ax.annotate(tag,(ds[i],ys[i]),xytext=offset,textcoords="offset points",color="#833c1e")
    ax.set_xlabel(r"$b-1$")
    ax.set_ylabel(r"$K_{4,2}(b)$")
    ax.grid(axis="y",which="major",color="#d4dada",linewidth=.65)
    ax.spines[["top","right"]].set_visible(False)
    fig.tight_layout(pad=.4)
    with out.open("w", encoding="utf-8", newline="\n") as stream:
        fig.savefig(stream, format="svg", metadata={"Date": None})
    plt.close(fig)


if __name__ == "__main__":
    main()
