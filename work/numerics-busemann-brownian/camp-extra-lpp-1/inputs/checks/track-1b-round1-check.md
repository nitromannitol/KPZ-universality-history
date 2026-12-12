# Independent Fresh-Context Referee Report: Track 1B Round 1

**Audited files:**
- `work/track-1b-gaussian-ou/gaussian-lpp-reduction.md` (lines 1–219)
- `work/track-1b-gaussian-ou/ou-overlap-analysis.md` (lines 1–121)
- `work/track-1b-gaussian-ou/checkpoint.md` (lines 1–43)
- `work/track-1b-gaussian-ou/verify_numerics.py` (lines 1–87, sanity check reproduction)

---

## 1. Verdict Summary

**Overall Track 1B Round 1 Verdict:** **`ACCEPT WITH LOCAL REPAIRS`**

No headline theorem is false in its intended regime and no open mathematical gap remains after local repairs. However, active adversarial checking uncovered **six local mathematical/proof defects (M1–M6)**—including a missing support hypothesis in `ou-overlap-analysis.md` Theorem 1(2) that admits an explicit counterexample as stated, an invalid union bound over triples `(j, a, b)` instead of quadruples `(j, t_*, a, b)` in `(GR26)`, a false arithmetic inequality in deducing `(GR7)` from `(GR16)`, a division-by-zero / empty-solution small-$n$ bug for $1 \le n \le 80$ in Theorem 2(5), a factor-of-$9$ constant gap in the last line of `ou-overlap-analysis.md` Step 3, and degree-$4$ waist vertices in $G_{n,a}$ claimed to have maximum total degree $3$—together with **two citation defects (C1–C2)** and **four minor quantifier/constant slips (m1–m4)**. Every single item has an explicit, verified 1-to-3-line local repair given in Section 2.

| File & Claim | Verdict | Summary of Findings |
| --- | --- | --- |
| `gaussian-lpp-reduction.md` Theorem 1(1), `(GR4)` | **`ACCEPT`** | Correct; clarify vertex-sequence convention for cylinder paths on $\mathbb C_W$ at $W=1$ (see m1b). |
| `gaussian-lpp-reduction.md` Theorem 1(2), `(GR5)–(GR6)` | **`ACCEPT`** | Verified line by line; everywhere-defined projection, independence, $(r+1)/2$ derivative scaling, and harmonic lower bounds are exact. |
| `gaussian-lpp-reduction.md` Theorem 1(3), `(GR7)–(GR9)` | **`ACCEPT WITH LOCAL REPAIRS`** | **M1:** Line 133 claims `(2n+1)/(3n+1) >= 3/4` (false for all $n \ge 2$), and `(GR16)`'s RHS is $< 3/4$ for $n \in \{2,3,4,5\}$ at $m=n$. `(GR7)` itself is true via trapezoidal convexity (exact repair below). |
| `gaussian-lpp-reduction.md` Theorem 2(1) | **`ACCEPT WITH LOCAL REPAIRS`** | **m1:** Fourier symbol sign slip on lines 81 & 137 ($\sum \omega_{v_0+kz_1}e^{ik\theta}$ gives $-i\sin\theta$, cancelling a second sign slip in the Bessel convolution). |
| `gaussian-lpp-reduction.md` Theorem 2(2), `(GR10)` | **`ACCEPT`** | Grid crossing, dynamic-programming identity `(GR18)`, Fekete monotonicity, and path reversal verified completely. |
| `gaussian-lpp-reduction.md` Theorem 2(3), `(GR11)–(GR12)` | **`ACCEPT WITH LOCAL REPAIRS`** | Brownian LPP sandwich `(GR20)–(GR22)` and Doob's $L^2$ suffix cancellation `(GR27)` are valid, **except**: **M2** (`(GR26)` union-bounds over triples `(j,a,b)` when $t_*$ is not determined by `(j,a,b)` in Branch 2), **C1** (Ledoux LNM volume is **1910**, not 1917), and **m2** (two minor quantifier omissions in Step 4). |
| `gaussian-lpp-reduction.md` Theorem 2(4), `(GR13)` | **`ACCEPT WITH LOCAL REPAIRS`** | **m3:** Line 205 uses worst-case $|z_j|_1 \le 2m$ to claim $\mathbb E[(L_*-F_*)^2] \le 2C_2^2 m^2(\log(n+2))^{11}$, which gives $4C_2^2 m^2$ (and $8C_2^2 m^2$ in `(GR13)`). Averaging $|z_j|_1$ via Minkowski gives $\frac{16}{9}C_2^2 m^2 < 2C_2^2 m^2$, preserving `(GR13)`. |
| `gaussian-lpp-reduction.md` Theorem 2(5) | **`ACCEPT WITH LOCAL REPAIRS`** | Orlicz bound is exact. **M3:** Separation example fails for $1 \le n \le 80$ ($M=\lfloor n^{1/4}\rfloor = 1$ has no real $u_1$ in $M(1-\Phi(u_M))=1$ for $n \le 15$, and $M=2$ gives $u_2=0$ and division by $u_2^2 = 0$ on line 205 for $16 \le n \le 80$). |
| `ou-overlap-analysis.md` Theorem 1(1), `(OU2)` | **`ACCEPT`** | Spectral expansion and sharp $s I_F(s) \le \operatorname{Var} F \le E(F)s + I_F(s)$ ($0 < s \le 1$) verified (note termwise differentiation on $(0,\infty)$). |
| `ou-overlap-analysis.md` Theorem 1(2), `(OU3)–(OU4)` | **`ACCEPT WITH LOCAL REPAIRS`** | **M4:** Missing hypothesis $\partial_{\omega_v} F = 0$ a.s. outside $\bigcup_{r=0}^{2n}\mathcal L_r$ on line 18; refuted as written by $F = L_n + \sum_{j=1}^K \omega_{(-j,0)}$. Once added, `(OU3)` and `(OU4)` are completely valid. |
| `ou-overlap-analysis.md` Theorem 1(3), `(OU5)` & $a_2(L_n)$ | **`ACCEPT WITH LOCAL REPAIRS`** | `(OU5)` and $\sum_{v\in[0,n]^2}\mathbb E[\phi(\Theta_v)] = \mathbb E L_n$ are exact. **M5:** Line 84 bounds $\mathbb E L_n \ge \lfloor n/2\rfloor/\sqrt\pi$, yielding $(18\pi)^{-1}(n/(n+1))^2$ instead of line 37's $(2\pi)^{-1}(n/(n+1))^2$. Using all $n$ odd-layer pairs gives $\mathbb E L_n \ge n/\sqrt\pi$ and repairs line 37 for all $n \ge 1$. |
| `ou-overlap-analysis.md` Theorem 1(4) | **`ACCEPT`** | Monotone suffix coalescence $M_{r+1} \le M_r$ and cluster Cauchy–Schwarz verified. |
| `ou-overlap-analysis.md` Theorem 2(1)–(4), `(OU6)` | **`ACCEPT`** | `(OU6)`, Shepard's $\pi^{-1}\arccos(e^{-s})$ formula, and dyadic chaos equivalence verified; see **C2** (dangling private-repo references on line 69) and **m4c** (constant $8e$ vs $1 + 16e$ on line 92). |
| `ou-overlap-analysis.md` Theorem 3(1), `(OU7)` | **`ACCEPT WITH LOCAL REPAIRS`** | **M6:** Waist vertices $v_*$ and $v_{**}$ in $G_{n,a}$ have in-degree $2$ and out-degree $2$, hence total degree **$4$**, not $3$. See also **m4a–b** ($B \ge n$ fails at $n\in\{17,18,19\}, k=5$; inner tree weights sit inside $\max_i$, not outside). |
| `ou-overlap-analysis.md` Theorem 3(2), `(OU9)` | **`ACCEPT`** | Universal shifted-normal maximum variance lower bound verified line by line for all $W \ge 1$ and all $b \in \mathbb R^W$; wide-cylinder conditioning at $W=2^n$ is exact. |
| `checkpoint.md` Summary & Ledger | **`ACCEPT WITH LOCAL REPAIRS`** | Propagate **M6** (`maximum total degree 4`) and state the $G_{n,a}$ domain $n \ge 16, 4\lceil a\log_2 n\rceil < 2n$ on line 11; `verify_numerics.py` outputs in §2 reproduced. |

---

## 2. Detailed Errors, Gaps, Constant Slips, and Exact Repairs

### Mathematical / Proof Defects Requiring Local Repair

#### [M1] False inequality `(2n+1)/(3n+1) >= 3/4` and insufficient `(GR16)` RHS for `(GR7)`
- **Location:** `gaussian-lpp-reduction.md`, Theorem 1(3) `(GR7)` (line 59) and Step 3 `(GR16)` (lines 130–133).
- **Severity:** Local proof error (statement `(GR7)` is true, proof step is false).
- **Failure:** Line 133 states that `(GR16)` yields `(GR7)` `since (2n+1)/(3n+1) >= 3/4 for 1 <= m <= n`. In fact, $(2n+1)/(3n+1) = \frac{2}{3} + \frac{1}{3(3n+1)}$ is strictly decreasing in $n$: it equals $\frac{3}{4}$ only at $n=1$, equals $\frac{5}{7} \approx 0.7143 < \frac{3}{4}$ at $n=2$, and converges to $\frac{2}{3}$ as $n \to \infty$. Moreover, at $m = n$ and $n \in \{2, 3, 4, 5\}$, **neither** branch of the right-hand side of `(GR16)`, $\max\bigl\{\frac{2n+1}{n+2m+1},\, 2\int_0^n \frac{dx}{x+2m+1}\bigr\}$, is $\ge \frac{3}{4}$:
  - At $(n,m) = (2,2)$: $\max\bigl\{\frac{5}{7},\, 2\log\frac{7}{5}\bigr\} = \max\{0.71429,\, 0.67294\} = 0.71429 < 0.75$.
  - At $(n,m) = (5,5)$: $\max\bigl\{\frac{11}{16},\, 2\log\frac{16}{11}\bigr\} = \max\{0.68750,\, 0.74939\} = 0.74939 < 0.75$.
- **Exact repair:** Keep `(GR7)` unchanged and replace the right-hand side of `(GR16)` by the trapezoidal lower bound for the convex function $x \mapsto (x + 2m + 1)^{-1}$ on $[0, n]$:
  $$H(F_{n,m}^{\mathrm{diag}})\ge\sum_{t=0}^{2n}\frac{1}{\min\{t,2n-t\}+2m+1}=\frac{1}{2m+1}+2\Bigl[\frac{1}{2(2m+1)}+\sum_{t=1}^{n-1}\frac{1}{t+2m+1}+\frac{1}{2(n+2m+1)}\Bigr]\ge\frac{1}{2m+1}+2\log\Bigl(1+\frac{n}{2m+1}\Bigr).$$
  For $1 \le m \le n$, the right-hand side is decreasing in $m$, so it is at least $\frac{1}{2n+1} + 2\log\frac{3n+1}{2n+1}$, which is strictly decreasing in $n \ge 1$ (derivative $\frac{1-(2n+1)}{(2n+1)^2(3n+1)} < 0$) and converges to $2\log(3/2) \approx 0.81093 > \frac{3}{4}$.

#### [M2] Invalid union bound over triples `(j, a, b)` instead of quadruples `(j, t_*, a, b)` in `(GR26)`
- **Location:** `gaussian-lpp-reduction.md`, Step 4 of Theorem 2, lines 176 and 192–195, `(GR26)`.
- **Severity:** Local proof gap (easily repaired without changing `(GR11)` or `(GR12)`).
- **Failure:** Line 192 applies Borell–TIS concentration to $L(0, (b, t_* - b))$ and $L(0, (a, M-a)) + L^\circ((a, M-a), (b, t_* - b))$ via `a union bound over at most (2n+1)^3 triples (j,a,b) with t_* <= 2n`. In the second branch of line 176 ($s_{j_1} > 2\varepsilon_n$), $t_* \in (M_j, M_{j+1})$ is a random integer time chosen so that $s_* = b / t_* \in [\frac{3}{2}\varepsilon_n, 2\varepsilon_n]$, and is **not** determined by $(j, a, b)$. Even if $t_*$ is specified as the *first* integer $t \in (M_j, M_{j+1})$ with $x_1(t)/t \ge \frac{3}{2}\varepsilon_n$, the condition $\frac{b-1}{t_*-1} < \frac{3}{2}\varepsilon_n \le \frac{b}{t_*}$ permits $\approx \frac{2}{3}\varepsilon_n^{-1} = \frac{2}{3}(\log(n+10))^6$ distinct integer values of $t_*$ for the same triple $(j, a, b)$ (for example, at $\frac{3}{2}\varepsilon_n = 0.01$ and $b = 10$, a geodesic reaching $x_1 = 10$ at $t = 990$ gives $t_* = 990$, while one reaching $x_1 = 10$ at $t = 999$ gives $t_* = 999$ with the same $(j, a, b)$). Borell–TIS requires deterministic endpoints $(a, M-a)$ and $(b, t_* - b)$ inside each union-bound summand.
- **Exact repair:** Union-bound over valid **quadruples** $(j, t_*, a, b)$. Every valid quadruple in Step 4 satisfies $0 \le j \le J-1 < 2\log(n+10)$, $1 \le t_* \le 2n$, $0 \le a \le 2\varepsilon_n M_j \le 4n\varepsilon_n$, and $0 \le b \le 2\varepsilon_n t_* \le 4n\varepsilon_n$. Since $\varepsilon_n = (\log(n+10))^{-6}$, the total number of valid quadruples is at most $2\log(n+10) \cdot 2n \cdot (4n\varepsilon_n + 1)^2 \le C'_1 n^3$, preserving the $C_1 n^3$ prefactor in `(GR11)` unchanged.

#### [M3] Small-$n$ failure and division by zero for $1 \le n \le 80$ in the Theorem 2(5) separation example
- **Location:** `gaussian-lpp-reduction.md`, Theorem 2 preamble (line 80), Theorem 2(5) (line 106), and Step 5 (line 205).
- **Severity:** Domain/quantifier error on $1 \le n \le 80$.
- **Failure:** Theorem 2 quantifies over every integer $n \ge 1$ with $M = \lfloor n^{1/4} \rfloor$ on line 106. In Step 5 (line 205), the proof writes `with M = \lfloor n^{1/4} \rfloor >= 2, choose u_M > 0 by M(1 - \Phi(u_M)) = 1` and bounds $\operatorname{Var} X_j \le C(2n+1)/(u_M^2 M)$.
  1. For $1 \le n \le 15$, $M = \lfloor n^{1/4} \rfloor = 1 < 2$, so $M(1 - \Phi(u_1)) = 1 \iff \Phi(u_1) = 0$ has no real solution (and $\max_{1\le j\le 1} X_j = X_1$).
  2. For $16 \le n \le 80$, $M = \lfloor n^{1/4} \rfloor = 2$, so $2(1 - \Phi(u_2)) = 1 \iff \Phi(u_2) = \frac{1}{2}$ forces $u_2 = 0$ (violating $u_M > 0$ and dividing by $u_2^2 = 0$ in $C(2n+1)/(u_M^2 M)$).
- **Exact repair:** Either state `for every integer n >= 81` in the second sentence of Theorem 2(5) (so $M \ge 3$ and $u_M \ge \Phi^{-1}(2/3) > 0.43$), or set $M := \lceil (n+15)^{1/4} \rceil \ge 2$ and define $u_M > 0$ by $4M(1 - \Phi(u_M)) = 1$ (so $u_M \ge \Phi^{-1}(3/4) > 0.67$ for every $n \ge 1$).

#### [M4] Missing layer-support hypothesis in `ou-overlap-analysis.md` Theorem 1(2) (refutable as stated)
- **Location:** `ou-overlap-analysis.md`, Theorem 1(2), line 18, `(OU3)`, and Step 2, line 78 `(OU8)`.
- **Severity:** Missing theorem hypothesis (explicit counterexample to literal statement; satisfied by all intended LPP functionals).
- **Failure / Counterexample:** Line 18 states `(OU3)` `For every functional F whose gradient satisfies 0 <= \partial_{\omega_v} F <= 1 almost surely for all v and \sum_{v\in\mathcal L_r} \partial_{\omega_v} F = 1 almost surely for every layer 0 <= r <= 2n`, without requiring $\partial_{\omega_v} F = 0$ for $v \notin \bigcup_{r=0}^{2n} \mathcal L_r$. Take $F(\omega) := L(0, \mathbf n) + \sum_{j=1}^K \omega_{(-j, 0)}$ for any integer $K \ge 1$. Since $(-j, 0) \in \mathcal L_{-j}$ lies outside $\bigcup_{r=0}^{2n} \mathcal L_r$, $F$ satisfies $0 \le \partial_{\omega_v} F \le 1$ everywhere and $\sum_{v\in\mathcal L_r} \partial_{\omega_v} F = 1$ for every $0 \le r \le 2n$, yet at $s = 0$,
  $$I_F(0) = E(F) = 2n + 1 + K > 2n + 1 = (2n+1)\Bigl(\frac{H(F)}{2n+1}\Bigr)^{\tanh(0)},$$
  violating `(OU3)` (and for $F = L_n + L_{\mathrm{cyl}}(K, M)$ placed on negative layers with large $K, M$, violating the variance bound on line 23 as well). Step 2 `(OU8)` implicitly drops all layers outside $0 \le r \le 2n$.
- **Exact repair:** Add `and $\partial_{\omega_v} F = 0$ almost surely for all $v \notin \bigcup_{r=0}^{2n} \mathcal L_r$` to the hypotheses of Theorem 1(2) on line 18 (and note on $\mathbb C_W$ that $\mathcal L_r$ denotes the $r$th cylinder layer $\mathcal L_r / W\mathbb Z(1,-1)$). All five functionals to which Theorem 1(2) is applied ($L_n, L_{\mathrm{flat}}(n), F_{n,m}^{\mathrm{diag}}, F_{n,m}^{\mathrm{flat}}, L_{\mathrm{cyl}}(n,W)$) satisfy this support condition identically. Also note $s = 0$ directly before writing $\theta(s)^{-1}$ on line 77.

#### [M5] Factor-of-$9$ constant gap in the deduction of $a_2(L_n) \ge (2\pi)^{-1}(n/(n+1))^2$
- **Location:** `ou-overlap-analysis.md`, Theorem 1(3) (line 37) and Step 3 (line 84).
- **Severity:** Local constant mismatch between theorem statement and proof.
- **Failure:** Line 37 claims $a_2(L_n) \ge (\mathbb E L_n)^2 / (2(n+1)^2) \ge (2\pi)^{-1}(n/(n+1))^2$ for $n \ge 2$, which requires $\mathbb E L_n \ge n / \sqrt{\pi}$. Line 84 instead writes `Grouping [0,n]^2 into \lfloor n/2 \rfloor >= n/3 disjoint 1 x 1 diagonal steps gives EL_n >= \lfloor n/2 \rfloor / \sqrt{\pi}`, which yields only $a_2(L_n) \ge \lfloor n/2\rfloor^2 / (2\pi(n+1)^2) \ge (18\pi)^{-1}(n/(n+1))^2$ (at $n = 3$, $\lfloor 3/2\rfloor^2 = 1$ vs $n^2 = 9$, nine times smaller than line 37).
- **Exact repair:** Restricting $L(0, \mathbf n)$ to up-right paths passing through all diagonal vertices $(0,0), (1,1), \dots, (n,n)$ gives pointwise
  $$L(0,\mathbf n)\ge\sum_{i=0}^n\omega_{(i,i)}+\sum_{i=1}^n\max\{\omega_{(i,i-1)},\omega_{(i-1,i)}\}.$$
  Because the $n$ off-diagonal pairs $\{(i,i-1),(i-1,i)\} \subset \mathcal L_{2i-1}$ are pairwise disjoint, taking expectations gives $\mathbb E L_n \ge n / \sqrt{\pi}$ for **every** $n \ge 1$ (equivalently $h(n) \ge n h(1) = n/\sqrt\pi$ by superadditivity), proving $a_2(L_n) \ge (2\pi)^{-1}(n/(n+1))^2$ for all $n \ge 1$. Also specify $u \in [0,n]^2 \setminus \{0, \mathbf n\}$ when defining $\Gamma^{\mathrm{via}\,u}$ and $\Gamma^{\mathrm{avoid}\,u}$ on line 32 (since no path avoids $0$ or $\mathbf n$ and no path visits $u \notin [0,n]^2$).

#### [M6] Waist vertices $v_*$ and $v_{**}$ in $G_{n,a}$ have total degree $4$, not $3$
- **Location:** `ou-overlap-analysis.md`, Theorem 3(1) (line 58) and Step 1 (lines 97–100); `checkpoint.md`, Theorem 1(6) (line 11).
- **Severity:** Explicit combinatorial error in stated maximum degree.
- **Failure:** Line 58 claims $G_{n,a}$ has `maximum total degree 3`. In Step 1 (lines 97–100), $M = 2^k \ge 2$ ($k = \lceil a\log_2 n\rceil \ge 1$), the waist vertex $v_*$ at layer $k$ is the root of a converging binary tree from $M \ge 2$ leaves (in-degree $2$) and simultaneously the root of a diverging binary tree to $M \ge 2$ corridor entrances (out-degree $2$). Hence $\deg_{\mathrm{in}}(v_*) + \deg_{\mathrm{out}}(v_*) = 2 + 2 = 4$, and identically $\deg_{\mathrm{total}}(v_{**}) = 4$.
- **Exact repair:** Either replace `maximum total degree 3` by `maximum total degree 4 (in-degree at most 2 and out-degree at most 2, matching \mathbb Z^2)` in `ou-overlap-analysis.md` line 58 and `checkpoint.md` line 11, or split each waist into a single directed edge $v_*^- \to v_*^+$ and $v_{**}^- \to v_{**}^+$ (giving total degree $\le 3$ everywhere, with $B := 2n - 4k - 2$ under $4k + 2 < 2n$).

---

### Citation Defects

#### [C1] Incorrect Lecture Notes in Mathematics volume number for Ledoux (2007)
- **Location:** `gaussian-lpp-reduction.md`, lines 108 and 168.
- **Severity:** Bibliographic error.
- **Failure:** Cited twice as `Ledoux, Geometric Aspects of Functional Analysis, Lecture Notes in Math. 1917 (2007)`. Michel Ledoux's paper *"Deviation inequalities on largest eigenvalues"* in *Geometric Aspects of Functional Analysis (Israel Seminar 2004–2005)*, pp. 167–219 (2007), is in **Lecture Notes in Math. 1910**, not 1917.
- **Exact repair:** Change `1917` to `1910` on lines 108 and 168 (and give the article title *"Deviation inequalities on largest eigenvalues"*). Note also that the upper bound $\mathbb E\lambda_{\max}(H_N) = \mathbb E L_{\mathrm{BM}}(N-1,1) \le 2\sqrt{N}$ used in `(GR22)` follows directly from superadditivity $L_{\mathrm{BM}}(2N-1,2) \ge L_{\mathrm{BM}}(N-1,1) + \widetilde L_{\mathrm{BM}}(N-1,1)$, Brownian scaling, and $\lim_{M\to\infty} M^{-1/2}\mathbb E\lambda_{\max}(H_M) = 2$.

#### [C2] Dangling unlinked references to external private notes
- **Location:** `ou-overlap-analysis.md`, line 69.
- **Severity:** Exposition / `writing-style.md` §4 & §6 compliance.
- **Failure:** Line 69 attributes ideas to `"Lemma 47 and Proposition 48 of the exponential first-passage gap-map analysis"`, `"Theorem 1 of the Riemannian Nash-decay analysis"`, and `"Proposition 2 of the monotone block-maximum control"`. None of these exist in `LPP` or have bibliographic locators (they are internal notes from an external private repository). Because all three results are proved completely from scratch inside `ou-overlap-analysis.md`, no mathematical proof relies on them, but unresolvable note titles violate `writing-style.md` §4 ("A citation at the point of use has one precise locator") and §6 ("Other notes are linked by relative path").
- **Exact repair:** Either remove those internal note titles (since the proofs in `ou-overlap-analysis.md` are self-contained) or cite `nitromannitol/FPP-variance` explicitly in the manner permitted by repository conventions.

---

### Minor Constant, Sign, and Quantifier Slips

- **[m1] (`gaussian-lpp-reduction.md`, lines 81 & 137; also line 21):**
  - *(m1a)* With $\hat\omega(\theta) = \sum_{k\in\mathbb Z} \omega_{v_0+kz_1} e^{ik\theta}$ on line 137, $(A\omega)_v = \frac{1}{2}(\omega_{v+z_1} - \omega_{v-z_1})$ multiplies $\hat\omega(\theta)$ by $\frac{1}{2}(e^{-i\theta} - e^{i\theta}) = -i\sin\theta$, not $+i\sin\theta$ (a second sign slip in convolving $e^{-it\sin\theta}$ recovered the correct formula $(e^{tA}\omega)_v = \sum_{k\in\mathbb Z} J_k(t)\omega_{v+kz_1}$). Replace $e^{ik\theta}$ by $e^{-ik\theta}$ on line 137 so the symbol is $+i\sin\theta$, and note that $e^{tA}$ extends from $\ell^2(\mathbb Z^2)$ to the i.i.d. Gaussian product space via $(J_k(t))_{k\in\mathbb Z} \in \ell^1(\mathbb Z)$.
  - *(m1b)* On line 21, specify that an up-right cylinder path on $\mathbb C_W$ is a vertex sequence $(v_0, \dots, v_{2n})$ in $\mathbb C_W$ with $v_i - v_{i-1} \in \{[e_1], [e_2]\}$; this makes $\pi \neq \pi' \implies \pi \triangle \pi' \neq \emptyset$ on line 119 literally true at $W = 1$ (where $[e_1] = [e_2]$).
- **[m2] (`gaussian-lpp-reduction.md`, Step 4, lines 174 & 177):**
  - On line 174, state the hypothesis $C_0(\log(n+10))^{11} \le k \le n$ (with $C_0 \ge 2$) at the beginning of Step 4 rather than waiting until line 191, because line 176 uses $s(t+1) - s(t) \le (t+1)^{-1} < k^{-1} < \frac{1}{2}\varepsilon_n$ to ensure $s(t)$ cannot jump over $[\frac{3}{2}\varepsilon_n, 2\varepsilon_n]$.
  - On line 177, add $V \ge 1$ to `Because \sqrt{(u+1)(V+1)} - \sqrt{uV} <= 2\sqrt{V} for 0 <= u <= V` (false at $u = V = 0$; both applications have $V = M \ge 1$ and $V = t_* - M \ge 1$).
- **[m3] (`gaussian-lpp-reduction.md`, Step 5, line 205):**
  - Line 205 claims $\mathbb E[(L_* - F_*)^2] \le 2 C_2^2 m^2 (\log(n+2))^{11}$ `since |z_j|_1 = 2|j| <= 2m and |z|_1 <= 2m on Z_m`. Plugging in $2m$ gives $(2m)^2 = 4 C_2^2 m^2$ (and $8 C_2^2 m^2$ in `(GR13)`). Instead apply Minkowski's inequality in $L^2$: $(2m+1)^{-1}\sum_{|j|\le m} 2|j| = \frac{2m(m+1)}{2m+1} \le \frac{4}{3}m$ and $m^{-2}\sum_{z\in Z_m} |z|_1 = m - 1 < m$, whose squares are at most $\frac{16}{9} C_2^2 m^2 < 2 C_2^2 m^2$, keeping `(GR13)` exact.
- **[m4] (`ou-overlap-analysis.md`, lines 92, 99, 102; `checkpoint.md`, lines 5 & 11):**
  - *(m4a)* Line 99 & 102 write $B := 2n - 4k \ge n$. Under $n \ge 16$, $a \in (0,1)$, and $4k < 2n$, for $n \in \{17, 18, 19\}$ and $a \in (4/\log_2 n, 1)$ one has $k = 5$ and $B = 2n - 20 \in \{14, 16, 18\} < n$. However $B \ge \frac{14}{17} n$ holds for all $n \ge 16$ and $a \in (0,1)$, so Theorem 3(1)'s $c_1 n \le E(F_{n,a}) \le 2n$ holds with $c_1 = 14/17$ (or strengthen $4k < 2n$ to $4k \le n$ on line 58).
  - *(m4b)* Line 102 states that assigning i.i.d. $\mathcal N(0,1)$ weights to all tree routing vertices `adds an independent Gaussian variable of variance at most 4k to each L_{G_{n,a}}(u_j, w_j)`. That holds for the *outer* trees $u_j \to v_*$ and $v_{**} \to w_j$, whereas the *inner* trees $v_* \to x_i$ and $y_i \to v_{**}$ enter *inside* $\max_{1\le i\le M}(S_i + R_i)$ as correlated depth-$k$ tree sums. Note that Theorem 3(1)'s actual claim $\|L(u_i,w_i) - L(u_j,w_j)\|_2 \le 2\sqrt{2k}$ **is** valid (since $L(v_*, v_{**})$ cancels identically between $i$ and $j$, leaving variance $\le 4k$ from the outer trees), and `(OU7)`'s variance lower bound still holds when all vertices carry $\mathcal N(0,1)$ weights by conditioning on all tree weights and applying Theorem 3(2).
  - *(m4c)* Line 92 writes $\sum_{k\le L} a_k \le 8e C_0 H(F) L$; for $L = 2^{J-1} + 1$, summing up to $2^J < 2L$ plus $a_1 = H(F)$ gives $(1 + 16e C_0) H(F) L$.
  - *(m4d)* `checkpoint.md` line 5 quantifies over all $n \ge 1$, while item 6 (line 11) states properties of $G_{n,a}$ without repeating `for n >= 16 with 4\lceil a\log_2 n\rceil < 2n`; include that domain condition in item 6.

---

## 3. Adversarial Line-by-Line Verification Log of High-Risk Arguments

1. **Discrete Gaussian LPP vs. Brownian LPP / GUE sandwich (`gaussian-lpp-reduction.md`, Step 3, `(GR20)–(GR22)`):**
   - *Vertical-step / zero-step index shift check:* Every up-right path from $(0,0)$ to $(b, Y)$ decomposes into column segments $\{(r, i) : i_{r-1} \le i \le i_r\}$ for $0 \le r \le b$ with $0 = i_{-1} \le i_0 \le \dots \le i_{b-1} \le i_b = Y$ (total vertex count $\sum_{r=0}^b (i_r - i_{r-1} + 1) = Y + b + 1$). In the upper bound coupling $\omega_{(r,i)} = \widetilde B_r(i + r + 1) - \widetilde B_r(i + r)$, setting $m_{-1} := 0$ and $m_r := i_r + r + 1$ satisfies $m_{r-1} = i_{r-1} + r$ for **every** $0 \le r \le b$. Thus $\sum_{i=i_{r-1}}^{i_r} \omega_{(r,i)} = \widetilde B_r(m_r) - \widetilde B_r(m_{r-1})$ telescopes identically even when $i_r = i_{r-1}$ (where $m_r - m_{r-1} = 1$, avoiding the zero-increment collapse of naive $s_r = s_{r-1}$ couplings), and $0 = m_{-1} < m_0 < \dots < m_b = Y + b + 1$ embeds into $L_{\mathrm{BM}}(b, Y + b + 1)$.
   - *Lower bound rounding `(GR21)` and modulus constant:* With $\omega_{(r,i)} = B_r(i+1) - B_r(i)$ and $i_r = \lfloor s_r \rfloor$ ($0 \le r \le b-1$), $i_{-1} = 0$, $i_b = Y$, admissibility $0 = i_{-1} \le \dots \le i_b = Y$ holds because $Y \in \mathbb Z_{\ge 0}$. At $r = b$, $i_b + 1 = Y + 1 = s_b + 1$, which is covered by $t = Y, u = 1$ in $W_r = \sup_{0 \le t \le Y, 0 \le u \le 1} |B_r(t+u) - B_r(t)|$. Covering $[0, Y+1]$ by $Y+1$ unit intervals gives $W_r \le 3 \max_{0 \le m \le Y} \sup_{u \in [0,1]} |B_r(m+u) - B_r(m)|$, whose expectation is $\le 9\sqrt{\log(Y+3)} < 12\sqrt{\log(Y+3)}$ for all $Y \ge 0$.
   - *GUE scaling check at $N = 1, 2$:* Under $\mathbb E|H_{pq}|^2 = 1$, $\lambda_{\max}(H_1) \sim \mathcal N(0,1) \stackrel{d}{=} L_{\mathrm{BM}}(0,1)$, and $\lambda_{\max}(H_2) = \frac{1}{\sqrt{2}} Z_0 + \frac{1}{\sqrt{2}}\sqrt{Z_1^2 + Z_2^2 + Z_3^2} \stackrel{d}{=} L_{\mathrm{BM}}(1,1)$ with exact mean $2/\sqrt{\pi} \approx 1.1284 \le 2\sqrt{2}$.
   - *Mesoscopic curvature algebra `(GR23)–(GR25)`:* Verified $4\sqrt{M} + 16\sqrt{M} = 20\sqrt{M}$ in `(GR23)` ($t_* - M < 15M < 16M$), all three error terms in `(GR24)`, the identity $\rho s_* - s_j = (b-a)/M \le (t_* - M)/M = \delta$ justifying $\sqrt{\delta(\rho s_* - s_j)} \le \delta$ in Regime 1, and the exact strong concavity constant $2\rho M \cdot \frac{1}{8 \delta y^{3/2}}(s_* - s_j)^2 = \frac{\rho M}{4\delta y^{3/2}}(s_* - s_j)^2$ in `(GR25)`.

2. **Suffix cancellation `(GR27)` and Doob's $L^2$ maximal inequality at random exit height $K'_n$ (`gaussian-lpp-reduction.md`, lines 198–203):**
   - Checked that $K'_n \in \{1, \dots, n\}$ is **not** treated as a stopping time: `(GR27)` holds pointwise for every $\omega$ by cancelling $L((1, K'_n), \mathbf n)$, and on $\{K'_n \le k_n\}$ for deterministic $k_n$, $(D_n)_+$ is bounded by the maximum $\max_{1 \le k \le k_n} |M_k|$ of the genuine centered martingale $M_k = \sum_{i=1}^k (\omega_{(0,i)} - \omega_{(1,i-1)})$ with i.i.d. $\mathcal N(0,2)$ increments ($\mathbb E M_{k_n}^2 = 2k_n$), so Doob's $L^2$ maximal inequality gives $\mathbb E[\max_{1 \le k \le k_n} M_k^2] \le 4(2k_n) = 8k_n$ unconditionally. When $k_n \ge n$, $\{K'_n > k_n\} = \emptyset$ holds trivially since $K'_n \le n$. Checked the reflection $\sigma(x_1, x_2) = (x_2 + 1, x_1 - 1)$ and $K_n^{\mathrm{flat}} \in \{0, \dots, 2n-1\}$ reconnection for $L_{\mathrm{flat}}$.

3. **Layer-harmonic splitting `(GR5)–(GR6)` (`gaussian-lpp-reduction.md`, Step 2):**
   - Verified $\|u\|_2^2 = 2H_n + (n+1)^{-1}$ and $\|u^{\mathrm{flat}}\|_2^2 = H_{2n+1}$, finite support of $\hat u$ making $Z_n$ and $\omega^\perp$ defined everywhere on $\mathbb R^{\mathbb Z^2}$, $\sum_{v\in\pi} \hat u_v = \|u\|_2$ for every path $\pi$, and Young's inequality $\|f_{L_n}^{(r)}\|_\infty \le \|\sigma_0^{-1}\phi(\cdot/\sigma_0)^{(r)}\|_\infty = \sigma_0^{-(r+1)}\|\phi^{(r)}\|_\infty$.

4. **Layer-1 hypercontractivity `(OU3)–(OU4)` (`ou-overlap-analysis.md`, Step 2):**
   - Verified $I_F(s) = \mathbb E\|P_{s/2}\nabla F\|_2^2$ (correlation $e^{-s/2}\cdot e^{-s/2} = e^{-s}$), Nelson's hypercontractive exponent $q(s) = 1 + e^{-2(s/2)} = 1 + e^{-s}$ on the full product Gaussian space, $2/q(s) = 1 + \tanh(s/2)$, layerwise Hölder with $(1-\theta)^{-1}$ and $\theta^{-1}$, Jensen across $2n+1$ layers (once **M4** restricts support to $\bigcup_{r=0}^{2n}\mathcal L_r$), and the $[0,2] \cup [2,\infty)$ integral split ($\tanh(u) \ge u/2$ on $[0,1]$ and $\tanh(1) \approx 0.7616 > 3/4$).

5. **Zero-temperature Hessian `(OU5)` (`ou-overlap-analysis.md`, Step 3):**
   - Verified $(\pi_{\mathrm{bot}} \cap \pi_{\mathrm{top}}) = \{0, \mathbf n\}$ so every $u \in [0,n]^2 \setminus \{0, \mathbf n\}$ (including $(0,n)$ and $(n,0)$) is avoided by at least one path, $\partial_{\omega_u}[1 - \Phi((\Theta_u - e^{-s}\omega_u)/\sigma_s)] = +e^{-s}\phi_{\sigma_s}(\Theta_u - e^{-s}\omega_u)$, Gaussian convolution $\phi_{\sigma_s} * \phi_{e^{-s}} = \phi$, integration by parts $\mathbb E[\phi(\Theta_v)] = \mathbb E[\omega_v \mathbf 1_{\{v\in\Gamma\}}]$, and independent Monte Carlo verification ($2 \times 10^5$ samples at $n=1,2,3$) matching $\sum_{v\in[0,n]^2}\mathbb E[\phi(\Theta_v)] = \mathbb E L_n$ to within $0.008$.

6. **Universal shifted-normal maximum variance lower bound `(OU9)` (`ou-overlap-analysis.md`, Step 2 of Theorem 3):**
   - Verified every inequality for arbitrary $(b_1, \dots, b_W) \in \mathbb R^W$ and $W \ge 1$: unique median $m$ with $x_i = m - b_i \ge 0$, high-shift tail $\sum_{i\in I_{\mathrm{hi}}}(-\log\Phi(x_i)) \le \frac{1}{8W} < \frac{\log 2}{2}$ using $-\log p \le 2(1-p)$ on $[1/2, 1)$, $(U_W + 1)\delta + \delta^2/2 = \frac{2U_W^2 + 6U_W + 5}{2U_W^2 + 8U_W + 8} < 1$ at $\delta = (U_W + 2)^{-1}$, and the two-point variance bound $\inf_{\mu\in\mathbb R}\mathbb E[(M_* - \mu)^2] \ge (\delta/2)^2 \min\{1 - e^{-c_1}, 1/2\} = \frac{1}{4}(1 - e^{-c_1})(U_W + 2)^{-2}$. Tested numerically across $7$ adversarial shift families (`zeros`, `one_giant`, `linear_1`, `linear_0.1`, `sqrt_log`, `two_clusters`, `quad`) for $W \in \{1, 2, 5, 20, 100\}$ ($10^5$ samples each): $\min_{W,b} \operatorname{Var}(\max_i(\xi_i + b_i))\log(4W) \ge 1.10 > 0$.
