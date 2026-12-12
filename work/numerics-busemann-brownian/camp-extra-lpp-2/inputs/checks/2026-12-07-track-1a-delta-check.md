# Referee report: delta check of Track 1A, finite-resolution curvature and variance bounds, results R5, R6 and R7

## What was checked

- **The document.** `work/track-1a-curvature/finite-scale-curvature-variance.md` at commit `091281f`, lines 1 to 309, read in full with `git show 091281f:<path>`. Line numbers below refer to that file.
- **The changes.** I compared the file at `780aace` and at `091281f` token by token. The only commit between them that touches the file is `091281f`. I read the corrections list `work/track-1a-curvature/corrections-2026-12-07.txt` at `091281f`.
- **Report N1.** `checks/2026-12-07-track-1a-finite-scale-referee.md`. The brief places it at `780aace`, but it is not in that commit; it was added in `1ed6d73`. The document is identical at `780aace` and at `1ed6d73`, because its last change before `091281f` is commit `2c76caf`. So the line numbers of report N1 refer to the version at `780aace`, and I read the report at `1ed6d73`.
- **Root files at `091281f`.** `AGENTS.md`, `writing-style.md`, `README.md`, `RULED-OUT.md` and `notes/2026-11-18-scoping-lpp-vs-fpp.md`. I opened no file that the brief excludes.
- **Sources opened, with versions.**
  - [AB26b] `papers/CurvatureVariance.pdf` and [AB26a] `papers/IsotropicVariance.pdf` of `nitromannitol/FPP-variance`, from `~/.cache/lpp-referee-sources/fpp-variance/`. Their git blob hashes, `6fc28736` and `8149f848`, equal the blobs of commit `cfe58d1`, checked with `gh api`. I read the section headings of both papers, and in [AB26b] Section 1.2, (1.1), Lemmas 4.1, 4.4, 5.1, 5.2, 6.2, 6.3, 6.4 and 7.1 and Proposition 4.2. In [AB26a] I read Section 1.3, Proposition 1.3 and Lemmas 2.4 and 4.3.
  - [AB26c] I checked only that the last commit touching `FPP/work/scottnarmstrong/local-curvature-completion-astra-xhigh/proof.md` is `4df385d33`. I did not reread its content, because the changed lines do not cite it differently.
  - [BM05] arXiv:math/0410042v1, `sources/bodineau_martin_2005.pdf`: (1.1), p. 3, Proposition 2, (2.6) and Section 3.1.
  - [LR10] arXiv:0912.5040v1, `sources/ledoux_rider_2010.pdf`: (1.2), Theorems 1 and 2, (1.4), Corollary 3 and (1.6).
  - [Zai03] arXiv:math/0304373v1, `sources/zaitsev_2003_strong_approx.pdf`: the class $\mathcal S_1(\tau)$, Theorem 1, (1.1) and (1.2).
  - [GL10] arXiv:1003.3852v1, `sources/gozlan_leonard_transport.pdf`: Theorems 1.4 and 1.5, Propositions 1.8 and 1.9, and Corollary 3.4.
  - [Joh00] arXiv:math/9903134v2, `sources/johansson.pdf`: Proposition 1.4, Remark 1.5 and Theorem 1.6, (1.19) to (1.22).
  - [Mar04] arXiv:math/0301055v4, `sources/martin_shape.pdf`: the proof outline in Section 1, Propositions 2.1 and 2.2, and Theorem 2.4.
  - [Ale11] arXiv:1101.1549v3, `sources/alexander_1101.1549.pdf`: Section 1 and (1.1).
  - Not opened: [Ros81], [CP97] and [AKM19]. [BR08] I checked only through its restatement in [AB26a, Proposition 1.3]. These locators are unchanged since `780aace`.
  - One web search for prior statements of the two-stage coupling bound (FC10) found none. I did not search further.
- I ran no numerics. Every inequality between explicit numbers below was checked by hand.

## Verdicts

### Claim 1: the thirty issues of report N1

1. **Issue 1, major, the tail off the good event: repaired as asked, with the minor slip of Issue 1 below.**
   - **Repair (a), Lemma 1.1(1), lines 93 and 106 to 110.** I checked every constant. With $B:=2(d+4)\tau_0\log(2+s)$, replacing one slice changes $\overline L$ by at most $2B$. So [GL10, Theorem 1.4, Proposition 1.9 and Corollary 3.4] give $\mathbb E[e^{tX_2}]\le e^{sB^2t^2/2}$. Integrating against a standard Gaussian gives $\mathbb E[\exp(X_2^2/(4sB^2))]\le\sqrt2$, so $|X_2|\le\mathcal O_2(4(d+4)\tau_0\sqrt s\log(2+s))$. For the remainder, integration by parts gives $\mathbb E[e^{|\omega|/(2\tau_0)}\mathbf 1_{\{|\omega|>B\}}]\le8e^{-B/(2\tau_0)}$. Each slice factor is then at most $1+8(2+s)^{-5}\le1+s^{-2}$, because $8s^2\le(2+s)^5$ for $s\ge1$. The product over slices is at most $2$, so $R\le\mathcal O_1(2\tau_0)$. Jensen's inequality then gives $\mathbb E[\exp((R+\mathbb E R)/(4\tau_0))]\le2$. The bound $|X_1|\le\mathcal O_1(4\tau_0)$ is sharper than the bound $\mathcal O_1(C(d)\tau_0\log(2+s))$ that the report asked for.
   - **Repair (b), Lemma 2.2, lines 151 to 166.** I checked $\mathbb E[\exp(S\mathbf 1_{\mathcal G(S)^c})]=1+(e^S-1)\mathbb P(\mathcal G(S)^c)\le2-e^{-S}$. I checked the bound $(\log(2+R_j))^{q_{\mathrm{nf}}}\le8S\log(2+N_{\max})$, which uses $R_j\le N_{\max}^{3/2}$, $q_{\mathrm{nf}}\le3$ and $S\ge(\log(2+N_{\max}))^2$. I also checked the display after (FC21), which uses $R_j\ge s_S$, the contradiction step and the geometric summation of the slope drift. All hold for every $S\ge(\log(2+N_{\max}))^2$. The union bound contains a false intermediate inequality (Issue 1).
   - **Repair (c), line 196.** We have $s_{S_N}=s_0(N/s_0)^{4\varepsilon_0}$, and $\kappa_1N/(2M)\ge s_{S_N}$ once $(N/s_0)^{1-4\varepsilon_0}\ge2M/\kappa_1$, which holds for $N>N_1s_0$. I checked the localization bound. Since (FC5) gives $\tau_0/\lambda\le\Gamma_0^{-1}r_1^2\sqrt{s_0}(\log(2+N_{\max}))^{-6}$, the first term is at most $\Gamma_0^{-1/2}(2M/\kappa_1)^{1/4}r_1(s_0/N)^{1/4-\varepsilon_0}$. On the other side, $r_{\mathrm{dom}}(s_i)\ge\frac14r_1(s_0/N)^{\alpha_0}$, and $\frac14-\varepsilon_0-\alpha_0\ge\frac1{10}$. The second term is controlled by (FC6). Every vertex at which Lemma 2.2 is applied lies at distance at least $\lfloor\ell/M\rfloor\ge s_{S_N}$ from both ends of the geodesic or sub-geodesic, except the trivial endpoints.
   - **Repair (d), line 196.** The inequality $(\widehat\mu-T)_+\le(\widetilde L-\mathbb E\widetilde L)_+$ follows from $\widehat\mu\le\mathbb E T$. The product of an $\mathcal O_2(\theta_\ell)$ and an $\mathcal O_2(S_N^{-1/2})$ variable is $\mathcal O_1(\theta_\ell S_N^{-1/2})$, by $ab\le\frac12(a^2+b^2)$ and Cauchy–Schwarz. Moreover $\theta_\ell S_N^{-1/2}\le2\cdot3^{\varepsilon_0}C_0(d)C_*^{-1}(\log(2+N_{\max}))^{-q_*}Q_\ell$, which holds for every value of $q_*$ because $\log(2+N_{\max})\ge1$.
   - Step 4, line 210, uses only an expectation off $\mathcal G(S_0)$. I checked $\|F-T\|_2\le C(d)\tau_0Ms\log(2+Ms)$ and $\mathbb P(\mathcal G(S_0)^c)^{1/2}\le e^{-\frac12(\log(2+N_{\max}))^2}$.
2. **Issue 2, major, the range of $q_{\mathrm{nf}}$: repaired as asked.** Line 12 restricts Theorem 1 to $q_{\mathrm{nf}}\in[1/2,3]$, and the first clause of $\mathcal G(S)$ is gone. The upper bound on $T(z_j,v)$ comes from (FC2) at length $R_j$, under the inductive hypothesis $|t_j-t_0|\le r_1$, together with the remaining clause. Step 4 uses (FC2) at length $Ms\le N_{\max}^{3/2}$ with $2^{q_{\mathrm{nf}}}\le8$; checked.
3. **Issue 3: repaired as asked**, apart from the intermediate inequality of Issue 1 below.
4. **Issue 4: repaired as asked.** Lines 22 and 191 give the three values of $q_*$ and the union-bound factors $(\log(2+N_{\max}))^{1/2}$. Step 1, line 175, needs no union bound and holds in each of the three cases.
5. **Issue 5: repaired differently and correctly.** Without the first clause of $\mathcal G(S)$ there is no $S^2$ term. The display at lines 163 to 165 follows from $R_j\ge s_S$ and (FC5) alone.
6. **Issue 6: repaired as asked**, at lines 196 and 210, with the sentence of the report. (FC28) is simplified as allowed.
7. **Issue 7: repaired as asked**, at line 210.
8. **Issue 8: repaired as asked**, at line 168.
9. **Issue 9: repaired differently and correctly.** Line 186 sets $\kappa_1:=1/512$, not $1/256$. The parent bound is proved for $\ell\in[\kappa_1N,3N]$ and gives (FC26) for $s\in[N/256,2N]$, which covers the separations $\ell/32\ge N/256$, $\ell\in[N/8,N]$, used in Step 3 (line 198).
10. **Issue 10: repaired as asked.** At lines 210 and 212, $|(y_m)_j-s_my_j/N|\le\frac34+\frac34|y_j|/N\le\frac32$ and $s_m\ge N/5$ give at most $45(d-1)\Lambda/N\le64(d-1)\Lambda/N$.
11. **Issue 11: repaired as asked.** Every [AB26b] and [AB26a] locator in the document matches the PDFs of commit `cfe58d1`. These are Sections 1.2, 1.3, 2 to 7, 4, 5 to 6, Lemmas 4.1, 4.3, 5.1, 5.2, 6.2, 6.3, 6.4 and 7.1, Propositions 1.3 and 4.2, and (1.1).
12. **Issue 12, major, the base scale in the application to Theorem 2: repaired as asked**, now at line 242. Here $q_*=2$, so $Q_{s_0}=C_*\tau_0(\log(2+N_{\max}))^2\sqrt{s_0}$.
    - With $s_0\asymp C_0(\log n)^{12}$ we get $W_{s_0}\asymp(\log n)^{10}$ and $W_{s_0}/(s_0r_1)\asymp(\log n)^{-2}$. The third quantity of (FC5) is at most $C(I,\tau_V)/\sqrt{C_0}$, and $\Lambda/(s_0Q_{s_0})\to0$.
    - $\Gamma_0$ depends only on $(\kappa(I),\alpha_0(\alpha),B_{\mathrm{nf}},q_{\mathrm{nf}})$, and it is fixed before $C_0$, so the choice is not circular.
    - The first inequality of (FC6) holds because $\alpha_0<\alpha$. For the second, $N_{\max}\delta_0/Q_{N_{\max}}\asymp n^{1/2-2\alpha+\varepsilon_0}$ times a negative power of $\log n$, and $\varepsilon_0\le\alpha_0/100<2\alpha-\frac12$ holds automatically.
    - The endpoint $y=x_2=N_{\max}t_0$ is the centre of the domain of (FC7). The conclusion is $Q_{N_{\max}}^2\le Cs_0^{2\varepsilon_0}(\log n)^4n^{1-2\varepsilon_0}\le C'n^{1-\varepsilon_0}$.
13. **Issue 13: repaired as asked.** Line 242 has $\lambda=\lambda_0(I)/2$, $\Lambda=4\Lambda_0(I)$ and $\kappa=8\Lambda_0(I)/\lambda_0(I)$, consistent with Lemma 2.1(2).
14. **Issue 14: repaired differently and correctly.** Lines 84 and 238 use [Joh00, Proposition 1.4], whose weight $x^{M-N}e^{-x}$ is the $\beta=2$ case of the weight $\lambda^{(\beta/2)(\kappa-n+1)-1}e^{-\beta\lambda/2}$ of [LR10], with $\kappa=M$ and $n=N$.
    - [LR10, Theorem 2] applies with $\kappa+1>n$ in the proportional regime, where its exponents are $n\varepsilon^{3/2}$ and $n^2\varepsilon^3$.
    - At a deviation $u=\varepsilon g_0$, the exponent $n\varepsilon^{3/2}\asymp u^{3/2}n^{-1/2}$ is at least $un^{-1/3}$ for $u\ge n^{1/3}$.
    - Deviations in $(g_0,4(n+x_2+1)]$ use the case $\varepsilon=1$. Beyond that, the tilted union bound gives $e^{-u/5}$, because $\log2+1+\log r\le\frac45r$ for $r\ge4$.
    - The report suggested [Joh00, (1.20)–(1.21)]; the crude bound used instead is correct.
15. **Issue 15: repaired as asked**, at line 240.
    - The tail $\mathbb P(|\widetilde V|>M_n)\le4(2+n)^{-25}$ holds for both values of $s$.
    - We have $|\mathbb E\widehat V_0|\le C\tau_V(2+n)^{-12.5}$ and $0\le\eta_n\le2\varepsilon M_n$.
    - The coupling gives equality of tails above $\varepsilon M_n$ and difference at most $2\varepsilon M_n\mathbf 1_{\{\widetilde\omega_v^0\le\eta_n\}}$.
    - $|\Delta_n|\le\mathcal O_1(2\varepsilon\tau_V)$ follows from slice sums, since $M_n/(2\tau_V)\ge12.5\log(2+n)$ when $s=1$.
    - The regime $\varepsilon M_n>1/10$ follows from Lemma 1.1.
16. **Issue 16, major, (FC9) as a corollary of the coupling: repaired as asked**, at lines 49 to 59 and 228 to 240.
    - For the bounded case I checked (FC31), now with $2\varepsilon$, the tail of $W^*$ using $1+\varepsilon e^{1+\varepsilon}\le e^{5\varepsilon}$ on $(0,1/5]$, and the passage from (FC32) to (FC10).
    - With $\varepsilon=n^{-\alpha}$, the $\mathcal O_1$ bound of part 3 gives (FC9) for every $\varepsilon_1<\min\{1/3,4\alpha-1\}$. Small $n$ are covered by Lemma 1.1, uniformly in $\varepsilon\le1$.
    - Line 242 keeps Theorem 1 as a second proof.
    - The new $\mathcal O_1$ statement of part 3 needs a constant depending on $|\mu_V|$ (Issue 4).
17. **Issue 17, major, (FC13) from known results: repaired as asked**, at lines 72 to 75 and 268 to 272.
    - [BM05, (2.6)] is a pathwise inequality between $T(n,k)$, the inclusive passage time over $k$ rows $r=1,\dots,k$ and columns $0,\dots,n$, and Brownian LPP over $k$ Brownian motions. So it applies to $L(0,(n,k_n))$ with $k_n+1$ rows.
    - The class $\mathcal S_1(\tau)$ of [Zai03] is $\{\mathbb E\xi=0,\ \mathbb E|\xi|^3e^{|\xi|/\tau}\le\tau\mathbb E\xi^2\}$. The document's membership proof with $\tau=192\tilde\tau^3$ is correct: $x^3\le48\tilde\tau^3e^{x/(2\tilde\tau)}$, $\mathbb E e^{|\omega|/\tilde\tau}\le4$ and $\tilde\tau\ge8^{-1/2}$. [Zai03, (1.1)] gives $\mathbb E\exp(cV/\tau)\le1+\sqrt{M+1}/\tau$, hence $V\le\mathcal O_1(C(\tilde\tau)\log(2+M))$.
    - [BM05, p. 3] identifies $L^{\mathrm{BM}}_k(1)$ with the top eigenvalue of a $k\times k$ GUE in the normalization of [LR10, (1.2)] at $\beta=2$, where the edge is $2\sqrt k$ and the diagonal entries are $\mathcal N(0,1)$.
    - [LR10, Corollary 3] gives the variance $Cnk^{-1/3}$.
    - [LR10, Theorem 1] and (1.4) give the right tail for every $\varepsilon>0$. The left tail beyond the order-one range follows from the bound at $\varepsilon=1$ up to $4\sqrt m$, and from $(H_2)_{11}\sim\mathcal N(0,1)$ beyond. Together they give $\mathcal O_1(C\sqrt nk^{-1/6})$.
    - The exponent conditions are correct. The $\mathcal O_1$ bound centred at $g$ uses (FC12) and depends on $|\mu_1|/\sigma$ (Issues 3 and 5).
18. **Issue 18: repaired as asked.** Line 84 matches [Mar04, Section 1].
19. **Issue 19: repaired as asked**, at line 8.
20. **Issue 20: repaired as asked.** Line 84 matches [Ale11, Section 1 and (1.1)].
21. **Issue 21, major, the obstruction in Section 5: repaired as asked**, at lines 282 to 292.
    - The remark on rowwise coupling is labelled heuristic. [BM05, Section 3.1] does say that the standard deviation of the coupling difference may be of order $n^{a/2}$ with $a=1-\eta$.
    - (FC36) is displayed as the second route, and the proved obstruction is restricted to the Theorem 1 route.
    - Two minor points of precision remain (Issues 6 and 7).
22. **Issue 22, major, the comparison with the baseline: repaired as asked.** Line 84 opens with the classification that the report asked for. The internal step reference is wrong (Issue 2).
23. **Issue 23: repaired as asked**, at lines 80 and 276.
    - $t\mapsto\sqrt2\,t(\log(e(1+1/t)))^{1/2}$ is increasing, since the derivative of $t^2(1+\log(1+1/t))$ is at least $2t-t/(t+1)>0$. So $\eta_n$ is at most its value at $t_n/2$, and (FC11) holds on $[t_n/2,3t_n/2]$.
    - $r_{\mathrm{flat}}\asymp n^{-5\eta/4}(\log n)^{1/4}$, and $1-\frac54\eta\ge\frac34(1-\eta)$ exactly when $\eta\le\frac12$.
    - Under both base scales, $W_{n+k_n}$ carries an extra factor $n^{-c\varepsilon_0}$ times a power of $\log n$, so the facet is wider for large $n$.
24. **Issue 24: repaired as asked.** See Issue 1(a): $8s^2\le(2+s)^5$ and $(1+s^{-2})^s\le2$.
25. **Issue 25: repaired as asked**, at line 112.
    - The Cauchy–Schwarz slice bound $1+4(s+1)^{d-1}(2+s)^{-(d+5)}e^{t^2\tau_0^2}$ is correct.
    - When $t^2\tau_0^2\le\log(2+s)$, it is at most $1+\frac14s^{-2}$, since $16s^2\le(2+s)^5$.
    - When $t^2\tau_0^2>\log(2+s)$, it is at most $e^{(d+2)t^2\tau_0^2}$.
    - $e^{1/4}\sqrt2<2$, and $R+\mathbb E R\le\mathcal O_2(2\theta)$ when $R\le\mathcal O_2(\theta)$ with $\mathbb E e^{(R/\theta)^2}\le e^{1/4}\sqrt2$.
    - The Gaussian constant follows from [GL10, Theorem 1.5, Proposition 1.9 and Corollary 3.4] with variance proxy $s\sigma^2$.
26. **Issue 26: repaired as asked**, at line 119.
    - With $B=12\tau_0\log(2+s)$, each slice factor is at most $1+8(2+s)^{-5}$, so over $2s$ slices $\mathbb E e^{R_{\mathrm{box}}/(2\tau_0)}\le2$ and $\mathbb E R_{\mathrm{box}}\le4\tau_0$.
    - The union bound over $z$ acts only on the truncated parts, giving the exponents $3/2$, $1$ and $1/2$.
27. **Issue 27: repaired differently and correctly.** [BLM03] is replaced by checked locators in [GL10]. Proposition 1.9 is stated for a product of identical factors; see Issue 8.
28. **Issue 28: repaired as asked**, at lines 266 and 268, via Sakhanenko's theorem as stated in [Zai03, Theorem 1]. The constants depend only on $\tilde\tau$, $\eta$ and $\varepsilon_2$, apart from the offset $\mu_1$ of Issue 5.
29. **Issue 29: repaired as asked.** Lines 49, 72 and 79 contain no proof references.
30. **Issue 30: repaired as asked.** At line 252, [LR10, (1.6)] with $p=1$ gives $\sup_kk^{1/6}|b_k-2\sqrt k|<\infty$; Corollary 3 is not needed for this. Fekete's lemma gives $b_k\le2\sqrt k$.

### Claim 2: the attribution paragraph and Section 5

**Accepted after the minor repairs of Issues 2, 3, 6 and 7.**
- The paragraph at line 84 now states that no theorem is a main target, attributes (FC13) to [BM05], [Zai03] and [LR10], describes Martin's proof correctly, credits Alexander, and gives correct locators for Rost, Johansson and Ledoux–Rider.
- Section 5 (lines 282 to 292) states two open routes, labels the coupling remark heuristic, and keeps only the obstruction that Proposition 4(2) proves.

### Claim 3: every other changed line

**Accepted.** Every change lies in the scope of an issue of report N1, or is correct, or both.
- The following changes are not listed in the corrections file (Issue 9):
  - The difference bound in (FC31) and (FC32) is now $2\varepsilon$ instead of $3\varepsilon$, at lines 228, 230 and 235. This is correct: on $\{\widetilde\omega_v^0\le\varepsilon-\Lambda_{\widetilde V}(\varepsilon)\}$ we have $\widetilde\omega_v^0+\Lambda_{\widetilde V}(\varepsilon)\le\varepsilon$ and $\omega_v^\varepsilon\ge-\varepsilon$.
  - At line 266, the lower bound in the proof of (FC12) now uses the Brownian oscillation term $W_M^{(r)}$ of [BM05, (2.6)] in place of Bernstein's bound, and gives $t\log(2+1/t)$ in place of $t(\log(2+1/t))^{3/2}$. I checked it. With $M=\lceil t^{-2}\rceil$ and $k+1\in[t^{-1},3t^{-1}]$, every error term is at most $Ct\log(2+1/t)$. The passage from $k/M$ to $t$ is valid because $g(1,\cdot)$ is nondecreasing: $g(0,h)=h\mu_1=0$ after centring.
  - $N_1$ now depends on $B_{\mathrm{nf}}$ (line 175).
  - "for $\Gamma_0$ large" became "for $N_1$ large" in (FC28) (line 210).
  - The domain condition $|y-\ell t_0|\le\frac32\ell r_{\mathrm{dom}}(\ell)$ is new in the parent bound (line 196).
  - A typo in Lemma 2.2 is fixed: "$|t_0'-t_0|=|t-t_0|$" (line 157).
  - Johansson locators were added to line 84; I checked them against [Joh00, Proposition 1.4 and Theorem 1.6].
- The paragraph at line 274 was moved without mathematical change. Lines 296 to 309 add version identifiers and drop [GW91], [KMT76] and [BLM03]; no remaining text cites the dropped references.

### Claim 4: the document as a whole

- **Claims that stand, with their labels.**
  - Lemma 1.1, proved; auxiliary.
  - Lemma 2.1, proved.
  - Lemma 2.2, proved, after Issue 1.
  - Theorem 1 (`R5`), proved: a transfer of `CurvatureVariance` to directed LPP with a finite-resolution defect, which by `AGENTS.md` is an auxiliary lemma. Step 3 was checked, as by report N1, only at the level of the changes it lists.
  - Theorem 2 (`R6`), proved. (FC8) and (FC10) are proved and stated as new; my one search found no prior statement. (FC9) is a corollary of (FC10). The Tracy–Widom statement follows from [Joh00] and [LR10]. The $\mathcal O_1$ bound of part 3 needs Issue 4.
  - Theorem 3 (`R7`), proved. (FC11) and (FC12) are proved and stated as new. (FC13) follows from [BM05], [Zai03] and [LR10] for the variance, and additionally from (FC12) for the centring at $g$; see Issues 3 and 5.
  - Lemma 4.1, proved; a direct consequence of [BM05, p. 3] and [LR10, (1.6)].
  - Proposition 4(1), conditional on the expansion in its hypothesis.
  - Proposition 4(2), proved.
  - Section 5: (FC35) is an expectation, labelled as such; the Monte Carlo value is labelled numerical; (FC36) is open.
- **Remaining issues.** No fatal or major issue remains. Twelve minor issues are listed below.
- **The baseline.** No claim goes strictly beyond the baseline of `AGENTS.md`. Theorem 2 has a vanishing perturbation, Theorem 3 a mesoscopic direction, Theorem 1 is an auxiliary transfer, and (FC8) and (FC12) are not fixed-law polynomial moduli. The document now says so correctly at line 84.
- **arXiv:2611.33433v1.** The document does not cite or use it; a search of the file for `2611` and `33433` finds nothing.

## Issues

1. **Minor, line 157, proof of Lemma 2.2: a false intermediate inequality.** "$4(3N_{\max}^2)^{2d}e^{-2S}\le e^{-S}$ for every $S\ge(\log(2+N_{\max}))^2$" is false for small $N_{\max}$. For example, at $d=2$ and $N_{\max}=1000$, $\log(4\cdot3^4N_{\max}^8)\approx61.1$ exceeds $(\log1002)^2\approx47.7$. The conclusion is correct with a larger exponent. Repair: choose $C_1(d)$ so that each pair fails with probability at most $4e^{-(8d+1)S}$, and write "$\le4(3N_{\max}^2)^{2d}e^{-(8d+1)S}\le e^{-S}$, because $S\ge(\log(2+N_{\max}))^2\ge\max\{\log^23,\ \log3\cdot\log(2+N_{\max})\}$ gives $\log(4(3N_{\max}^2)^{2d})\le8dS$."
2. **Minor, line 84: a wrong step reference.** "the two-stage quantile coupling of Step 3" should read "the two-stage quantile coupling of Step 2 of the proof of Theorem 2". Step 3 is now the alternative proof through Theorem 1.
3. **Minor, line 84: the attribution of the $\mathcal O_1$ part of (FC13).** The variance bound in (FC13) follows from [BM05, (2.6)], [Zai03, Theorem 1] and [LR10, Corollary 3]. The $\mathcal O_1$ bound centred at $g(n,k_n)$ also uses [LR10, Theorem 1 and (1.4)] and the new estimate (FC12), because [Mar04, Theorem 2.4] gives only $o(\sqrt t)$. Repair: write "(FC13) follows ... from [BM05, (2.6)], [Zai03, Theorem 1, (1.1)–(1.2)] and [LR10, Theorem 1, (1.4) and Corollary 3], with the centring at $g(n,k_n)$ supplied by (FC12)".
4. **Minor, lines 59 and 240: the constant of the new $\mathcal O_1$ bound in Theorem 2(3).** The proof reduces to $\mu_V=0$, and undoing the reduction shifts $L_\varepsilon(0,(n,x_2))-g_\varepsilon(n,x_2)$ by the deterministic amount $\varepsilon\mu_V$, with $|\varepsilon\mu_V|\le|\mu_V|/5$. For $n=1$ and $|\mu_V|$ large, the stated bound $\mathcal O_1(C_2(I,\tau_V)(n^{1/3}+n\varepsilon^2(\log(2+n))^2))$ fails. Repair: write $C_2(I,\tau_V,|\mu_V|)$ in that bound, as in $C_1$ of (FC9).
5. **Minor, lines 72, 268 and 272, Theorem 3(2): the same offset for $\mu_1$.** Since $L(0,(n,k))-g(n,k)=\mu_1+\sigma(L'-g')$ for the normalized field, the $\mathcal O_1$ bound of (FC13) with $C_3(\eta,\varepsilon_2,\tau_0/\sigma)$ fails at small $n$ when $|\mu_1|/\sigma$ is large. This was already present at `780aace`; the new direct proof keeps it. Repair: let $C_3$ depend also on $|\mu_1|/\sigma$, or centre the $\mathcal O_1$ bound at $g(n,k_n)+\mu_1$.
6. **Minor, line 287: the scope of the proved obstruction.** The sentence does not say what exactly fails. Repair: add "with $\kappa$ bounded and a base scale $s_0\le N_{\max}^{1-c}$, which is needed for any power saving, every derivation of (FC3) from (FC11) alone must allow the shapes of Proposition 4(2); on their affine piece, (FC3) forces $\delta_0\ge\lambda r_{\mathrm{flat}}(n)^2\ge c\kappa^{-1}n^{-\eta}(\log n)^{1/2}$, hence $N_{\max}\delta_0\ge c\kappa^{-1}n^{1-\eta}(\log n)^{1/2}>c_*Q_{N_{\max}}$ for large $n$ when $\eta\le1/2$." The lower bound $\Lambda\ge cn^{3\eta/2}$ needed here comes from the upper inequality of (FC3) at $|h|=r_1$; if it fails, then $\delta_0\ge cn^{-\eta/2}$, which is worse. Then state what stays open: (FC35), or any input sharper than (FC11).
7. **Minor, line 289: (FC36) does not say on which probability space the two passage times live.** The variance of the difference depends on the coupling. Repair: "there exists a coupling of $\{\omega_v\}$ with independent standard Brownian motions such that ...". Every such coupling gives the variance saving, through $\operatorname{Var}L\le2\sigma^2\operatorname{Var}L^{\mathrm{BM}}_{k_n+1}(n)+2\operatorname{Var}(L-\sigma L^{\mathrm{BM}}_{k_n+1}(n))$.
8. **Minor, line 106: the tensorization locator.** [GL10, Proposition 1.9] concerns products $\mu^n$ of one measure, while the slices $V_m$ have different sizes. Repair: add "after padding every slice to $(s+1)^{d-1}$ independent coordinates with the law of $\omega_0$, so that the blocks are identically distributed", or cite [GL10, Proposition 1.8] with induction on the number of factors.
9. **Minor, `corrections-2026-12-07.txt`: unlisted changes.** The changes listed under Claim 3 are missing from the corrections file, which `writing-style.md`, Section 7 requires. All of them are correct. Repair: list them.
10. **Minor, lines 101, 157, 196, 240 and 242: one symbol for several constants.** $C_0$ denotes the constant of (FC15), the ratio $\log(2+\ell)/\log(2+N_{\max})$ in Lemma 2.2, the constant of $\theta_\ell$ in Step 2, the truncation constant $25$ or $5$ in Theorem 2, and the base-scale constant $C_0(I,\alpha,\tau_V,|\mu_V|)$. $C_1$ is similarly reused in Lemma 2.2, in Step 2 and in Theorem 2. Repair: rename them. In particular, the constant of $\theta_\ell$ at line 196 is the constant $4(d+4)$ of $X_2$ in Lemma 1.1(1).
11. **Minor, lines 242 and 274: "enlarge $K$ in Theorem 1" reaches into the proof.** The statement of Theorem 1 fixes $\varepsilon_0=\varepsilon_0(d,\kappa,\alpha_0)$. This was already present at `780aace` and concerns only the second proofs. Repair: at line 242, delete the phrase, since $\varepsilon_0\le\alpha_0/100<\frac12(2\alpha-\frac12)$ holds automatically. At line 274, choose $\theta\in(\eta,1)$ so that $(1-\theta)\varepsilon_0<\frac12(\eta-\frac12)$, as in the proof of Proposition 4(1); $\alpha_0=\frac1{16}$ and every inequality of (FC5) and (FC6) still holds for such $\theta$.
12. **Minor, line 79, Proposition 4(1): the constant $C$ also depends on $t_*$**, which fixes the first $n$ with $n^{-\eta}\le t_*$. Repair: write $C(\eta,\beta_0,C_4,t_*,\tau_0/\sigma)$.

## What remains open or unchecked

- Step 3 of the proof of Theorem 1, the transfer of [AB26b, Section 6], was again checked only at the level of the changes it lists; it is unchanged since `780aace`.
- The locators [Ros81, Theorem 1], [CP97, Theorem 1.1], [AKM19, (0.41)–(0.42)] and [BR08, Proposition 2.1] are unchecked, apart from the last one's restatement in [AB26a, Proposition 1.3].
- The novelty of (FC8), (FC10) and (FC12) was checked against one web search and the cited sources only.
- The registry row for `R7` in `README.md` still reads "$1/2<\eta\le4/7$", while (FC13) covers every $\eta\in(1/2,1)$ and follows from known results; the coordinator may wish to update it.
- Open for $\eta\le1/2$: (FC35), and the coupling estimate (FC36). Both lead to the mesoscopic near-axis statement, not to a main target.
- No numerics were run.

Referee report complete.
