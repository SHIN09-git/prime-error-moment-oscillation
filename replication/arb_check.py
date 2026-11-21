"""Independent ball-arithmetic enclosure using a different mesh and log formula."""
import argparse
import json
from fractions import Fraction as Q
from pathlib import Path

import flint
from flint import arb, ctx, fmpq


def ball(x):
    return arb(fmpq(x.numerator, x.denominator))


def check(b, n):
    # Use a factor 3/2 in x-1. The break at 2 is the only prime power inside.
    breaks = [b]
    while breaks[-1] < 2:
        breaks.append(min(Q(2), 1 + Q(3, 2)*(breaks[-1]-1)))
    breaks.append(2*b)
    total = arb(0)
    for left, right in zip(breaks, breaks[1:]):
        w = (right-left)/n
        offset = (arb.pi()*(4 if left >= 2 else 2)).log()
        for j in range(n):
            x = ball(left+j*w).union(ball(left+(j+1)*w))
            # log(1-x^{-2}) = log(x-1)+log(x+1)-2 log(x)
            g = offset - x + ((x-1).log() + (x+1).log())/2 - x.log()
            total += ball(w)*g**4
    return total/ball(b)**3, (len(breaks)-1)*n


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bits", type=int, default=160)
    parser.add_argument("--cells", type=int, default=768)
    parser.add_argument("--json", type=Path)
    options = parser.parse_args()
    if options.bits < 64 or options.cells < 1:
        parser.error("bits must be at least 64 and cells must be positive")
    ctx.prec = options.bits
    output = {"method": "independent Arb interval sums", "python_flint": flint.__version__,
              "flint": flint.__FLINT_VERSION__, "bits": options.bits,
              "cells_per_band": options.cells}
    for name, base in (("high", Q(1048577,1048576)), ("low", Q(4,3))):
        value, count = check(base, options.cells)
        ok = value > arb(fmpq(7,50)) if name == "high" else value < arb(fmpq(3,2500))
        if not ok:
            raise ArithmeticError(f"{name}: target not certified")
        output[name] = {"b": str(base), "cells": count, "enclosure": value.str(18),
                        "lower_endpoint": value.lower().str(18),
                        "upper_endpoint": value.upper().str(18), "threshold_pass": True}
    payload = json.dumps(output, indent=2) + "\n"
    if options.json:
        options.json.write_text(payload, encoding="ascii", newline="\n")
    else:
        print(payload, end="")


if __name__ == "__main__":
    main()
