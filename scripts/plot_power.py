#!/usr/bin/env python3
"""
plot_power.py - plot a simulated power trace from vcd2power.py.

    python3 scripts/plot_power.py build/power.csv -o build/power.png

Top: total bits flipped per cycle. Bottom: the same split by CPU part.
"""
import argparse
import csv

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("csv", nargs="?", default="build/power.csv")
    ap.add_argument("-o", "--out", default="build/power.png")
    a = ap.parse_args()

    with open(a.csv) as fh:
        rows = list(csv.DictReader(fh))
    cols = [c for c in rows[0] if c not in ("cycle", "total")]
    x = [int(r["cycle"]) for r in rows]

    fig, (top, bot) = plt.subplots(2, 1, figsize=(10, 6), sharex=True)
    top.plot(x, [int(r["total"]) for r in rows], color="#2c3e50", lw=1)
    top.set_ylabel("bits flipped")
    top.set_title("Simulated power trace (toggle count per cycle)")
    for c in cols:
        bot.plot(x, [int(r[c]) for r in rows], lw=1, label=c)
    bot.set_xlabel("clock cycle")
    bot.set_ylabel("bits flipped")
    bot.legend(ncol=len(cols), fontsize=8, frameon=False)
    for ax in (top, bot):
        ax.spines[["top", "right"]].set_visible(False)
    fig.tight_layout()
    fig.savefig(a.out, dpi=150)
    print(f"saved {a.out}")


if __name__ == "__main__":
    main()
