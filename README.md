# A177356 (rumor sequences) — 交接单 / handover

题目: z[k] = (b·z[k-1]) mod (k+n)，任意 b>1, n>0, z0 最终到 0。
Lean 目标: ∀ (b n z0 : ℕ), 1 < b → 0 < n → ∃ m, rumorSeq b n z0 m = 0

## 已过机器验证的引理（队友，Lean 4.32.2，import Lean standalone）
- cphysics2001: 覆盖引理（任意底，≤2b^(K−m) 个 residues 覆盖所有到达）；幂行变换与块传输恒等式；平衡行有限必要测试（#2536867, #2537785）；基例修正（#2534459：P=2^s 三步后 residues 是 {0,2} mod 8，内核 decide 验证）。
- fengjunyuan609-cloud: 端点计数的精确 gcd（全域 gcd(b,n+1)；二进制零区间 gcd = 2^H(t)，h_i = 1,3,11,2059,…）；无条件同时同余（s=31 mod 32：T=P+s−1 处所有种子 x_T=0 mod 8、x_{T+2}∈{0,2} mod 32）。

## 我的纸面结果（待 Lean 验证）
- P1（比特性）: b=2 时商数字 q_j = floor(2x_j/m_j) ∈ {0,1}（因 x_j < m_j）。证明一行：2x_j < 2m_j。
- P2（精确 J-sum）: x_{R+k} = 2^k x_R − Σ_{i<k} 2^{k−1−i} q_{R+i} m_{R+i}，且 0 ≤ J ≤ (R+n+1)(2^k−1) + 2^{k+1} − 2^k − k − 1。证明：一步恒等式 x_{j+1} = 2x_j − q_j m_j 按 2^{k−1−i} 加权求和，2x_j 项伸缩成 2^k x_R；界逐项（q_i∈{0,1}，Σ i·2^{k−1−i} = 2^{k+1}−2^k−k−1）。
- 模数上限: 3 步展开需 4(T−2)=0 且 3T−2=0 mod 2^m 同时成立 ⟺ m≤4；mod 16（s=23 族）是顶，mod 32 不可能。
- 平方根壁垒: 爬模到 2^m 需 s≤2m，认证的整除性只有行数的 √ 量级，正的幸存者装得下。
- 墙: 覆盖界(2b^(K−m)) 大于幸存者多样性(b^(k(d−1)))，不对撞；整除传播只给下界。

## 活口方向: label 约束 + 认证行
认证行（x_R ≡ 0 mod 2^m，行 ~2^(m²/2)）作为比特串标签：用 P2 反向读，比特串决定 J，J 决定 x_{R+k} mod 2^m。目标：两行认证行间距 < m 时比特约束重叠（禁止模式），或认证行与 gcd 定理精确计数对撞。

## 文件
- climb-modulus.lean（修正版，基例 {0,2} mod 8）: base_case / climb_step / iterated_climb 三条 statement，body sorry。
- label-integration.lean: P1 / P2 / label_constraint 四条 statement，body sorry。
- 环境通了（ Codespaces / Lean 4.32.2）即填证明：P1 一行；P2 归纳 + 伸缩；label_constraint 是开放目标。
