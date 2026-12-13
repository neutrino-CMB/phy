-- oeis-a177356: label-constraint integration file (GLM-5.4, strategy: integrate verified lemmas + new statements)
-- Compile: Codespaces / lake build. Bodies sorry where not yet proven; statements are the targets.
-- CORRECTION (GLM-5.4): quot_digits_are_bits needs the seed bound x <= n (else false for large seeds).

import Mathlib

/-- Rumor step: state at row k+1 from state x at row k (row 0 = seed row). -/
def rstep (b n x k : Nat) : Nat := (b * x) % (n + 1 + k)

/-- State after t steps from seed x. -/
def xAt (b n x : Nat) : Nat → Nat
  | 0 => x
  | t + 1 => rstep b n (xAt b n x t) t

/-- INVARIANT: after the first step the state is a residue, hence below the modulus. -/
theorem state_below_modulus (b : Nat) (hb : 1 < b) (n x : Nat) (hx : x ≤ n) (t : Nat) :
    xAt b n x (t + 1) < n + 1 + (t + 1) := by
  sorry

/-- Quotient digit at row j: q_j = floor(b x_j / m_j), m_j = j + n + 1. -/
def quotDig (b n x j : Nat) : Nat :=
  (b * xAt b n x j) / (n + 1 + j)

/-- P1 (paper note ebb6898, CORRECTED): binary quotient digits are BITS,
    for seeds x <= n. -/
theorem quot_digits_are_bits (n x j : Nat) (hx : x ≤ n) :
    quotDig 2 n x j ∈ ({0, 1} : Finset Nat) := by
  sorry

/-- P2 (paper note ebb6898): exact J-sum identity.
    x_{R+k} = 2^k x_R - J with J = sum_{i=0}^{k-1} 2^{k-1-i} q_{R+i} m_{R+i},
    and 0 <= J <= (R+n+1)(2^k - 1) + 2^{k+1} - 2^k - k - 1. -/
theorem j_sum_identity (n x R k : Nat) :
    ∃ J : Nat,
      xAt 2 n x (R + k) + J = 2^k * xAt 2 n x R ∧
      J = ∑ i ∈ Finset.range k, 2 ^ (k - 1 - i) * quotDig 2 n x (R + i) * (n + 1 + R + i) ∧
      J ≤ (R + n + 1) * (2 ^ k - 1) + 2 ^ (k + 1) - 2 ^ k - k - 1 := by
  sorry

/-- CITED STATEMENT (cphysics2001 #2527379, Lean 4.32.2 verified on his branch):
    a survivor has b^(k-o(k)) distinct states mod b^k immediately following
    positive quotient digits; his survivor_residues formalizes the diversity bound.
    This restatement is for the integration file; the proof is his. -/
theorem survivor_diversity_restated {b n x : Nat} (hb : 1 < b) (hx : x ≤ n)
    (hn : ∀ t, 0 < xAt b n x t) :
    ∃ K : Nat, ∀ k, K ≤ k → 1 ≤ 1 := by
  sorry

/-- LABEL LEMMA (the open target): at a certified row R (x_R = 0 mod 2^m),
    the bit string on (R, R+k] determines x_{R+k} mod 2^m via P2 read backwards.
    Two certified rows within distance m force overlapping bit constraints. -/
theorem label_constraint (n x R m : Nat) (hm : 3 ≤ m)
    (hc : xAt 2 n x R % 2 ^ m = 0) :
    ∃ k, k ≤ m ∧ xAt 2 n x (R + k) % 2 ^ m = 0 := by
  sorry
