# Referee report: Track 2, `wandering-and-lower-bounds.md`, results R11 and R12

Referee Q2, an independent agent in a fresh context, with no access to the author's reasoning. Date: 2026-12-07. Nothing in this report marks a result refereed.

## What I checked

**Version.** Commit `dacc9a6`, every file read with `git show dacc9a6:<path>`.

**The document.** `work/track-2-shape-moduli/wandering-and-lower-bounds.md`, all 128 lines: the setting, line 3; Theorems 1 to 4, lines 10 to 64; the attribution paragraph, line 66; the figure, line 68; the idea of the proof, line 70; Section 1, lines 72 to 93; Section 2, lines 95 to 117; Section 3, lines 119 to 128. I checked every step, constant, exponent and quantifier of the four theorems.

**Numbered statements of other track documents that the document uses.**

- `concavity-modulus.md`: Theorem 3.1 with (CM4) and (CM5), lines 28 to 39, and their proof, (CM12) and Step 4, lines 88 to 95; (CM7), lines 45 to 50 and 99 to 104, for Section 3. These belong to `R10`, which no referee has checked yet. Because Theorems 2 to 4 rest on them, I checked the proofs of (CM12), (CM4) and (CM5) line by line. They hold as stated, with $C_G=16$.
- `differentiability-modulus.md`: the definitions, line 3; Theorem 1.1, line 6; Theorem 2.1, lines 18 to 24; (DM6) to (DM8) with Steps 1 and 2, lines 48 to 72; Step 5, line 166.
- Verdicts on these statements: in `checks/2026-12-07-track-2-differentiability-referee.md`, the verdicts on (DM6), (DM7), (DM8) and Theorem 1.1; in `checks/2026-12-07-track-2-delta-check.md`, the same verdicts after repair. Both record (DM8) with the factor $(\log(2+|z|_1))^{3/2}$, and Theorem 1.1 proved without `arXiv:2611.33433v1` through Lemma 3, line 166. I confirmed that line 166 at `dacc9a6` contains that deduction.
- `R19`: `work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md`, lines 17 to 50 (Theorem 1 and its Step 1) and lines 87 to 150 (Lemma 3.1 and Theorem 2). I read nothing else in that folder except the sources below.

**Registry and baseline.** `AGENTS.md`, `writing-style.md`, `README.md`, `RULED-OUT.md`, `notes/2026-11-18-scoping-lpp-vs-fpp.md`. In the first-passage repository `~/Dropbox/Curr_Projects/FPP`, read only: the rows of results 26, 29 and 42 in its `README.md`.

**Sources opened, with versions.** Files under `work/numerics-busemann-brownian/neon-open-questions/sources/` unless stated otherwise.

- [Martin 2004] J. B. Martin, *Limiting shape for directed percolation models*, Ann. Probab. 32 (2004) 2908–2937, `arXiv:math/0301055v4`, `martin_shape.txt`. Read: Section 2, Propositions 2.1 and 2.2, Theorems 2.3 and 2.4 with (2.6) to (2.8), and the list of lemmas of Section 4.
- [BM05] T. Bodineau, J. B. Martin, *A universality property for last-passage percolation paths close to the axis*, Electron. Comm. Probab. 10 (2005) 105–112, `arXiv:math/0410042v1`, `bodineau_martin_2005.txt`. Read: Theorem 1, (2.1) to (2.6), Proposition 2, the start of the proof, and the references.
- [LR10] M. Ledoux, B. Rider, *Small deviations for beta ensembles*, `arXiv:0912.5040v1`, `ledoux_rider_2010.txt`. Read: (1.2), (1.3), Theorem 1, (1.4), Corollary 3, (1.6) and the reference list.
- [Talagrand 1995] M. Talagrand, *Concentration of measure and isoperimetric inequalities in product spaces*, Publ. Math. IHÉS 81 (1995) 73–205, Numdam copy at `~/.cache/lpp-referee-sources/talagrand1995/t.pdf`, read through its text file. Read: Section 8.1 with Theorem 8.1.1, and Theorem 8.2.3.
- [Johansson 2000] K. Johansson, *Shape fluctuations and random matrices*, `arXiv:math/9903134v2`, `johansson.txt`. Read: Proposition 1.4 and Theorem 1.6.
- [BC21] E. Bates, S. Chatterjee, *Fluctuation lower bounds in planar random growth models*, `arXiv:1810.03656v5`, `bates_chatterjee.txt`. Read: the abstract and Sections 3.1 and 3.2, with Definition 3.5 and Theorems 3.6 and 3.8, pages 6 to 8.
- [ADH] A. Auffinger, M. Damron, J. Hanson, *50 years of first-passage percolation*, `arXiv:1511.03262v2`, `adh_50years.txt`. Read: Section 2.8, Theorems 4.10 and 4.11, inequality (4.7) and Remark 4.12, pages 30 and 79 to 81.
- [Alexander 2011] K. S. Alexander, `arXiv:1101.1549v3`, `alexander_1101.1549.txt`. Read: pages 1, 2 and 5, for what Alexander's 1997 paper covers.

**Sources cited by the document that I could not open.** Project Euclid returned a bot-check page to direct download, and a fetch agent received empty pages; no other copy was found. These are: [Newman–Piza 1995], Ann. Probab. 23, 977–1005; [Baryshnikov 2001], Probab. Theory Related Fields 119, 256–274; [Ledoux 2007], Lecture Notes in Math. 1910, 167–219; [Alexander 1997], Ann. Probab. 25, 30–55; [Stein 1981], Ann. Statist. 9, 1135–1151. For Newman and Piza I used the secondary accounts [ADH, Theorems 4.10 and 4.11 and Remark 4.12] and [BC21, pages 6 and 7]. For Baryshnikov, [BM05] cites the same identity as its reference [4]. For Ledoux, [LR10] gives the needed statement, issue 5. For Alexander, (DM8) replaces the citation, issue 8. Stein's Lemma 1 is Gaussian integration by parts, $\mathbb E[Yg(Y)]=\mathbb E[g'(Y)]$ for absolutely continuous $g$, which is standard; I did not check the locator.

**Numerics.** A sanity check only, which decides nothing. In Gaussian last-passage percolation with $n=20000$ and 40 samples for each $s\in\{0.005,0.01,0.02,0.05,0.1\}$, the empirical $\mathbb E[L(0,(n,\lfloor ns\rfloor))]/n$ lies below $2\sqrt s$ by $0.010$ to $0.060$, far inside the bound $16s\sqrt{\log(2e/s)}$ of (WL2). Script at `/tmp/claude-1000/s/337707843727/scratchpad/wl2.py`, run with 2 cores under `nice -n 10`.

## Verdicts

### Claim 1. Theorem 1 and Section 1

**Theorem 1, (WL2) and (WL3): accepted after repairs 1 and 5.** I checked every step of Step 1, lines 74 to 79.

- The comparison of path weights and Brownian sums is correct in both directions. The upper bound has the single error $\sum_{j<m}\omega_{i_j,j}\le\sum_{j<m}M_{i_j,j}$. In the lower bound the rounded tuple $i_j=\min\{\lfloor s_j\rfloor,n\}$ is nondecreasing, each $|B^{(j)}(s_j)-B^{(j)}(i_j+1)|\le2M_{i_j,j}$, and each $|B^{(j)}(s_{j-1})-B^{(j)}(i_{j-1})|\le M_{i_{j-1},j}$.
- The tail $\mathbb P(M_{0,0}>u)\le4e^{-u^2/2}$ holds, with room to spare, and it gives $\mathbb E[e^{M_{0,0}^2/4}]\le5$ and $\mathbb E[e^{\lambda M_{0,0}}]\le e^{2+\lambda^2}$. There are $\binom{n+m}{m}\le(e(n+m)/m)^m$ jump tuples. With $\lambda$ as stated, each maximum has expectation at most $2m\sqrt{\log(e(n+m)/m)+2}$, which is at most $4m\sqrt{\log(2e(n+m)/m)}$. The three maxima give the constant $12$ in (WL11).
- **Edge asymptotics.** Brownian last-passage percolation with $k$ lines on $[0,1]$ has the law of the largest eigenvalue of the ensemble with density proportional to $\prod_{i<j}|\lambda_i-\lambda_j|^2e^{-\sum\lambda_i^2/2}$. At $k=1$ both sides are $\mathcal N(0,1)$, which fixes the normalization. This is $H_2$ of [LR10, (1.2)]. [LR10, Theorem 1 at $\beta=2$ and (1.6)] give $\limsup_k k^{p/6}\mathbb E|\lambda_{\max}-2\sqrt k|^p<\infty$ for every $p$, so $|\mathbb E[L_{\mathrm{BM}}(1,k)]-2\sqrt k|\le C_{\mathrm{GUE}}$ for every $k\ge1$; the error is in fact $O(k^{-1/6})$. (WL2) uses only $\mathbb E[L_{\mathrm{BM}}(1,k)]/\sqrt k\to2$. (WL3) uses the bounded error, which contributes $C_{\mathrm{GUE}}\sqrt{n+1}$.
- Passing to the limit with $m=\lfloor ns\rfloor$ gives $12s\sqrt{\log(2e(1+s)/s)}$. This is at most $16s\sqrt{\log(2e/s)}$ for $s\in(0,1]$ because $144\log(1+s)\le100<189\le112\log(2e/s)$.
- (WL3) collects $28m\sqrt{\log(4en/m)}+(C_{\mathrm{GUE}}+4)\sqrt{n+1}$, and the case $m=0$ is exact. So $C_1$ is a numerical constant, though not explicit.
- **Known or new.** (WL2) gives a rate for [Martin 2004, Theorem 2.4, (2.8)], $g(1,\alpha)=\mu+2\sigma\sqrt\alpha+o(\sqrt\alpha)$, which has none. The document attributes to Martin an $O(s\log(1/s))$ remainder at a "Theorem 2.2" that does not state one, issue 1. The comparison itself is the coupling of [BM05, (2.2) and (2.6)], exact here because the weights are Gaussian. [BM05] bounds the rows separately, which gives an error of order $k\sqrt{\log n}$ and no shape bound. The union bound over jump tuples, which gives $m\sqrt{\log(2e(n+m)/m)}$, is what makes (WL2) work. As far as I found, the remainder $O(s\sqrt{\log(1/s)})$ for Gaussian weights is new. It is an auxiliary result, not a main target of `AGENTS.md`.

**Section 1, Step 2, the confinement (WL4): accepted after repair 10.**

- The supporting functional $\ell_n$ dominates $g$ on $\mathbb R_+^2$, the axis included, because $F'(t_n)\ge\lim_{s\to\infty}F(s)/s=g(0,1)=0$. (WL12) is correct.
- The reflection $v\mapsto(n,m_n)-v$ preserves $W$ and the deficit.
- (CM5) applies, with $s_0=t_n\le s_{\max}$, $h\ge-t_n$ and $|h|\ge h_{\mathrm{coarse}}(t_n)$. The ratio argument at line 81 gives only $1/128$ in place of $1/64$; the constant $1/64$ is correct for a different reason, issue 10.
- The union bound with (DM6) at $t=8\sqrt{\log n}$ over at most $2(n+1)^2+1$ events fails with probability far below $n^{-10}$.
- The balance gives $W^2\le64C_2'nt_n^{3/2}(\sqrt{n\log n}+m_n\sqrt{\log n})$, and with the threshold $nh_{\mathrm{coarse}}(t_n)\asymp n^{1-5\eta/4}(\log n)^{1/4}$ this gives exactly the two regimes of (WL4).

### Claim 2. Theorem 2, `R11`

**Theorem 2: the mathematics is accepted after repair 10. The novelty claim is rejected as written for $\eta\in(4/7,1)$, issue 2.**

- **Constants.** The tube has $|V_n|\le(n+1)(2W_*+2)\le8nW_*$. Gaussian integration by parts applies because $L$ is Lipschitz with gradient $\mathbf 1_{\Gamma_n}$ almost everywhere. $\mathbb E|\Gamma_n\cap V_n|\ge(n+m_n+1)(1-n^{-10})\ge\frac34n$. Cauchy–Schwarz gives $9n/(128W_*)$. Substitution gives (WL5) with $c_2=9/(128C_2)$. The exponents $5\eta/4$ and $1/4+3\eta/4$ are correct, and so is the gain $n^{\min\{\eta,1-\eta\}/4}(\log n)^{-1/4}$ over the rectangle bound $n^\eta$.
- **Known results, $\eta\in(4/7,1)$.** A stronger bound follows from known results. [BM05, Theorem 1] gives, for weights with all moments finite and every $a<3/7$, convergence of $(T(n,\lfloor n^a\rfloor)-2n^{(1+a)/2})/n^{1/2-a/6}$ to the GUE Tracy–Widom law. Convergence in distribution gives $\liminf\operatorname{Var}X_n\ge\operatorname{Var}X$: apply the Portmanteau theorem to $(X_n-X_n')^2$ for an independent copy $X_n'$. With $a=1-\eta$ this gives $\operatorname{Var}L(0,(n,\lfloor n^{1-\eta}\rfloor))\ge cn^{(2+\eta)/3}$ for all large $n$. The exponent $(2+\eta)/3$ exceeds $1/4+3\eta/4$ by $5(1-\eta)/12$.
- **The same conclusion, self-contained.** The proof of [BM05] applies with $\lfloor n^a\rfloor+1$ rows. The conclusion also follows from the document's own Step 1. The coupling error has $L^2$ norm at most $Cm\sqrt{\log(2en/m)}$, from the exponential moment bound. $\operatorname{Var}L_{\mathrm{BM}}(n+1,m+1)=(n+1)\operatorname{Var}\lambda_{\max}(H_2,m+1)\ge cnm^{-1/3}$, by the convergence of all moments in [LR10, (1.6) and the sentence after it]. The error is negligible exactly when $m^{7/6}\sqrt{\log(en/m)}\ll\sqrt n$, that is, when $\eta>4/7$.
- **What is new.** For $\eta\in(0,4/7]$ the coupling error exceeds the Brownian fluctuations, and I found no known lower bound better than the rectangle bound $cn^\eta$. (WL5) is new on $(0,4/7]$ as far as I found. I found no known statement of the sub-rectangular wandering (WL4) for any $\eta$. (WL4) and (WL5) agree with the expected exponents: they lie on the correct side of $m^{2/3}$ and $nm^{-1/3}$ for every $\eta$.
- **Against the baseline.** Theorem 2 is not one of the main targets of `AGENTS.md`. The direction $(1,n^{-\eta})$ changes with $n$. In it, power wandering $W\le m_n\le n^{1-\eta}$ and the power variance bound $cn^\eta$ already hold trivially. The content is the polynomial gain over the rectangle bounds.

### Claim 3. Theorem 3, `R12` part i

**Theorem 3: accepted after repairs 6, 7 and 19. Novelty holds only for $\alpha\in(0,2/3]$, issue 2.**

- **Scale and exponents.** The perturbation is $\varepsilon_n=n^{-\alpha}$; the minimum with $1$ is inactive for $n\ge4$. The exponents are correct: $W_\perp\le C_3\max\{n^{1-\alpha/2},n^{3/4}(\log n)^{3/4}\}$ and $\operatorname{Var}\ge c_3\min\{n^{\alpha/2},n^{1/4}(\log n)^{-3/4}\}$, with crossover at $\alpha=1/2$. $C_3$ and $c_3$ depend on $\|V_0\|_{\psi_2}$ only, not on $\alpha$ or $\varepsilon$.
- **(CM4).** I checked (CM4) in full. $\|W_0\|_{\psi_2}\le2\sigma_V$, there are at most $2^n$ paths, $\log(4e)<3$, $-f_0''\ge4$, and the second difference is at least $h^2-12\sigma_V\varepsilon$.
- **The supporting functional and the tube.** The diagonal functional $f(1/2)|\xi|_1$ dominates $g$, since $f$ is symmetric and concave. This gives $g(n,n)-g(v)-g((n,n)-v)\ge W^2/(4n)$. The exponential integration by parts (WL14) is correct: boundary terms vanish, and Chebyshev's association inequality applies to the nondecreasing $\phi'$ and $x$ under $e^{-x}dx$. So is (WL15), through total variance, conditional Cauchy–Schwarz and Jensen. The tube has $|V_n|\le(n+1)(4W_*+1)\le8nW_*$, and $9n/(32W_*)\ge n/(4W_*)$.
- **The concentration step at line 97 fails as written.** The locator is wrong. With $u=18y_1\sqrt{\log n}$ the bound for one pair is $4n^{-9}$, and the union over up to $(2n+1)^4$ pairs does not give $1-n^{-12}$; it does not even give $1-n^{-10}$. Repair 6 fixes the constant without changing any exponent.
- **Known results, $\alpha>2/3$.** By [Johansson 2000, Theorem 1.6] and the Portmanteau step above, $\operatorname{Var}L_0(0,(n,n))\ge cn^{2/3}$ for large $n$. Also $|L_{\varepsilon}-L_0-\varepsilon(2n+1)\mathbb E V_0|\le\varepsilon\max_P\sum_{v\in P}|V_v-\mathbb EV_0|$, whose $L^2$ norm is $O(\varepsilon n)$. So for $\alpha>2/3$, $\operatorname{Var}L_{\varepsilon_n}(0,(n,n))\ge c'n^{2/3}$ for large $n$, which is stronger than (WL8). For $\alpha\le2/3$, (WL7) and (WL8) are new as far as I found.
- **Against the baseline.** Theorem 3.2 is not a main target of `AGENTS.md`. The testbed of `AGENTS.md` has $\varepsilon>0$ fixed, while here the law depends on $n$. Theorem 3.1, at fixed $\varepsilon$, gives linear width $O(\sqrt\varepsilon\,n)$, not sublinear wandering.

### Claim 4. Theorem 4 and Section 2, `R12` part ii

**Theorem 4: the mathematics is accepted after repairs 8, 9, 11, 12, 13 and 14. The attribution is rejected as written, issues 3 and 4.**

- **Theorem 4.1.** The axis values, the two-path comparison and the Hölder step are correct: $\mathbb E|D_M|\ge(2M\sigma^2)^{3/2}(\mathbb E D_M^4)^{-1/2}$. Homogeneity gives $f(1/(M+1))-f(0)\ge c\sqrt{1/(M+1)}$, and monotonicity on $[0,1/2]$ with symmetry gives $f(t)-f(0)\ge c_1'\sqrt{t(1-t)}$.
- **The paraboloid construction, line 117.** It is correct. Every global maximizer of $\Psi_{R,a}$ is interior; the first-order condition places it in $(t_1,t_2)$; the rearrangement gives exactly $f(t_*)+f'(t_*)h-f(t_*+h)\ge h^2/(2R)$ on $[-t_*,1-t_*]$; and the map $a\mapsto t_*$ is injective. This is the same argument as `R19`, Theorem 1(1), Step 1, which credits this note for the directed form.
- **The exact set of directions.** It is $\mathcal E_{\mathrm{curv}}(\mathcal L)$ of (WL9), the directed form of the directions of curvature of Newman and Piza, [BC21, Definition 3.5], [ADH, Remark 4.12]. For both laws it is uncountable, it accumulates at $0$ and $1$, and it meets every interval on which $f'$ is not constant. For $\varepsilon\le(384\sigma_V)^{-1}$ it has uncountably many points within $\sqrt{96\sigma_V\varepsilon}$ of $1/2$. It is not known whether $1/2\in\mathcal E_{\mathrm{curv}}(\mathcal L)$ at fixed $\varepsilon>0$, or for $\mathcal N(0,1)$, or whether the set has positive measure. The Cantor-staircase control of `RO-1`, and `R19`, Theorem 4(3), show that a concave function with the same boundary order can have a Lebesgue-null set of such points. So "uncountable" is the right strength.
- **Nonemptiness without `arXiv:2611.33433v1`.** For these two laws it is known without the preprint. The construction uses concavity, symmetry, the steepness proved in Step 4, and $f\in C^1((0,1))$. The last is Theorem 1.1 of `differentiability-modulus.md`, which Step 5 of that note, line 166, deduces from its Lemma 3 without the preprint; the R9 delta check accepted that deduction. The document does not cite this, issue 13. A variant of (WL9), with any supergradient $p\in\partial f(t_*)$ in place of $f'(t_*)$, is nonempty with no differentiability input at all: take $p=a-t_*/R$ at a maximizer of $\Psi_{R,a}$. (WL10) holds at every point of that variant with the same proof. `R19` relies on the preprint for nonemptiness because it treats bounded laws, for which this repository has no differentiability proof.
- **Theorem 4.2.** It is correct once the comparison is written out, issue 9. It needs the functional $\ell_*(\xi):=f(t_*)|\xi|_1+f'(t_*)(\xi_1-t_*|\xi|_1)$, the rounding of $z_n$, and the mean-to-shape rate from (DM8) in place of [Alexander 1997], issue 8. With these, $\beta=1/2$ for $\mathcal N(0,1)$ holds, and even $\beta=1/4$; $\beta=3/4$ holds for the perturbed exponential law.
- **Known or new.** Theorem 4.2 is the directed last-passage counterpart of [Newman–Piza 1995, Theorems 6 and 7], as recorded in [ADH, Theorems 4.10 and 4.11 and (4.7)]: at a direction of curvature in planar first-passage percolation, $\xi_x\le3/4$ and $\chi_x\ge1/8$. The tube bound (WL13) is the relation $\chi\ge(1-\xi)/2$ of that paper in Gaussian form. [BC21, page 7] notes that the results of Newman and Piza are also stated for directed first-passage percolation, and that no general fluctuation lower bound had been written for last-passage percolation. The Gaussian and perturbed exponential laws are unbounded above, so they are not directed first-passage models after a sign change and a shift. For these two laws, Theorem 4.2 is new as far as I found. At $\varepsilon=0$ it is superseded by [Johansson 2000, Theorem 1.6], which gives order $n^{2/3}$ in every direction.
- **Comparison with `R19`.** Both use the same set, (WL9) here and (PV2) there, and the same exponent $1/4$. `R19`, Theorem 2, bounds $\operatorname{Var}B^{\xi_*}(0,ne_1)$ for bounded laws with top mass below $p_c$. It gives a two-scale bound, the maximum over $n=N$ and $n=\lfloor\delta_1\sqrt{N\log(4N)}\rfloor$, so a bound along a subsequence. Theorem 4.2 bounds the point-to-point passage time $\operatorname{Var}L(0,\lfloor n\xi_*\rfloor)$ for every $n\ge4$, for the two unbounded testbed laws. Neither implies the other.
- **Against the baseline.** Theorem 4 gives power wandering and a power variance bound at a fixed law. In first-passage percolation the same bounds at directions of curvature are classical, since Newman and Piza in 1995, and curvature directions exist there by the enclosing-ball argument. What the scoping note lists as open in FPP is the bound at a prescribed direction. So Theorem 4 matches the first-passage state of the art; it does not go beyond it. The main target $\operatorname{Var}L(0,(n,n))\ge cn^\delta$ at a fixed law remains open, as Section 3 states.

### Claim 5. Section 3 and the opening statements

**Labels and quantifiers: accepted.** Every theorem and step labeled "proved" is proved once the repairs are made, and nothing in Theorems 1 to 4 is conditional. The quantifiers are correct, with two exceptions. "Simultaneously ... every $\varepsilon\in[0,1]$" at line 97 is a union over uncountably many $\varepsilon$, which is not justified and not needed, issue 7. Theorem 4 allows fixed $\varepsilon>1$, which Step 3 does not cover, issue 14.

**The opening comparisons and novelty claims, lines 8 and 66: rejected as written.** Issues 1 to 4, 15, 16 and 18 give the repairs. In short:

- the Martin locator and rate are wrong;
- "Theorems 2, 3, and 4 are new" fails for $\eta>4/7$, for $\alpha>2/3$ and for $\varepsilon=0$;
- the Newman–Piza mechanism is not attributed;
- "resolves the directed-percolation curvature-existence gap" could not be checked;
- "KMT ... error $O(m_n\log n)$" and "$\asymp n^{1-\alpha}$" misstate what is proved.

**Against `AGENTS.md`.** None of Theorems 1 to 4 is a main target as `AGENTS.md` and the scoping note frame them: unconditional power wandering and power variance lower bounds at a prescribed direction for a fixed testbed law. Theorem 1 is an auxiliary shape estimate. Theorem 2 concerns a direction that depends on $n$. Theorem 3 concerns a law that depends on $n$. Theorem 4 concerns non-explicit directions, where first-passage percolation has had the same bounds since 1995.

**Section 3: accepted after repair 17.** (WL16) is stated as open, with full quantifiers. The two routes are correctly computed. In item 1, $W_*\asymp\sqrt\varepsilon n$ gives $\operatorname{Var}\ge c/\sqrt\varepsilon$. In item 2, $n\exp(-(n/W)^P)\le C\sqrt n\log n$ gives $W\le Cn(\log n)^{-1/P}$. Item 1's claim that the construction cannot certify $1/2\in\mathcal E_{\mathrm{curv}}$ should rest on the proved control (CM7), `RO-13`, which it does not cite.

**Controls of `RULED-OUT.md`, rule 6.**

- (CM12) holds for every concave function.
- The tube inequality $\operatorname{Var}F\ge(\mathbb E|\Gamma\cap V|)^2/|V|$ holds for every Lipschitz function of Gaussian weights with indicator gradient: it is the projection on the first chaos. Straight-line sums are its equality case.
- (WL14) holds for every convex piecewise linear function of one exponential weight.
- The flat-facet and flat-core controls `RO-3` and `RO-13` agree with (CM4) holding only for $|h|\ge h_*(\varepsilon)$, and with Section 3, item 1.
- The Cantor controls `RO-1` and `RO-2` concern `(Curv)`, which the note does not claim.
- `RO-6` and `RO-7` concern variance upper bounds, and do not apply.

No step fails a control.

## Issues

1. **Major. Lines 66 and 79: Martin attribution and the source of the coupling.** [Martin 2004] has no near-axis Theorem 2.2; its Proposition 2.2 is the finiteness of $g$. The expansion is [Martin 2004, Theorem 2.4, (2.8)], $g(1,\alpha)=\mu+2\sigma\sqrt\alpha+o(\sqrt\alpha)$, with no rate. So "sharpening the $O(s\log(1/s))$ remainder of [Martin 2004, Theorem 2.2]" attributes to Martin a result he did not state. Repair: replace that clause by "giving the rate $O(s\sqrt{\log(2e/s)})$ for the expansion $g(1,s)=2\sqrt s+o(\sqrt s)$ of [Martin 2004, Theorem 2.4, (2.8)], which states no rate". After "the discrete-to-Brownian rounding bound", add "is the coupling of [Bodineau–Martin 2005, (2.2) and (2.6)], exact here because the weights are Gaussian; the union bound over jump tuples in Step 1, which gives the factor $\sqrt{\log(2e(n+m)/m)}$ in place of the row-by-row factor $\sqrt{\log n}$, is new". For the coordinator: `RO-4` in `RULED-OUT.md` and the scoping note, Section 2, item 2, repeat the attribution "Martin (2004) gives $2\sqrt t+O(t\log(1/t))$". Martin gives $o(\sqrt t)$, and the rate $O(t\sqrt{\log(1/t)})$ is (WL2) of this note.

2. **Major. Line 66: "Theorems 2, 3, and 4 are new" and "Theorem 2 improves both bounds ... across every $\eta\in(0,1)$".** Three ranges are superseded by known results. First, for $\eta\in(4/7,1)$, [BM05, Theorem 1] with the Portmanteau step gives $\operatorname{Var}L(0,(n,\lfloor n^{1-\eta}\rfloor))\ge cn^{(2+\eta)/3}$ for large $n$, stronger than (WL5); Claim 2 gives the details. Second, for $\alpha>2/3$, [Johansson 2000, Theorem 1.6] and the coupling give $\operatorname{Var}L_{\varepsilon_n}(0,(n,n))\ge cn^{2/3}$, stronger than (WL8). Third, for $\varepsilon=0$, [Johansson 2000, Theorem 1.6] gives order $n^{2/3}$ in every direction, stronger than (WL10). Repair: replace "Theorems 2, 3, and 4 are new." by "(WL4) is new; (WL5) is new for $\eta\in(0,4/7]$, while for $\eta\in(4/7,1)$ the Tracy–Widom limit of [Bodineau–Martin 2005, Theorem 1] gives the stronger bound $cn^{(2+\eta)/3}$ for large $n$; (WL7) and (WL8) are new for $\alpha\in(0,2/3]$, while for $\alpha>2/3$ [Johansson 2000, Theorem 1.6] and the coupling $|L_{\varepsilon}-L_0-\varepsilon(2n+1)\mathbb E V_0|\le\varepsilon\max_P\sum_{v\in P}|V_v-\mathbb EV_0|$ give $cn^{2/3}$; Theorem 4 is new for $\mathcal N(0,1)$ and for $\varepsilon>0$." In the sentence on Theorem 2, replace "across every $\eta\in(0,1)$" by "for every $\eta\in(0,1)$, which beats the known bounds for $\eta\in(0,4/7]$". The README rows of `R11` and `R12` should say the same.

3. **Major. Lines 8, 66 and 70: the mechanism of Theorems 2 to 4 is that of Newman and Piza, and it is not attributed.** The two steps of the proofs are the two steps of [Newman–Piza 1995, Theorems 6 and 7], as recorded in [ADH, Theorems 4.10 and 4.11 and (4.7)]. The first step is curvature with concentration, giving wandering. The second is wandering giving a variance lower bound, $\chi\ge(1-\xi)/2$. At a direction of curvature in planar first-passage percolation they give $\xi_x\le3/4$ and $\chi_x\ge1/8$, the exponents of (WL10). Repair:
   - Add after the first sentence of line 66: "Confinement from curvature and concentration, and the variance bound $\operatorname{Var}\ge cn/W$ from confinement, follow [Newman–Piza 1995, Theorems 6 and 7], recalled in [Auffinger–Damron–Hanson 2017, Theorems 4.10 and 4.11 and (4.7)]; Theorem 4.2 is the directed last-passage counterpart, for these two laws, of their bound $\chi_x\ge1/8$ at directions of curvature, and (WL13) is their relation $\chi\ge(1-\xi)/2$ in Gaussian form."
   - In the comparison with first-passage percolation, add "at directions of curvature, $\operatorname{Var}T(0,nx)\ge cn^{1/4-\delta}$ holds since [Newman–Piza 1995, Theorem 7]".
   - Introduce (WL9) with "Following [Newman–Piza 1995], as recalled in [Bates–Chatterjee 2021, Definition 3.5] and [Auffinger–Damron–Hanson 2017, Remark 4.12], we call the elements of $\mathcal E_{\mathrm{curv}}(\mathcal L)$ the **directions of curvature** of $f$", which is the name `R19` uses.

4. **Major. Line 66: "Theorem 4.1 also resolves the directed-percolation curvature-existence gap noted in [Newman–Piza 1995, pp. 987–988]."** I could not open the paper, so the claim is unchecked. The existence it refers to follows in a few lines from concavity and boundary steepness: from [Martin 2004, Theorem 2.4], or from Step 4 here. `R19` does the same with [Martin 2004]. Repair: delete the sentence, or quote the text of Newman and Piza with a page after checking it and replace "resolves" by "gives, for these two laws". As written it is also self-praise, which `writing-style.md`, Section 5, excludes.

5. **Minor. Lines 66 and 79: the bound $|\mathbb E[L_{\mathrm{BM}}(1,k)]-2\sqrt k|\le C_{\mathrm{GUE}}$.** I could not check [Ledoux 2007, (1.5)]. Repair: cite in addition, or instead, [Ledoux–Rider 2010, Theorem 1 with $\beta=2$ and (1.6)], `arXiv:0912.5040v1`, which I checked. State the normalization: density proportional to $\prod_{i<j}|\lambda_i-\lambda_j|^2e^{-\sum\lambda_i^2/2}$, which [Ledoux–Rider 2010, (1.2)] calls $H_2$ and which matches Brownian last-passage percolation at $k=1$. For [Baryshnikov 2001, Theorem 0.7] I checked only that [Bodineau–Martin 2005] cites Baryshnikov for the identity.

6. **Minor. Lines 66 and 97: Talagrand locator and the union bound.**
   - [Talagrand 1995, Theorem 8.2.3] concerns infima $\inf_a\sum a_iX_i$ of nonnegative variables under moment conditions. The statement used is [Talagrand 1995, Theorem 8.1.1]: for $Z=\sup_a\sum a_iX_i$ with independent $X_i\in[r_i,r_i+1]$ and $\sigma=\sup_a\|a\|_2$, one has $\mathbb P(|Z-M|\ge u)\le4\exp(-u^2/(4\sigma^2))$, about a median $M$.
   - With $u=18y_1\sqrt{\log n}$ the bound for one pair is $4n^{-9}$. There are up to $(2n+1)^4$ pairs, so the stated $1-n^{-12}$ does not follow.
   - Repair: apply Theorem 8.1.1 to $\hat\omega_v/(3y_1)$, with $\sigma=3y_1\sqrt N$ and $N:=|w-u|_1\le4n$. Pass from the median to the mean by $|\mathbb E\widehat L-M|\le12\sqrt\pi\,y_1\sqrt N$. Take $s:=30y_1\sqrt{N\log n}$. Then one pair fails with probability at most $4n^{-25}$, and all pairs together, with $\mathcal G_n^c$, with probability at most $n^{-12}$ for $n\ge4$. On the complement, $|L^{\mathrm{ex}}_\varepsilon(u,w)-\mathbb E L^{\mathrm{ex}}_\varepsilon(u,w)|\le3200(1+\sigma_V)\sqrt n(\log n)^{3/2}$, so $C_3'=3200(1+\sigma_V)$ works. No exponent changes.

7. **Minor. Line 97: the quantifier over $\varepsilon$.** "With probability at least $1-n^{-12}$ the bound ... holds simultaneously for all $0\le u\le w\le(2n,2n)$ and every $\varepsilon\in[0,1]$" states one event for uncountably many $\varepsilon$; the union bound does not give that. Only fixed $\varepsilon$, or the deterministic $\varepsilon_n$, is used. Repair: "for every $\varepsilon\in[0,1]$, with probability at least $1-n^{-12}$, the bound holds simultaneously for all $0\le u\le w\le(2n,2n)$, with $C_3'$ not depending on $\varepsilon$."

8. **Minor. Lines 66 and 117: [Alexander 1997, Theorem 1.8].** I could not open it. The R9 delta check records that `differentiability-modulus.md` dropped the same citation because its hypotheses were not verified for these laws. For the perturbed exponential law, a rate $\sqrt n\log n$ by Alexander's method needs exponential concentration on scale $\sqrt n$, which no note proves; (DM7) is on scale $\sqrt n\log n$. Repair: replace the citation by "(DM8) of `differentiability-modulus.md`, which gives $0\le g(z)-\mathbb E[L^{\mathrm{ex}}(0,z)]\le C_{\mathrm{sh}}(\mathcal L)|z|_1^{1/2}(\log(2+|z|_1))^{3/2}$, and, for $\mathcal N(0,1)$, the bound $C|z|_1^{1/2}(\log(2+|z|_1))^{1/2}$ of Step 2 there". I checked that Gaussian case: the doubling defect is $O(\sqrt{n\log n})$ by (DM6), and the dyadic sum converges. With these rates (WL10) holds as stated, with $\beta=1/2$ (even $1/4$) for $\mathcal N(0,1)$ and $\beta=3/4$ for the perturbed exponential law.

9. **Minor. Line 117: the proof of (WL10).** "Repeating the anti-diagonal supporting-functional comparison of Step 3" omits three things. First, Step 3 used $f'(1/2)=0$, and here the functional is $\ell_*(\xi):=f(t_*)|\xi|_1+f'(t_*)(\xi_1-t_*|\xi|_1)$. Second, $z_n$ is not on the ray of $\xi_*$. Third, the wandering is measured from the chord $z_1/|z|_1$, not from $t_*$. Repair: insert "Let $\ell_*(\xi):=f(t_*)|\xi|_1+f'(t_*)(\xi_1-t_*|\xi|_1)$. By (WL9), $\ell_*(\xi)-g(\xi)\ge(\xi_1-t_*|\xi|_1)^2/(2R|\xi|_1)$ for every $\xi\in\mathbb R_+^2\setminus\{0\}$, and $0\le\ell_*(z_n)-g(z_n)\le C(t_*,\mathcal L)$ because $f$ is $C^1$ and $|z_n-n\xi_*|\le2$. Hence, for every $v\in[0,z_n]$, $g(z_n)-g(v)-g(z_n-v)\ge\ell_*(v)-g(v)-C\ge(W_\perp-2)^2/(2Rn)-C$, where $W_\perp:=|v_1-(z_1/|z|_1)|v|_1|$." Then balance against the deficit bound from issue 8 and the concentration, as in Step 3. Because the contact in (WL9) is global, no reflection $v\mapsto z_n-v$ is needed.

10. **Minor. Line 81: the constant in (WL12).** The text derives $(t_n^{-1/2}|h|)/(t_n^{-3/2}h^2)=xt_n/W\ge1/2$, which with (CM5) gives only $\frac{1}{128}t_n^{-3/2}W^2/n$. The stated $\frac1{64}$ is correct, because $x\ge n/2$ and $0\le y\le m_n$ give $W=|y-t_nx|\le\max\{t_nx,t_n(n-x)\}=t_nx$, so the ratio is at least $1$. Repair: replace "$x t_n/W\ge nt_n/(2W)\ge1/2$" by "$xt_n/W\ge1$, because $|y-t_nx|\le\max\{t_nx,t_n(n-x)\}=t_nx$ when $x\ge n/2$".

11. **Minor. Lines 58, 115 and 117: boundary steepness.**
    - The proof gives $\liminf_{t\downarrow0}t^{-1/2}(f(t)-f(0))\ge c_1'>0$, not the existence of the limit. Repair: write $\liminf$, or add "and the limit equals $2\sigma$ by [Martin 2004, Theorem 2.4, (2.8)], whose conditions (2.6) and (2.7) hold for both laws, since $f(t)=(1-t)g(1,t/(1-t))$".
    - Line 115: "edge-disjoint" should be "vertex-disjoint except at $(0,0)$".
    - Line 117: justify $\lim_{t\downarrow0}f'(t)=+\infty$ by "if $f'(0+)=K<\infty$ then $f(t)-f(0)\le Kt$, which contradicts $f(t)-f(0)\ge c_1'\sqrt{t(1-t)}$".

12. **Minor. Lines 58 and 117: the range of $\varepsilon$ in Theorem 4.1.** For $\varepsilon\in[(384\sigma_V)^{-1},(96\sigma_V)^{-1}]$ one has $r_\varepsilon\ge1/2$, so $f'_\varepsilon(1/2-r_\varepsilon)$ is undefined. The claim is still true there, because the interval then contains $(0,1)$. Repair: state the claim for $\varepsilon\in(0,(384\sigma_V)^{-1})$, or add "if $r_\varepsilon\ge1/2$ the interval contains $(0,1)$ and the claim follows from the first sentence".

13. **Minor. Lines 52 to 54 and 117: $C^1$ is used without a citation.** (WL9) uses $f'(t_*)$, and line 117 uses "$f\in C^1((0,1))$". Repair: add "by Theorem 1.1 of [differentiability-modulus.md](differentiability-modulus.md), whose deduction from its Lemma 3 in Step 5 does not use `arXiv:2611.33433v1`; so $\mathcal E_{\mathrm{curv}}(\mathcal L)$ is nonempty without that preprint."

14. **Minor. Line 52 against line 97: fixed $\varepsilon>1$.** Theorem 4 allows every fixed $\varepsilon\ge0$, but Step 3 proves concentration only for $\varepsilon\in[0,1]$. Repair: in Step 4 add "for fixed $\varepsilon>1$, Step 3 holds with $\hat\omega_v^\varepsilon\in[-\varepsilon y_1,(1+\varepsilon)y_1]$ and $C_3'$ depending on $\varepsilon$", or restrict Theorem 4 to $\varepsilon\in[0,1]$.

15. **Minor. Line 66: two comparison sentences overstate what is proved.**
    - "Komlós–Major–Tusnády coupling ... incurs error $O(m_n\log n)$": for Gaussian weights the coupling is exact, and Step 1 gives error $O(m_n\sqrt{\log(n/m_n)})$; the threshold $4/7$ is the same. Repair: "the exact Brownian coupling of Step 1 has error of order $m_n\sqrt{\log n}$, which exceeds the Brownian fluctuation scale $\sqrt n\,m_n^{-1/6}$ exactly when $\eta\le4/7$".
    - "naive coupling $|L_{\varepsilon_n}-L_0|\asymp n^{1-\alpha}$": only the upper bound $Cn^{1-\alpha}$ for the centered difference is proved. Repair: "the coupling bounds the centered difference only by $Cn^{1-\alpha}$, which is not below $n^{1/3}$ when $\alpha\le2/3$".

16. **Minor. Lines 8, 52, 54 and 95: one name for each notion.** The note uses "exposed curved directions", line 8, "global quadratic-curvature directions", line 52, and "exposed curved directions" again in the title of Section 2, line 95, for one set, and coins both. Repair: use "directions of curvature" throughout, with the definition of issue 3.

17. **Minor. Lines 126 to 128: the two routes of Section 3.** Item 1 says the paraboloid construction does not certify $1/2\in\mathcal E_{\mathrm{curv}}(\mathcal L)$ but gives no proof that convex analysis cannot. Item 2 is a computation under a hypothetical modulus. Repair:
    - In item 1, add "convex analysis from (CM4) and $\|f_\varepsilon-f_0\|_\infty\le3\|V_0\|_{\psi_2}\varepsilon$ alone cannot certify it: the control $f_\varepsilon^{\mathrm{ctl}}$ of (CM7), `RO-13`, satisfies both, and $1/2\notin\mathcal E_{\mathrm{curv}}(f_\varepsilon^{\mathrm{ctl}})$ because its deficit at $1/2$ is at most $\frac72h^2e^{-\varepsilon/h^2}$".
    - In item 2, add "proved arithmetic; scope: this balance with this modulus alone".
    - Replace "known not to reach" by "do not reach, by the computations below".

18. **Minor. Lines 66 and 70: commentary.** "Without constructing spiral martingale filtrations or percolation defect blocks", line 70, and "also resolves", line 66, comment on the method, which `writing-style.md`, Section 5, excludes. Repair: delete the first phrase, and the second with issue 4.

19. **Minor. Line 99: the concave envelope is redundant.** By Theorem 2.1 of `differentiability-modulus.md`, $r\mapsto\phi_{2q}(r)$ is discretely concave, so $\widehat\phi_{2q}(q)=\phi_{2q}(q)$ and $k_*=0$. The paragraph then reduces to (DM8). Repair: replace the paragraph by "(DM8) holds with $C_{\mathrm{sh}}$ depending only on $\sigma_V$ for $\varepsilon\in[0,1]$, because $\tau_0$ in Step 1 of `differentiability-modulus.md` can be chosen with $\mathbb E[\exp((\omega_0^\varepsilon)_\pm/\tau_0)]\le2$ for all such $\varepsilon$; this gives $0\le g_\varepsilon(n,n)-\mathbb E[L_\varepsilon^{\mathrm{ex}}(0,(n,n))]\le C_5'(\sigma_V)\sqrt n(\log n)^{3/2}$." The present text is not wrong.

**For the coordinator, not issues of the note.**

- The README row of `R11` says "for every $\eta\in(0,1)$". It should add that the bound is new for $\eta\le4/7$ and superseded by [Bodineau–Martin 2005] for $\eta>4/7$.
- The row of `R12` has the label "author: partly conditional", but the note labels Theorems 3 and 4 proved, and I found nothing conditional in them.
- `RO-4` and the scoping note: issue 1.

## What remains open or unchecked

- **Unchecked locators.** [Newman–Piza 1995], including pages 987 and 988 and Sections 1 and 2 cited at line 8; [Baryshnikov 2001, Theorem 0.7]; [Ledoux 2007, (1.5)]; [Alexander 1997, Theorem 1.8]; [Stein 1981, Lemma 1]. Repairs 4, 5 and 8 make every mathematical step independent of the first, third and fourth. The second is the standard identity for Brownian last-passage percolation, which [Bodineau–Martin 2005] also cites.
- **Literature.** I did not search all of it. In particular, I did not check whether transversal fluctuation results for Brownian last-passage percolation give (WL4) for $\eta>4/7$ through the Gaussian coupling.
- **`R10`.** I checked (CM4), (CM5) and (CM12) only as they are used here. The rest of `concavity-modulus.md`, `R10`, is for its own referee.
- **Open mathematics.**
  - Whether $1/2\in\mathcal E_{\mathrm{curv}}(\mathcal L)$ for a fixed testbed law.
  - The fixed-law diagonal bounds (WL16).
  - Whether the expected $\operatorname{Var}L(0,(n,\lfloor n^{1-\eta}\rfloor))\asymp n^{(2+\eta)/3}$ holds for $\eta\le4/7$.
  - Whether $\mathcal E_{\mathrm{curv}}(\mathcal L)$ has positive Lebesgue measure.

Referee report complete.
