# The sign of the covariance from one row and many rows

Use the three fixed directions $t_0>t_1=t_*>t_2$ and horizontal discrepancies $V=I^2-I^1$, $U=I^1-I^0$ in [Theorem 4](meeting.md). Use $B=J^1-J^2$ for the vertical discrepancy in this file. For a row field $X$ write $X[a,b)$ for the sum over $a\le i<b$. Write $\mathcal F_T$ for the weights in rows at least $T$ and set
$$
 R_T(m,n)=\operatorname{Cov}\left(V[-m,0),U[0,n)\mid\mathcal F_T\right),\qquad
 r_T(m,n)=\mathbb E R_T(m,n)\,.
$$
Use $k_T(d)$ from [05](../../results/05-slab/proof.md) at $t_1$. Here the same real vertex weights are used for all labels. The last part also concerns [the common phase coupling of the idle report](../idle/stabilization.md).

**Theorem 10.** Author proof pending the lead's check. For each fixed triple and all $m,n\ge1$,
$$
 \mathbb E(R_1(m,n))^+\le C e^{-c m^{1/6}},\qquad
 \mathbb E|R_1(m,n)|\le C\,.
 \tag{MR1}
$$
There is a fixed choice of strict supports $t_0,t_2$ and a constant $c_0>0$ such that
$$
 r_1(m,n)\le -c_0\qquad(m\text{ sufficiently large},\ n\ge1)\,.
 \tag{MR2}
$$
On the other hand, for every fixed triple and every $T,m,n\ge1$,
$$
 r_T(m,n)=k_T(0)-k_T(m)-k_T(n)+k_T(m+n)+O(1)\,.
 \tag{MR3}
$$
For every fixed $\epsilon>0$, uniformly over $m,n\ge T^{1+\epsilon}$,
$$
 r_T(m,n)=k_T(0)+O_\epsilon(1),\qquad
 \lim_{T\to\infty}\inf_{m,n\ge T^{1+\epsilon}} r_T(m,n)/\log(2T)=\infty\,.
 \tag{MR4}
$$
The limit uses [the sign report, (SG1)](../sign/REPORT.md). The same assertions (MR3) and (MR4) hold for the integer discrepancies in [the idle report, (IM3)](../idle/mixed.md), conditioning instead on the common phases at rows at least $T$. In particular, a uniform upper bound on the positive part at one row cannot be iterated unchanged. This statement is about the conditional covariance averaged over the upper field. It gives no sign for the covariance of the two predictors.

The one-row argument uses the same reset as [the idle report, (IR1) and (IR2)](../idle/reset.md). There the unprojected integer counts have an additional phase term. The common real-weight coupling here has an exact formula without this term.

## Proof of Theorem 10

**Step 1. The one-row identity, author proof.** On the row above the tested row put $A_i^a=I^a_{(i,1)}$ for $a=0,1,2$. On row zero abbreviate $J_i^a=J^a_{(i,0)}$, $I_i^a=I^a_{(i,0)}$, $W_i=\omega_{(i,0)}$. By [06, (I5) and (I7)](../../results/06-idle/proof.md),
$$
 J_i^a=W_i+(J_{i+1}^a-A_i^a)^+,\qquad
 I_i^a=W_i+(A_i^a-J_{i+1}^a)^+=A_i^a+J_i^a-J_{i+1}^a\,.
$$
When $U_k>0$ the last expression for $I_k^1$ has $I_k^1>W_k$, so $J_k^1=J_k^2=W_k$ by recovery and ordering. Define the reset workloads $J_i^{a,[k]}$ for $a=1,2$ and $i\le k$ by starting with $J_k^{a,[k]}=W_k$ and using the same recursion to the left. Set $B_i^{[k]}=J_i^{1,[k]}-J_i^{2,[k]}$, $B_i=J_i^1-J_i^2$. Then
$$
 0\le B_i-B_i^{[k]}\le J_i^1-J_i^{1,[k]}\,.
$$
For the lower bound note that $J_i^2$ is increasing in the incoming $J_{i+1}^2$ and that $B_i=(x+r)^+-x^+$ is increasing in both $x=J_{i+1}^2-A_i^2$ and $r=B_{i+1}+A_i^2-A_i^1\ge0$. Use induction with both reduced at the reset. The upper bound follows by monotonicity of $J_i^2$ alone.

Given $\mathcal F_1$, $B_i^{[k]}$ depends only on $W_i,\ldots,W_k$ and $U_k$ on the fresh weights strictly to the right of $k$. Thus they are conditionally independent. Since $B_i=B_i^{[k]}$ on $U_k>0$,
$$
 \operatorname{Cov}(B_i,U_k\mid\mathcal F_1)=-d_{ik}u_k,\qquad
 d_{ik}=\mathbb E[B_i-B_i^{[k]}\mid\mathcal F_1],\quad
 u_k=\mathbb E[U_k\mid\mathcal F_1] .
 \tag{MR5}
$$
This includes $i=k$. If $J_i^1>J_i^{1,[k]}$, then the original workload recursion remains on the strictly positive branch at every site $i,\dots,k-1$. This forces a horizontal recovering run of length $k-i$ from $(i,0)$. By [01, (M1)](../../results/01-moments/proof.md), conditional Jensen and Hölder,
$$
 \mathbb E d_{ik} u_k\le C e^{-c(k-i+1)^{1/6}}\,.
$$
Since $V[-m,0)$ equals its upper-row sum plus $B_0-B_{-m}$, the exact formula is
$$
 R_1(m,n)=\sum_{k=0}^{n-1} u_k(d_{-m,k}-d_{0,k})\,.
 \tag{MR6}
$$
Summing the preceding bound yields (MR1).

**Step 2. A strict one-row sign for some fixed labels, author proof.** Take sequences of strict supports tending to $1$ and $0$ as in [Theorem 9](scale.md), respectively for $t_0,t_2$. Along them $I_0^0\to W_0$ and $J_0^2\to W_0$ in $L^2$. For example $I_0^0\ge W_0$ and its mean $f(t_0)+(1-t_0)f'(t_0)$ tends to $1/2$. This follows by the supporting-line inequality at $1$ and continuity, since $f'(t_0)<0$ near $1$. Domination by $I_0^1$ upgrades the first-moment convergence. The other assertion follows by symmetry. All comparisons can be made simultaneously on the countable set of labels. Hence $\mathbb E d_{00}u_0$ tends to
$$
 \mathbb E\left[
  \mathbb E((J_1^1-A_0^1)^+\mid\mathcal F_1)
  \mathbb E((A_0^1-J_1^1)^+\mid\mathcal F_1)\right]>0\,.
$$
For the strict inequality use [08, Lemma 3](../../results/08-sign/proof.md) with $q=1$ to give a positive-probability upper-row event with $1/4<A_0^1<3/4$, $A_1^1>M$ and $\mathbb E[(J_2^1)^4\mid\mathcal F_1]\le K$ for fixed $K$ and large $M$. On this event $P(J_2^1\le A_1^1\mid\mathcal F_1)\ge1-K/M^4>1/2$. On that conditional event $J_1^1=W_1$, which is uniform independently of $J_2^1$ and the upper rows. Thus both conditional expectations have positive lower bounds there. Choose fixed labels with positive $\mathbb E d_{00}u_0$. In (MR6) retain that term with its negative sign and use (MR1)'s sum over $d_{-m,k}$ to obtain (MR2).

**Step 3. The long slab, author proof.** For a left horizontal block and a right horizontal block, with strictly more vertical left label, both the covariance and the covariance of their two conditional means given $\mathcal F_T$ are $O(1)$ uniformly in $m,n,T$. The first estimate is [09, (L3)](../../results/09-labels/proof.md). For the second, use two fields with identical weights on rows at least $T$ and independent weights below. Conditional independence below makes the resulting mixed covariance equal to the covariance of conditional means. The proof of [Theorem 4, (MC10)](meeting.md) works in these fields for each pair of unit increments at horizontal separation $k\ge1$. Indeed the two fields retain the individual product laws, are coupled only at identical sites, and resampling opposite sides of the separating line with independent copies yields independent increments. The same fixed-aperture error estimate is uniform in $T$. There are at most $k$ such pairs at separation $k$ in adjacent blocks, so a bound $C k^{-4}$ suffices.

Expand the conditional covariance in $R_T$ by bilinearity. The three terms at distinct labels are $O(1)$ after expectation by the preceding comparison and the law of total covariance. The remaining term is the negative of the average same-label conditional covariance for the middle label. By [05, (B3)](../../results/05-slab/proof.md) it is exactly $k_T(0)-k_T(m)-k_T(n)+k_T(m+n)$. This proves (MR3). Apply (B2) of 05 and (SG1) to obtain (MR4).

For the common phase coupling, the real increments $\widetilde B^a$ differ from their integer counterparts by the same phase difference at fixed endpoints, independently of $a$, by [the idle report, (IS2)](../idle/stabilization.md). Thus both discrepancies equal differences of the real increments. For each single label the sigma field of upper phases equals that of the upper real weights and one independent uniform phase as in [the idle report, obstruction, Step 2](../idle/obstruction.md). Indeed all upper real weights are minima of the two real increments, each determined by the upper phases, and all upper phases are recovered from their common anchor by cocycle differences on those rows. The anchor is independent of the full real field in the construction of (IS2). The single-label average conditional covariance in 05 is therefore unchanged. The two-field comparison for distinct labels works with identical upper phases and independent lower phases. The replacement of phases on the opposite sides of a line uses the finite integer paths of [the idle report, proof of (IM4)](../idle/mixed.md), extended as follows. For a finite change not containing either start, a height comparison to a level above the changed sites uses an unchanged suffix-height field. The score of a path avoiding the changed sites is unaltered, since even the edge indicators depend only on the labels at their endpoints. A change in either maximizing height requires that the old or new chosen path hit the changed set. Both chosen paths have the real recovering-path law. Exhaustion of a half-plane by finite sets uses the same $L^2$ approximation as in (MC10). This proves the required mixed bound and completes (MR3) and (MR4) for the common phase coupling.

## Further bounds on the long-slab term

**Proposition 11.** Author proof pending the lead's check. For the fixed labels of Theorem 10, if $v(n)=\operatorname{Var}B^1(0,ne_1)\le C_0n$ for every $n\ge1$, then for all sufficiently large $T$,
$$
 k_T(0)\ge c T^{1/3}\log^{-5/3}(2T)\,.
 \tag{MR7}
$$
If in addition $\liminf_{n\to\infty}\mathbb E|\overline B^1(0,ne_1)|/\sqrt n>0$, then
$$
 k_T(0)\ge c T^{1/2}\log^{-2}(2T)\,.
 \tag{MR8}
$$
The extra first-moment condition follows from a nondegenerate Brownian limit by testing against the bounded continuous function $x\mapsto\min(1,|x|)$. The linear upper bound is an additional assumption in both results. The bounds transfer to $r_T(m,n)$ for both couplings, uniformly over the lengths in (MR4).

**Step 1. The lower bound from the width of a path, author proof.** Under $v(n)\le C_0 n$ use $Y,D$ of [Theorem 2, (MC2) to (MC4)](contact.md) for height $j$. By (MC4), $D\le C\sqrt Y\log^{5/2}(2j)$, so $D=o(j)$ by (MC2). Under the lower quadratic bound at $t_*$, the tilted comparison [AD4](../diffusivity/REPORT.md) gives $Y\le C\sqrt{jD}$. Combining yields
$$
 \mathbb E|K_j-\rho j|\le Y\le C j^{2/3}\log^{5/3}(2j)\,,
$$
where $K_j$ is the first entrance to row $j$ and $\rho=t_* /(1-t_*)$. Take a window of sites in the rows $T/3\le j\le2T/3$ satisfying $|i-\rho j|\le C_1 T^{2/3}\log^{5/3}(2T)$. By Markov's inequality the expected number of first entrances there is at least $T/5$ for large $C_1,T$. A fixed positive fraction in expectation have $\phi(\omega_z)=\omega_z(1-\omega_z)\ge\eta$ for small fixed $\eta>0$ by the path and subset count of [04, Step 4](../../results/04-spread/proof.md), with the length bound from [05, (B6)](../../results/05-slab/proof.md). The test $X=\sum_z(2\omega_z-1)$ over this window has conditional mean zero given $\mathcal F_T$ and variance at most $C T^{5/3}\log^{5/3}(2T)$. The one-site derivative test of [05](../../results/05-slab/proof.md) gives $\mathbb E[D_T(0)X]\ge c_2 T$ for the centered vertical residual $D_T(0)$ there. This follows by integration by parts since the only derivative of the vertical difference on those rows is the visit indicator from zero. Cauchy–Schwarz proves (MR7).

**Step 2. A dyadic estimate at linear variance, author proof.** Use two independent upper fields sharing the slab below row $T$ as in [07, Theorem 2](../../results/07-variation/proof.md), and let $I_0,I_0'$ denote their first horizontal increments at the middle label. Write $p_T$ for the probability of distinct first entrances to row $T$ from zero and $e_1$ in one field. The disjoint intervals of (O7) give
$$
 \mathbb E|I_0-I_0'|\le C\sqrt{p_T}\log(2/p_T)\,.
 \tag{MR9}
$$
Indeed take $M$ consecutive bottom increments, clip the selected columns at $M$ and discard empty intervals. As in 07, the expected clipping cost is bounded independently of $M$ for fixed $T$ by the entrance tails of [05](../../results/05-slab/proof.md) and Cauchy–Schwarz. Decompose each remaining interval into maximal aligned dyadic intervals. Here maximal means maximal among the dyadic intervals contained in that selected interval. There are at most two of each length per selected interval. The pieces are all disjoint. For each power of two $l\le M$ the expected number used is bounded by $\min(M/l,4+4Mp_T)$ by (O8). The squared cost of a deterministic dyadic piece has expectation $2v(l)\le2 C_0 l$ by independence of the upper profiles. Cauchy–Schwarz over pieces and randomness therefore bounds the expected cost at this length divided by $M$ by
$$
 C\min(l^{-1/2},(p_T+1/M)^{1/2})\,.
$$
Sum this estimate over dyadic lengths and let $M\to\infty$ to get (MR9). Decomposition of each selected interval before summing the costs avoids an extra logarithm in the maximal estimate at the endpoint $\beta=1$ of (O4).

By [11, (BA14)](../../results/11-basins/occupancy.md), $p_T\le C T^{-1/2}$ here. Indeed failure of a common entrance requires distinct positions of the translated antidiagonal pair $e_2,e_1$ after $T-1$ steps, by the same inclusion as in [07, Step 2](../../results/07-variation/proof.md). The second environment is independent of the original upper rows, so (MR9) gives
$$
 \mathbb E\left|\mathbb E[\overline B^1(0,ne_1)\mid\mathcal F_T]\right|
 \le C n T^{-1/4}\log(2T)\,.
$$
The residual in this decomposition has squared norm $2(k_T(0)-k_T(n))\le2k_T(0)$ by [05, Step 5 and (B1)](../../results/05-slab/proof.md). Under the additional assumption, take $n=\lfloor a\sqrt T/\log^2(2T)\rfloor$ with fixed small $a>0$. The right side of the preceding bound is at most half the lower bound for $\mathbb E|\overline B^1(0,ne_1)|$ for sufficiently small $a$ and large $T$. This proves (MR8).
