# A gain for ordinary terminal scores

Let the law and direction be as in [15, (AT1)](../15-all-lengths/proof.md), with weights uniform on $[0,1]$. Use its notation $R_i^m(y)$, $U_0^m$, $a_m,e_m,j_m,w_m,D_m,A_m$. In particular $U_0^m$ is the maximum centered reward to first entrance on row $m$ from zero, $D_m=\mathbb E|U_0^m|$ and $A_m=D_m+e_m$ with $e_m=\min_{j\ge0}(-\mathbb E R_0^m(j))$. Denote by $J$ the optimizing terminal column of $U_0^m$. It is unique almost surely by continuity.

**Theorem 1.** Proved, author claim. There exist $c,C>0$ and $\gamma>0$ depending only on the law and direction such that for every $m\ge1$, every bounded real interval $I$ and every finite set $W$ of integer columns,
$$
 P\{U_0^m\in I,\ J\in W\}
 \le C |I|\sqrt{|W|/m^{1+\gamma}}+C e^{-c m^{1/10}},
\tag{OT1}
$$
where $|I|$ denotes length and $|W|$ cardinality. In particular
$$
 D_m^2 w_m\ge c m^{1+\gamma},\qquad
 A_m\ge c m^{1/5+2\gamma/5}.
\tag{OT2}
$$
Also
$$
 \inf_{y\in\mathbb R}\mathbb E|U_0^m-y|
 \ge c m^{1/4+\gamma/2}D_m^{-1/4},
 \qquad D_m\ge c m^{1/5+2\gamma/5}.
\tag{OT3}
$$

This proof inserts [the rare event (ET2)](tests.md) into the terminal score of [15, (AT29)](../15-all-lengths/proof.md). On the selected path the event holds at a positive fraction of entrances. In the second moment of the score it costs its full product probability, even after imposing the terminal mark.

## Proof

**Step 1. The path meets the hypotheses of (ET2), proved.** Let $T=\lfloor m/8\rfloor$, taking $m$ large. Beyond a fixed multiple $C_1m$ the probability of $J$ has an exponential tail by the far linear shape deficit and [01, (M3)](../01-moments/proof.md), as in [03, Step 1](../03-exits/proof.md). Increase $C_1$ below as needed. Except on probability $C e^{-c m^{1/3}}$, every ordinary centered score between two comparable sites of $[0,C_1m]\times[0,m]$, omitting the last site, is at most $T^{2/3}/4$. Indeed the supporting plane dominates the shape, and the concentration bound of (M3) permits a union over these polynomially many pairs. Also $U_0^m\ge -T^{2/3}/4$ outside the same type of error. Test the column $\lfloor\rho m\rfloor$ with $\rho=t/(1-t)$, using (M3) at height $m-1$ and the included last weight. Its shape differs from the supporting plane at this column and height $m$ by $O(1)$ by local Lipschitz continuity and homogeneity.

Let $\pi$ be the optimal path through its first entrance at $(J,m)$. A prefix to first entrance in any earlier row and its complementary suffix both have centered scores bounded above as just shown. Since their sum is $U_0^m$, both are also bounded below by $-T^{2/3}/2$. Moreover $K_{6T}\le J\le C_1m\le T^2$ on the good event for large $m$. This verifies (ET1). Apply (ET2) to obtain at least $c_*T$ marked first entrances among rows $T,\ldots,2T-1$ outside an event of probability $C e^{-c m^{1/10}}$.

Write $\phi(u)=u(1-u)$. For some fixed $\epsilon>0$ fewer than $c_*T/2$ of these entrances have $\phi(\omega_z)<\epsilon$ except on a further exponentially small event. Indeed extend the path to a fixed number $n=\lceil(C_1+2)m\rceil$ of vertices. The chance of any such path with at least $c_*T/2$ bad vertices is at most $4^n(4\epsilon)^{c_*T/2}$ by counting paths and subsets, using independence of the visited weights on each deterministic path. Choose $\epsilon$ small.

**Step 2. The score, proved.** For a site $z=(i,r)$ with $T\le r<2T$ let $\kappa_z$ be the terminal column of its own ordinary maximizing path to first entrance in row $m$ with the same centering. On the finite rectangle where also $0\le i\le C_1m$, put
$$
 X=\sum_z(2\omega_z-1)\mathbf1_{E_T}(\theta_z\omega)\mathbf1_{\{\kappa_z\in W\}} .
$$
Both marks use only later rows or sites strictly to the right in the same row. In fact $E_T$ uses only higher rows, and every candidate for $\kappa_z$ includes the same first weight. Consequently the terms are centered and orthogonal by conditioning at the earlier of two sites in increasing row and then increasing column order. For every fixed $r$ in the range,
$$
 \sum_{i\in\mathbb Z}P\{\theta_{(i,r)}\omega\in E_T,\ \kappa_{(i,r)}\in W\}
 =\sum_{i\in\mathbb Z}P\{\theta_{(0,r)}\omega\in E_T,\ i+\kappa_{(0,r)}\in W\}
 = |W| P(E_T)
$$
by translation and counting. In particular $\mathbb E X^2\le T |W| T^{-\gamma_*}/3$.

Take $\psi(u)=\int_{-\infty}^u\mathbf1_I(s)\,ds$. Integration by parts at each tested weight gives
$$
 \mathbb E[\psi(U_0^m)X]=\mathbb E\left[
  \mathbf1_{\{U_0^m\in I,\ J\in W\}}\!
  \sum_{z\in\pi\ {\rm tested}}\phi(\omega_z)\mathbf1_{E_T}(\theta_z\omega)\right].
$$
As in (AT29), the derivative of the optimized reward is the visit indicator almost everywhere since the maximum as a function of the weight is the larger of an affine function of slope one and a constant, with a missing class allowed. This remains so for the unbounded set of terminal choices, since the supremum is finite almost surely and varying a single weight costs at most one. The marks do not change in the integration. On each visit $\kappa_z=J$ by optimality of the suffix. This proves the identity because $-\phi'(u)=2u-1$ and $\phi$ vanishes at both endpoints.

By Step 1 the sum on the right is at least $\epsilon c_*T/2$ outside an event of probability $C e^{-c m^{1/10}}$. Use $0\le\psi\le |I|$ and Cauchy–Schwarz on the left to obtain (OT1) with $\gamma=\min(\gamma_*,1/10)$ and adjusted constants.

**Step 3. Consequences, proved.** With probability at least $3/4$ one has $|J-j_m|\le C w_m$ by (AT3), applied after removing the event $U_0^m<-8D_m$. Taking also $|U_0^m|\le4D_m$ leaves probability at least $1/2$. Therefore (OT1) gives the first part of (OT2), and the second follows from $D_m\le A_m$ and $w_m\le C\sqrt{m A_m}$ in (AT4).

For (OT3) we use the sharper location bound $\mathbb E|J-\rho m|\le C\sqrt{mD_m}$. Here are details. For small $\lambda>0$ put
$$
 U_\pm=\max_{j\ge0}\{R_0^m(j)\pm\lambda(j-\rho m)\}.
$$
The optimizing displacements have exponential tails beyond a multiple of $m$ by the same far linear deficit used in Step 1. For either optimizing displacement $J'$ we have
$$
 \mathbb E R_0^m(J')\le -c\,\frac{(\mathbb E J'-\rho m)^2}{\mathbb E J'+m}
$$
by [03, (E5)](../03-exits/proof.md) and (AT1). Adding the linear tilt and completing the square for $\mathbb E J'\le C' m$, with the expression nonpositive above $C'm$ for large $C'$ and small $\lambda$, gives $\mathbb E U_\pm\le C m\lambda^2$. Testing $J$ in both maxima shows $U_++U_-\ge 2U_0^m$. Hence $\mathbb E|U_++U_-|\le C(m\lambda^2+D_m)$. By Harris's inequality, either tilted maximum has nonnegative covariance with the sign of the other centered at its mean. Thus
$$
 \mathbb E|U_\pm-\mathbb E U_\pm|
 \le\operatorname{Cov}(U_++U_-,\operatorname{sgn}(U_\pm-\mathbb E U_\pm))
 \le 2\mathbb E|U_++U_-|.
$$
Now $\lambda |J-\rho m|\le \max(U_+,U_-)-U_0^m$. Taking $\lambda$ a small fixed multiple of $\sqrt{D_m/m}$, bounded by the upper bound in (AT4), proves the location estimate.

For any $y$ set $d_y=\mathbb E|U_0^m-y|$. By Markov, with probability at least $1/2$ we have $|U_0^m-y|\le4d_y$ and $|J-\rho m|\le C\sqrt{m D_m}$. Using (OT1) gives the first inequality of (OT3). Taking $y=0$ and rearranging yields the second. At the finitely many bounded heights both assertions follow after adjusting constants by $d_y\ge1/4$, using the independent initial uniform weight.
