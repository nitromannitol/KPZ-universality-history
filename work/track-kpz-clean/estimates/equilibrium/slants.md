# A single plane experiment using only a lower bound on the bending of the growth rate

I use the setting of the [lattice criterion](lattice.md) through the stationary construction. The next version drops its upper bound on $G$. It applies in particular to [B's bounded vertex and edge polymer](../polymer/energies.md) and tests only one slope in that application.

**Theorem, conditional on the indicated parts of the common draft.** Consider the finite range lattice setting and (LA1). Assume the stationary spatial estimates and unit moments in Theorem 1.1 of [the common draft](../../manuscript/unified/unified.tex) on an open interval about $d$. Alternatively construct them by (LA2), with its averaged version allowed when $J=\{-1,0\}$. Require $J=\{-1,0\}$ or uniform unit spatial moments of the nonstationary plane at $d$ at all deterministic times. Suppose for some $p>1$, $c>0$,
$$
 G_q(r)=\tfrac12[b(q+r)+b(q-r)]-b(q)\ \ge c r^p
 \tag{AS1}
$$
for every $q$ in a neighborhood of $d$ and every sufficiently small positive $r$. For this proof it suffices to have (AS1) only at $q=d\pm r$ and $q=d$.

At $H=\lceil m^\nu\rceil$ for any fixed $\nu>\max(1,p)$ let $F_i=h_i^d(H)-di$ from the deterministic plane. Run a stationary height of slope $d$ with independent initial row in the same future noise, and write $U_i$ for its terminal height minus $di$. For every fixed $B>0$ there exists $\rho>0$ such that
$$
 m^{-1/2} \left\|\sup_{|i|\le Bm}
       |F_i-F_0-U_i+U_0|\right\|_1\le C_B m^{-\rho},\qquad
 m^{-1/2} \left\|\sup_{|i|\le Bm}|F_i-F_0|\right\|_k\le C_{k,B}
 \tag{AS2}
$$
for each $k\ge1$. Thus the first estimate also holds in any fixed finite norm with a possibly smaller positive exponent, by interpolation. Linear interpolation is allowed in both estimates.

**Proof, Step 1, proved.** Fix $0<\eta<\min(1/4,(\nu/p-1)/2)$ and set
$$
 a=m^{-1/2-\eta},\qquad R=cH (a/2)^p,\qquad \sigma=m^{1/4}.
$$
Then $R/\sqrt H$ grows by a positive power of $m$, and $ma+\sigma=o(R)$. Compare the stationary solutions $V,Y$ of slopes $d+a,d+a/2$ and the two central solutions $U,F$ in the same noise. These letters now refer to entire trajectories. Subtract the common plane $di+b(d)t$ throughout, which has no effect on comparisons of differences or on (AS2). Use independent initial stationary rows, each pinned at zero.

Let $I$ be the terminal interval $|i|\le Bm$ and let $I_0$ be the interval enlarged on both sides by $(1+\max_{j\in J}|j|)H$. The following bounds fail with probability $O_N(m^{-N})$ for every $N>0$.
* At time zero on $I_0$ and at time $H$ on $I$ the four heights are within $R/100$ of their own mean planes. For the stationary rows use the spatial supremum estimate and the coarse $\sqrt H$ bound of Section 2 of the draft at the origin. That coarse bound uses only the spatial moments, unit estimates and bounded speeds of growth on a larger compact interval. For the plane its terminal discrepancy from $U$ is bounded by the largest base discrepancy on $I_0$ by monotonicity and finite range. In using these bounds take separate tolerances $R/300$ first. All orders are available.
* For the larger range option the oscillations of $V-U$ and $V-F$ between any two sites in $I_0$ at distance at most $2\max_{j\in J}|j|+2$ on each row through $H$ are at most $\sigma$. This uses a polynomial union and the stated uniform unit moments. In the two-parent case omit this item.

The same bounds hold with $a$ replaced by $-a$ throughout after reflecting space.

**Step 2, proved.** Write
$$
 P=H[b(d+a)-b(d)],\qquad Q=H[b(d+a/2)-b(d)].
$$
The only needed relation is $P/2-Q\ge R$ by (AS1) at $q=d+a/2$. In particular neither quantity needs to be positive. For either $A=U$ or $A=F$, if $V-A$ decreases by more than $12\sigma$ between ordered sites $i<j$ of $I$ at time $H$, shift the whole trajectory $V$ to make the first difference $5\sigma$. That shift is within $R/20$ of $-P$ by the good event and $ma+\sigma=o(R)$. Shift $Y$ by $-Q-R/2$. Thus at the second terminal $Y-A<-R/3$, and $V-A<-7\sigma$. If $M$ denotes the evolution from the maximum of the shifted initial profiles, then $M$ dominates both trajectories. By (LA1) it lies at most $\tau\log 2$ above their maximum. Consequently $V-A>3\sigma$ at $i$ and $A-M>3\sigma$ at $j$.

Trace these two strict inequalities back to ordered sites on the preceding row by monotonicity and constant shifts. The two parents witnessing the inequalities cannot coincide since $M\ge V$. For $J=\{-1,0\}$ they cannot cross. Otherwise crossing would place them within distance $2\max_{j\in J}|j|$ with $V-A$ changing by more than $6\sigma$, contradicting the second good bound. Iteration stays inside $I_0$. On the base the first violation requires $ax>P-R/10$. At every site $y\ge x$ in $I_0$,
$$
 Y-A\ \ge\ ay/2-Q-R/2-R/50
       \ >\ P/2-Q-R/2-R/20-R/50>0.
$$
The second violation is impossible. We have proved a drop bound of $12\sigma$ for both differences. The reflected argument gives the corresponding rise bound for the slope $d-a$.

**Step 3, proved.** Before adding shifts, write $D=V-A$. Its oscillation on $I$ is at most its signed increment across $I$ plus $24\sigma$ on the good event, by the drop bound. The expectation of its signed increment is $a$ times the length, by spatial stationarity of increments and by translation of a plane. On failure the lost expectation is $O_N(m^{-N})$ for every $N$, since all spatial discrepancies have polynomial moment bounds from the stationary spatial estimates and the finite cone comparison with the plane. Adding the two expected oscillations for $A=U,F$ bounds the first left side of (AS2) by $C_B (ma+\sigma)/\sqrt m+O_N(m^{-N})$. One can take $\rho=\eta$. Each increment of the plane over two ordered terminal sites is bounded above by the slope $d+a$ increment plus $12\sigma$ and below by the slope $d-a$ increment minus $12\sigma$. The stationary supremum bounds for these two slopes and the same exceptional estimates give the second assertion. This proves (AS2).

**Consequence, proved subject to the cited drafts.** Use the scaled plane $Y_m^{\rm flat}(x)=(F_{mx}-F_0)/\sqrt m$ in any of the following tests. Assume $\liminf_m\mathbb E Y_m^{\rm flat}(1)^2>0$.
1. The cost of [interchanging the two halves](periodic.md) tends to zero. The conclusion with a logarithmic rate from that note also holds if the rate is assumed in this experiment.
2. For the two intervals and intervening step field of [the middle interval test](middle.md), the cumulant condition (AM2) holds on $Y_m^{\rm flat}$.
3. For the same tests write $A,C$ for the scaled increments and $Z$ for the scaled intervening sum from the plane. Assume
$$
 \mathbb E(AC e^{izZ})\mathbb E(e^{izZ})
       -\mathbb E(Ae^{izZ})\mathbb E(Ce^{izZ})\longrightarrow0
 \tag{AS3}
$$
for every sufficiently small real $z$.

Each test implies the spatial Brownian limit and the joint evolution in Theorem 20.1. Indeed the first two transfer by (AS2) and the moment bounds. In the third, transfer by (AS2) or first take limiting rows. On a limiting row the expression vanishes on an open real interval. Differentiating at zero is valid at each fixed order by the spatial moments, hence gives (AM3) unchanged after division by powers of $i$. In all cases (AS1) at $d$ ensures the growth hypothesis of the draft with power above $\max(2,p)$ and the maximum error is bounded.

**Bounded positive-temperature application, proved conditional on B Section 1 and B lines 73–138 with the changes in the [forcing proof](forcing.md).** In B's model take $H=m^4$ at any fixed $d$. Use $p=13/4$ and $\eta=1/16$, admissible since $(4/p-1)/2=3/26$. The derived lower bound (AF1) gives (AS1). The velocity is not needed to locate the interval and no upper bound on the curvature is assumed. B (PB6) gives the positive lower variance, so it does not have to be tested in the finite experiment. Thus the single remaining test at $d$ can be (AS3), involving only the output of the deterministic plane on a finite cone. The argument does not derive that test from the bounded laws. Nor does the qualitative version imply the power rate of the full first meeting argument.

