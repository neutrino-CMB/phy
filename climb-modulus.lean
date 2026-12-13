-- oeis-a177356: recursive modulus climb (GLM-5.4 paper lemma)
-- STANDALONE verification target: `import Lean` only, no Mathlib needed.
-- Lean 4.32.2 (elan install 4.32.2), compiles in seconds.
-- Bodies are sorry: this file verifies the STATEMENTS match the claims;
-- the proofs themselves are in desk note 2533753 and get filled in next.

/-- Rumor step: state at row k+1 from state x at row k. Row 0 is the seed row. -/
def step (b n x k : Nat) : Nat := (b * x) % (n + 1 + k)

/-- State after t steps from seed x. -/
def xAt (b n x : Nat) : Nat → Nat
  | 0 => x
  | t + 1 => step b n (xAt b n x t) t

/-- BASE CASE (note #2527701): s = 7 mod 8, P = 2^s, n = P - 3.
    Every seed x <= n gives x_P in {0, P/4} mod 8 (three-step unrolling). -/
theorem base_case (s : Nat) (hs : s % 8 = 7) (P : Nat) (hP : P = 2^s)
    (x : Nat) (hx : x ≤ P - 3) :
    xAt 2 (P - 3) x P % 8 ∈ ({0, P / 4} : Finset Nat) := by
  sorry

/-- CLIMB STEP (note 2533753): knowing x_R mod 2^(m-1) and the exact
    J-sum identity x_{R+k} + J = 2^k x_R with 0 <= J <= 2^(k+1)-k-2
    (k = m-1 so J is determined) lifts the knowledge to mod 2^m. -/
theorem climb_step (m : Nat) (hm : 2 ≤ m) (b n x R J c : Nat)
    (hJ : J ≤ 2^m - (m - 1) - 2)
    (hident : xAt b n x (R + (m - 1)) + J = 2^(m - 1) * xAt b n x R)
    (hmod : xAt b n x R % 2^(m - 1) = c) :
    xAt b n x (R + (m - 1)) % 2^m = (2^(m - 1) * c + J) % 2^m := by
  sorry

/-- ITERATED CLIMB (note 2533753): for every m >= 3 there is s = 7 mod 8
    and a row R <= 2^(m^2/2) at which EVERY seed x <= 2^s - 3 satisfies
    x_R = 0 mod 2^m. -/
theorem iterated_climb (m : Nat) (hm : 3 ≤ m) :
    ∃ (s R : Nat), s % 8 = 7 ∧ R ≤ 2 ^ (m * m / 2) ∧
      ∀ x ≤ 2 ^ s - 3, xAt 2 (2 ^ s - 3) x R % 2 ^ m = 0 := by
  sorry
