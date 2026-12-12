# Check of the author's fixes to result 11, `N/power-variance/REPORT.md`

Here `N` is `work/numerics-busemann-brownian/neon-open-questions`.

## What I checked

I read `N/power-variance/REPORT.md` at commit `9fa5f73` with `git show`, 376 lines, in full for Sections 4 to 8 and line 3, and Sections 1 to 3 only for the definitions and statements that Sections 4 and 5 use. I compared it with commit `9f5fb8a` through `git diff 9f5fb8a 9fa5f73`, which passes through the intermediate commit `b0c9b89`. At `9fa5f73` the changed lines are 3, 184, 187, 189, 193, 195, 197, 204 to 226, 234, 236, 247 to 262, 268, 290, 292, 294, 298, 314, 318, 322, 324, 329, 352, 368 and 376. I read every changed line in full. I also read the section "Round 5, fixes of 2026-12-06" of `N/power-variance/corrections-2026-12-06.txt`, issues 1, 6 and 15 of `checks/2026-12-06-power-variance-part-2-referee.md`, and all of `checks/2026-12-06-power-variance-delta-check-2.md`. I read `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` at `9fa5f73`, and `N/REPORT.md`, which is a file in `N` and not a subfolder, only to look for the definitions of (H1) and (H2), which it does not contain.

The brief bars me from the subfolders of `N` other than `power-variance` and `sources`, so I did not open `N/h2-only/REPORT.md` or `N/brownian-limit/REPORT.md`. Proposition 4.2 relies on both of them, and so does the definition of (H1) and (H2). Where a step depends on their content, I say so below and do not give a verdict on that step.

Sources opened, from `N/sources/`, with the version printed on the first page:
- Georgiou, Rassoul-Agha and Seppäläinen, `arXiv:1510.00859v2` (24 Jul 2016): assumption (2.1), p. 6; Section 3.2, pp. 12 to 14, with the definition of $\beta_{p_1}\in(1/2,1)$ and of the percolation cone on p. 12, Theorem 3.3, Theorem 3.4 with (3.10) and (3.11), the definition (3.12) of $\psi$ and the paragraph giving its exponential moment, and Theorem 3.5 with (3.13), all on p. 13.
- Peligrad and Utev, `arXiv:math/0406606v2` (12 Apr 2005): Section 1, the definition of $\mathcal F_k$ and Theorem 1.1 with condition (1), pp. 1 to 2.
- Auffinger, Damron and Hanson, `arXiv:1511.03262v2` (2 Sep 2016): Section 3.5.3, pp. 59 to 64, including Definition 3.28, Theorem 3.30 with the sketch of Step 1 and equation (3.28), pp. 61 to 62, and Theorem 3.33 with equation (3.31), p. 64.
- Alexander, `arXiv:1101.1549v3` (18 May 2011): abstract and Section 1, equation (1.1), p. 2.
- Ganguly and Hegde, `arXiv:2007.03594v2`: Section 1.2, Assumption 2 and the paragraph before it, pp. 5 to 6.
- Dembin, Elboim and Peled, `arXiv:2204.02332v5`: Section 4.2, Theorem 4.5, which quotes Alexander (1997), Theorem 3.2.
- Bates and Chatterjee, `arXiv:1810.03656v5`: pp. 7 to 8, for the pointer to Alexander and Zygouras.
- Janjigian, Rassoul-Agha and Seppäläinen, `arXiv:2507.08757v2`: Corollary 3.13, pp. 13 to 14.

I ran two web searches on rates of convergence of means for directed last-passage percolation with general weights and on Alexander and Zygouras, `arXiv:1204.1819`. I saw only its abstract through the search and did not download it.

Numerical, as a sanity check only, at most 2 cores under `nice -n 10`, with scratch files outside the repository:
- $8\sqrt{\log2}/(1-\sqrt{7/8})=103.126$ and $8\sqrt{\log2}+104\sqrt{7/8}=103.944\le104$.
- $\sum_{r\ge0}(1+r/2)2^{-r/2}=7.536$.
- I tested the decomposition in Step 1 of Lemma 4.1 for every $8\le n\le400$, every $a$ and five random choices of $r_1\le x\le r_2$ each. In every case $0\le w\le(a,b)$, $q_1+q_2\in\{1,2\}$ and $n/2\le n'<7n/8$.
- For the chain $Q_k$ of Theorem 4(4) with $L_k\in\{3,4,5,6,8\}$ in place of $L_k$, the uniform law is invariant, and $\min_{x,y}Q_k^{T_k}(x,y)$ is at least $2^{-(L_k+5)}$, which is above $8^{-(L_k+3)}$.

## Verdicts

1. Theorem 4(4) with the Markov chains $W^{(k)}$. Accepted, with the minor repairs in issues 9 and 10. I checked each property.
   - The uniform law $\nu_k$ is invariant. A state with $r\ge1$ has a single predecessor, reached with probability $1$. A state $(0,\xi',\theta')$ has exactly the eight end-of-block predecessors, each reaching it with probability $1/8$.
   - The Doeblin bound holds. From $x$, the chain reaches its first block start deterministically at time $s_0\in[1,L_k+1]$. The remaining time $D:=T_k-r_y-s_0$ lies in $[L_k^2+1,L_k^2+2L_k+1]$. This exceeds the Frobenius number $L_k^2-L_k-1$ of $\{L_k,L_k+1\}$, so $D$ is a sum of $b\le L_k+2$ block lengths. Hence $Q_k^{T_k}(x,y)\ge2^{-b}\cdot\frac18\ge2^{-(L_k+5)}\ge8^{-(L_k+3)}$. Together with $|\mathcal S_k|\delta_k<1$, this gives uniform geometric ergodicity, so each stationary $W^{(k)}$ is $\phi$-mixing.
   - Mixing passes to $I^{\mathrm{res}}$. Finite-component cylinder functions on the product space mix by independence across components. Their density in $L^2$ and the unitarity of $T$ extend mixing to all of $L^2$, and $I^{\mathrm{res}}$ is a shift-equivariant measurable factor. Ergodic-theory strong mixing therefore holds, and ergodicity follows.
   - Boundedness and the mean hold: $|Y_j+W_j|\le\frac18+\frac{\sqrt2+1}{8}<\frac12$, and $\mathbb EI^{\mathrm{res}}_0=1$.
   - $\mathbb E[Z^{(k)}_t\mid W^{(k)}_0]=0$ for $t\ge L_k+1$. At least one uniform redraw of $\Theta^{(k)}$ has occurred by time $t$, the four-point average of $\cos(a+\frac\pi2\theta)$ is $0$, and the pad value is $0$.
   - The covariance bound and $\operatorname{Var}(S_n)/n^2\to0$ hold.
   - $\operatorname{Var}(S_n(W))=\frac{q}{128}+\frac{n}{128\cdot2^q}\in[\frac{\log_2n}{128},\frac{\log_2n}{128}+\frac1{128}]$.
   - $|S_n(Z^{(k)})|\le2N_k$. $\mathbb P(R_0^{(r)}+N_r>L_r)=\frac{2N_r-1}{2L_r+1}<N_r^{-9}$, by counting $N_r-1$ states with $\Xi=0$ and $N_r$ states with $\Xi=1$.
   - The sum giving $\operatorname{Var}(S_{N_r}(Y))\le N_{r-1}^2+1$ is correct, and so is (PV24).
   - $\mathbb P(G_{k,m})=1-\frac{2m-1}{2L_k+1}$. On $G_{k,m}$ the conditional second moment is $\frac12D_{k,m}^2$ and the conditional first absolute moment is $\frac12D_{k,m}(|\cos\psi|+|\sin\psi|)$, with $D_{k,m}\ge\frac{2\sqrt2}{\pi}m$ for $m\le N_k/4$.
   - The three cases proving (PV15), including the identity $(3-2\gamma)(2\gamma-1)=1-4(1-\gamma)^2$, and the splits proving (PV13) and (PV14) are correct.
   - Every property the obstruction needs holds: stationarity, ergodic-theory strong mixing, ergodicity, values in $(1/2,3/2)$, mean one, $\operatorname{Var}(S_n)/n^2\to0$, the $\frac1{128}\log_2n$ floor, (PV13), (PV14) and (PV15). Yet (PV24) holds.
   - The scope on line 298 claims exactly this. Its last sentence needs a qualifier, see issue 10.

2. Proposition 4.2, comparison by comparison. Accepted in part. Issues 1 to 5 list the repairs; the text uses objects it does not define, which is issue 2.
   - (a) (H1) implies (U1) with $\beta=1$. Accepted. Peligrad and Utev, Theorem 1.1, pp. 1 to 2, assume a stationary centered sequence with $\mathbb E X_1^2<\infty$ and the natural filtration $\mathcal F_k=\sigma(X_i:i\le k)$. They conclude that $\{\max_{k\le n}S_k^2/n\}$ is uniformly integrable, hence bounded in $L^1$, so $\operatorname{Var}(S_n)\le K_0n$. The phrase "in particular for every last-passage Busemann increment sequence" drops the $L^2$ hypothesis, see issue 5.
   - (b) (U1) with $\beta$ implies (U2) with $\beta/2$, by Cauchy–Schwarz since $\mathbb ES_n=0$; hence (H1) implies (U2) with $\beta=1/2$. Accepted. The "$\min(1,\beta/2)$" equals $\beta/2$, since $\beta\le2$.
   - (c) (U1) with $\beta=1$ and (U2) with $\beta=1/2$ do not imply (H1), witnessed by the Gaussian linear process of `../h2-only/REPORT.md`, Theorem 1(1). Not checked. The report gives neither the process nor the failure of (H1), and I may not open the cited report. The process being a factor of an i.i.d. shift, hence mixing, is correct for every causal linear process with square-summable coefficients.
   - (d) (U1) with $\beta=1/2$ and (U2) with $\beta=1/4$ do not imply (H1) for bounded $\beta$-mixing sequences. Accepted, for the standard stationary renewal-sign chain: fair signs redrawn independently at renewals, and $\widetilde R_0$ the number of later sites in the interval containing $0$. Then $\operatorname{Cov}(\widehat X_0,\widehat X_k)=\mathbb P(\widetilde R_0\ge k)=\mu_\tau^{-1}\sum_{r\ge k}\mathbb P(\tau_1\ge r+1)$. I checked the upper bound $\frac{5a_0}{\mu_\tau}k^{-1/2}$, the resulting $\operatorname{Var}(\widehat S_n)\le Cn^{3/2}$, and the lower bound $\frac{4a_0}{3\mu_\tau}n^{3/2}$. The lower bound contradicts (H1) through (a), whatever filtration (H1) uses, as long as $\mathcal H_0$ contains $\sigma(X_i:i\le0)$. The chain $(\widetilde R_j,\widetilde E_j)$ is irreducible, aperiodic since $\mathbb P(\tau_1=1)>0$, and positive recurrent. A stationary chain of this kind is absolutely regular; this is a standard fact, for which I did not open a locator. The report does not define the chain, see issue 2.
   - (e) (U2) with $\beta=1/3$ implies neither (U1) nor (H1). Accepted. $\mathbb E\zeta=2$ and $\zeta\notin L^2$. The truncation gives $\mathbb EY_0^2\le4\sqrt T$ and $\mathbb EZ_0\le T(1+T)^{-3/2}+2(1+T)^{-1/2}\le3T^{-1/2}$, and with $T=n^{2/3}$, $\mathbb E|S_n|\le2n^{2/3}+6n^{2/3}$.
   - (f) (H1), (U1) for all $\beta$, (U2) for all $\beta$ and (U3) for all $\alpha$ do not imply (H2), for $\mathrm{Ber}(p)$ with $p\in(p_c,1)$ at $\xi=(1/2,1/2)$.
     - That the four conditions hold is accepted, checked against the source. Assumption (2.1), p. 6, holds with $c=0$. Theorem 3.3, p. 13, with $\beta_{p_1}\in(1/2,1)$ from p. 12, gives $g(x,y)=x+y$ on a cone containing the diagonal in its interior, so $\Delta_m(k)=0$ for $|k-m|\le r_0m$ with $r_0$ small, and (U3) holds. Theorem 3.4 gives $\mathbb EB(x,x+e_1)=1$. Theorem 3.5, (3.13), gives $S_n=\psi\circ T_{ne_1}-\psi$. The paragraph before Theorem 3.5 gives $\psi$ an exponential moment, because $\psi\le n+1$ on an event of probability at least $1-e^{-\gamma n}$. Hence $\|\mathbb E[S_n\mid\mathcal H_0]\|_2\le2\|\psi\|_2$, $\operatorname{Var}(S_n)\le4\operatorname{Var}\psi$ and $\mathbb E|S_n|\le2\mathbb E|\psi|$.
     - That (H2) fails is not checked. It rests on `../brownian-limit/REPORT.md`, Theorem 2(1), (BL17). I cannot see that theorem's hypotheses, and this law violates $\mathbb P(\omega_0=b)<p_c$. At this direction $\xi\notin\mathcal E$, and $B^\xi$ comes from Theorem 3.4, or from Theorem 3.1(ii), not Theorem 3.1(i). The step needs one sentence checking that the cited theorem covers this case, see issue 2.
     - Scope: the diagonal is not a direction of curvature, and this law is outside the hypotheses of Theorem 3. The example therefore says nothing about these comparisons at the directions where Theorem 3 uses them, see issue 4.
   - (g) No implication from (H2) to (U1), (U2) or (U3) on last-passage laws. Accepted as an open statement. I verified both surrogate statements.
     - The logarithmic-tail renewal-sign chain has $\mathbb P(\tau_1\ge r+1)\ge\frac{a_{\log}}{2(r+1)(\log(2r+4))^2}$ and $\mathbb P(\widetilde R_0\ge L-1)\ge\frac{a_{\log}}{4\mu_{\log}\log(4L)}$. This bound is valid and loose by a factor $2$. The chain violates (U1) and (U2) for every $\beta>0$. On $\{\widetilde E_m=-1,\widetilde R_m\ge L_m-1\}$, $j=L_m$ gives $j-\frac\kappa mj^2\ge L_m/2\ge c_1m/4$, and the event has probability $\frac12\mathbb P(\widetilde R_0\ge L_m-1)$.
     - Theorem 4(3) gives (PV2)-type lower contact without $C^{1,\alpha}$ upper contact. I also checked that (U3) at $t_*$ gives two-sided $C^{1,\alpha}$ upper contact of $f$, by homogeneity and continuity, so (PV22) contradicts (U3).
     - These statements concern (BL17) and the one-dimensional variational bound, not (H2). From "(H2) implies (BL17)" and "(BL17) does not imply (U3)" one cannot conclude that (H2) does not imply (U3). The heading of part 3, "Incomparability of (H2) with (U1), (U2), and (U3)", is therefore not proved, see issue 3.
   - (h) (H1) against (U3). The statement that no implication is known on last-passage laws is accepted. The "product pairs" sentence is true but holds by definition, since (H1) constrains only $(I_j)$ and (U3) only $g$. It says nothing about any law, and "incomparability" in the heading overstates it, see issue 3.
   - (i) (H1) against (H2). (H1) does not imply (H2) at the diagonal of $\mathrm{Ber}(p)$, subject to the unchecked step in (f). Whether (H2) implies (H1) is not addressed.
   - (j) (U3) implies (U2) for every $\beta<\frac{\alpha}{1+2\alpha}$ by Lemma 4.1(2). Accepted.

3. Lemma 4.1(1) without the cone. Accepted, with the minor repair in issue 7. I checked every step.
   - Dyadic recursion. Each path to level $2^{j+1}$ meets level $2^j$ exactly once, and $G'$ splits there with the meeting point counted once. The means are bounded by $2\widehat\phi_{2^j}(k/2)$ by concavity of the envelope.
   - The upper-tail log-moment-generating bound with variance proxy $M_0^2$ times the number of vertices is the entropy method with $Z-Z_z^{(-)}\le M_0\mathbf 1_{\{z\in\gamma\}}$ and $\phi(-u)\le u^2/2$. I rederived it, since `../brownian-limit/REPORT.md`, Lemma 2.2, is barred to me. The maximal inequality over at most $2^j+1\le2^{j+1}$ terms gives $2M_0\sqrt{\log2}\sqrt{(j+1)2^j}$.
   - The concave majorant step holds, and so do $h_{j+1}-h_j\le M_0\sqrt{\log2}\sqrt{(j+1)2^{-j}}$ and pointwise convergence $h_j\to f$. For convergence, both lattice neighbours of $2^jt$ dominate $(\lfloor2^jt\rfloor,\lfloor2^j(1-t)\rfloor)$ coordinatewise. The telescoping sum gives $7.54<8$.
   - Induction step:
     - The choice of $m\in(n/8,n/4]$ is unique, with $j\ge1$.
     - The Carathéodory representation on the piecewise-linear envelope holds.
     - $q_1+q_2\in\{1,2\}$, and $0\le w\le\frac{2m}n(a,b)\le(a,b)$.
     - $n'\in\{n-m,n-2m\}\subset[n/2,7n/8)$.
     - The identity for $z^{(r)}$ holds.
     - Superadditivity of $g$, from concavity and homogeneity, is used with nonnegative coefficients.
     - Superadditivity of $G'$ along the chain $v_1$ taken $q_1$ times, $v_2$ taken $q_2$ times, then $z^{(r)}$ holds.
     - The cancellation of $\delta_1\phi_m(r_1)+\delta_2\phi_m(r_2)$ is correct.
     - $\frac{2m}ng(a,b)=2g(x,m-x)$.
     - $16M_0\sqrt{\log2}\sqrt{(j+1)m}\le8M_0\sqrt{\log2}\sqrt{n\log_2(2n)}$.
     - The final constant is $103.13<104$.
   - The base case $n\le7$ and $\log_2(2n)\le n$ hold.
   - No supergradient bound is used, so nothing breaks near the axes.
   - Known result. The method is Alexander's: the decomposition $x=\sum_i\alpha_{q,i}y_{q,i}+x^{(r)}$ with Carathéodory and a remainder bounded inductively is Step 1 of the proof of Theorem 3.30 in `arXiv:1511.03262v2`, equation (3.28), pp. 61 to 62. The same order $\sqrt{|x|\log|x|}$, uniformly in $x$, is known for undirected first-passage percolation, `arXiv:1511.03262v2`, Theorem 3.33, equation (3.31), p. 64, from Damron and Kubota. Alexander, `arXiv:1101.1549v3`, equation (1.1), p. 2, records only $O(c_n\log n)$ from scale-$c_n$ concentration. Alexander and Zygouras, `arXiv:1204.1819`, according to its abstract, treat directed polymers with nearly gamma disorder and a zero-temperature version. That covers neither all bounded laws, for example Bernoulli, nor directions uniformly up to the axes, and I did not open it. I found no locator for (PV16) for directed last-passage percolation with general bounded weights, uniform up to the axes, with an explicit constant. The attribution sentence on line 197 is fair, and issue 7 adds the two locators.
   - Consequences:
     - Lemma 4.1(2) with exponent $\frac{1+\alpha}{1+2\alpha}$ is accepted. I checked the choice of $m$, the balance $\sqrt{m\log m}\asymp L^{1+\alpha}m^{-\alpha}$, the supergradient bound $p_2\le M_0(k_i+m-1)/(m-1)$ and $L/m\to0$. The comparison of exponents has a slip, see issue 6.
     - Theorem 3(3) with $\delta\in(0,\frac{\alpha}{2+6\alpha})$ is accepted: $\frac{\beta}{2+2\beta}$ at $\beta=\frac{\alpha}{1+2\alpha}$ equals $\frac{\alpha}{2+6\alpha}\le\frac18<\frac14$.
     - Section 8's $\beta<1/3$ is accepted.

4. The grammar repair of the second delta check. Accepted. It was applied in commit `b0c9b89` as Round 4 and is intact at `9fa5f73`, now on line 268: "concerning Route 1, dyadic halving chains in Route 2, combining ..., and removing ...". Round 5 also changed the end of that sentence, from "arguments without mixing or ergodicity" to "ergodic-theory mixing arguments". The new ending is consistent with the new Theorem 4(4), but the Round 5 record says only "verified intact", see issue 11.

5. No other line changed beyond the scope stated in Round 5, and no summary claims more than the proofs give. Accepted for the first half, rejected for the second, with the repairs in issues 1, 8 and 11. Every changed line lies in the stated scope: line 3, Section 4, Theorem 4(4) and its Step 4, the Experiment 2C note on line 352, Section 7 on line 368 and Section 8 on line 376. The one exception is the change to the end of the Section 5 introduction on line 268, which is not listed. Lines 271 to 289, Theorem 4(1) to 4(3), are unchanged. Two summaries claim more than is proved:
   - "a complete pairwise comparison against (H1) and (H2) in Proposition 4.2" on line 3, and "the complete pairwise comparison ... is proved in Proposition 4.2 below" on line 236. Proposition 4.2 itself states that several comparisons are open on last-passage laws, see issue 1.
   - Line 3 also coins "unconed", see issue 8.

6. Result 11 as a whole. Every claim accepted in `checks/2026-12-06-power-variance-delta-check-2.md` still stands at `9fa5f73`, and several are now stronger and proved.
   - Lemma 4.1(1) holds on the whole quadrant with the order $\sqrt{n\log n}$.
   - Lemma 4.1(2) has exponent $2/3$ at $\alpha=1$.
   - Theorem 3(3) gives every $\delta<1/8$.
   - Theorem 4(4) now has a mixing and ergodic process.
   - Sections 1 to 3 and Theorem 4(1) to 4(3) are unchanged.

   The one previously accepted claim whose text was replaced is the comparison of (U1), (U2) and (U3) with (H1) and (H2). It is now Proposition 4.2, whose proved parts are listed under claim 2. Its summaries on lines 3 and 236 must be repaired as in issue 1 before the result can be marked refereed, and two of its steps were not checkable under this brief, see issue 2.

## Issues

1. Major. Lines 3 and 236. "Complete pairwise comparison" contradicts Proposition 4.2. Part 1 of the proposition says that whether a bounded i.i.d. law has Busemann increments with (U1) or (U2) but without (H1) is open. Part 3 says that no implication from (H2) to (U1), (U2) or (U3), and none in either direction between (H1) and (U3), is known. Whether (H2) implies (H1) is not addressed.
   - Repair on line 3: replace "together with a complete pairwise comparison against (H1) and (H2) in Proposition 4.2" by "together with a comparison with (H1) and (H2) in Proposition 4.2: (H1) implies (U1), which implies (U2); the converses fail on stationary mixing sequences; at the diagonal of supercritical Bernoulli weights, which is not a direction of curvature, (H1), (U1), (U2) and (U3) hold while (H2) fails; the remaining comparisons on last-passage laws are open".
   - Repair on line 236: replace "the complete pairwise comparison of (U1), (U2), and (U3) against (H1) and (H2) is proved in Proposition 4.2 below" by "Proposition 4.2 below compares (U1), (U2) and (U3) with (H1) and (H2) and states which comparisons remain open".

2. Major. Lines 249 to 262, Proposition 4.2. The statement and proof use objects that the report never defines:
   - (H1), (H2), (BL17), and the $\sigma$-field $\mathcal H_0$;
   - the renewal-sign chain $(\widetilde R_j,\widetilde E_j)$, with $a_0$, $\mu_\tau$ and $\widehat S_n$;
   - the "invertible" or "sparse" Gaussian linear process.

   This breaks `writing-style.md`, Section 4, "Every object is defined before the statement that uses it". It also leaves two steps resting entirely on reports this check could not open: the failure of (H1) for the Gaussian process in part 1, and the failure of (H2) for $\mathrm{Ber}(p)$ in part 2. Repair:
   - (i) Before Proposition 4.2, state (H1), including its filtration, which must contain $\sigma(X_i:i\le0)$ for Step 1 to apply Peligrad and Utev, Theorem 1.1. State (H2) and (BL17) with their sources and the directions at which they are imposed.
   - (ii) Define the renewal-sign chain in two sentences: the inter-arrival law, i.i.d. fair signs redrawn at renewals, $\widetilde R_j$ as the number of later sites in the current interval, and $\mu_\tau:=\mathbb E\tau_1$. Add the identity $\mathbb P(\widetilde R_0\ge k)=\mu_\tau^{-1}\sum_{r\ge k}\mathbb P(\tau_1\ge r+1)$, which both bounds use.
   - (iii) Give the coefficients of the Gaussian linear process, and in one line the reason (H1) fails for it.
   - (iv) In Step 2, add one sentence verifying that the hypotheses of `../brownian-limit/REPORT.md`, Theorem 2(1), hold for $\mathrm{Ber}(p)$ with $p\in(p_c,1)$ at $\xi=(1/2,1/2)$. This law has $\mathbb P(\omega_0=b)=p>p_c$, and $\xi\notin\mathcal E$. If that theorem assumes top mass below $p_c$ or $\xi\in\mathcal E$, the claim that (H2) fails needs another proof.

3. Major. Line 252, the heading of Proposition 4.2(3), "Incomparability of (H2) with (U1), (U2), and (U3), and of (H1) with (U3)". Incomparability is proved for neither pair.
   - For (H2), the body proves non-implications only for (BL17) and for the one-dimensional variational bound. These are a consequence of (H2) and a surrogate for it, and "A implies B, and B does not imply C" does not give "A does not imply C".
   - For (H1) and (U3), the product-pair sentence holds by definition and concerns no law.

   Repair: retitle part 3 "Remaining comparisons", and add after the toy statements: "These statements concern (BL17) and the one-dimensional variational lower bound, not (H2) itself, and the product pairs are not last-passage models; they do not show that (H2) fails to imply (U1), (U2) or (U3), or that (H1) and (U3) are incomparable for a last-passage law." If (H2) is literally the one-dimensional variational bound, say so in its definition, and then the renewal example does prove that (H2) does not imply (U1) or (U2) on stationary sequences.

4. Minor. Line 251 and Step 2 on line 256. The example lies outside the setting of Theorem 3, and the proposition does not say so:
   - $t=1/2$ is not in $\mathcal E_{\mathrm{curv}}(F)$ for $\mathrm{Ber}(p)$, because $g$ is affine near the diagonal;
   - the law violates $\mathbb P(\omega_0=b)<p_c$;
   - (U1), (U2) and (U3) are defined at $t_*\in\mathcal E_{\mathrm{curv}}(F)$ with $B^{\xi_*}$ from Theorem 3.1(i).

   Repair: add after part 2 "Here (U1), (U2), (U3), (H1) and (H2) are read at a direction $\xi\in\mathcal D$ at which the Busemann limit exists; at this $\xi$ it is the cocycle of `arXiv:1510.00859v2`, Theorem 3.4, p. 13. Since the diagonal lies inside a flat edge and $\mathrm{Ber}(p)$ violates $\mathbb P(\omega_0=b)<p_c$, part 2 says nothing about these comparisons at directions of $\mathcal E_{\mathrm{curv}}(F)$ under the hypotheses of Theorem 3." Also cite p. 12 for $\beta_{p_1}\in(1/2,1)$, which places the diagonal in the interior of the cone.

5. Minor. Lines 250 and 262.
   - "for every strictly stationary ergodic $L^2$ sequence, and in particular for every last-passage Busemann increment sequence" drops $L^2$. Peligrad and Utev, Theorem 1.1, assume $\mathbb EX_1^2<\infty$, and Section 8 lists $B^{\xi_*}(0,e_1)\in L^2(\mathbb P)$ as open. Replace the phrase by "and in particular for every last-passage Busemann increment sequence with $I_0\in L^2(\mathbb P)$".
   - On line 262, replace "with any i.i.d. sequence" by "with any centered i.i.d. sequence in $L^2$".
   - On line 250, "$\min(1,\beta/2)$" may be written "$\beta/2$".

6. Minor. Line 226. The exponent comparison states $\frac{2(1+\alpha)}{2+3\alpha}-\frac{1+\alpha}{1+2\alpha}=\frac{\alpha^2}{(1+2\alpha)(2+3\alpha)}$; the correct value is $\frac{\alpha(1+\alpha)}{(1+2\alpha)(2+3\alpha)}$. The inequality still holds, because the logarithm exponents differ by the same amount, $\frac{\alpha}{1+2\alpha}-\frac{\alpha}{2+3\alpha}=\frac{\alpha(1+\alpha)}{(1+2\alpha)(2+3\alpha)}$, and $\log_2(2L)\le L$. Repair: replace "$\frac{\alpha^2}{(1+2\alpha)(2+3\alpha)}>0$" by "$\frac{\alpha(1+\alpha)}{(1+2\alpha)(2+3\alpha)}$, which is also the excess of $\frac{\alpha}{1+2\alpha}$ over $\frac{\alpha}{2+3\alpha}$,".

7. Minor. Line 197. The attribution should say what is Alexander's and what the nearest known statement is. Repair: after "Alexander's convex-hull method in `arXiv:1511.03262v2`, Section 3.5.3, Theorem 3.30, pp. 59 to 62," insert "whose Step 1, equation (3.28), pp. 61 to 62, is the decomposition used here; the same order uniformly in $x$ is known for undirected first-passage percolation, `arXiv:1511.03262v2`, Theorem 3.33, equation (3.31), p. 64; we found no statement of (PV16) for directed last-passage percolation with general bounded weights uniformly up to the axes".

8. Minor. Line 3. "Unconed" is a coined word, which `writing-style.md`, Section 5, forbids. Repair: replace "via an unconed directional $104M_0\sqrt{(a+b)\log_2(2(a+b))}$ mean-rate bound" by "via the mean-rate bound $0\le g(a,b)-\mathbb E G'_{0,(a,b)}\le104M_0\sqrt{(a+b)\log_2(2(a+b))}$".

9. Minor. Line 314. In the mixing step, the events $B_m$ are cylinder events of the coordinates $\xi^{(m)}$, so the reason that $\mathbb P(B_m\cap T^{-n}B'_m)\to\mathbb P(B_m)\mathbb P(B'_m)$ is that $\xi^{(m)}$ is i.i.d. The $2^m$-dependence of $D^{(m)}$ is not the reason. Repair: replace "and each $D^{(m)}$ is $2^m$-dependent" in that sentence by "and each $(\xi^{(m)}_j)_{j\in\mathbb Z}$ is i.i.d.".

10. Minor. Line 298. "Rosenblatt $\alpha$-mixing, which is likewise not known for horizontal Busemann increments" is false for exponential weights, where the horizontal increments along a row are i.i.d. Repair: replace "not known for horizontal Busemann increments" by "not known for horizontal Busemann increments of bounded non-integrable laws". Optionally, cite `arXiv:2507.08757v2`, Corollary 3.13, p. 13, for ergodic-theory strong mixing of the Busemann process under every $T_z$ with $z\neq0$.

11. Minor. Line 352 and the corrections file.
    - On line 352, Experiment 2C still enumerates "over $U_k$", a variable of the earlier construction that no longer appears in Theorem 4(4). The added claim that the variances agree with those of the Markov-chain components "up to $O(L_k^{-1})$" is neither proved nor labelled. Repair: write "Experiment 2C and Figure 2(b) check the earlier construction with one uniform offset $U_k$ per component; we expect, but do not prove, that the variances of the components of Theorem 4(4) differ from these by $O(L_k^{-1})$ in relative terms".
    - In `corrections-2026-12-06.txt`, Round 5, the last entry should also record the change on line 268 from "arguments without mixing or ergodicity" to "ergodic-theory mixing arguments". "Settling every pairwise comparison" should become "comparing", in line with issue 1.

There are no fatal issues.

## What remains open or unchecked

- Not checked, because the brief bars `N/h2-only/` and `N/brownian-limit/`:
  - the definitions of (H1), (H2), $\text{(H2}_\alpha\text{)}$ and (BL17);
  - the Gaussian linear process of `../h2-only/REPORT.md`, Theorem 1(1), and its failure of (H1);
  - whether `../brownian-limit/REPORT.md`, Theorem 2(1), applies to $\mathrm{Ber}(p)$ with $p>p_c$ at a flat-edge direction;
  - the derivation of (BL13), which Lemma 4.1(2) uses as described in the part-2 referee report.

  I rederived independently the two facts from `../brownian-limit/REPORT.md`, Lemma 2.2, that Step 1 of Lemma 4.1 uses, the Doeblin bound and invariance for $Q_k$, and the $\beta$-mixing of the renewal-sign chains.
- I did not re-referee Sections 1 to 3 or Theorem 4(1) to 4(3), which are unchanged since the second delta check.
- I did not open Alexander and Zygouras, `arXiv:1204.1819`, or Alexander (1997). A statement of (PV16) for directed last-passage percolation may exist that my two searches did not find.
- Mathematically open, as the report says: the comparisons of (H2) with (U1), (U2) and (U3), and of (H1) with (U3), on last-passage laws; whether (H2) implies (H1); and whether any bounded i.i.d. law has Busemann increments with (U1) or (U2) but without (H1).

Referee report complete.
