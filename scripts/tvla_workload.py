#!/usr/bin/env python3
"""
tvla_workload.py - a tiny program where a secret key meets an input, used
to test which cycles and modules of the CPU leak data through power.

    python3 scripts/tvla_workload.py --key 0x5A --input 0x3C > out.hex
    python3 scripts/tvla_workload.py --key 0x5A --input 0x3C --list

What it does (all values 8-bit, because LDI loads an 8-bit immediate):
    1. setup:   store the key at address 0x20 (like a key kept in memory)
    2. load:    read the key back into a register      r4 = mem[0x20]
    3. combine: result = input XOR key                 r5 = r3 ^ r4
                (no XOR instruction, so it's built from 4 NANDs)
    4. store:   write the result to address 0x21      mem[0x21] = r5

This is the "fixed vs random" workload for the leakage test (TVLA):
the key stays the same in every run, and only the input changes.

Note: the input is an LDI immediate, so it is part of the instruction
word itself. Fetching and decoding it also flips bits that depend on it.
That's realistic (a constant in code), just keep it in mind when you
read the results.

Registers:
    r1 = address    r2, r6, r7 = scratch    r3 = input
    r4 = key        r5 = result
"""
import argparse

OP = {"NAND": 0x3, "LOAD": 0x6, "STORE": 0x7, "HALT": 0xB, "LDI": 0xC}

KEY_ADDR = 0x20
OUT_ADDR = 0x21


def r_type(op, rd, rs1, rs2):
    return (OP[op] << 12) | (rd << 9) | (rs1 << 6) | (rs2 << 3)


def ldi(rd, imm8):
    return (OP["LDI"] << 12) | (rd << 9) | (imm8 & 0xFF)


def load(rd, ra):            # rd = mem[R[ra]]
    return (OP["LOAD"] << 12) | (rd << 9) | (ra << 6)


def store(ra, rs):           # mem[R[ra]] = R[rs]
    return (OP["STORE"] << 12) | (ra << 9) | (rs << 6)


def program(key, inp):
    p = []

    def emit(word, text):
        p.append((word, text))

    # 1. setup: put the key in memory
    emit(ldi(1, KEY_ADDR),          f"LDI   r1, 0x{KEY_ADDR:02X}        ; r1 = key address")
    emit(ldi(2, key),               f"LDI   r2, 0x{key:02X}        ; r2 = key")
    emit(store(1, 2),               "STORE r1, r2          ; mem[0x20] = key")
    emit(ldi(2, 0),                 "LDI   r2, 0           ; clear r2")

    # 2. load the input and the key
    emit(ldi(3, inp),               f"LDI   r3, 0x{inp:02X}        ; r3 = input")
    emit(load(4, 1),                "LOAD  r4, r1          ; r4 = key (from memory)")

    # 3. r5 = r3 XOR r4, with four NANDs
    emit(r_type("NAND", 6, 3, 4),   "NAND  r6, r3, r4      ; t = ~(a & b)")
    emit(r_type("NAND", 2, 3, 6),   "NAND  r2, r3, r6      ; ~(a & t)")
    emit(r_type("NAND", 7, 4, 6),   "NAND  r7, r4, r6      ; ~(b & t)")
    emit(r_type("NAND", 5, 2, 7),   "NAND  r5, r2, r7      ; r5 = a ^ b")

    # 4. store the result
    emit(ldi(1, OUT_ADDR),          f"LDI   r1, 0x{OUT_ADDR:02X}        ; r1 = result address")
    emit(store(1, 5),               "STORE r1, r5          ; mem[0x21] = input ^ key")
    emit(OP["HALT"] << 12,          "HALT")
    return p


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--key", type=lambda s: int(s, 0), default=0x5A)
    ap.add_argument("--input", type=lambda s: int(s, 0), default=0x3C)
    ap.add_argument("--list", action="store_true", help="annotated listing")
    a = ap.parse_args()
    for v, n in ((a.key, "key"), (a.input, "input")):
        if not 0 <= v <= 0xFF:
            ap.error(f"{n} must be 0..255 (8-bit)")

    for i, (word, text) in enumerate(program(a.key, a.input)):
        print(f"{i:02X}: {word:04X}   {text}" if a.list else f"{word:04X}")


if __name__ == "__main__":
    main()
