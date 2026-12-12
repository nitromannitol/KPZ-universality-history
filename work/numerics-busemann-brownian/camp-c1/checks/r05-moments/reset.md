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
