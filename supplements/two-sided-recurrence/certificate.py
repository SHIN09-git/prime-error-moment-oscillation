"""Deterministic, standard-library integer certificate for the two-sided moment note.

Python 3.10+. No zero tables, floating point, imports from the main project, or network.
Proof of the inequalities used here is in proof.md. This is not a proof of RH.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial
import json

S = 1 << 152
TERMS = 52
ORDER = 48
BITS = 128
HARMONIC = 8192
STEP = 10**18
BASES = {
    "fourth_high": (8514147, (4, 6)),
    "fourth_low":  (22610265, (4,)),
    "second_high": (8772728, (2,)),
    "second_low":  (22098473, (2,)),
}
DEN = 1 << 24


def require(cond, msg):
    if not cond:
        raise ArithmeticError(msg)


def floor(x):
    return x.numerator // x.denominator


def ceil(x):
    return -floor(-x)


def up(a, b):
    return -((-a) // b)


def log_component(u):
    require(1 <= u <= 2, "log range")
    z = S*(u-1)/(u+1)
    lo, hi = floor(z), ceil(z)
    a, b = lo*lo // S, up(hi*hi, S)
    left = right = 0
    for k in range(TERMS):
        left += lo // (2*k+1)
        right += up(hi, 2*k+1)
        lo = lo*a // S
        hi = up(hi*b, S)
    rem = up(9*S, 4*(2*TERMS+1)*3**(2*TERMS+1))
    return 2*left, 2*right + rem


LN2 = log_component(F(2))


@lru_cache(maxsize=None)
def log_I(x):
    x = F(x)
    require(x > 0, "nonpositive argument")
    m = x.numerator.bit_length() - x.denominator.bit_length()
    u = x / F(2)**m
    if u < 1:
        m -= 1
        u *= 2
    a, b = log_component(u)
    lo, hi = sorted(m*t for t in LN2)
    return a+lo, b+hi


def atan_I(q):
    # 40 terms, negative final term, then its next positive term.
    low = sum(F((-1)**j, (2*j+1)*q**(2*j+1)) for j in range(40))
    return low, low + F(1, 81*q**81)


def ln2pi_I():
    a, b = atan_I(5)
    c, d = atan_I(239)
    return log_I(32*a - 8*d)[0], log_I(32*b - 8*c)[1]


def euler_I():
    n = HARMONIC
    hl = sum(S//j for j in range(1, n+1))
    hr = sum(up(S, j) for j in range(1, n+1))
    a, b = log_I(n)
    delta = -F(1, 2*n) + F(1, 12*n*n) - F(1, 120*n**4)
    return hl-b+floor(delta*S), hr-a+ceil(S*(delta+F(1, 252*n**6)))


GAMMA = euler_I()
LN2PI = ln2pi_I()


def polynomial(c, h, sign, step):
    """Integer polynomial divided by S on x=c+h*z, |z|<=1; error in units 1/S."""
    require(sign in (-1, 1) and sign*(c-1) > h and c > h > 0, "wrong branch")
    require(step in (0, 1) and (sign == 1 or step == 0), "bad step")
    if sign < 0:
        require(c-h > F(1, 2), "negative branch reaches a prime")
        a, b = -GAMMA[1], -GAMMA[0]
    else:
        require((step == 0 and c+h <= 2) or
                (step == 1 and c-h >= 2 and c+h < 3), "unaccounted prime")
        a, b = LN2PI[0]+step*LN2[0], LN2PI[1]+step*LN2[1]
    low = F(a) - c*S
    upper = F(b) - c*S
    terms = [(c, -1), (1+c, F(1, 2)), (c-1, F(sign, 2))]
    rs = []
    for x, w in terms:
        u, v = sorted(w*t for t in log_I(abs(x)))
        low += u
        upper += v
        rs.append((h/x, w))
    require(max(abs(r) for r, _ in rs) <= F(1, 3), "Taylor cell too wide")
    poly = [floor(low)]
    for k in range(1, ORDER+1):
        coeff = (-1)**(k+1) * sum(w*r**k for r, w in rs) / k
        if k == 1:
            coeff -= h
        poly.append(floor(S*coeff))
    tail = up(3*S, (ORDER+1)*3**(ORDER+1))
    err = ceil(upper)-poly[0] + ORDER + tail
    return poly, err


def product(a, b):
    out = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out


def cells(a, b, side, step):
    """Distance from 1 doubles at most; no step is crossed."""
    while a < b:
        d = min(2*a, b)
        c, h = 1 + side*(a+d)/2, (d-a)/2
        yield polynomial(c, h, side, step), h
        a = d


def pieces(base):
    if base < 1:
        r = F(1, 2**BITS)
        require(base < 1-r and 1+r < 2*base < 2, "central gap")
        yield from cells(r, 1-base, -1, 0)
        yield from cells(r, 2*base-1, 1, 0)
    else:
        require(1 < base < 2 < 2*base < 3, "positive witness")
        yield from cells(base-1, F(1), 1, 0)
        yield from cells(F(1), 2*base-1, 1, 1)


def central(p):
    # Two omitted wings, each integrated from d=0 to d=2^(-BITS).
    return F(2, 2**BITS)*sum(comb(p,k)*(4+BITS)**(p-k)*factorial(k)
                             for k in range(p+1))


def integral(base, powers):
    scale = 10**30
    lower, upper = {p: 0 for p in powers}, {p: 0 for p in powers}
    n = 0
    for (poly, e), h in pieces(base):
        n += 1
        cur = [1]
        norm = sum(map(abs, poly)) + e
        for p in range(1, max(powers)+1):
            cur = product(cur, poly)
            if p not in powers:
                continue
            require(p > 0 and p % 2 == 0, "non-even exponent")
            avg = sum(F(cur[k], k+1) for k in range(0, len(cur), 2))
            error = p*e*norm**(p-1)
            fac = 2*h*scale / S**p
            lower[p] += floor(fac*(avg-error))
            upper[p] += ceil(fac*(avg+error))
    ans = {}
    for p in powers:
        factor = STEP / base**(1+p//2)
        left = floor(F(lower[p], scale)*factor)
        right = ceil((F(upper[p], scale) + (central(p) if base<1 else 0))*factor)
        require(0 < left <= right and right-left <= 2, "interval too wide")
        ans[str(p)] = [left, right]
    return {"base_numerator": int(base*DEN), "cells": n, "bounds": ans}


def recurrence_checks():
    T, L = 2**60, 51
    # The proof supplies analytic estimates. Validate the rational margins.
    require(8 + F(7*60, 10) < L, "cell count")
    require(F(1, T) + 1 + F(2,L) + F(2,L*L) < F(9,8), "square sum")
    require(F(1,T) + 3 + F(18,L) + F(54,L*L) < F(7,2), "4/3 sum")
    require(F(18,7)**3 > 16, "fractional power")
    require(2*(1+F(18,7)*F(7,2)) == 20, "4/3 constant")
    require((60+4+sum((63-j)*2**j for j in range(60))) == 5*T-1, "box count")
    require(51*(5*T-1) < 2**68, "box exponent")
    eta = F(3,2**32)
    two = F(1,10**6)
    four = F(7,200)
    require(21*11*L**2 < T*(two-eta)**2, "L2 tail")
    require(27*20**3*L**4 < T*(four-eta)**4, "L4 tail")
    require(8*31 < 16**2, "fourth lower cross term")
    require(F(204328,100000)-64*two > F(20432,10000), "large fourth")
    require(8*F(1173,10**6) < F(1,100), "low-profile factor")
    cost = F(2,5)*two + 48*two**2 + 32*two*four**2 + 8*four**4
    require(F(1173,10**6)+cost < F(1186,10**6), "small fourth")
    require(F(348791,10**6)-4*two > F(34878,10**5), "large second")
    require(F(21745,10**6)+F(3,5)*two+4*two**2 < F(21746,10**6), "small second")


def compute():
    dat = {name: integral(F(num,DEN), powers) for name,(num,powers) in BASES.items()}
    table = [
        ("fourth_high", "4", "2.04328753419710", "2.04328753419711"),
        ("fourth_high", "6", "30.44045760070184", "30.44045760070186"),
        ("fourth_low", "4", "0.00117297151822", "0.00117297151823"),
        ("second_high", "2", "0.34879143196986", "0.34879143196987"),
        ("second_low", "2", "0.02174491198828", "0.02174491198830"),
    ]
    for name, p, low, high in table:
        left, right = dat[name]["bounds"][p]
        require(F(low)*STEP < left <= right < F(high)*STEP, "printed envelope")
    require(dat["fourth_high"]["bounds"]["4"][0] > 204328753*10**10, "K4 high")
    require(dat["fourth_high"]["bounds"]["6"][1] < 31*STEP, "K6")
    require(dat["fourth_low"]["bounds"]["4"][1] < 117297154*10**7, "K4 low")
    require(dat["second_high"]["bounds"]["2"][0] > 348791*10**12, "K2 high")
    require(dat["second_high"]["bounds"]["2"][1] < STEP, "K2 high upper")
    require(dat["second_low"]["bounds"]["2"][1] < 21745*10**12, "K2 low")
    recurrence_checks()
    return {"base_denominator": DEN, "bound_scale": STEP, "witnesses": dat,
            "threshold_checks": "pass", "tail_and_count_arithmetic": "pass"}


if __name__ == "__main__":
    print(json.dumps(compute(), indent=2, sort_keys=True))
