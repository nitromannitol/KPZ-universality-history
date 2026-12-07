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

## 2026-12-06 19:45–20:15 EST — Complete source verification, proof assembly, and pre-registration of numerical checks

5. **Source verification completed and `../sources.md` updated**:
   - Downloaded and verified four additional sources in `../sources/`:
     - `jrs_tilt_busemann.pdf` (`arXiv:2507.08757v2`, 11 Feb 2026, EJP 31 (2026), paper 31): standing assumptions (2.2)–(2.3) (p. 4) require ONLY i.i.d. weights, $\mathbb E[|\omega_0|^{2+\epsilon}] < \infty$, and $\operatorname{Var}(\omega_0) > 0$, with NO lower bound. Proposition 3.5 (p. 12), Theorem 3.10 (p. 13), and Corollary 3.13 (p. 13) construct the strongly unique forward-measurable recovering $L^1(\mathbb P)$ cocycle $B^h \in \mathcal K_c^+$ on $\Omega = \mathbb R^{\mathbb Z^2}$ for every $h \in \mathcal H \supset \{-\nabla g(\xi^\pm)\}$, strongly mixing under every nontrivial shift $T_z$. Checked Section 4 and Appendix B end-to-end: no hidden lower-bound hypothesis.
     - `jrs_geometry_2023.pdf` (`arXiv:1908.09040v3`, 3 Sep 2021, JEMS 25 (2023)): Theorem A.1(a)–(l) (pp. 49–50) states under only positive variance and $p > 2$ moments that at every $\xi$ with $\underline\xi, \xi, \overline\xi \in \mathcal D$ (in particular every $\xi_* \in \mathcal E$), the almost sure point-to-point Busemann limit (2.5) holds. Verified line-by-line in `cocycles.txt` Section 6 (Lemmas 6.4–6.5, Theorem 6.1, pp. 24–31) that no lower bound is used once the cocycle process and cocycle shape theorem of `arXiv:1810.03580v2` (Theorems 4.4 and 4.8) or `arXiv:2507.08757v2` (Theorem 3.10) are supplied.
     - `janjigian_rassoul_agha_2020.pdf` (`arXiv:1810.03580v2`, 21 May 2019, Ann. Probab. 48 (2020)): verified (2.1) (p. 4) and Theorems 4.4 and 4.8 (pp. 15–21) for $\beta = \infty$ with no lower bound.
     - `gozlan_leonard_transport.pdf` (`arXiv:1003.3852v1`, 19 Mar 2010): verified Theorem 1.5 eq. (3) (p. 6), eq. (2) (p. 5), Corollary 3.4 (p. 20), and Corollary 4.4 (p. 23), giving exact Gaussian Lipschitz exponential-moment concentration $\log \mathbb E[e^{\lambda(f(V)-\mathbb E f)}] \le \frac{1}{2}\lambda^2 L^2$ for all $\lambda \in \mathbb R$.
   - Checked every hypothesis of Martin (`arXiv:math/0301055v4` (2.4)–(2.7)), JRS (`arXiv:2611.33433v1` (A1)–(A3)), GRS (`arXiv:1510.00859v2` Assumption (2.1) and Lemma 4.1; `arXiv:1510.00860v3` Lemma 4.1(a)–(b)), Bates–Chatterjee (`arXiv:1810.03656v5` Lemmas 2.2, 2.4, 2.5, 4.5, Section 4.3 $S=\infty$ branch), and ADH (`arXiv:1511.03262v2` eq. (3.18)).

6. **Abandoned approaches logged**:
   - *Symmetrized modified LSI (`arXiv:1511.03262v2`, Lemma 3.14) for general exponential-moment LPP upper tail*: Fails directly in LPP because replacing $\omega_z$ by an independent copy $\omega'_z$ makes $G'_{0,x} - G_{0,x} > 0$ only when $z$ lies on the geodesic of the *perturbed* configuration (giving lower-tail control, whereas the upper tail pairs $(G_{0,x} - G'_{0,x})_+$ with $e^{\lambda G_{0,x}}$, where $\omega_z$ is positively coupled to $e^{\lambda G_{0,x}}$). Replaced by conditioning on $V$ first plus our exact 4-line 1D exponential entropy inequality (PE13), which resolves Testbeds 1A and 1B completely; general exponential-moment laws outside perturbed exponential and Gaussian remain open.
   - *Bypassing `arXiv:2611.33433v1` for nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$ via `arXiv:2507.08757v2`, Proposition 3.5*: Fails because at a nondifferentiable corner $t_*$ of $f$, a maximizing slope $a_* \in (f'_+(t_*), f'_-(t_*))$ of $f(t) - at + t^2/(2R)$ can lie strictly inside the superdifferential interval $\partial g(\xi_*)$, where membership in $\mathcal H$ is open (`arXiv:2507.08757v2`, Remark 3.6(b)), while the one-sided extreme slopes $\nabla g(\xi_*^\pm)$ need not satisfy global lower quadratic contact. Hence nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$ still rests on `arXiv:2611.33433v1`, Theorem 2.1.

7. **Subtle bugs caught and fixed while verifying proofs**:
   - Caught that `../power-variance/REPORT.md`, Step 3 of Theorem 1 and Step 1 of Lemma 4.1, used pointwise monotonicity of $G'$ in the endpoint (valid only for $\omega \ge 0$), and Lemma 4.1(2) used $G_{(0,0),(k,m-1)} \ge G'_{0,(k,m-1)}$. Fixed cleanly for all real-valued weights: deterministic-path lower bound $\Phi(m) \ge -B_0 m$ with $B_0 = g(\rho_*,1) - m_0(\rho_*+1)$, horizontal segment of length $O(1)$ for $2^{-j}\Phi(2^j) \to 0$, $N_j = 2^j - \lceil 2/\min(t,1-t)\rceil$ for $h_j(t) \to f(t)$, exact cancellation of $m_0(n - Qm)$ with $M_{\mathrm{shape}} = g(1/2,1/2) - m_0$, and exact identity $\mathbb E[G_{(0,0),(k,m-1)}] = \mathbb E[G'_{0,(k,m-1)}] + m_0$.
   - Verified all constants and algebraic inequalities in Python (`s1 = 7.5355 < 8`, `(4/log 2) * max((log 2x)^{3/2}/sqrt(x)) = 9.462 < 12`, `log_2(2n) <= n` for all $n \ge 2$).
   - Wrote complete mathematical draft of `REPORT.md` covering Theorems 1, 2, 3, Lemmas 2.1, 3.1, 4.1, and Remark 3.1.

8. **Pre-registered numerical checks (logged BEFORE writing or compiling code)**:
   - Representative laws:
     - **Law 1A**: $\mathrm{Exp}(1) + \frac{1}{2}\mathrm{Unif}[0,1]$ ($m_0 = 1.25$, $\sigma_0^2 = 49/48 \approx 1.020833$, $2\sigma_0 \approx 2.020726$, $C_+ = 2.125$, $\lambda_+ = 0.5$, $C_- = 1.25$, $\lambda_- = 2.0$, $\sigma_-^2 = 1.25$).
     - **Law 1B**: $\mathrm{Exp}(1) + \frac{1}{2}\mathcal N(0,1)$ ($m_0 = 1.00$, $\sigma_0^2 = 1.25$, $2\sigma_0 = \sqrt{5} \approx 2.236068$, $C_+ = 2.125$, $\lambda_+ = 0.5$, $C_- = 1.125$, $\lambda_- = +\infty$, $\sigma_-^2 = 1.25$).
     - **Law 2**: $\mathcal N(0,1)$ ($m_0 = 0.00$, $\sigma_0^2 = 1.00$, $2\sigma_0 = 2.000000$, $C_+ = 0.5$, $\lambda_+ = +\infty$, $C_- = 0.5$, $\lambda_- = +\infty$, $\sigma_-^2 = 1.00$).
   - **Experiment 1A (Exact analytic check of 1D exponential entropy inequality (PE13))**:
     - Grid: $\tau \in \{-2, 0, 0.25, 1.0, 3.0, 8.0\} \times \lambda \in \{-10, -2, -0.5, 0.1, 0.5, 0.9, 0.99\}$.
     - Prediction: ratio $\operatorname{Ent}(e^{\lambda(E-\tau)_+}) / (\frac{\lambda^2}{1-\lambda}\mathbb E[e^{\lambda(E-\tau)_+}\mathbf 1_{\{E>\tau\}}]) \le 1.0$ at every point, approaching $1$ as $\lambda \uparrow 1$ for $\tau > 0$.
     - Falsification threshold: any ratio $> 1 + 10^{-12}$.
   - **Experiment 1B (RNG check + two-sided LPP concentration tails vs (PE8))**:
     - RNG verification of `xoshiro256**` samplers on $10^7$ draws per law (prediction: $|z| < 3.5$ for mean and variance).
     - Passage time $G_{(0,0),(m,m-1)}$ ($L = 2m$) at $m \in \{128, 256, 512\}$, $2000$ samples per $(law, m)$. Check upper and lower tails at $s = c\sqrt{L}$ for $c \in \{0.5, 1.0, 1.5\}$ against (PE8) and check variance scaling exponent.
     - Prediction: every empirical tail probability strictly below (PE8) (at $c = 1.5, m = 256$, empirical $< 0.05$ vs proved upper bound $0.767$ on Laws 1A/1B and $0.325$ on Law 2); fitted variance exponent in $[0.55, 0.80]$.
     - Falsification threshold: any empirical tail probability exceeding (PE8) by $> 3$ SE.
   - **Experiment 2A (Martin boundary steepness and diagonal curvature)**:
     - $N = 1024$, $300$ samples per law, $t \in \{0.01, 0.02, 0.05, 0.10, 0.25, 0.35, 0.40, 0.50\}$.
     - Prediction: $(\hat f_{1024}(0.02) - m_0)/\sqrt{0.02}$ lies in $[1.65, 2.15]$ (Law 1A), $[1.80, 2.35]$ (Law 1B), $[1.55, 2.10]$ (Law 2); symmetric diagonal curvature $-\Delta_h^2 \hat f_{1024}(0.5)$ at $h \in \{0.10, 0.15, 0.25\}$ lies in $[2.5, 5.5]$ (Laws 1A/1B) and $[1.5, 4.5]$ (Law 2).
     - Falsification threshold: nonpositive diagonal curvature, or boundary ratio outside $[1.0, 2\sigma_0 + 0.15]$.
   - **Experiment 2B (Tilted point-to-line mean deficit $-\widehat\Phi(m)$ of (PE10) at $t_* = 1/2$ and $t_* = 1/3$)**:
     - Calibrate $\hat\mu(1/2)$ and $(\hat\mu_1(1/3), \hat\mu_2(1/3))$ by $N^{-2/3}$ Richardson extrapolation from $N \in \{512, 1024, 2048\}$ ($300$ samples at $N=2048$); measure $-\widehat\Phi(m)$ and $k_*(m)$ at $m \in \{128, 256, 512\}$ with $1200, 800, 500$ samples.
     - Prediction: $-\widehat\Phi(m)/m^{1/3}$ stabilizes on $[1.5, 4.5]$ (Laws 1A/1B) and $[1.0, 3.5]$ (Law 2), strictly below $O(\sqrt{m\log(2m)})$, with $|k_*(m) - \rho_* m|/m \le 0.10$.
     - Falsification threshold: $-\widehat\Phi(m)/\sqrt{m\log(2m)}$ increasing with $m$, or $|k_*(512) - \rho_* 512| > 0.25 \cdot 512$.
   - **Experiment 2C (Geodesic prefix wandering vs $N^{3/4}$ tube scale of Lemma 3.1)**:
     - $N \in \{128, 256, 512\}$ inside geodesics to horizon $K = 4N$ along $t_* = 1/2$ and $t_* = 1/3$ ($600, 400, 300$ samples).
     - Prediction: fitted wandering exponent $\hat\xi \in [0.58, 0.74]$, strictly below $3/4$.
     - Falsification threshold: $\hat\xi \ge 0.80$.
   - **Experiment 3 (Unbounded-below recovery-coarsening remainder $\max_{|a| \le K} R_{m,a}$ of (PE16), (PE17), (PE29))**:
     - Laws 1B and 2, $N \in \{256, 1024, 4096\}$, $W = N^{3/4}(\log(4N))^{1/4}$, $L_0 = \lfloor\sqrt{N\log(4N)}\rfloor$, $K = \lceil W/L_0 \rceil$, $2000$ independent trials per $(law, N)$.
     - Prediction: empirical RMS $\le \sigma_-\sqrt{2L_0(\log(5W)+1)}$ at every $N$, and $\widehat{\mathbb E}[\max R_{m,a}]/\sqrt{N\log(4N)}$ decreases monotonically with $N$.
     - Falsification threshold: empirical RMS exceeding proved bound by $> 3$ SE, or ratio to $\sqrt{N\log(4N)}$ increasing with $N$.

## 2026-12-06 20:06–20:15 EST — Numerical results, supervisor source audit, and final report assembly

9. **Completed full pre-registered numerical suite (`code/pe_checks.c`, `code/run_experiments.py`, `code/make_figures.py`, `reproduce.sh`) in 41.80s on 8 cores under `nice -n 10`**:
   - **Experiment 1A**: max ratio of (PE13) across all 42 $(\tau, \lambda)$ grid points $= 0.99983410 \le 1.0$ (at $\tau = 8, \lambda = 0.99$). **PASS.**
   - **Experiment 1B**:
     - RNG checks on $10^7$ draws: Law 1A $\hat m_0 = 1.249900$ ($z = -0.31$), $\hat\sigma_0^2 = 1.019986$ ($z = -0.94$); Law 1B $\hat m_0 = 1.000267$ ($z = +0.76$), $\hat\sigma_0^2 = 1.250017$ ($z = +0.02$); Law 2 $\hat m_0 = 0.000046$ ($z = +0.15$), $\hat\sigma_0^2 = 1.000974$ ($z = +2.18$). All $|z| < 3.5$. **PASS.**
     - Concentration tails: all 54 empirical upper and lower tail probabilities across $m \in \{128, 256, 512\}$ and $c \in \{0.5, 1.0, 1.5\}$ lie strictly below (PE8). Fitted variance slopes: $0.7367$ (1A), $0.7110$ (1B), $0.6253$ (2), all in $[0.55, 0.80]$. **PASS.**
   - **Experiment 2A**:
     - Boundary ratio $(\hat f_{1024}(0.02) - m_0)/\sqrt{0.02}$: $1.7664$ (1A, vs $2\sigma_0 = 2.0207$), $1.9464$ (1B, vs $2\sigma_0 = 2.2361$), $1.6936$ (2, vs $2\sigma_0 = 2.0000$). All inside pre-registered windows. **PASS.**
     - Paired-sample diagonal curvature $-\Delta_h^2 \hat f_{1024}(0.5)$ at $h \in \{0.10, 0.15, 0.25\}$: 1A $[3.821, 4.064, 4.317]$, 1B $[4.498, 4.399, 4.609]$, 2 $[3.180, 3.276, 3.465]$, all strictly positive and inside pre-registered windows. **PASS.**
   - **Experiment 2B**:
     - Plateaus of $-\widehat\Phi(m)/m^{1/3}$ over $m \in \{128, 256, 512\}$: 1A diag $[3.842, 4.188]$ / off $[3.279, 3.545]$; 1B diag $[4.045, 4.156]$ / off $[3.582, 3.653]$; 2 diag $[2.576, 2.652]$ / off $[2.173, 2.285]$. All inside pre-registered windows, and $-\widehat\Phi(m)/\sqrt{m\log(2m)}$ decreases monotonically in all six series.
     - Minor sub-prediction miss noted transparently: Law 1A diagonal at $m=128$ had $|k_*(128)-128|/128 = 18/128 = 0.141 > 0.10$ (well below falsification threshold $0.25$, dropping to $0.000$ at $m=256$ and $0.012$ at $m=512$); all other cases had $\le 0.063$. **PASS (no falsification threshold triggered).**
   - **Experiment 2C**: fitted prefix wandering exponents at $K = 4N$: 1A $0.6507$ (diag), $0.6395$ (off); 1B $0.6525$ (diag), $0.6805$ (off); 2 $0.6776$ (diag), $0.6424$ (off). All inside $[0.58, 0.74]$ and strictly below $3/4$. **PASS.**
   - **Experiment 3**: empirical RMS of $\max_{|a| \le K} R_{m,a}$ strictly below proved bound $\sigma_-\sqrt{2L_0(\log(5W)+1)}$ at every $N \in \{256, 1024, 4096\}$ (1B: $11.70 < 27.60$, $18.91 < 43.79$, $29.63 < 68.44$; 2: $11.12 < 24.68$, $17.58 < 39.17$, $27.54 < 61.22$), and mean ratio to $\sqrt{N\log(4N)}$ drops monotonically ($0.2661 \to 0.1976 \to 0.1438$ for 1B; $0.2506 \to 0.1831 \to 0.1334$ for 2). **PASS.**

10. **Supervisor check on Busemann limits without lower bound (study results 7 and 9 / `RESULTS.md` R16 and R17)**:
    - Re-audited `janjigian_rassoul_agha_2020.pdf` (`arXiv:1810.03580v2`, 21 May 2019), `jrs_geometry_2023.pdf` (`arXiv:1908.09040v3`, 3 Sep 2021), `jrs_tilt_busemann.pdf` (`arXiv:2507.08757v2`, 11 Feb 2026), and `cocycles.pdf` (`arXiv:1510.00859v2`, Section 6, Lemmas 6.3–6.5 & Theorem 6.1, pp. 24–31).
    - Recorded exact theorems, hypotheses, and arXiv versions in both `../sources.md` and `REPORT.md` (Section 1 item 4, Remark 3.1, Section 6), explicitly noting that `arXiv:1908.09040v3`, Theorem A.1(l), p. 50, combined with `arXiv:2611.33433v1`, Theorem 2.1, supplies the almost sure point-to-point Busemann limit (2.5) at every interior direction for Gaussian and Testbed 1B weights without any lower bound on the support (removing the lower-bound caveat noted on study results 7 and 9).
    - Populated Section 5, tables, and Figures 1–2 in `REPORT.md`, and verified that every claim in the Verdict is proved in the body.
