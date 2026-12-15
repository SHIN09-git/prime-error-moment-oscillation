"""Independent high-precision diagnostic, not the interval proof.

Usage: python replay.py bounds.json. Requires mpmath. Uses two exponential
changes of variable at x=1 and unrelated quadrature, not certificate.py.
"""
import json
from pathlib import Path
import sys
from mpmath import mp

mp.dps = 65
data = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))


def negative(s, h):
    # x=1-h*exp(-s), no prime reciprocal is crossed
    d = h*mp.exp(-s)
    return (-mp.log1p(-d)-mp.euler-(1-d)
            +(mp.log(2-d)-mp.log(h)+s)/2)


def positive(s, h):
    d = h*mp.exp(-s)
    return (mp.log(2*mp.pi)-1-d+(mp.log(h)-s
            +mp.log(2+d)-2*mp.log1p(d))/2)


def direct(x, shift):
    return mp.log(2*mp.pi)+shift*mp.log(2)-x+mp.log1p(-1/x**2)/2


def moment(b, p):
    if b < 1:
        def wing(func, h):
            return h*mp.quad(lambda s: mp.exp(-s)*func(s,h)**p,
                             [0, 2, 5, 10, 20, 40, 80, 160, 320])
        value = wing(negative, 1-b)+wing(positive, 2*b-1)
    else:
        value = (mp.quad(lambda x: direct(x, 0)**p, [b,2])
                 +mp.quad(lambda x: direct(x, 1)**p, [2,2*b]))
    return value/b**(1+p//2)


for case, record in data["witnesses"].items():
    for power, (lo,hi) in record["bounds"].items():
        val = moment(mp.mpf(record["base_numerator"])/data["base_denominator"],
                     int(power))
        print(case, power, mp.nstr(val,40))
        if not lo < val*data["bound_scale"] < hi:
            raise SystemExit("diagnostic not strictly inside certificate")
print("All five diagnostics strictly inside; this is not an interval check.")
