# Second delta check of `N/power-variance/REPORT.md`

Here `N` is `work/numerics-busemann-brownian/neon-open-questions`.

## What I checked

I read `N/power-variance/REPORT.md` at commit `9f5fb8a`, 349 lines, against remaining issues 1 to 10 of `checks/2026-12-06-power-variance-delta-check.md`. The diff `91b8305..9f5fb8a` of this file changes lines 3, 180, 199, 204, 208, 216, 241, 248, 257, 267, 271, 275 and 287. Each changed line belongs to one of the ten repairs, and I read every changed line in full.

Sources: Martin, `arXiv:math/0301055v4`, Proposition 2.1, p. 4, in `N/sources/martin_shape.txt`; Georgiou, Rassoul-Agha and Seppäläinen, `arXiv:1510.00859v2`, Theorem 3.1, p. 10, in `N/sources/cocycles.txt`. For issue 1 I also used (PV3) and the definition of $\mathcal E_{\mathrm{curv}}(F)$ in (PV2), and for issue 3 I used (BL2) of `N/brownian-limit/REPORT.md`, which is background for this check.

## Repairs

1. Remaining issue 1, lines 248 and 275. Made as asked. Line 248 now defines $z_m=:(a_m,b_m)$ and $\Delta(z):=\mu_1z_1+\mu_2z_2-g(z)$ with $\Delta_m(k)=\Delta(k,m)$, and restricts to integers $r$ with $\sqrt{Cm}\le r\le\min(a_m,b_m-1)$. Line 275 repeats the restriction and adds the reason $C<\infty$. I checked each step. Since $g$ is differentiable at $\xi_*$ with gradient $(\mu_1,\mu_2)$ and $|z_m-m\xi_*|_\infty<1$, homogeneity gives $\Delta(z_m)=m\Delta(\xi_*+(z_m-m\xi_*)/m)=o(1)$, so $C=4R\max_{m\ge1}\Delta(z_m)$ is finite. For $r\le\min(a_m,b_m-1)$ both points $z_m\pm r(e_1-e_2)$ lie in the quadrant with second coordinate at least $1$, where (PV3) applies. Adding the two lower bounds, the cross terms cancel and one gets $\Delta(z_m+rv)+\Delta(z_m-rv)\ge r^2/(R|z_m|_1)\ge r^2/(Rm)$ with $v=e_1-e_2$, using $(1-t_*)(1+\rho_*)=1$. Since $g(2z_m)=2g(z_m)$, the penalty equals $\Delta(z_m+rv)+\Delta(z_m-rv)-2\Delta(z_m)$, and $r^2\ge Cm$ gives $2\Delta(z_m)\le r^2/(2Rm)$, so the penalty is at least $r^2/(2Rm)$.

2. Remaining issue 2, lines 204 and 208. Made as asked. The false claim $m\le\tau n/4$ is gone, and the bounds now read $u_1=a-m\ge\frac34a\ge\frac34\tau n$ and $u_2>b-2m\ge\frac12b\ge\frac12\tau n$, which follow from $\min(a,b)\ge4m$ and $a,b\ge\tau n$.

3. Remaining issue 3, line 199. Made as asked, with a small change of wording: the sentence now begins "We have $h_j(t)\to f(t)$ pointwise because" and ends with "therefore yields". The reference to `arXiv:2611.33433v1`, property (S2), is gone. I checked both halves. The bound $h_j\le f$ follows from $\phi_m(k)\le g(k,m-k)$ by (BL2) together with concavity of $x\mapsto g(x,m-x)$. The bound $\liminf_jh_j\ge f$ follows because $G'$ is nondecreasing in the endpoint for nonnegative weights and because Martin, Proposition 2.1(i), p. 4, gives $\frac1nT(\lfloor nx\rfloor)\to g(x)$ almost surely and in $L^1$ for every $x$ in the closed quadrant when $|g(x)|<\infty$, which holds for bounded weights. Martin's passage time leaves out one endpoint weight, which changes nothing after division by $n$. Part 1 of Lemma 4.1 is therefore proved without the preprint, as line 186 says.

4. Remaining issue 4, line 216. Made as asked, word for word. The header of Theorem 3 now matches those of Theorems 1 and 2. I checked that `arXiv:1510.00859v2`, Theorem 3.1(i), p. 10, gives a stationary $L^1(\mathbb P)$ cocycle at every $\xi\in\mathcal E$, which is where $\xi_*$ lies for $t_*\in\mathcal E_{\mathrm{curv}}(F)$.

5. Remaining issue 5, line 180. Made as asked: the remark now says $\operatorname{Var}(S_n)\ge\frac{c_3}{2}n^{1/4}(\log n)^{-1/4}$ for infinitely many $n$, which follows from the $\limsup$ statement of Theorem 2(1).

6. Remaining issue 6, line 267. Made as asked. The sentence "For a stationary sequence $X$ with $\mathbb E|X_0|<\infty$ put $S_n(X):=\sum_{j=0}^{n-1}(X_j-\mathbb EX_0)$, as in (PV1)" stands right after (PV23), before the first use of $S_n(I^{\mathrm{res}})$, $S_n(Y)$, $S_n(W)$ and $S_n(Z^{(k)})$, and the constant $c_3>0$ is now named.

7. Remaining issue 7, line 271. Made as asked. The sentence now says that $I^{\mathrm{res}}$ is not shown to be mixing or ergodic and that Theorem 4(4) makes no claim about arguments that also use mixing or ergodicity, which are available for the Busemann process. It no longer asserts anything unproved about $I^{\mathrm{res}}$.

8. Remaining issue 8, line 287. Made as asked. I checked the two added steps. For lags $t$ the covariance of $I^{\mathrm{res}}$ is bounded by $\sum_{k:L_k>t}w_k^2+\sum_{m:2^m\ge t}2^{-m}/128$, the tails of two convergent series, because each component contributes at most $w_k^2$, respectively $2^{-m}/128$, and contributes nothing at lags beyond its block length. Then $\operatorname{Var}(S_n)\le n\sum_{|t|<n}|\operatorname{Cov}(I_0^{\mathrm{res}},I_t^{\mathrm{res}})|$ and the Cesàro mean of a null sequence give $\operatorname{Var}(S_n)/n^2\to0$.

9. Remaining issue 9, lines 3 and 241. Made as asked, word for word. Line 3 now reads "four explicit obstructions, with the scopes stated after each part of Theorem 4, concern Route 1, ...", which reads correctly. On line 241 the replacement of "identifying the exact barrier in" by "concerning" leaves the list ungrammatical: "concerning Route 1, in Route 2 dyadic halving chains, in combining ..., and in removing ...". The fault lies in the repair text the delta check asked for, not in how the author applied it. See remaining issue 1 below.

10. Remaining issue 10, line 257. Made as asked: the statement now says $J\le C'_M(\log_2n)^{1+\log_{M/2}2}$, which is what Step 2, line 279, proves.

No line outside these repairs changed, and no repair makes a statement stronger than its proof.

## Verdicts

Referee D1's claims.

1. Theorem 1, part 1. Accepted.

2. Theorem 1, part 2. Accepted.

3. Theorem 1, part 3, with its constants. Accepted.

4. Theorem 1, part 4. Accepted.

5. Lemma 3.1. Accepted.

6. Theorem 2, part 1. Accepted. The remark on line 180 now states the consequence of Theorem 2(1) with the constant $\frac{c_3}{2}$.

7. Theorem 2, part 2. Accepted.

8. Theorem 2, part 3. Accepted.

9. Novelty of claims 1 to 8. Accepted.

10. The verdict paragraph, the paragraph after it, Section 7 and Section 8, as far as they concern Sections 1 to 3. Accepted.

Referee D2's claims.

1. Lemma 4.1, part 1. Accepted. The false intermediate claim is gone, and the step on line 199 no longer uses `arXiv:2611.33433v1`, so the label "Proved unconditionally" is correct.

2. Lemma 4.1, part 2. Accepted.

3. Theorem 3, part 1. Accepted.

4. Theorem 3, part 2. Accepted.

5. Theorem 3, part 3, and the implication from (U3) to (U2). Accepted. The header now says correctly what rests on the preprint.

6. The comparison of (U1), (U2), (U3) with (H1) and (H2). Accepted.

7. Theorem 4, part 1. Accepted. The definition of $\Delta$ and the range of $r$ are now stated, and the penalty bound is proved for that range.

8. Theorem 4, part 2. Accepted. The statement now claims only the upper bound on $J$ that Step 2 proves.

9. Theorem 4, part 3. Accepted.

10. Theorem 4, part 4. Accepted. The sums are defined, the covariance step is complete, and nothing unproved is said about mixing or ergodicity.

11. Whether (PV25) and the other hypotheses of Theorem 3 are open. Accepted.

12. Novelty of claims 1 to 10. Accepted.

13. The verdict paragraph, the paragraph after it, Section 7 and Section 8. Accepted, with the wording repair in remaining issue 1 below.

## Remaining issues

1. Minor. Line 241, the sentence after the definitions of Route 1 and Route 2. After the repair asked for in the earlier delta check, the list reads "concerning Route 1, in Route 2 dyadic halving chains, in combining $\mathcal E_{\mathrm{curv}}(f)$ with $C^{1,\alpha}$ upper contact, and in removing the two-scale quantifier", which is not grammatical. Repair: replace "concerning Route 1, in Route 2 dyadic halving chains, in combining" by "concerning Route 1, dyadic halving chains in Route 2, combining", and replace "and in removing" by "and removing".

There are no fatal or major issues.

## What remains open or unchecked

I did not re-referee lines that the diff from `91b8305` leaves unchanged; their acceptance rests on the earlier delta check and on the referees D1 and D2.

The nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$ still rests on the version 1 preprint `arXiv:2611.33433v1`, as the headers of Theorems 1, 2 and 3 now say; without it, Theorems 2 and 3 may be vacuous. This is a stated dependence, not an error.

Referee report complete.
