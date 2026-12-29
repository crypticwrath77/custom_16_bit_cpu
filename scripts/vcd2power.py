#!/usr/bin/env python3
"""
vcd2power.py - turn a VCD waveform into a simulated power trace.

Power model: CMOS logic uses power mainly when bits flip, so the power used
in one clock cycle is modelled as the number of bits that changed in that
cycle (the Hamming distance between each signal's old and new value, summed
over all signals). This is the standard toggle-count model for pre-silicon
power side-channel analysis.

Output: a CSV with one row per clock cycle:

    cycle,total,dc0,dmem0,rf0,alu0,core
    0,412,35,120,...

  total  = bits flipped in the whole design that cycle
  dc0... = the same, split by sub-module, so you can see WHICH part of the
           CPU the activity (and later the leakage) comes from.
           "core" is the pipeline's own registers and wires.

Usage:
    python3 scripts/vcd2power.py build/power.vcd -o build/power.csv
    python3 scripts/vcd2power.py build/power.vcd --scope tb_power.dut --regs-only

Options:
    --scope      only count signals under this hierarchy (default: tb_power.dut)
    --clock      clock signal that marks cycle boundaries (default: <scope>.clk)
    --regs-only  count only registers (VCD type "reg"), not wires. Registers
                 are closer to where real power is spent; wires add the
                 activity of combinational logic.
"""
import argparse
import csv
import sys
from collections import defaultdict


def parse_header(fh):
    """Read the VCD header. Returns {id: (scope_path, name, width, vtype)}."""
    scope = []
    sigs = {}
    for line in fh:
        tok = line.split()
        if not tok:
            continue
        if tok[0] == "$scope":
            scope.append(tok[2])
        elif tok[0] == "$upscope":
            scope.pop()
        elif tok[0] == "$var":
            vtype, width, ident, name = tok[1], int(tok[2]), tok[3], tok[4]
            # the same net can appear in several scopes with one id;
            # keep the first (outermost) so each bit is counted once
            if ident not in sigs:
                sigs[ident] = (".".join(scope), name, width, vtype)
        elif tok[0] == "$enddefinitions":
            return sigs
    sys.exit("no $enddefinitions in VCD header")


def flips(old, new):
    """Bits that differ between two binary strings; unknown bits don't count."""
    if old is None or "x" in old or "z" in old or "x" in new or "z" in new:
        return 0
    n = max(len(old), len(new))
    a, b = old.rjust(n, "0"), new.rjust(n, "0")
    return sum(1 for p, q in zip(a, b) if p != q)


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("vcd")
    ap.add_argument("-o", "--out", default="build/power.csv")
    ap.add_argument("--scope", default="tb_power.dut")
    ap.add_argument("--clock", default=None)
    ap.add_argument("--regs-only", action="store_true")
    a = ap.parse_args()
    clock_path = a.clock or f"{a.scope}.clk"

    with open(a.vcd) as fh:
        sigs = parse_header(fh)

        clk_id = None
        tracked = {}            # id -> group name
        for ident, (path, name, width, vtype) in sigs.items():
            full = f"{path}.{name}"
            if full == clock_path:
                clk_id = ident
                continue
            if not (path == a.scope or path.startswith(a.scope + ".")):
                continue
            if a.regs_only and vtype != "reg":
                continue
            rest = path[len(a.scope):].lstrip(".")
            group = rest.split(".")[0] if rest else "core"
            tracked[ident] = group
        if clk_id is None:
            sys.exit(f"clock {clock_path} not found; use --clock")

        groups = sorted(set(tracked.values()))
        value = {}
        cycles = []                      # list of dicts group -> flips
        current = defaultdict(int)
        clk_val = "0"
        started = False

        for line in fh:
            line = line.strip()
            if not line or line[0] in "#$":
                continue
            if line[0] in "bBrR":        # vector: b0101 id
                bits, ident = line[1:].split()
                bits = bits.lower()
            else:                        # scalar: 1id
                bits, ident = line[0].lower(), line[1:]

            if ident == clk_id:
                if clk_val == "0" and bits == "1":      # rising edge
                    if started:
                        cycles.append(current)
                    current = defaultdict(int)
                    started = True
                clk_val = bits
                continue

            g = tracked.get(ident)
            if g is None:
                continue
            f = flips(value.get(ident), bits)
            value[ident] = bits
            if started and f:
                current[g] += f
        if started:
            cycles.append(current)

    with open(a.out, "w", newline="") as fh:
        w = csv.writer(fh)
        w.writerow(["cycle", "total"] + groups)
        for i, c in enumerate(cycles):
            w.writerow([i, sum(c.values())] + [c.get(g, 0) for g in groups])

    print(f"{a.out}: {len(cycles)} cycles, {len(tracked)} signals in "
          f"{len(groups)} groups ({', '.join(groups)})")


if __name__ == "__main__":
    main()
