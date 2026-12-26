#!/usr/bin/env python3
"""
plot_probe.py - bar chart of Prime+Probe times per cache line.

    python3 scripts/plot_probe.py                     # reads build/probe.csv
    python3 scripts/plot_probe.py build/probe.csv --secret 11 -o build/probe.png
"""
import argparse
import csv

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("csv", nargs="?", default="build/probe.csv")
    ap.add_argument("--secret", type=int, help="true secret, marked on the plot")
    ap.add_argument("-o", "--out", default="build/probe.png")
    a = ap.parse_args()

    with open(a.csv) as fh:
        rows = list(csv.DictReader(fh))
    lines = [int(r["line"]) for r in rows]
    times = [int(r["cycles"]) for r in rows]
    guess = lines[times.index(max(times))]

    colors = ["#c0392b" if l == guess else "#7f8c8d" for l in lines]
    fig, ax = plt.subplots(figsize=(8, 4))
    ax.bar(lines, times, color=colors)
    ax.set_xticks(lines)
    ax.set_xlabel("cache line (probed address 0x40 + line)")
    ax.set_ylabel("probe time (cycles)")
    title = f"Prime+Probe on CPU-16: slowest line = {guess}"
    if a.secret is not None:
        title += f"  (secret = {a.secret}, {'recovered' if guess == a.secret else 'missed'})"
    ax.set_title(title)
    ax.spines[["top", "right"]].set_visible(False)
    fig.tight_layout()
    fig.savefig(a.out, dpi=150)
    print(f"saved {a.out}  (guess = {guess})")


if __name__ == "__main__":
    main()
