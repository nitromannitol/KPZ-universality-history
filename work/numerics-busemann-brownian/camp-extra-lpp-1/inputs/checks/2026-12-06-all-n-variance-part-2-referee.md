# Referee F2: Theorem 3 of `all-n-variance/REPORT.md`, and delta check of the repairs to its Sections 1 to 3 and 7

## What was checked

I checked commit `1c6e90f` and read every file with `git show 1c6e90f:<path>`. Below, N is `work/numerics-busemann-brownian/neon-open-questions` and "the report" is `N/all-n-variance/REPORT.md`; line numbers refer to the report at `1c6e90f`.

In the report I read lines 1 to 340 and 385 to 400 in full. For Part B I checked every step of Section 4, lines 270 to 330, against the statement of Theorem 3 on lines 274 to 302. Section 6, lines 341 to 383, is numerical; I read it only to compare its wording with lines 3 and 101 and did not check it. The report has no Section 8. The summaries of Theorem 3 are on line 3, line 272, line 304 and lines 398 to 400.

For Part A I read `AGENTS.md`, `writing-style.md` and `RULED-OUT.md`, F1's report `checks/2026-12-06-all-n-variance-part-1-referee.md`, the list of repairs `N/all-n-variance/corrections-2026-12-06.txt`, and `git diff 91b8305 1c6e90f -- N/all-n-variance/REPORT.md`, which I also compared word by word. The diff changes lines 1, 3, 49, 101, 115, 117, 120, 124, 142, 148, 152, 173, 177, 204, 215, 221, 232, 242, 250, 262, 268, 272, 304, 391, 395, 397 and 398, and nothing else.

As background I read `N/power-variance/REPORT.md`, called PV below, and the passages of `N/brownian-limit/REPORT.md` that the report cites, among them Lemma 2.2(3). I did not open the four PV referee reports or `N/h2-only/REPORT.md`; Section 4 does not use the latter. I did not open `N/REPORT.md`, which line 283 cites for its Theorem 1.1, because the brief does not list it.

Sources opened in `N/sources/`, PDF and extracted text:
- Seppäläinen and Shen, `arXiv:1911.03792v4`: Section 2.1, (2.2), (2.3) and Theorem 2.1 on p. 5, and Theorems 2.2 and 2.3 and Corollary 2.4 on p. 6.
- Georgiou, Rassoul-Agha and Seppäläinen, `arXiv:1510.00860v3`: Assumption (2.1) on p. 5, Theorem 2.2 on pp. 8 to 9, and Example 2.5.
- Martin, `arXiv:math/0301055v4`: Theorem 2.4 and (2.6) to (2.8), p. 5.
- Janjigian, Rassoul-Agha and Seppäläinen, `arXiv:2611.33433v1`: properties (S1) to (S4), Theorem 2.1, Theorem 2.2 with (2.5), and the paragraph of Section 1 on companion papers in preparation.
- Janjigian, Rassoul-Agha and Seppäläinen, `arXiv:2507.08757v2`: Corollary 3.13, p. 13.
- Alevy and Krishnan, `arXiv:2102.06337v2`: (5), (6), Theorem 2.2, Lemma 2.3 and Question 1.
- Deligiannidis and Utev, `arXiv:1205.4172v2`: Theorem 1.1, p. 1.

Outside the repository I saved the arXiv abstract page of Baslingker, Spivak and Virág, `arXiv:2611.24319`, submitted 18 November 2026, to `~/.cache/lpp-referee-sources/2611.24319/`. It concerns the diagonal shape function for heavy-tailed weights and is not relevant. I ran two web searches, one on stationary strongly mixing sequences with irregular growth of $\operatorname{Var}(S_n)$ and one on Cantor-type shape functions. I opened none of the papers they returned.

I ran two short computations under `nice -n 10` with scratch files outside the repository:
- the value $f(1/2)-m_0=(\pi^2/6-3/4)\sigma_0\approx 0.8949\,\sigma_0$ for the control of Theorem 3(2), and the example law in issue 7;
- the inequality $m(m-1)/(2(4m+1))\ge(m-4)/8$ for $16\le m\le 10^5$, which I also proved by hand.

No verdict rests on a computation.

## Repairs

1. Made as asked. "Strictly" is deleted on lines 3 and 101. The last sentence of line 101 is replaced by the implication with matched constants, followed by "we do not prove that the converse fails". Section 6 still claims the deleted separation on lines 370 and 377; see issue 14.
2. Made as asked. "Sharp" is gone from the title on line 1 and from line 101. Line 3 now says that the exponent $1/8$ equals that of the lower bound $\chi_x\ge 1/8$ of Newman and Piza, `arXiv:1511.03262v2`, Theorem 4.11, p. 81. Line 3 also says "four hypotheses" and "state their scopes". The same evaluative word survives in "Exact-$1/8$" on line 90, "exact-$1/8$" on line 279 and "exact scopes" on line 270, which F1 did not list; see issue 11.
3. Made as asked. Item 6 is removed from the list introduced by "By Theorem 2", and line 391 now says "five inputs". The implication is on line 398 as "We expect, but do not prove, that ...", naming the two missing facts. One constant on line 398 needs a change; see issue 13.
4. Made as asked, line 49.
5. Made as asked, line 101. I checked that $C_W=\sqrt{12}\,C_W^{\mathrm{sr}}$ gives $\delta_1=c_*C_W^2/(192\mu_1)=c_*(C_W^{\mathrm{sr}})^2/(16\mu_1)=\delta_1^{\mathrm{sr}}$, and that the comparison uses $M_N\le N$ only for large $N$, as now stated.
6. Made as asked, lines 3, 115 to 120, 142 and 268. The coined name is gone, and line 142 presents (AV12) as a direct consequence of known facts.
7. Made as asked, line 124.
8. Made as asked, line 148.
9. Made as asked, line 152. The bounds now follow from $4m\le\min(a,b)$.
10. Made as asked on lines 3, 142, 272 and 304: every reference to Referee D2 is deleted. The text that replaced them makes two new claims. Line 3 says "resolving the mixing and boundary-asymptotic questions left open in `../power-variance/REPORT.md`". Line 304 says "achieves exact Martin $\sqrt t$ boundary asymptotics and is new". I check both under Part B, in issues 3 and 11.
11. Made as asked, line 49, as the corrections file records.
12. Made as asked, line 204, with F1's wording.
13. Made as asked, lines 173 and 177. $\psi_+$ and $\varepsilon_+$ are defined on $(0,1-t_*]$, and $\psi_-$ and $\varepsilon_-$ on $(0,t_*]$.
14. Made as asked, line 215. $C_{\mathrm{cone}}$ is defined before the display and carries the factor 2.
15. Made as asked, line 221. The step through $\nu([t_*,t_*+h/2])$ is replaced by the sibling bound, with the stated $\limsup$ of $4\sqrt 2$ and $\liminf$ of $\sqrt 2/8$, and the ratio bound $\frac12$ at $M=64$. Failure of (U3-one) is now concluded from the two-sided bound. Line 193 needed no change.
16. Made as asked, line 232. I checked $\Delta_M(k_0(M)+1)\le\mu_1-m_0$ from (AV23) and $\Delta_M(k_0(M)-1)\le 2\nu([t_{\min},t_*))$ from (AV24) for large $M$.
17. Made as asked, line 242.
18. Made as asked, line 250.
19. Made as asked, line 262.
20. Made as asked, line 262. The corrected arithmetic gives $\frac{113}{128}>\frac78$, and the conclusion follows.
21. Made as asked, line 268.
22. Made as asked, lines 391 and 395.

No line changed outside these repairs. Apart from the new text on lines 3 and 304 covered under repair 10, no statement became stronger than its proof.

## Verdicts

### F1's claims at `1c6e90f`

1. Lemma 2.1. Accepted.
2. Theorem 1(1). Accepted.
3. Theorem 1(2). Accepted after the wording repair of line 90 in issue 11.
4. Theorem 1(3). Accepted.
5. Lemma 3.1(1). Accepted.
6. Lemma 3.1(2) and (3). Accepted.
7. Theorem 2(1). Accepted.
8. Theorem 2(2). Accepted.
9. Theorem 2(3). Accepted.
10. Theorem 2(4). Accepted after the repair in issue 12: the constant $\gamma_0$ on line 262 is never defined. It was already undefined at `91b8305`.
11. Novelty of claims 1 to 10. Accepted. F1's verdict stands, and the repairs removed the wording it rejected, apart from the residues in issue 11.
12. The verdict paragraph and Section 7. Accepted after the repairs in issues 2, 3, 9, 11, 13 and 14.

### Theorem 3

Part 1, the mixing renewal-block process. Accepted after the repairs in issues 1 and 4. I checked:
- invariance of $\pi_k$ and of $\pi_k\otimes\mathrm{Unif}([0,2\pi))$, and the identity $P_k^n((a,\theta),\cdot)=P_{A,k}^n(a,\cdot)\otimes\mathrm{Unif}$ for $n\ge M_k+1$;
- the decomposition of every $t\ge M_k(M_k-1)$, positivity of $\epsilon_k$ at $n_1=M_k^2+M_k$, Doeblin contraction, and the past-future bound giving mixing;
- mixing of the $2^m$-dependent differences, mixing of the countable independent product, and mixing of the shift-equivariant factor $I^{\mathrm{mix}}$;
- the bounds $\sum_k w_k<1/8$ and $\frac{\sqrt2+1}{8}<0.31$, hence $I^{\mathrm{mix}}\in(1/2,3/2)$, the bound $|S_n(Z^{(k)})|\le 2N_k$, and $\operatorname{Var}(S_n)/n^2\to 0$;
- every term of (AV27), using $\mathbb P(A_0^{(r)}>M_r-N_r)=\frac{2N_r-1}{2M_r+1}<N_r^{-10}$ and $N_{r-1}^2+1\le 2^{N_{r-1}}/128$ for $N_{r-1}\ge 2^{16}$;
- the lower bounds $\operatorname{Var}(S_m)\ge m^2/(8\pi^2N_{k-1}^2)$ and $\mathbb E|S_m|\ge\sqrt2 m/(2\pi^2N_{k-1})$ for $1\le m\le N_k/4$;
- the check of Theorem 1(3).

So the sequence is mixing as claimed. The check of Theorem 1(1) and (2) on line 310, however, verifies the second alternative only at $n=N$ and omits the anti-concentration bound. With the case split used there, that alternative is false for some $N$. The conclusion of part 1 is nevertheless true with another case split, given in issue 1.

Part 2, the Cantor control with Martin's boundary asymptotics. Accepted after the repairs in issues 5, 6, 7 and 10. I checked:
- $m_k=m_{k-1}/N_k$, $N_k\ell_k\le\ell_{k-1}/2$, the gap bounds, and the modulus $\mu_0([x-h,x+h])\le 8/\log_2(4/h)$;
- the filler bounds $\sum_iM(J_i)\le e^{-15G^{-2}}M(J)$ and total filler mass at most $2M(J)$, positivity on every open interval, and the filler modulus;
- $\frac12(R-1)\le\nu([t,1/2])\le\frac12R$ and the two-sided bound $2\sigma_0(\sqrt t-t)\le f(t)-m_0\le 2\sigma_0(\sqrt t+t/2)$;
- strict concavity, $C^1$ regularity and symmetry;
- the argument that $t_*$ lies in a single copy;
- the choice $h_k=(S\ell_k)^{1/(2P)}$ with $S\ell_k\ll h_k^P\ll h_k\ll\frac12\min(G_k^+,G_k^-)$, both limits in (AV28), and the deduction for (S-ann) with $p=1$, since $(t_*+h/2,t_*+h]\subset(t_*+h^P,t_*+h]$ for small $h$.

The bound $f(t)-m_0=2\sigma_0\sqrt t+O(t)$ is consistent with Martin, `arXiv:math/0301055v4`, Theorem 2.4, (2.8), p. 5, through $f(t)=(1-t)g(1,t/(1-t))$, and is stronger than its $o(\sqrt t)$ error. Issue 5 is a gap at finitely many endpoints that the same argument repairs. Issue 7 concerns the parameters $m_0$ and $\sigma_0$ and one known property of shape functions.

Part 3, the coalescence barrier. Accepted after the repairs in issues 8 and 9. I checked:
- $\|\nabla_\omega(G_{0,v_k}-G_{e_1,v_k})\|_2^2=|\gamma_{0,v_k}\triangle\gamma_{e_1,v_k}|$;
- the identity $|\Gamma_0\triangle\Gamma_{e_1}|=2|z_\rho(0,e_1)|_1-1$;
- the use of `arXiv:1911.03792v4`, Corollary 2.4(i), with $\delta=N^{-2/3}$, which is allowed since $N^{-2/3}\le\delta\le\delta_0$ for large $N$, and gives $\mathbb P(|z_\rho(0,e_1)|_1>c_\rho N)\ge C_1N^{-2/3}$ and so an infinite expectation;
- the local convergence from `arXiv:1510.00860v3`, Theorem 2.2(ii), p. 9, whose hypotheses hold for $\mathrm{Exp}(1)$ weights, and Fatou's lemma;
- the Mehler interpolation in (AV30) with constant $\sqrt{\pi/2}\cdot(2\pi)^{-1/2}=\frac12$.

Part 4, the frozen-boundary profile with affine wings. Accepted after the scope repair in issue 2. The computation is correct. I checked:
- the mean is zero, since the $m$ states with $X=+c_m$ and the $m$ states with $X=-c_m$ have equal stationary mass;
- the chain with $M=2m$ is mixing by Step 1;
- $e_m(k)+h(k)\le e_m(m)+h(m)$;
- the run argument: from $A_m\le m-r-1$ the chain advances deterministically to $A_{m+r-1}\le m-2$, so $X_j=+c_m$ on $\{m,\dots,m+r-1\}$;
- the bound $\mathbb E\operatorname{diam}(\mathcal S_m)\ge\frac{m(m-1)}{2(4m+1)}\ge\frac{m-4}{8}$, since $4m(m-1)-(m-4)(4m+1)=11m+4>0$.

The scope does not hold as written. The potential $h=h_m$ changes with $m$, while the row-$m$ Busemann potential has a law that does not depend on $m$. The profile $e_m$ also has a corner at the contact point.

### Summaries of Theorem 3

Line 3, third sentence. Accepted after the repairs in issues 2, 3, 9 and 11.

Line 272. Accepted after the repairs in issues 2 and 11.

Line 304. Accepted after the repairs in issues 8 and 11. The attributions for part 3 are correct apart from the page numbers in issue 8.

Section 7, lines 391 to 400. Accepted after the repairs in issues 2, 3 and 13. The five inputs on lines 391 to 396 match Theorem 2 after F1's repairs. The first sentence of line 400 claims more than Theorem 3 proves.

### Novelty, evaluative wording, and controls

Part 1 adapts PV, Theorem 4(4), whose scope on PV line 271 left mixing and ergodicity open, and the report claims only this adaptation. Stationary strongly mixing sequences with irregular partial sums are classical: Herrndorf, Ann. Probab. 1983, and Bradley's later work, which I found by search but did not open. The report does not claim that phenomenon as new.

Part 2 is new as far as I can determine; I found no construction of this kind in the sources or by search.

Part 3 is a direct consequence of the cited results of Seppäläinen and Shen and of Georgiou, Rassoul-Agha and Seppäläinen, and of the standard Mehler proof of Pisier's inequality. Line 304 attributes it correctly and does not call it new.

Part 4 is an elementary construction that I did not find in the literature. "Is new" is acceptable under `writing-style.md`, Section 1, item 3, once the scope is restricted as in issue 2.

Evaluative words are listed in issue 11.

Theorem 3 states no new functional inequality. I tested (S-ratio) and (S-ann), which Theorem 3(2) defeats, against RO-1 and RO-2. For the Cantor staircase of RO-1, line 193 shows that alternating-address points satisfy (S-ratio) while (U3-one) fails, which is consistent with RO-1. For RO-2, take $\nu=\mathbf 1_A\,dt$ with $A$ a fat Cantor set. At every Lebesgue density point $t_*$ of $A$ one has $\nu((t_*+h/2,t_*+h])\ge h/4$ and the same on the left for small $h$, so (S-ann) holds with $p=1$ and $q=1$. Both are consistent with Theorem 2 being a sufficient condition and with Theorem 3(2). Neither control shows that a statement of Theorem 3 is stronger than its proof.

Known properties of the Busemann row process that part 1 does not violate:
- Alevy and Krishnan, `arXiv:2102.06337v2`, Theorem 2.2, prove negative covariance of the corner increments $B(e_2,0)$ and $B(0,e_1)$ under a condition on the rate function. Negative correlation of horizontal adjacent increments is their Question 1, still open. So the positive covariance $\operatorname{Cov}(I_0^{\mathrm{mix}},I_1^{\mathrm{mix}})\approx w_1^2/2=1/512$ contradicts nothing known.
- Mixing in `arXiv:2507.08757v2`, Corollary 3.13, p. 13, is mixing in the ergodic-theoretic sense, which part 1 proves.
- To my knowledge no linear upper bound $\operatorname{Var}(S_n)\le Cn$ is known for a general bounded law. Part 1 has $\operatorname{Var}(S_n)$ of order $n^2/(\log_2\log_2 n)^2$ along $n=N_r/4$, which line 283 correctly lists as open.

## Issues

1. Major. Theorem 3(1), the list of constants on line 279 and the case check on line 310.
   - What is wrong. The second alternative of Theorem 1(1) and 1(2) is a statement about every $u$ with $|u|_1\ge N$. For a one-dimensional process this reads "for every integer $n\ge N$", and it includes anti-concentration at most $61/64$ at length $c_2^{\mathrm{sr}}N^{1/8}(\log(4N))^{-1/8}$. Line 279 omits $c_2^{\mathrm{sr}}$ from the list of constants. Line 310 checks only $n=N$, and only the variance and $L^1$ bounds.
   - Counterexample to the case split. Let $r$ be large and $N\in[2^{8N_{r-1}},N_r/4]$, which line 310 places in the case $N_{r-1}^{3/2}<N\le N_r/4$ and assigns to the second alternative. At $n=N_r\ge N$, (AV27) gives $\operatorname{Var}(S_{N_r})\le 2^{N_{r-1}}/32$. On the other hand $c_3^{\mathrm{sr}}N^{1/4}(\log(4N))^{-1/4}\ge c_3^{\mathrm{sr}}2^{2N_{r-1}}\big(2^{N_{r-1}}+2\big)^{-1/4}$, which is larger. So the second alternative fails for these $N$.
   - Repair to the statement. On line 279 add $c_2^{\mathrm{sr}}$ to the list. State the conclusion explicitly: for all large $N$, either the first alternative holds, or for every integer $n\ge N$ the anti-concentration bound, the $L^1$ bound and the variance bound of Theorem 1(1) and (2) hold for $S_n(I^{\mathrm{mix}})$.
   - Repair to the case check on line 310. Keep the cases $N_{r-1}\le N\le N_{r-1}^{3/2}$ and $N_r/4<N<N_r$, and replace the middle case by the following two.
   - Case $N_{r-1}^5\le N\le N_r/4$: the first alternative, via term $r$. Here $N_{r-1}\le N^{1/5}$ and $M_N\le N_r/4$. With $M_N\ge\frac12\delta_1^{\mathrm{sr}}\sqrt{N\log(4N)}$ for large $N$, term $r$ gives $\operatorname{Var}(S_{M_N})\ge\frac{(\delta_1^{\mathrm{sr}})^2}{32\pi^2}N^{3/5}\log(4N)$, which exceeds $c_1^{\mathrm{sr}}N^{1/2}(\log(4N))^{3/2}$. It also gives $\mathbb E|S_{M_N}|\ge\frac{\sqrt2\,\delta_1^{\mathrm{sr}}}{4\pi^2}N^{3/10}(\log(4N))^{1/2}$, which exceeds $c'_1N^{1/4}(\log(4N))^{3/4}$.
   - Case $N_{r-1}^{3/2}<N<N_{r-1}^5$: the second alternative at every $n\ge N$, in two ranges of $n$.
   - For $N\le n\le N_r/4$, term $r$ gives $\operatorname{Var}(S_n)\ge N^{2/3}/(8\pi^2)$ and $\mathbb E|S_n|\ge\frac{\sqrt2}{2\pi^2}N^{1/3}$. For anti-concentration, condition on every component other than $(A^{(r)},\Phi^{(r)})$. On $\{A_0^{(r)}\le M_r-n\}$ one has $w_rS_n(Z^{(r)})=a\cos\psi$ with $\psi$ uniform and $a:=w_r\sin(\pi n/N_r)/\sin(\pi/N_r)\ge\sqrt2\,n/(2\pi N_{r-1})$. Since $\mathbb P(\cos\psi\in[y,y+\varepsilon])\le\arccos(1-\varepsilon)/\pi\le\sqrt{\varepsilon/2}$, every interval of length $\ell\le c_2^{\mathrm{sr}}N^{1/8}$ has probability at most $\frac{2n-1}{2M_r+1}+\sqrt{\ell/(2a)}$, which tends to $0$.
   - For $n>N_r/4$, use the independent component $W$. Here $\sigma_n^2:=\operatorname{Var}(S_n(W))\ge\frac{1}{128}(2^{N_{r-1}}-2)$, which exceeds $c_3^{\mathrm{sr}}N^{1/4}$ because $N^{1/4}\le N_{r-1}^{5/4}$. $S_n(W)$ is a Rademacher sum $\sum_ib_i\varepsilon_i$ with $|b_i|\le 2^{-1/2}/16$. By Hölder, $\mathbb E|S_n(W)|\ge(\mathbb E S_n(W)^2)^{3/2}(\mathbb E S_n(W)^4)^{-1/2}$, and $\mathbb E S_n(W)^4\le 3\sigma_n^4$, so $\mathbb E|S_n(W)|\ge\sigma_n/\sqrt3$; Jensen's inequality and independence then give $\mathbb E|S_n|\ge\sigma_n/\sqrt3$. Anti-concentration follows from the Berry–Esseen theorem for independent summands, which bounds the probability of an interval of length $\ell$ by $\ell/(\sqrt{2\pi}\sigma_n)+2C_{\mathrm{BE}}\max_i|b_i|/\sigma_n$, and this tends to $0$.
2. Major. Theorem 3(4), the scope on line 302, and its summaries on line 3, line 272 and line 400.
   - (a) The potential depends on $m$. The renewal runs of $h=h_m$ have length of order $m$, so the law of $h_m$ changes with $m$. The frozen boundary of Theorem 2(4) is $h(k)=-B^{\xi_*}((0,m),(k,m))$, centred as there, and its law does not depend on $m$ by stationarity of $B^{\xi_*}$ under $T_{e_2}$. For a fixed strictly stationary ergodic mean-zero $h$ with $|X_j|\le c$ and fixed slope $c$, the obstruction fails. Indeed, $\operatorname{diam}(\mathcal S_m)\ge\varepsilon m$ at $\lambda=0$ forces $X_j=+c$ for all $j\in[m,m+\varepsilon m/2)$, or $X_j=-c$ for all $j\in[m-\varepsilon m/2,m)$. By stationarity each has probability $\mathbb P(X_0=\dots=X_{L-1}=\pm c)$ with $L=\lceil\varepsilon m/2\rceil$, which tends to $\mathbb P(X_j=\pm c\text{ for every }j\ge 0)=0$ by Birkhoff's theorem. So $\mathbb E\operatorname{diam}(\mathcal S_m)=o(m)$. The construction therefore does not block an argument that uses that the law of $h$ does not depend on $m$, a known property of the Busemann process.
   - (b) The profile has a corner. $e_m$ has a corner at $k=m$. A direction $t_*\in\mathcal E_{\mathrm{curv}}(F)$ requires $f'(t_*)$ by (AV1), and $g$ is differentiable on $\operatorname{ri}U$ by `arXiv:2611.33433v1`, Theorem 2.1. The scope says "lower quadratic contact at a single direction $t_*$", which is accurate. Line 400 says "at a single direction of curvature", which is not.
   - What the proof supports. The restricted statement is proved and still meaningful: the proof of Theorem 2(4) gives a bound uniform over all stationary $h$, and part 4 shows that such a uniform bound does not follow from contact at one point.
   - Repair to the scope on line 302. Replace by: "Scope: proves that for every $m\ge 16$ there is a strictly stationary mixing potential $h_m$, whose law depends on $m$, for which the profile $e_m$, which has lower quadratic contact and a corner at $k=m$, has $\mathbb E\operatorname{diam}(\mathcal S_m)\ge(m-4)/8$. Hence no bound $o(m)$ on $\mathbb E\operatorname{diam}(\mathcal S_m)$ that is uniform over all strictly stationary mixing $h$ with $|X_j|\le c_m$, of the kind the proof of Theorem 2(4) gives under (I-curv), follows from lower quadratic contact at the single point $k=m$. It does not block arguments that use that the law of $h$ does not depend on $m$, differentiability of the profile at $t_*$, or the joint law of $h$ and the strip weights."
   - Repair to the summaries. Make the same restriction on line 3, where the sentence reads "a stationary boundary wave against a corner-and-affine-wing profile shows that frozen-boundary four-point mass transport fails without interval curvature", on line 272 and on line 400.
3. Major. Line 400, first sentence, and line 3, "resolving the mixing and boundary-asymptotic questions left open".
   - Line 400. "Theorem 3 shows why none of the known general-shape or one-dimensional tools supplies these inputs" claims more than Theorem 3 proves, which is four specific combinations of properties. Repair: "Theorem 3 shows that the following combinations of properties do not supply these inputs:", followed by the four clauses, the last one restricted as in issue 2.
   - Line 3. Part 1 answers the question left open in the scope of PV, Theorem 4(4), on PV line 271. Part 2 adds Martin's boundary asymptotics to the control of PV, Theorem 4(3), whose scope on PV line 262 has only bounds of Martin's order. Part 2 does not address the scope of PV, Theorem 4(2), on PV line 257, which mentions Martin's boundary asymptotics for the halving-chain argument. Repair: "and establish four obstructions; part 1 extends `../power-variance/REPORT.md`, Theorem 4(4), to a mixing and ergodic process, and part 2 adds Martin's boundary asymptotics to the control of its Theorem 4(3)".
4. Minor. Theorem 3(1), scope on line 283.
   - What is wrong. The horizontal Busemann process is a measurable shift-equivariant function of the i.i.d. field $\omega$ under $T_{e_1}$, so it is a factor of a Bernoulli shift. The report does not say whether $I^{\mathrm{mix}}$ has this property. I expect that it does, by Ornstein's theory, but that is not proved here and I did not check it. The scope says "using only" the listed properties, so it is not wrong, but this known property should be named.
   - Repair: add "It does not cover arguments that use that $(I_j)$ is a factor of an i.i.d. process, or any two-dimensional property of $B^{\xi_*}$; whether $I^{\mathrm{mix}}$ is a factor of an i.i.d. process is not proved here."
   - Unchecked locator. The citation of `../REPORT.md`, Theorem 1.1, for the logarithmic lower bound is unchecked, since I did not open that file. The bound that part 1 proves is $\operatorname{Var}(S_n)\ge\frac{1}{128}\log_2 n$.
5. Minor. Theorem 3(2), line 318, "flanked immediately on the right and left by open gaps".
   - What is wrong. This is false when $t_*$ is a common endpoint of two adjacent top-level copies, namely $t_*\in\{1/4,1/2,3/4\}$ or $t_*\in\{r^{-2},1-r^{-2}:r\ge 3\}$. There the neighbouring copy starts at $t_*$ itself, and these points lie in no gap. If such a point is in $\mathcal E_{\mathrm{curv}}(f)$, the step does not apply as written.
   - Repair. On the side where the adjacent copy begins, of host length $S'$, use the gap that follows its level-$k$ interval at $t_*$, namely $(t_*+S'\ell_k,\,t_*+S'\ell_k+S'g_k)$ on the right and its mirror image on the left. Set $h_k:=(\max(S,S')\ell_k)^{1/(2P)}$, and define $B_k$ with $t_*+S'\ell_k$ in place of $b_k$. The rest of Step 2 is unchanged.
6. Minor. Theorem 3(2), the display on lines 319 to 321.
   - What is wrong. $M(J)=\frac14Ge^{-G^{-2}}$ is defined in the unit coordinates of $\mu_0^{\mathrm{fill}}$ on $[0,1]$. For the copy on a top-level interval of length $s$, a gap of real length $G'$ carries mass at most $2c\cdot\frac14(G'/s)e^{-s^2/G'^2}$.
   - Repair: replace the bound by $\nu(J'_+)\le\frac{4ch_k}{s}e^{-s^2/(64h_k^2)}$, and the same in the definition of $B_k$. This is still smaller than every power of $h_k$, so both limits in (AV28) stand.
7. Minor. Theorem 3(2), statement on line 284 and scope on line 288, against line 9.
   - What is wrong. Line 9 defines $m_0$ and $\sigma_0^2$ as the mean and variance of $F$, while line 284 sets $m_0:=1$ as the level-0 mass. So $f(0)=m_0$ is ambiguous.
   - A known property can fail. If $m_0$ and $\sigma_0$ are those of $F$, the control can violate the bound $f\le b$, which every shape function of a law on $[a,b]$ satisfies because $G'_{0,v}\le b(|v|_1+1)$. Example: $F$ with $\mathbb P(\omega_0=1)=0.01$, $\mathbb P(\omega_0=0.99)=0.98$ and $\mathbb P(\omega_0=0)=0.01$ has $b=1$, $m_0=0.9802$ and $\sigma_0\approx 0.0985$, and $\mathbb P(\omega_0=b)<p_c$. The lower bound on line 316 gives $f(0.02)\ge m_0+2\sigma_0(\sqrt{0.02}-0.02)\approx 1.004>1$. Also $f(1/2)=m_0+(\pi^2/6-3/4)\sigma_0\approx 1.068$.
   - Why the conclusion survives. The conditions (S-ratio) and (S-ann) are local at $t_*$, and the scope lists only properties of functions.
   - Repair. State that $m_0\in\mathbb R$ and $\sigma_0>0$ are free parameters, and that $f$ is not claimed to be the shape function of any law. Add "the bound $f\le b$" to what the scope does not cover. Rename the level-0 mass, for example $\kappa_0:=1$ and $\kappa_k:=2^{-2^k}$. Cite Martin, `arXiv:math/0301055v4`, Theorem 2.4, (2.8), p. 5, at the first use of Martin's asymptotics in Section 4.
8. Minor. Theorem 3(3): locators and normalization, lines 289, 304, 324 and 326.
   - Locators. In `arXiv:1911.03792v4`, Theorem 2.1, (2.2) and (2.3) are on p. 5, and Corollary 2.4 is on p. 6. Line 326 has "Theorem 2.1, p. 4", and lines 304 and 326 have "Corollary 2.4(i), equations (2.2) and (2.3), p. 5". Repair: "Theorem 2.1, p. 5" and "Corollary 2.4(i), p. 6, with (2.2) and (2.3), p. 5".
   - Normalization. $\xi[\rho]=((1-\rho)^2,\rho^2)$ has $|\xi[\rho]|_1<1$ for $\rho\in(0,1)$, so it is not in $U$, and "$\xi[\rho]\in\mathcal E$" on line 324 should be written for $\xi[\rho]/|\xi[\rho]|_1$. Theorem 2.2(ii) of `arXiv:1510.00860v3` is applied to the normalized direction.
9. Minor. Theorem 3(3), scope on line 297, and line 3.
   - Reliance on the preprint. For $\mathrm{Unif}[0,1]$ the scope uses $\Gamma^{\xi_*}$ and the passage from finite geodesics to semi-infinite ones. This needs `arXiv:1510.00860v3`, Theorem 2.2(ii), at $\xi_*$, whose hypothesis $\xi_*\in\mathcal D$ comes from `arXiv:2611.33433v1`, Theorem 2.1. The hypothesis $\underline\xi=\overline\xi=\xi_*$ comes from (AV1). Step 3 applies Theorem 2.2(ii) only to $\mathrm{Exp}(1)$. Repair: in the scope, add that for $\mathrm{Unif}[0,1]$ and $t_*\in\mathcal E_{\mathrm{curv}}(F)$ the requirement follows from (AV30) by Fatou's lemma and `arXiv:1510.00860v3`, Theorem 2.2(ii), p. 9, with differentiability at $\xi_*$ from `arXiv:2611.33433v1`, Theorem 2.1.
   - Wording on line 297. "Hence coalescence distance strictly below the diffusive $n^2$ random-walk scale" does not say in what sense. Repair: "so that, by Markov's inequality, $\mathbb P(|\Gamma_0^{\xi_*}\triangle\Gamma_{ne_1}^{\xi_*}|>n^{2-2\beta+2\varepsilon})\le Cn^{-\varepsilon}$ for every $\varepsilon>0$".
   - Wording on line 3. "Requires superdiffusive coalescence faster than $n^2$" can be read as a coalescence distance larger than $n^2$. Repair: "requires $\mathbb E[\sqrt{|\Gamma_0^{\xi_*}\triangle\Gamma_{ne_1}^{\xi_*}|}]=O(n^{1-\beta})$".
10. Minor. Notation clashes in Section 4, against `writing-style.md`, Section 5. Repair by renaming in Section 4 only.
    - $m_0$: see issue 7.
    - $N_k$ is defined differently in parts 1 and 2. Rename it in part 2, for example $n_k$.
    - $I_r$ in part 2 collides with the increments $I_j$ and with the interval $I$ of (I-curv). Rename it, for example $Q_r$.
    - $R$ on line 316 collides with the witness $R$ of (AV1), used on line 318. Rename it, for example $R'$.
    - $\Phi$ is the Gaussian distribution function in part 3 and $\Phi_j^{(k)}$ is the phase in part 1. Rename the phases.
    - $c$ on line 318 is a mass scale. Name it, for example $c_{\mathrm{copy}}$.
11. Minor. Evaluative wording, against `writing-style.md`, Section 5, and the spirit of F1's issue 2.
    - Line 90 "Exact-$1/8$ two-scale $L^1$ dichotomy" and line 279 "the exact-$1/8$ $L^1$ dichotomy". The rate carries a logarithmic loss, and nothing shows that $1/8$ is optimal. Repair: "two-scale $L^1$ dichotomy at exponent $1/8$".
    - Line 270 "exact scopes". Repair: "scopes".
    - Line 272 "genuinely mixing" and line 304 "to establish genuine mixing". Repair: "mixing" and "to obtain mixing".
    - "Exact Martin" on lines 3, 272, 284, 288, 304, 316 and 400. Repair: "Martin's boundary asymptotics $f(t)=m_0+2\sigma_0\sqrt t+O(t)$" at first use and "Martin's boundary asymptotics" afterwards.
12. Minor. Line 262, Theorem 2(4). $L_0=\lfloor\gamma_0m\rfloor$ uses $\gamma_0$, which is defined neither in the report nor in PV or `../brownian-limit/REPORT.md`. It was already undefined at `91b8305`, and F1 did not list it. The argument needs only $L_0\asymp m$ with $\mathbb E|S_{L_0}|/L_0\to 0$. Repair: at first use, define $\gamma_0\in(0,1)$ and state its dependence. If $\gamma_1$ of line 223 is meant, use it.
13. Minor. Line 398. (AV30) is proved for $\Phi$ the standard Gaussian distribution function. For a general Lipschitz $\Phi$ the constant $\frac12$ becomes $\operatorname{Lip}(\Phi)\sqrt{\pi/2}$, and $\Phi_*\mathcal N(0,1)$ need not be bounded, which leaves the setting of line 9. Repair: "with $\Phi$ Lipschitz and bounded, the analogue of (AV30) with constant $\operatorname{Lip}(\Phi)\sqrt{\pi/2}$ in place of $\frac12$, together with ...".
14. Minor. Section 6, lines 370 and 377. Line 370 still says "confirms both the strict strengthening of Theorem 1 over `../power-variance/REPORT.md`, Theorem 2". The caption of Table 2 on line 377 says "strict separation from `../power-variance/REPORT.md`, Theorem 2". Both contradict line 101 after F1's issue 1, since numerics cannot show strictness. Section 6 is outside this check. Repair: on line 370 write "is consistent with Theorem 1 and with", and on line 377 delete "and strict separation from `../power-variance/REPORT.md`, Theorem 2".

## What remains open or unchecked

- I did not check Section 6 beyond the two phrases in issue 14, or any code, data or log.
- I did not open `N/REPORT.md`, so the locator `../REPORT.md`, Theorem 1.1, on line 283 is unchecked.
- I did not open the papers of Herrndorf and Bradley found by search, so the remark that irregular variance growth for strongly mixing sequences is classical rests on the search results, not on a checked locator. No verdict depends on it.
- I did not check whether $I^{\mathrm{mix}}$ is a factor of an i.i.d. process; see issue 4.
- In part 4, I did not check a variant with a differentiable profile and a potential whose law is independent of $m$. Issue 2(a) shows that the present construction cannot be adapted to a fixed law at tolerance $\lambda=0$. Whether some fixed stationary mixing $h$ blocks the route at positive tolerance $\lambda_m\to\infty$ remains open.
- Whether a law $F$ exists whose shape function behaves like the control of Theorem 3(2) near some $t_*\in\mathcal E_{\mathrm{curv}}(F)$ remains open, as line 288 states.
- For Part A I relied on the word-level diff and on F1's report. I did not recheck the steps of Sections 1 to 3 and 7 that the diff leaves unchanged, apart from line 262.

Referee report complete.
