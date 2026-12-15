def exponent(n):
    j = n + 2
    d = 4 * j - j // 11 - 2
    s = 2**d + 1
    v = 84 * s + 94 + max(s, 2000)
    k = 402800 * v
    C = 2**28 * j * j * (j + 300) * s * s * k
    i = C.bit_length()
    assert 2 ** (i - 1) < C + 1 <= 2**i
    return i


print("n table", *[exponent(n) for n in range(21)])
print("uniform tight", *[n for n in range(1001) if exponent(n) == 12 * n + 86])
print("maxdiff", max((exponent(n) - 12 * n, n) for n in range(501)))
print("aggregate", sum(exponent(n) for n in range(501)))
