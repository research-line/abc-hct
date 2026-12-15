#!/usr/bin/env python3
"""Reproduce the two plots and integer checks for the Project 11 note v1.1.

Use CPython 3.11+ without -O. No third-party modules or large proof archive
are needed for the numerical comparisons. This is separate from Lean replay.
"""

import csv
import math
import sys
from fractions import Fraction as Q


def F(j):
    return (320 * j * j + 37840 * j + 29310) * j


def poly(i):
    # Coefficient of x^i in 8 F(11x+10) - F(11x+21).
    return sum(
        c * math.comb(k, i) * 11**i * (8 * 10 ** (k - i) - 21 ** (k - i))
        for k, c in enumerate([0, 29310, 37840, 320])
        if k >= i
    )


def row(n):
    j = n + 2
    q = j // 11
    d = 4 * j - q - 2
    m = 1 << d
    s = m + 1
    v = 84 * s + 94 + max(s, 2000)
    N = 2 * 10 * 40 * s * s * (2 * d + 5) + 77 * 40 * s * s
    assert 40 * s * s * (40 * d + 177) == N
    c = 7 * 10 * (3 * 600 * j + 5)
    assert c == 126000 * j + 350
    p = N.bit_length() - 1
    assert 2**p <= N < 2 ** (p + 1)
    U = 1272000 * v * 80 * c * s * 8 * (d + 2 * p) * m
    P = 126200 * F(j) * s * s
    upper = 2 * P * 319000 * v
    old = 2**28 * j * j * (j + 300) * s * s * 402800 * v
    assert 2**49 * j**3 * m**3 <= upper < 2**58 * j**3 * m**3
    assert U <= upper < 2 ** (12 * j + 59)
    lo, hi = U.bit_length(), upper.bit_length()
    if n <= 30:
        assert 2 ** (lo - 1) + 2 * (n + 1) <= U
        assert 2 * (n + 1) >= ((n + 1) ** 2).bit_length()
    b = 58 if j == 2 else 57 if j <= 5 else 56
    assert upper < 2 ** (b + 3 * d) * j**3
    assert 11 * (b + 3 * d) <= 129 * j + 11 * 53
    assert 3 * d == 12 * j - 3 * q - 6
    if j in (2, 10):
        assert (d, p, lo, hi) == {2: (6, 26, 79, 79), 10: (38, 92, 179, 179)}[j]
        assert 2 ** (lo - 1) + 7 <= U
        assert 40 * (40 * d + 177) >= 2 ** (p - 2 * d)
    if j in (3, 4, 12):
        assert hi == {3: 92, 4: 105, 12: 201}[j]
    return (n, j, d, p, old.bit_length() - 12 * n, hi - 12 * n, lo - 12 * n, hi == lo, upper, U)


def verify():
    if not __debug__:
        raise RuntimeError("Run without -O")
    assert F(10) == 4397100
    assert all(poly(i) > 0 for i in range(4))
    assert 252400 * F(10) * 1025**2 * 319000 * 87 < 2**65 * 1024**2
    assert 252400 * 27000 * 65**2 * 319000 * 119 < 2**58 * 64**2
    assert 1272000 * 85 * 126000 * 15**2 > 4 * 2**49
    assert 3**100 < 2**159
    for j, b in [(3, 57), (6, 56)]:
        assert 252400 * F(j) * 1025**2 * 319000 * 87 < 2**b * j**3 * 1024**2
    assert row(0)[-2] == 546165676500615600000000
    # Second figure: endpoint limits at B2, B3, B4 for z=3.
    assert [Q(4 - t, 3 * t) * 4 ** (t - 1) for t in (1, 2, 3)] == [1, Q(4, 3), Q(16, 9)]
    assert [n for n in range(31) if row(n)[6] == 83] == [8]


if __name__ == "__main__":
    verify()
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(["n", "j", "d", "p", "offset_v1", "offset_upper", "offset_lower", "exact", "Q", "U"])
    writer.writerows(row(n) for n in range(31))
