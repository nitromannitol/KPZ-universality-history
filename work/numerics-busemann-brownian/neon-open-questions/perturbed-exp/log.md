# Log: power-law lower bound on Busemann variance for perturbed exponential and Gaussian weights

## 2026-12-06 19:26–19:45 EST — Reading, E2 repairs, and initial strategy

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md`, `RULED-OUT.md`, `../power-variance/REPORT.md`, `../REPORT.md` (Section 1.1), `../brownian-limit/REPORT.md` (Sections 1, 2, 4, Remark 4.1), and all referee reports in `checks/` beginning with `2026-12-06-power-variance`, `2026-12-06-neon-theorem-1-1`, and `2026-12-06-brownian-limit`, plus `checks/2026-12-06-nonrandom-fluct-part-2-referee.md`.
2. Completed the "Before you start" repairs to `../nonrandom-fluct/REPORT.md` and `../nonrandom-fluct/corrections-2026-12-06.txt`:
   - Applied all 27 issues of referee E2 to `../nonrandom-fluct/REPORT.md`, editing only lines 3, 13, 17, 254–367, and 431–436.
   - For issue 1, cited `checks/2026-12-06-power-variance-delta-check.md` (which accepted PV Theorem 3(2), 3(3), Lemma 4.1(2), and Lemma 4.1(1) after the now-applied minor repairs) rather than calling them unrefereed.
   - Relabeled Theorem 4(1) as "Remark on the proof of Theorem 3(2)" and Theorem 4(4)(a) as "Remark on (H2_\alpha)" with a direct two-line proof removing `arXiv:2611.33433v1`.
   - Verified E2's 1-Lipschitz subadditive envelope $D_{\mathrm{res}}$ in Obstruction 2 (including $|D_{\mathrm{res}}(n+1)-D_{\mathrm{res}}(n)|\le 2$, $1+\log n\le D_{\mathrm{res}}(n)\le 2n^{1/3}$, $D_{\mathrm{res}}(n)\ge\frac{1}{4}n^{1/3}$ off $\bigcup_s W_s$, and the two-scale inequality) and completed both cases ($t_1<t_*$ and $t_1>t_*$, plus $h\ge 4h_1$ and $|t_1-t_*|\ge h_2$) of Obstruction 3 (catching that $h=(k_*+L)/(k_*+L+m)-t_1$ satisfies $(k_*+L+m)h\ge\frac{1}{5}L$ for $L\ge 2$ and $h\in[L/(20m),L/m]$ for $L\le m$, fixing the edge case $L=2$ where $L/(8m)$ fails).
   - Appended all 27 issues to `../nonrandom-fluct/corrections-2026-12-06.txt` under heading `Round 2, referee E2`.
3. Initial analysis of extending R19 (`../power-variance/REPORT.md`) to the two primary testbeds of `AGENTS.md`:
   - **Testbed 1A**: $\omega_v = \omega_v^0 + \varepsilon V_v$ with $\omega_v^0 \sim \mathrm{Exp}(1)$, $V_v$ bounded ($V_v \in [a_V, b_V]$), $\varepsilon > 0$ fixed.
   - **Testbed 1B**: $\omega_v = \omega_v^0 + \varepsilon V_v$ with $\omega_v^0 \sim \mathrm{Exp}(1)$, $V_v \sim \mathcal N(0,1)$, $\varepsilon > 0$ fixed.
   - **Testbed 2**: $\omega_v \sim \mathcal N(0,1)$ i.i.d.
4. Key mathematical ideas identified to check against every source:
   - **Concentration (replaces bounded-weight BLM/entropy step)**:
     - For $\omega_v^0 \sim \mathrm{Exp}(1)$, as a function of $\omega_z^0$ alone, $X = G_{0,x} = A_z + (\omega_z^0 - \tau_z)_+$. Direct calculation via the variational formula for entropy gives the exact single-coordinate inequality
       $$\operatorname{Ent}_{\omega_z^0}(e^{\lambda X}) \le \frac{\lambda^2}{1-\lambda}\,\mathbb E_{\omega_z^0}\big[e^{\lambda X}\mathbf 1_{\{\omega_z^0 > \tau_z\}}\big]$$
       for EVERY $\lambda \in (-\infty, 1)$ and EVERY $\tau_z \in \mathbb R$! (Wait: check whether this is a known consequence of Bobkov–Ledoux 1997 modified log-Sobolev inequality for $\mathrm{Exp}(1)$ and cite properly!)
     - Tensorizing over the independent family $\{(\omega_z^0)_z, (V_z)_z\}$ combines the exponential coordinate bound with either the bounded-weight coordinate bound ($V_z$ bounded) or the Gaussian log-Sobolev coordinate bound ($V_z \sim \mathcal N(0,1)$) via $\sum_z \mathbf 1_{\{z \in \gamma(\omega)\}} = L$, yielding exact two-sided Bernstein log-MGF bounds (and sub-Gaussian lower tail when $V_z \sim \mathcal N(0,1)$)!
     - For pure Gaussian weights $\mathcal N(0,1)$, Borell–TIS / Gaussian log-Sobolev gives exact two-sided sub-Gaussian concentration with variance proxy $L$.
   - **Top-mass condition $\mathbb P(\omega_0 = b) < p_c$**:
     - For all three testbeds, $\operatorname{ess\,sup}\omega_0 = +\infty$, so $\mathbb P(\omega_0 = \operatorname{ess\,sup}\omega_0) = 0 < p_c$ automatically; Bates–Chatterjee Section 4.3 (`M = \infty` branch) applies with $\delta = 1$ and $S'$ large enough that $\mathbb P(\omega_0 \ge S' - 2) < p_c$.
   - **Recovery coarsening for unbounded-below weights (Testbeds 1B and 2)**:
     - Instead of $I_j \ge 0$, recovery gives $I_j \ge \omega_{(j,0)}$, so $I_j - \omega_{(j,0)} \ge 0$.
     - First, this preserves the equivalence $I_0 \in L^q(\mathbb P) \iff S_n \in L^q(\mathbb P)$ for all $q \ge 1$ because $\omega_0 \in L^q(\mathbb P)$.
     - Second, on each block of length $L_0$, $\widetilde S_m(k_*+aL_0+s) - \widetilde S_m(k_*+aL_0) \ge -(\mu_1-m_0)L_0 - R_a$ where $R_a = \max_{0 \le s < L_0} (-\sum_{j=0}^{s-1}(\omega_{(k_*+aL_0+j,m)} - m_0))$ is the maximum of a length-$L_0$ i.i.d. mean-zero random walk with sub-Gaussian lower tail!
     - Because the threshold in $\mathcal D_{m,r,3}$ is $t \gtrsim 4^r \frac{W^2}{N} \gtrsim 4^r L_0$ and in $\mathcal B_{m,3}$ is $t_q = \frac{c'_*}{12}(qL_0 + m)$, the extra remainder $\max R_a$ exceeds the threshold only with super-exponentially small probability $\exp(-c\sqrt{N\log N})$ (inner) and $C m e^{-c m}$ (outer)!
   - **Next step**: Check EVERY hypothesis of Martin (`martin_shape.txt`), GRS-B (`cocycles.txt`), GRS-G (`geodesics.txt`), JRS (`shape.txt`), Bates–Chatterjee (`bates_chatterjee.txt`), Bobkov–Ledoux / ADH (`adh_50years.txt`), and also check whether any literature paper removes the lower bound from Busemann existence (e.g. `arXiv:2507.08757` or `arXiv:2611.33433v1`).
