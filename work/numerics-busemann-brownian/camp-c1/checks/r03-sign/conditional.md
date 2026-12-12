# The slab contribution under a linear variance bound

Use the uniform law, direction and notation of [the unconditional estimate](REPORT.md). For every positive integer $T$ use $\ell_T=\log(2T)$. In this note assume a finite $C_0$ satisfies
$$
v(n)\leq C_0 n\qquad(n\geq1)\,.
\tag{SC1}
$$
Failure of (SC1) would imply divergence of $v(n)/n$ along a subsequence, one of the negative criteria in [the brief](../../inputs/notes/2026-12-07-supervisor-addendum-primary-goal.md). Whether (SC1) holds is open. All claims below are conditional author claims pending check. Constants may depend on $C_0$, the law and the direction.

**Theorem 2.** Conditional on (SC1). There are $c>0$ and $C,C_1<\infty$ such that for every integer $T\geq1$,
$$
cT^{1/3}\ell_T^{-5/3}\leq k_T(0)\leq C T^{3/4}\ell_T^{1/2}\,.
\tag{SC2}
$$
For every integer $d\geq C_1 T^{3/4}\ell_T^{1/4}$ one has
$$
k_T(d)\leq C\left(T^3\ell_T^2/d^3+\ell_T^2\right)\,.
\tag{SC3}
$$
There are $c_2,C_2>0$ and $T_0<\infty$ such that for every integer $T\geq T_0$ and positive integers $m,n$ with $\min(m,n)\geq C_2 T^{8/9}\ell_T^{11/9}$,
$$
C_T(m,n)\geq C(m,n)+c_2 T^{1/3}\ell_T^{-5/3}\,.
\tag{SC4}
$$

**Corollary 3.** Conditional on (SC1) and the sought estimate [SG3](REPORT.md) for a fixed $0\leq\gamma<1/4$. For every sufficiently small fixed $\epsilon>0$ and all sufficiently large integers $N$, every integer $T$ with $N^{3\gamma+\epsilon}\leq T\leq N^{9/8-\epsilon}$ satisfies
$$
C_T(N,N)\geq \tfrac12 c_2 T^{1/3}\ell_T^{-5/3}\,.
\tag{SC5}
$$

The lower bound uses the mean displacement estimate from [the checked diffusivity note, (AD4) and (AD5)](../../checks/helper-01/diffusivity.md), as recorded in [the author's check](../../checks/helper-01/README.md). The upper bound uses the quadratic deficit and the tube restriction argument of [03, Step 3](../../results/03-exits/proof.md) with a separate exceptional event for the top profile. The inputs to [Theorem 1](REPORT.md) remain at the stated scope.

## Proof of Theorem 2

**Step 1. Lower bound, proved under (SC1).** Let $K_j$ denote the first column of the recovering path on row $j$. In the notation of [the diffusivity note, Proposition 1](../../checks/helper-01/diffusivity.md), the estimate (AD5) gives $D\leq C\sqrt Y\ell_j^{5/2}$ for the slab of height $j$ and $Y\geq1+\mathbb E|K_j-\rho j|$. Here $Y=O(j)$ by (B6) of [05](../../results/05-slab/proof.md) for $K_j$ and the exponential tail of the ordinary exit $J$ above a fixed multiple of $j$ in [03, Step 1](../../results/03-exits/proof.md). Thus $D\leq j$ for all large $j$. Applying (AD4) with the quadratic deficit then gives $Y\leq C\sqrt{jD}$ and hence
$$
\mathbb E|K_j-\rho j|\leq C j^{2/3}\ell_j^{5/3}\,.
$$
For the horizontal coordinate of the path at level $r$, take $j=\lfloor(1-t)r\rfloor$ and compare with level $K_j+j$ as in [Theorem 1, Step 5](REPORT.md). This bounds $\mathbb E|(P_r)_1-tr|$ by $C r^{2/3}\ell_r^{5/3}$. For $s=\lfloor T/2\rfloor$ and $w=C_3 T^{2/3}\ell_T^{5/3}$, Markov's inequality with $C_3$ sufficiently large gives (SG9) there. Thus (SG8) and the projection bound of that step give the lower bound in (SC2) for all large $T$. At bounded $T$ use $k_T(0)\geq1/12$ by [05, Step 4](../../results/05-slab/proof.md).

**Step 2. The exceptional upper profiles, proved under (SC1).** Write $k_0=\lfloor\rho T\rfloor$, $b=\min(d,T)$ and
$$
Q_x(k)=B((x+k_0,T),(x+k,T))-\mu_1(k-k_0)\,.
$$
It suffices to consider large $T$ with $b\geq C_1 T^{3/4}\ell_T^{1/4}$. Fix a sufficiently large $B_1>2\rho+2$ and a sufficiently small $a>0$ as chosen below. For each of the two starts $x=0,d$ require
$$
\begin{aligned}
|Q_x(k)|&\leq a\big(b^2+(k-\rho T)^2\big)/T &&(0\leq k\leq B_1 T),\\
|Q_x(k)|&\leq a k &&(k>B_1 T)\,.
\end{aligned}
\tag{SC6}
$$
Let $E$ be the event that at least one requirement fails. It is measurable in $\mathcal F_T$. By the dyadic maximal bound in [the diffusivity note, Step 2](../../checks/helper-01/diffusivity.md) under (SC1),
$$
\mathbb E\max_{|k-k_0|\leq l}|Q_x(k)|^2\leq C l\log^2(2l)\qquad(l\geq1)\,.
$$
For the first requirement test first $|k-\rho T|\leq b$, then each annulus $u<|k-\rho T|\leq2u$ with $u=2^i b$ and $i\geq0$. The first probability and each annulus probability are at most $C T^2\ell_T^2/u^3$, taking $u=b$ in the first case, since the nonempty annuli have $u\leq C T$. For the second requirement use annuli $u<k\leq2u$ with $u=2^iB_1 T$, at cost $C\log^2(2u)/u$. Summing gives
$$
\mathbb P(E)\leq C\left(T^2\ell_T^2/b^3+\ell_T^2/T\right)\,.
\tag{SC7}
$$

**Step 3. Disjoint restricted maxima, proved under (SC1).** For a start $x$ and terminal displacement $k$ write $R_x(k)$ for the centered reward of [03, Step 1](../../results/03-exits/proof.md), with its last vertical step forced. Centering subtracts $\mu_1 k+\mu_2 T$. The maximum of $R_x(k)-Q_x(k)$ over $k\geq0$ has residual $D_T(x)$ on centering given $\mathcal F_T$, by (E6) of that note and additivity.

We claim that on $E^c$ each maximum agrees with its restriction to $|z_1-x-\rho z_2|\leq b/3$ at all counted slab vertices $z$, apart from an event of probability at most $C T^{-24}$. At either start, with this probability of error, all ordinary passage values between comparable vertices in $[x,x+B_1 T]\times[0,T]$ are within $h=C_4\sqrt{T\ell_T}$ of their shapes. This follows from [01, (M3)](../../results/01-moments/proof.md) by choosing $C_4$ large and summing over $O(T^4)$ pairs. At the anchor $k_0$, the centered reward is at least $-h-C$ by the lower comparison in the proof of (SG7), and $Q_x(k_0)=0$. For $k>B_1 T$ the exponential estimate of [03, Step 1](../../results/03-exits/proof.md) gives $R_x(k)\leq-c_3 k$ except on an event of probability at most $Ce^{-cT}$ after summation, provided $B_1$ is chosen large enough. Taking $a<c_3/2$ rules out all these displacements on $E^c$.

For $k\leq B_1 T$ the centered reward of every path is at most
$$
h-c_4(k-\rho T)^2/T
$$
by [03, (E4)](../../results/03-exits/proof.md), where $c_4>0$ depends on $B_1$ and the direction. If the path visits a counted vertex outside the tube, then splitting there and applying (E4) to the first segment and the supporting plane to the second gives another upper bound $2h-c_4 b^2/(9T)$. Both inequalities hold with $c_4$ equal to the coefficient of (E4) divided by $1+B_1$. Average the two bounds and take $a<c_4/36$ in (SC6). This leaves the upper bound $2h-c_4 b^2/(36T)$ for that path after subtraction of $Q_x(k)$. For $C_1$ large this is strictly below the benchmark, proving the claim.

The two restricted maxima are independent given $\mathcal F_T$ since their counted vertices lie in disjoint tubes. Both the full and restricted maximum at a start have fourth norms at most $CT$. For the full one use (E6) and the unit moments of 01. For the restriction use the same upper bound and the lower bound $-CT$ from a staircase to $k_0$ staying within $2+\rho$ of the ray, as in 03, Step 3. Thus on $E^c$ the fourth norm bound and the error probability imply a second norm of the difference multiplied by $\mathbf1_{E^c}$ of at most $CT\cdot T^{-6}$. Conditional centering commutes with $\mathbf1_{E^c}$ and contracts the second norm. It follows by Cauchy–Schwarz that
$$
\left|\mathbb E[\mathbf1_{E^c}D_T(0)D_T(d)]\right|\leq C T^{-4}\,.
$$

**Step 4. Variance on the exceptional event, proved under (SC1).** For every sufficiently large fixed $C_5$,
$$
\mathbb E[K_T\mathbf1_{\{K_T>C_5 T\}}]\leq C\ell_T\,.
\tag{SC8}
$$
Indeed, on $K_T\geq u\geq C_5 T$ the path traverses $(u,y)$ for some $y<T$. As in the proof of [05, (B8)](../../results/05-slab/proof.md), except with probability $C e^{-cu}$ we then have $B(0,ue_1)\leq(1/2+\delta)u$ with a fixed $0<\delta<\mu_1-1/2$. Chebyshev's inequality under (SC1) gives probability at most $C/u$. Sum up to $T^2$, including the boundary term at $C_5 T$, and use (B7) there beyond $T^2$ to obtain (SC8).

The conditional variance at start $x$ is at most $T+\mathbb E[K_T^x\mid\mathcal F_T]$ by the gradient argument in [05, Step 3](../../results/05-slab/proof.md), where $K_T^x$ is the entrance displacement from $x$. To use the bound on $E$, multiply the conditional inequality for the restricted displacements of that step by $\mathbf1_E$ and take the same second norm limit. Using (SC8) for each start gives
$$
\big|\mathbb E[\mathbf1_E D_T(0)D_T(d)]\big|\leq C(T\mathbb P(E)+\ell_T)\,.
$$
Together with (SC7) and Step 3 this proves (SC3), since $b=\min(d,T)$.

By [05, Step 5](../../results/05-slab/proof.md) we have $2(k_T(0)-k_T(d))\leq v(d)$. Taking $d=\lceil T^{3/4}\ell_T^{1/2}\rceil$ in (SC3), valid for large $T$, gives the upper bound in (SC2) by (SC1). The upper bounds in (SC3) at the two separations of (SC4) sum to at most $\tfrac12 k_T(0)$ by (SC2) for $C_2$ sufficiently large, then $T$ sufficiently large. Apply (B3) of 05 with $k_T(m+n)\geq0$ to obtain (SC4).

## Proof of Corollary 3

Conditional on (SC1) and (SG3). The upper restriction on $T$ gives $N\geq C_2 T^{8/9}\ell_T^{11/9}$ for all sufficiently large $N$. The lower restriction gives $A(2N)^\gamma=o(T^{1/3}\ell_T^{-5/3})$ uniformly in that range, which is nonempty for sufficiently small $\epsilon$. Substitute in (SC4).

## What remains

Open. The conclusion (SC5) is a necessary sign under the two hypotheses. It does not establish (SG3). In particular, (SC1) and the slab bounds alone do not estimate the discrepancy $C_T(m,n)-k_T(0)$ in the regime of (SC4).
