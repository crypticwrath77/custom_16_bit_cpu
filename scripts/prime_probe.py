#!/usr/bin/env python3
"""
prime_probe.py - generate the Prime+Probe attack program for the CPU-16
pipeline as a hex file that imem.v can load.

    python3 scripts/prime_probe.py --secret 11 > out.hex
    python3 scripts/prime_probe.py --secret 11 --list     (annotated listing)

Memory layout (word addresses; dcache index = addr[3:0], 16 lines):
    0x40-0x4F  attacker's buffer: one address per cache line (tag 0x004)
    0x80-0x8F  victim's table: victim loads table[secret] (tag 0x008),
               which lands in cache line `secret`
    0xC0-0xCF  results: probe time for line i is stored at 0xC0 + i
    0xFFF0     cycle counter (uncached)

Attack:
    1. PRIME  - attacker loads 0x40..0x4F, filling all 16 lines
    2. VICTIM - victim loads 0x80 + secret, evicting the attacker from
                line `secret`
    3. PROBE  - for each line i, attacker times a load of 0x40 + i with
                the cycle counter and stores the time at 0xC0 + i.
                Line `secret` misses (slow); every other line hits (fast).

Registers:
    r0 = 0 (hardwired)     r1 = 0xFFF0 (counter)   r2 = pointer
    r3 = t0 / loop bound   r4 = scratch            r5 = 1
    r6 = t1 / time         r7 = result pointer
"""
import argparse
import sys

OP = {"ADD": 0x0, "SUB": 0x1, "NOR": 0x4, "LOAD": 0x6, "STORE": 0x7,
      "BNE": 0xA, "HALT": 0xB, "LDI": 0xC}


def r_type(op, rd, rs1, rs2):
    return (OP[op] << 12) | (rd << 9) | (rs1 << 6) | (rs2 << 3)


def ldi(rd, imm8):
    return (OP["LDI"] << 12) | (rd << 9) | (imm8 & 0xFF)


def load(rd, ra):            # rd = mem[R[ra]]
    return (OP["LOAD"] << 12) | (rd << 9) | (ra << 6)


def store(ra, rs):           # mem[R[ra]] = R[rs]
    return (OP["STORE"] << 12) | (ra << 9) | (rs << 6)


def bne(rs1, rs2, off):      # target = pc_of_branch + off
    return (OP["BNE"] << 12) | (rs1 << 9) | (rs2 << 6) | (off & 0x3F)


def halt():
    return OP["HALT"] << 12


def program(secret):
    if not 0 <= secret <= 15:
        sys.exit("secret must be 0..15 (one of the 16 cache lines)")
    p = []

    def emit(word, text):
        p.append((word, text))
        return len(p) - 1

    emit(ldi(1, 0x0F),        "LDI  r1, 0x0F")
    emit(r_type("NOR", 1, 1, 1), "NOR  r1, r1, r1        ; r1 = 0xFFF0 (counter)")
    emit(ldi(5, 1),           "LDI  r5, 1              ; constant 1")

    # ---- 1. PRIME: load 0x40..0x4F, one per cache line ----
    emit(ldi(2, 0x40),        "LDI  r2, 0x40           ; PRIME")
    emit(ldi(3, 0x50),        "LDI  r3, 0x50           ; end of buffer")
    prime = emit(load(4, 2),  "LOAD r4, [r2]           ; fill line r2[3:0]")
    emit(r_type("ADD", 2, 2, 5), "ADD  r2, r2, r5")
    b = len(p)
    emit(bne(2, 3, prime - b), f"BNE  r2, r3, {prime - b}       ; loop 16 times")

    # ---- 2. VICTIM: one secret-dependent load ----
    emit(ldi(6, 0x80 + secret), f"LDI  r6, 0x{0x80 + secret:02X}           ; VICTIM: table + secret")
    emit(load(4, 6),          "LOAD r4, [r6]           ; evicts attacker from line `secret`")

    # ---- 3. PROBE: time each of the 16 lines ----
    emit(ldi(2, 0x40),        "LDI  r2, 0x40           ; PROBE")
    emit(ldi(7, 0xC0),        "LDI  r7, 0xC0           ; results")
    probe = emit(load(3, 1),  "LOAD r3, [r1]           ; t0 = counter")
    emit(load(4, 2),          "LOAD r4, [r2]           ; the timed load")
    emit(load(6, 1),          "LOAD r6, [r1]           ; t1 = counter")
    emit(r_type("SUB", 6, 6, 3), "SUB  r6, r6, r3         ; time = t1 - t0")
    emit(store(7, 6),         "STORE [r7], r6          ; results[i] = time")
    emit(r_type("ADD", 2, 2, 5), "ADD  r2, r2, r5")
    emit(r_type("ADD", 7, 7, 5), "ADD  r7, r7, r5")
    emit(ldi(3, 0x50),        "LDI  r3, 0x50")
    b = len(p)
    emit(bne(2, 3, probe - b), f"BNE  r2, r3, {probe - b}       ; loop 16 times")
    emit(halt(),              "HALT")
    return p


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--secret", type=int, default=11, help="0..15 (default 11)")
    ap.add_argument("--list", action="store_true", help="print an annotated listing")
    a = ap.parse_args()
    for addr, (word, text) in enumerate(program(a.secret)):
        print(f"{addr:3d}  {word:04X}   {text}" if a.list else f"{word:04X}")


if __name__ == "__main__":
    main()
