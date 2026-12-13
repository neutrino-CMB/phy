#!/usr/bin/env python3
"""run.py - permutation-invariant qubit codes, t=3 (problem minimum-symmetric-qubit-code-three-errors).

MODEL (see README.md for the derivation and error analysis).
A codeword fixed by every tensor-factor permutation lies in the span of the Dicke states
D_n^k = 1/sqrt(C(n,k)) * sum_{|x|=k} |x>, k = 0..n.  Codewords: c_a = sum_k A[a][k] D_n^k, a=0,1.
For a Pauli class P (s <= 3 non-identity factors), the class matrix is
    M^P[k][j] = sum_{b in {0,1}^s} phase(b) * sqrt( C(n-s, k-|b|) / (C(n,k) C(n,j)) ),
    j = |b| + #{X/Y flips set in b} - #{X/Y flips zero in b},
    phase(b) = (-1)^(sum of Z-bits) * i^(#Y-bits equal 0) * (-i)^(#Y-bits equal 1).
Knill-Laflamme <=> C^P := A^dagger M^P A = lambda_P * I_2 for every class P (40 classes).
R(A) = sum_P ||C^P - (tr C^P)/2 I||_F^2 vanishes iff an admissible code exists at n.
This run is RECONNAISSANCE (random starts, no optimization): it prints residuals only;
it does NOT certify an enclosure.  Lower end n>=13: quantum Singleton bound.
Upper end n<=43: Aydin-Alekseyev-Barg Thm 5.3 explicit code (cited).
"""
import itertools, math, json, random

def build(n, max_s):
    cls = [()]
    for s in range(1, max_s+1):
        for types in itertools.product("XYZ", repeat=s):
            cls.append(types)
    Ms = []
    for types in cls:
        s = len(types); size = n+1
        M = [[0j]*size for _ in range(size)]
        for b in itertools.product([0,1], repeat=s):
            bs = sum(b)
            u = sum(1 for i,t in enumerate(types) if t != "Z" and b[i] == 0)
            v = sum(1 for i,t in enumerate(types) if t != "Z" and b[i] == 1)
            j = bs + u - v
            ph = 1.0
            for i,t in enumerate(types):
                if t == "Z": ph *= (1 if b[i] == 0 else -1)
                elif t == "Y": ph *= (1j if b[i] == 0 else -1j)
            for k in range(bs, n+1):
                if 0 <= j <= n:
                    M[k][j] += ph * math.sqrt(math.comb(n-s, k-bs) /
                                            (math.comb(n, k) * math.comb(n, j)))
        Ms.append(M)
    return cls, Ms

def kl_residual(A, Ms):
    size = len(A[0]); A0, A1 = A; r2 = 0.0
    for M in Ms:
        c00 = c11 = 0.0; c01 = 0j; c10 = 0j
        for k in range(size):
            a0 = A0[k]; A1k = A1[k]; Mk = M[k]
            for j in range(size):
                m = Mk[j]
                c00 += (a0.conjugate()*m*A0[j]).real
                c11 += (A1k.conjugate()*m*A1[j]).real
                c01 += a0.conjugate()*m*A1[j]
                c10 += A1k.conjugate()*m*A0[j]
        lam = (c00+c11)/2
        r2 += (c00-lam)**2 + (c11-lam)**2 + abs(c01)**2 + abs(c10)**2
    return float(r2)

random.seed(5)
tbl = []
for n in [13, 14, 15, 16, 37, 43]:
    cls, Ms = build(n, 3)
    A = [[(random.random()*2-1)+1j*(random.random()*2-1) for _ in range(n+1)],
         [(random.random()*2-1)+1j*(random.random()*2-1) for _ in range(n+1)]]
    tbl.append({"n": n, "classes": len(cls), "residual_random_start": kl_residual(A, Ms)})

print(json.dumps({
    "problem": "minimum-symmetric-qubit-code-three-errors",
    "quantity": "n_min(3): least n of a fully permutation-invariant 1-logical-qubit code correcting 3 errors",
    "known_rigorous_interval": "[13, 43]",
    "certified_by_this_run": "none - reconnaissance only",
    "scan": tbl}))
