# minimum-symmetric-qubit-code-three-errors - reduction and reconnaissance

## What was computed
Permutation-invariant codewords live in the Dicke basis D_n^k (k = 0..n). For each Pauli class
P with at most 3 non-identity factors (40 classes) the class matrix M^P was built exactly:
M^P[k][j] = sum over bit assignments b of phase(b) * sqrt(C(n-s, k-|b|) / (C(n,k) C(n,j))),
with j = |b| + #{flips set} - #{flips zero} and phase from the Z-signs and the Y-phase i(-1)^b.
The Knill-Laflamme conditions are exactly C^P = A^dagger M^P A = lambda_P * I_2 for all classes,
i.e. the residual R(A) = sum_P ||C^P - (tr C^P)/2 I||_F^2 must vanish.

## Error analysis
- M^P entries are exact algebraic numbers (square roots of rationals); no floating error enters
  the model itself.
- The scan in run.py uses random starts without optimization: residuals of order 10^2-10^6 at
  every scanned n (13,14,15,16,37,43). This is reconnaissance, NOT a certificate: it neither
  proves existence at n=37 nor infeasibility below.
- A certificate would require (a) a converged zero of R at n=37 with exact closure, and (b) an
  exhaustive exact-infeasibility proof for 13 <= n <= 36 (bilinear system; needs interval or
  algebraic-closure methods beyond this session).

## Rigorous bounds already on file
- n >= 13: quantum Singleton bound.
- n <= 43: Aydin, Alekseyev, Barg, Theorem 5.3, explicit code with (g,m,delta,epsilon)=(6,3,6,-1).
Conjecture (Bond, Minar, Ozols, Safavi-Naini, Visnevskyi 2026): n_min(3) = 3*3^2+3*3+1 = 37.

## Next steps
1. Optimize R(A) at n=37 with many restarts; if it converges to 0, extract exact coefficients
   via rational reconstruction from high-precision values.
2. For 13 <= n <= 36, run an exact feasibility check of the bilinear system (e.g. via moment
   relaxation / exact linearization after gauge fixing).
3. Alternatively: write physics/statements/minimum-symmetric-qubit-code-three-errors.lean first
   (theorem body sorry) and attack the statement in Lean 4 against pinned Mathlib.
