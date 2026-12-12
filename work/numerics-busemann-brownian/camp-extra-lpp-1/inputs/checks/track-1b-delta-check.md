# Independent Referee Delta-Verification Report: Track 1B Round 1 Repairs

**Audited files:**
- `work/track-1b-gaussian-ou/gaussian-lpp-reduction.md`
- `work/track-1b-gaussian-ou/ou-overlap-analysis.md`
- `work/track-1b-gaussian-ou/checkpoint.md`
- `work/track-1b-gaussian-ou/corrections-2026-11-18.txt`

---

## 1. Final Verdict

**Overall Track 1B Verdict:** **`ACCEPT`** (ready to mark **`REFEREED`**)

All twelve items from `checks/track-1b-round1-check.md` (`M1`–`M6`, `C1`–`C2`, `m1`–`m4`) have been accurately applied without introducing any new mathematical, constant, quantifier, citation, or `writing-style.md` defect. Every theorem and claim across `gaussian-lpp-reduction.md`, `ou-overlap-analysis.md`, and `checkpoint.md` now carries verdict **`ACCEPT`**.

---

## 2. Item-by-Item Delta Verification

1. **`[M1]` (`gaussian-lpp-reduction.md`, `(GR16)` & lines 130–133) — `ACCEPT`:**
   - Verified the exact identity $\sum_{t=0}^{2n}(\min\{t,2n-t\}+2m+1)^{-1} = (2m+1)^{-1} + 2[\frac{1}{2(2m+1)} + \sum_{t=1}^{n-1}\frac{1}{t+2m+1} + \frac{1}{2(n+2m+1)}]$ for every $n \ge 1$ (including $n=1$ where the middle sum is empty) and the trapezoidal convexity lower bound $(2m+1)^{-1} + 2\log(1 + n/(2m+1)) \ge (2n+1)^{-1} + 2\log((3n+1)/(2n+1)) > 2\log(3/2) \approx 0.8109 > 3/4$ for all $1 \le m \le n$, preserving `(GR7)`.

2. **`[M2]` (`gaussian-lpp-reduction.md`, `(GR26)` & lines 191–195) — `ACCEPT`:**
   - Verified that in both branches of Step 4 (and for $K'_n$ and $K_n^{\mathrm{flat}}$ on line 203), every admissible quadruple $(j, t_*, a, b)$ satisfies $0 \le j < 2\log(n+10)$, $1 \le t_* \le 2n$, $0 \le a \le 2n\varepsilon_n \le 4n\varepsilon_n$, and $0 \le b \le 4n\varepsilon_n$.
   - Verified the explicit bound $\lceil 2\log(n+10)\rceil \cdot 2n \cdot (\lfloor 4n\varepsilon_n\rfloor + 1)^2 \le 204 n^3$ for **all** $n \ge 2$ both numerically and analytically: when $4n\varepsilon_n < 1$, $(\lfloor 4n\varepsilon_n\rfloor + 1)^2 = 1$ and $2\lceil 2\log(n+10)\rceil / n^2$ attains its global maximum $2.5$ at $n=2$; when $4n\varepsilon_n \ge 1$ ($n \ge 3\times 10^6$), $\lfloor 4n\varepsilon_n\rfloor + 1 \le 8n\varepsilon_n$ gives $\le 384 n^3 (\log(n+10))^{-11} \ll 1$. Doubling for Borell–TIS gives $408 n^3$ in `(GR26)`, preserving `(GR11)`.

3. **`[M3]` (`gaussian-lpp-reduction.md`, lines 106 & 205) — `ACCEPT`:**
   - Verified that for every integer $n \ge 1$, $M = \lceil (n+15)^{1/4}\rceil \ge 2$ and $4M(1 - \Phi(u_M)) = 1$ yields $u_M \ge \Phi^{-1}(7/8) \approx 1.15035 > 1$ (attained at $n=1, M=2$). Thus $u_M^2 M \asymp n^{1/4}\log(n+2)$ is strictly positive for every $n \ge 1$, and $(\max_{1\le j\le M} G_j - u_M)_+$ is nondegenerate for each $M \ge 2$ with $u_M^2 \operatorname{Var}((\max_{j\le M} G_j - u_M)_+) \to \operatorname{Var}((G_* - \log 4)_+) > 0$ as $M \to \infty$.

4. **`[M4]` (`ou-overlap-analysis.md`, lines 18 & 77; `checkpoint.md`, line 9) — `ACCEPT`:**
   - Verified that Theorem 1(2) now explicitly requires $\partial_{\omega_v} F = 0$ almost surely outside $\bigcup_{r=0}^{2n}\mathcal L_r$ (with $\mathcal L_r / W\mathbb Z(1,-1)$ on $\mathbb C_W$), Step 2 checks $s = 0$ directly before taking $s > 0$ where $\theta(s) = \tanh(s/2) \in (0,1)$, and `checkpoint.md` Theorem 1(4) states the support condition explicitly.

5. **`[M5]` (`ou-overlap-analysis.md`, lines 32, 37, 84; `checkpoint.md`, line 9) — `ACCEPT`:**
   - Verified the restriction $u \in [0,n]^2 \setminus \{0, \mathbf n\}$ for $\Gamma^{\mathrm{via}\,u}$ and $\Gamma^{\mathrm{avoid}\,u}$ on line 32, and the lower bound $L_n \ge \sum_{i=0}^n \omega_{(i,i)} + \sum_{i=1}^n \max\{\omega_{(i,i-1)}, \omega_{(i-1,i)}\}$ along paths through $(0,0),(1,1),\dots,(n,n)$, giving $\mathbb E L_n \ge n/\sqrt\pi$ and $a_2(L_n) \ge (2\pi)^{-1}(n/(n+1))^2$ for every integer $n \ge 1$.

6. **`[M6]` (`ou-overlap-analysis.md`, lines 58 & 102; `checkpoint.md`, line 11) — `ACCEPT`:**
   - Verified that $G_{n,a}$ is stated to have in-degree at most $2$, out-degree at most $2$, and maximum total degree $4$ (attained at $v_*$ and $v_{**}$, with total degree $\le 3$ elsewhere) in both `ou-overlap-analysis.md` and `checkpoint.md`.

7. **`[C1–C2]` (`gaussian-lpp-reduction.md`, lines 108 & 168; `ou-overlap-analysis.md`, line 69) — `ACCEPT`:**
   - Ledoux's citation is corrected to *Lecture Notes in Math. 1910 (2007)* with title *"Deviation inequalities on largest eigenvalues"* on lines 108 and 168; unlinked external note titles on line 69 of `ou-overlap-analysis.md` have been removed in favor of standard published references (Sheppard's formula and Chatterjee, Chapter 6, Section 1, pp. 58–59) and self-contained proofs.

8. **`[m1–m4]` (`gaussian-lpp-reduction.md`, lines 21, 81, 137, 174, 176, 177, 205; `ou-overlap-analysis.md`, lines 75, 92, 96, 99, 102; `checkpoint.md`, line 11) — `ACCEPT`:**
   - Verified vertex-sequence cylinder paths on line 21; Fourier convention $e^{-ik\theta}$ giving symbol $+i\sin\theta$ and $\ell^1(\mathbb Z)$ Bessel extension on lines 81 & 137; $C_0 \ge 2$, $|s(t+1)-s(t)| \le 1/t \le 1/k < \frac{1}{2}\varepsilon_n$, and $V \ge 1$ in Step 4; Minkowski $L^2$ shift averaging preserving $4 C_2^2$ in `(GR13)` on line 205; termwise differentiation on $(0,\infty)$ on line 75 and $(1 + 16e C_0)H(F)L$ on line 92; $B = 2n - 4k \ge \frac{14}{17}n$ (attained at $(n,k) = (17,5)$) on lines 99 & 102; outer-tree symmetric-difference count $\le 4k$ giving $\|L(u_i,w_i) - L(u_j,w_j)\|_2 \le 2\sqrt{k} < 2\sqrt{2k}$ and conditional Theorem 3(2) variance bound on line 102; and explicit domain $a \in (0,1), n \ge 16, 4\lceil a\log_2 n\rceil < 2n$ in `checkpoint.md` line 11.
