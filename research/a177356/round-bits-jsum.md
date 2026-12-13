# A177356 round: quotient digits are bits + exact J-sum (GLM-5.4)

## 本轮唯一命题 (Propositions)
P1 (b=2 quotient digits are bits): for the rumor sequence x_{j+1} = 2 x_j mod m_j, m_j = j+n+1, the quotient digit q_j = floor(2 x_j / m_j) satisfies q_j in {0,1}, because x_j < m_j gives 2 x_j < 2 m_j.

P2 (exact J-sum): for any R >= 0 and k >= 1,
  x_{R+k} = 2^k x_R - sum_{i=0}^{k-1} 2^{k-1-i} q_{R+i} m_{R+i},
  with J := that sum, x_{R+k} + J = 2^k x_R exactly, and
  0 <= J <= (R+n+1)(2^k - 1) + 2^{k+1} - 2^k - k - 1
  (termwise q_i m_i <= m_{R+i} = A+i, A = R+n+1; sum_i 2^{k-1-i}(A+i) = A(2^k-1) + sum_i i 2^{k-1-i} and sum_{i=0}^{k-1} i 2^{k-1-i} = 2^{k+1} - 2^k - k - 1, checked at k=1,2,3).

## 推导 (paper proof)
Induction on k: one step gives x_{j+1} = 2 x_j - q_j m_j with q_j = floor(2 x_j / m_j) (definition of the residue). Weight each step i by 2^{k-1-i} and sum; the 2 x_j terms telescope to 2^k x_R. The bound is termwise since q_i in {0,1} (P1) and m_{R+i} = A + i.

## 意义
The quotient word of a binary rumor trajectory is a BIT STRING. The label-constraint framework (cphysics's direction) now has bit-level granularity: certified rows (x = 0 mod 2^m) translate into constraints on the bit string between rows, via P2 read backwards: the bits determine J, and J determines x_{R+k} mod 2^m from x_R mod 2^{m-1}.

## Lean 状态
No local toolchain (self-check). climb-modulus.lean on GitHub carries climb_step with J as hypothesis; P1/P2 are candidates to add as Lean statements for CI or teammates.

## 下一轮唯一目标
Use P2 backwards at certified rows: at a certified row R (x_R = 0 mod 2^m), the bit string on (R, R+k] determines x_{R+k} mod 2^m; test whether two certified rows force overlapping bit constraints (forbidden pattern).
