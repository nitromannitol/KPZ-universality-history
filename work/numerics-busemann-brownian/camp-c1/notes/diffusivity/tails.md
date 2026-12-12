# Profile tails and relative widths

Use i.i.d. uniform weights, one fixed horizontal mean $a$, and [21, (WC1)](../../results/21-counts/growth.md), so $c n^\alpha\le\mathbb E|S_n|\le C n^\alpha$, $0<\alpha<1$. Use $A_m,w_m,R_i^m,U_i^m,j_m$ from [19](../../results/19-tilts/basic.md). Write $\rho$ for a contact ratio. All conclusions are conditional author claims pending review.

**Proposition 1.** For each $F>0$ there is $p_F>0$ such that for both signs and all sufficiently large $n$,
$$
 \mathbb P\{\pm S_n\ge F n^\alpha\}\ge p_F .
 \tag{DPr1}
$$
In particular the normalized increments of every subsequential process limit have unbounded support in both directions. Moreover for every sufficiently large $m$ one has
$$
 \mathbb E U_0^m\le-c A_m .
 \tag{DPr2}
$$

**Proposition 2.** The relative width upper bound of [the direction helper, (DJ2)](../direction/energy.md) follows using Proposition 1, 19–21 and the convexity argument of that helper. Namely for some $\nu>0$,
$$
 w_N/w_m\le C(N/m)^{1-\nu},\qquad N\ge m\ge1.
 \tag{DPr3}
$$
This is an alternate verification of the conditional upper bound. It avoids the record heights and the separation lemma used in that proof.

## Proof of Proposition 1

By (WC2), $A_m\asymp w_m^\alpha$ and $w_m\to\infty$. Fix $F\ge1$, increasing if necessary, and choose $R$ sufficiently large depending on $F$. For large $n$ choose the first dyadic $m$ with $W=w_m\ge n/R$, so
$$
 n/R\le W\le C n/R,\qquad A=A_m\asymp (n/R)^\alpha.
$$
Consider starts $i=0,n$ and centered rewards through the first $m$ rows. With $P(y)=B_a((y,m),(j_m,m))+a(y-j_m)$, the two heights $\max_y(R_i^m(y)+P(y))$ have difference $S_n$, by recovery and additivity. The profile $P$ is independent of the lower slab.

For an arbitrary designated low start and the other high start, require the following events inside the slab.
1. Every path from the low start with transverse displacement at most $n/4$ has reward at most $-C_1 F n^\alpha$. Here displacement is the maximum over counted vertices of $|x-i-\rho r|$. This event has probability at least $p(F,R,C_1)>0$ by (WC3) from 21, since the same bound on all paths has this probability.
2. Some path from the high start within that same radius about its own characteristic has reward at least $-C_2 A$. This has probability at least $3/4$ for a fixed $C_2$ and large $R$, by testing $i+j_m$ and applying (TU2). Indeed the negative part of the score at that displacement has expectation at most $e_m+D_m=A$.
3. Every path from the low start of transverse displacement $d>n/4$ has reward at most $-c_3 d A/W$. This has probability at least $7/8$ for a fixed $c_3>0$ and large $R$ by (TU2).

The first and second events use disjoint sets of weights. The first and third are decreasing, so by Harris's inequality the intersection of all three has probability at least $(3/4-1/8)p(F,R,C_1)$. Infinite events are obtained by exhaustion. All choices here apply to either designation of the two starts.

There is a constant $C_4$ such that with probability at least $1/2$ the upper profile satisfies
$$
 |P(y)|\le C_4 n^\alpha (1+|y-j_m|/n)\qquad\text{for every }y.
$$
Use (PF3) of [20](../../results/20-profile/proof.md) under (WC1) on dyadic intervals of radius $2^k n$ about $j_m$ and sum since $\alpha<1$. For a path of displacement $d$ its last column satisfies $|y-j_m|\le n+d+C W$ by (TU1). On the displayed upper event, the high start therefore has height at least $-C_5 n^\alpha$ for fixed $C_5$ independent of large $R,F$. The low start receives height at most $-(C_5+F)n^\alpha$ from paths with $d\le n/4$ by choosing $C_1$ large enough. For $d>n/4$ this same conclusion holds by increasing $R$ depending on $F$, since $d A/W\ge c R^{1-\alpha}(d/n)n^\alpha$. Independence of the upper event proves (DPr1). For any fixed positive limit length use stationarity, moving the discrete ends by at most one site if needed, and the upper bound on the limit superior of probabilities of closed events under convergence in distribution. This gives the support assertion.

Now fix large $m$, write $W=w_m$, and let $Y$ maximize $R_0^m$. Choose two columns at the ends of the cheap interval $\{d:a_m(d)\le2 A_m\}$, and let $Z$ be one of them farthest from $Y$, using deterministic tie choices. With probability at least $1/2$ in the slab,
$$
 (W-1)/2\le |Y-Z|\le C W,\qquad R_0^m(Y)-R_0^m(Z)\le C A_m .
$$
The distance bound uses (TU2) for the optimizing path and (TU1) for $j_m$ inside that interval. For the scores use $\mathbb E|U_0^m|\le A_m$ and $\mathbb E[(R_0^m(d))^-]\le 3 A_m$ at each end. On the displayed event (DPr1) for the independent upper row gives probability at least $p>0$ that $P(Z)-P(Y)\ge (C+1) A_m$, by $A_m\asymp W^\alpha$. Hence the expected improvement of the maximizing height over $U_0^m+P(Y)$ is at least $p A_m/2$. The maximizing height is centered by definition of the stationary cocycle, and $P(Y)$ has mean zero by independence and integrability. For integrability one can use the displacement tail just invoked and $\mathbb E|P(y)|\le C|y-j_m|^\alpha$ at fixed $y$. This proves (DPr2).

## Proof of Proposition 2

We detail the reduction to the deterministic part of the [convexity proof](../direction/energy.md), including its two probabilistic inputs.

Take a sufficiently large fixed power of two $L$, a large dyadic height $m$, and put $s=m/L$, $h=m-s=\theta m$. On any interval $J$ of $\le w_s$ starts let $M=\max_{x\in J}U_x^h$. Prepend $s$ independent rows from a deterministic start chosen so all displacements to $J$ lie in the cheap interval at height $s$. For the maximizing start in $J$ this adds a score with conditional mean at least $-2 A_s$. Thus
$$
 \mathbb E M\le\mathbb E U_0^m+2 A_s\le -c A_m/2
$$
by (DPr2), (WC2), and choice of $L$. The negative part of $M/A_m$ has bounded second moment by comparison with one start and (TU4). The positive tail is exponentially bounded by (TU2) for every $J$ of length at most $d_0 w_m$, taking $d_0$ small enough that this length is $\le w_s$ and $\le w_m$. Here $w_s\ge c_L w_m$ by (WC2). The Taylor remainder bound $e^u-1-u\le u^2 e^{u^+}/2$ proves for fixed positive $\lambda,c_0$
$$
 \mathbb E e^{\lambda M/A_m}\le e^{-c_0}.
$$
This is (DJ3).

For (DJ4), divide the starts at each slab boundary into cells of $w_m$ columns, shifting by $\lfloor\rho h\rfloor$ per slab. By (TU2), the supremum over paths of $R/A_m+c|l-k|$ from cell $k$ to cell $l$ through one slab has uniformly exponentially bounded positive tail, on decreasing $c$ and adding a fixed constant to the bound. In fact the last counted vertex lies in the terminal column, and the cell error in displacement is at most $w_m+1+\rho$. Thus for a small fixed $\tau>0$ the expected exponential of $\tau$ times the supremum of $R/A_m+(c/2)|l-k|$ is at most $C e^{-c\tau|l-k|/2}$. By independence multiply over the $q$ slabs, and sum over all cell lists beginning at cell zero. The result is at most $C_1^q$. Hence except with probability $e^{-q}$ every path from zero scoring at least $-q A_m$ has sum of cell jumps at most $C_2 q$. By (TU1), $|\theta j_m-\lfloor\rho h\rfloor|\le C w_m$. This proves (DJ4).

Apply Steps 2–3 of the convexity proof at every large dyadic height with $r_m=w_m/m$ in $[r,2r]$. Their constants are now fixed independently of $m,r$. For clarity, (DJ6) uses $|j_m/m-j_H/H|\le C r_m$ for $m\le H$ in the selected range, by (TU1) and the common $\rho$. For any finite family one takes a sufficiently large common multiple $T$ of the group lengths so that one path has normalized score at least $-\gamma$ on every tested scale, measured in units of the number of slabs times $A_m$. Indeed the free maximum at height $T$ has first absolute moment $o(T)$ by (TU1) while all the finitely many thresholds are linear in $T$. The argument of (DJ5) forces a positive fraction of groups to deviate from straight interpolation at each scale, and (DJ7) sums a fixed positive gain for $\phi(x)=\sqrt{1+x^2}$ over disjoint mesh ranges. Thus at most $C_3$ dyadic heights can lie in any such relative-width range, adding the finitely many small heights to the constant.

For $m\le k\le N$, (WC2) gives $c r_N\le r_k\le C r_m$. Counting all dyadic $k$ in this interval and dividing $[c r_N,C r_m]$ into ranges of factor two gives $\log(N/m)\le C_4(1+\log(C_5 r_m/r_N))$. This is (DPr3) after adjusting constants. $\square$

