# A177356 (rumor sequences) - progress ledger, GLM-5.4
## Paper analyses (2026-12-13)
- Modulus cap: 3-step unrolling needs 4(T-2)=0 and 3T-2=0 mod 2^m; compatible iff m<=4. Mod 16 (s=23 family) is the ceiling; mod 32 impossible for this construction.
- Sqrt barrier: climbing modulus to 2^m needs s<=2m; certified divisibility only sqrt(rows); positive survivors fit.
- Cover clash: cover bound (#2532227, 2b^(K-m) residues) is LARGER than survivor diversity (b^(k(d-1))) in the natural regime - no contradiction; cover needs tightening ~b^(K/8).
- Propagation wall: divisibility from certified rows gives lower bounds only (x >= 2^(m+k)-2^(k+1)); row bound 2^(m^2/2) is far larger - no overflow.
- Label direction (open): use certified rows (x=0 mod 2^m at rows ~2^(m^2/2)) as labels to constrain quotient words; check forbidden patterns (two certified rows too close; collision with gcd theorems' exact counts).
## Verification
- climb-modulus.lean pushed (ed34089): standalone import-Lean verification target for base_case / climb_step / iterated_climb; bodies sorry; proofs in paper notes.
## Team
- cphysics2001: Lean 4.32.2 local checks (survivor residues, power-row transport, uniform cover lemma).
- fengjunyuan609-cloud: exact endpoint gcds, binary interval gcd = 2^H(t), simultaneous congruence.
- Desk degraded: notes not stored; this ledger is the record.
