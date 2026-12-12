# Restricting the coalescence event in the period comparison

This note uses the setting of [12, Theorem 1](../../results/12-period/proof.md), including (PM1). The proof follows that comparison but also tests a translated start aligned with the terminal of a whole interval of coalescing paths. Once the interval is long enough, its coalescence forces a large normalized period discrepancy at the bottom. All claims have author status.

**Proposition 11.** Proved at author level. For every $t,\kappa$ as in (PM1) there is $c=c(t,\kappa)>0$ such that for all positive integers $N$,
$$
 v(N)\geq c\,N^{9/19}(\log(2N))^{-1/19}\,.
 \tag{IPM1}
$$

## Proof

**Step 1. Scales, proved.** Use the notation of [12, Steps 1 and 2](../../results/12-period/proof.md), with
$$
 \ell=\log(2N),\qquad V=\delta N^{9/19}\ell^{-1/19},
 \quad T=\lfloor NV\rfloor,\quad D=(NV)^{1/3},\quad
 W=C_2\sqrt{h\ell}\,.
$$
Here $0<\delta<1$ is a fixed small number. We work at sufficiently large $N$ and assume $v(N)\leq V$. All constants below are independent of $\delta$, but thresholds on $N$ may depend on it. Take integer $h$ between fixed positive multiples of $T$, namely $(1-t)T/2$ and $2T$. Thus $N\leq h\leq 2N^2$ and $D\le W<N$ for large $N$. Define
$$
 p_0=\left\lceil C_5\sqrt{hW}/N\right\rceil,\qquad
 y_0=1+\mathbb E|K(0)-\rho h|/N,\qquad
 L_1=D p_0^{1/3} y_0^{2/3}\,,
 \tag{IPM2}
$$
where $C_5$ will be a suitable fixed large number. Then $p_0\to\infty$ and $p_0N=o(h)$. The proof of (PM3) is unchanged. It uses $D\geq N^{1/3}$, $D\leq N$ and $V\ell\leq C D^2$, all valid here. In particular the bottom row has a variable
$$
 Z=\max_{0\leq a<N}\sup_{p\in\mathbb Z\setminus\{0\}}
 \frac{|F_a-F_{a+pN}|}{|p|},\qquad
 \mathbb P(Z>u)\leq C(D/u)^3\quad(0<u\leq N),\qquad \|Z\|_2\leq CD\,,
$$
where $F_x=\max_{y\geq x}(R_x(y)+H(y))$ is the stationary centered height in 12. The identity of the differences with centered bottom increments follows by additivity. The analogous estimates hold on the top.

**Step 2. A common terminal forces an atypical period, proved.** Let $I\subseteq[-N,N]$ be an interval of integer starts, including the singleton case. Let $\mathcal C_p$ be the event in [12, Step 3](../../results/12-period/proof.md) that for some $x\in I$ the stationary paths from $x,x+pN$ intersect in the slab up to first entrance to its top. We prove
$$
 \mathbb P(\mathcal C_{p_0})\leq C(p_0D/W)^3+C N^{-30}\,.
 \tag{IPM3}
$$
By monotonicity in the start and uniqueness of continuation, this event implies $K(z)=y$ for all integers $N\leq z\leq (p_0-1)N$, with $y=K(N)$. Fix a large $C_6$ so that $y\leq C_6h$ except with probability $O(N^{-30})$ by [09, (L1)](../../results/09-labels/proof.md), as in [12, Step 4](../../results/12-period/proof.md). In fact $K(N)-N$ has the law of $K(0)$. On the common-terminal event $y\geq(p_0-1)N$.

Let $k_0=\lfloor\rho h\rfloor$, $x'=y-k_0$. Choose an integer $x\in[N,(p_0-1)N]$ congruent to $x'$ modulo $N$ such that $|x-x'|\geq p_0N/4$. Indeed for large $p_0$ the first and last starts with this residue are at least $(p_0-4)N$ apart. Write $r=|x-x'|$. Both $x$ and $x'$ can start paths ending at $y$. We have
$$
 F_x=R_x(y)+H(y),\quad F_{x'}\geq R_{x'}(y)+H(y),\qquad
 F_{x'}-F_x\leq C(r/N) Z\,.
 \tag{IPM4}
$$
For the last inequality use as base the common residue in $[0,N)$ and apply the period bound twice. The two period indices have sum of absolute values at most $2p_0+r/N\leq9r/N$.

For every $z\leq y$ with $0\leq y\leq C_6h$ and $-k_0\leq z\leq y$, the ordinary score $R_z(y)$ is within $W$ of
$$
 g(y-z,h-1)-\mu_1(y-z)-\mu_2h
$$
simultaneously, except with probability $O(N^{-30})$, by [01, (M3)](../../results/01-moments/proof.md) and the bounded final weight. There are $O(h^2)$ deterministic pairs, all with path lengths at most a fixed multiple of $h$. Choose $C_2$ sufficiently large for this and the cutoff of 12. For $z=x'$ the deterministic expression is bounded in absolute value by a constant by local Lipschitz continuity of $g$ near $(\rho,1)$ and equality to the support there. For $z=x$ use (PM1) and homogeneity. With $a=y-x$ we have
$$
 \mu_1 a+\mu_2(h-1)-g(a,h-1)
 \geq \kappa(1-t)^2\frac{(a-\rho(h-1))^2}{a+h-1}\geq c r^2/h\,,
$$
because $|a-k_0|=r$ and $0\leq a\leq C_6h$. Thus $R_{x'}(y)-R_x(y)\geq c r^2/h-2W-C$. Taking $C_5$ large enough absorbs $2W+C$ into half of the first term, by $r\geq p_0N/4$. With (IPM4) this forces
$$
 Z\geq c' r N/h\geq c''p_0N^2/h\,.
$$
The last threshold is at most $N$ for all sufficiently large $N$ since $p_0N=o(h)$. Applying (PM3) gives the upper bound $C(Dh/(p_0N^2))^3+C N^{-30}$ for the coalescence probability. Since $p_0^2N^2\geq C_5^2 hW$ this proves (IPM3).

**Step 3. The median comparison, proved.** For the conditional medians $q_x$, their largest value $q$ in $I$, its selected start $x_*$ and $M_I=\max_{x\in I}F_x$, [12, Step 3](../../results/12-period/proof.md) proves for every $p\geq4$ and $0<u\leq W$ that
$$
 \mathbb P(M_I>q+u)+\mathbb P(F_{x_*}<q-u)
 \leq C\{(pD/u)^3+\mathbb P(\mathcal C_p)\}\,.
$$
This is the estimate of that step before inserting the bound by $y_0/p$ for coalescence. In particular, for $D\leq u\leq W$ the choice in (PM6) gives $C(D y_0/u)^{3/4}$. The choice $p=p_0$ with (IPM3) also gives $C(p_0D/u)^3+C N^{-30}$. Integrate the minimum. More explicitly, with $u_0=D p_0^{4/3} y_0^{-1/3}$, the integral from zero to $u_0$ of $C(D y_0/u)^{3/4}$ and the integral from $u_0$ to infinity of $C(p_0D/u)^3$ are each at most $C L_1$. Below $D$ the trivial bound costs $2D\leq 2L_1$, and $W N^{-30}=o(1)$. The part above $W$ is $o(1)$ by [12, Step 4](../../results/12-period/proof.md), which uses $N\leq h\leq 2N^2$ and (L1). Thus the estimate (PM4) holds with $L_1$ in place of $L_0$.

**Step 4. Closing the displacement estimate, proved.** [12, Step 5](../../results/12-period/proof.md) uses (PM4) for the singleton and the two length-$N$ intervals, (PM3) for the top and the cutoff from (L1). Therefore (PM7) through (PM9) hold with $L_1$ in place of $L_0$ and $E_1=L_1+D+D^2 d_0/N^2$ in place of $E_0$, where $d_0=\lceil C_3h\rceil$. In particular the displacement $A=K(x_*)-x_*-\rho h$ in each of those two intervals satisfies
$$
 \mathbb E|A|\leq C(\sqrt{h E_1}+E_1),\quad
 y_0\leq 2+C(\sqrt{h E_1}+E_1)/N\,.
$$
The second inequality follows by the same monotonicity as in Step 6 of 12. From (IPM2),
$$
 \frac{hL_1}{N^2}\leq C (NV)^{19/12} \ell^{1/12} N^{-7/3} y_0^{2/3}
 = C\delta^{19/12} y_0^{2/3},\qquad
 \frac{hD}{N^2}=o(1),\quad \frac{hD^2d_0}{N^4}=o(1)\,.
$$
Here $(NV)^{4/3}N^{-2}$ has power $-2/57$ of $N$. It follows for large $N$ that $hE_1/N^2\leq C\delta^{19/12}y_0^{2/3}$, since $y_0\geq1$. As $h\geq N$, the preceding bound on $y_0$ then bounds it by a constant independent of $\delta$, and $\mathbb E|A|\leq C\delta^{19/24}N$. The argument for (PM10) and [12, Step 7](../../results/12-period/proof.md) now applies with $\delta^{19/24}$ for the small factor. It gives $v(N)\geq c T/N\geq c' V$ for a sufficiently small fixed $\delta$. If $v(N)>V$ this last conclusion holds as well, and the bounded remaining lengths have positive variance by the initial weight as in 12. This proves (IPM1).

## What remains

This improves an all-length lower estimate. It does not compare the three variances in the adjacent covariance or establish a Brownian limit.
