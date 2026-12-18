# Curvature from the row at one slope

Use Theorem 1.1 of [the scale draft](../../manuscript/scale/scale.tex). Let $X(x)=Z_d(x,0)-Z_d(0,0)$. For each $m\geq2$ suppose this row can be coupled to two independent copies $X^-,X^+$ with
$$
 \mathbb E\left[\sup_{-m\leq x\leq0}|X-X^-|(x)+
 \sup_{0\leq x\leq m}|X-X^+|(x)\right]
 \leq C\sqrt m(\log m)^{-1-\delta}
 \tag{QR1}
$$
for some $\delta>0$. For lattice heights use only sites. A Brownian approximation with this precision on $[-m,m]$ suffices by combining the left and right halves of two independent Brownian paths as in Section 11. Condition (QR1) itself requires no rate of Brownian convergence.

**Theorem Q, conditional on Theorem 1.1 and proved under (QR1).** There exists $\ell\in(0,\infty)$ such that $G(r)\sim\ell r^2$ and $\Delta(u)=\ell u^2+o(u^2)$. In particular $S(T)\sim(D^2\ell T)^{1/3}$. If $b$ is differentiable near $d$, then $b''(d)=2\ell$. Without this extra assumption both one-sided slopes at $d+u$ equal $b'(d)+2\ell u+o(|u|)$.

The proof compares the quadratic coefficient of the response in Section 6 at durations $T,2T$. All the observations use the one untilted equilibrium. The qualitative limit supplies the normalization and the sign.


**Proved reduction of the row assumptions.** In Theorem Q one may replace the Brownian limit by $\limsup_{m\to\infty}\mathbb E X(m)^2/m>0$. Indeed the spatial increment and unit oscillation bounds give local tightness with continuous limits of $X(mx)/\sqrt m$ on compact intervals by the spatial dyadic grids of Section 2. The two halves of each limit are independent by (QR1), and the same holds at each fixed cut by translation and repinning. Thus each limit has independent stationary increments and continuous paths, with all finite moments and mean zero. It is Brownian with a possibly zero variance rate. To see this directly, partition an interval into $n$ equal increments. Their variances sum to the variance over that interval, and the sum of third absolute moments is $O(n^{-1/2})$ by the spatial moment bound in the limit. The second-order expansion of characteristic functions gives a Gaussian increment.

All limits have the same variance rate. Write $D_m=\mathbb E X(m)^2/m$. Couple the two increments over $[-m,0]$ and $[0,m]$ to independent ones by (QR1). The difference in each increment divided by $\sqrt m$ has first norm $O((\log m)^{-1-\delta})$ and bounded moments of all fixed orders. Interpolate to a moment slightly above one and use Hölder on the products to get
$$
 |D_{2m}-D_m|\leq C(\log m)^{-1-\delta/2}.
$$
The dyadic variances converge by summability. Hence along all dyadic scales the limiting Brownian rate is the same by uniform integrability. For an arbitrary diverging sequence of scales take a subsequence on which its ratio to the preceding dyadic scale converges in $[1,2]$. Brownian scaling gives the same limit, so the stated limsup is its variance rate.

**Proved checks of (QR1).** On a lattice let $\eta_i=X(i)-X(i-1)$. Either of the following additional sufficient conditions can be tested only at the one slope $d$.

1. Suppose the total variation distance between the joint law of $(\eta_i)_{i\leq0},(\eta_i)_{i>n}$ and the product of its two marginal laws is $O((\log n)^{-1-\epsilon})$ for some $\epsilon>0$. Take $n=\lceil\sqrt m\rceil$. Couple these two tails to independent ones by retaining their common measure, then filling the remainders independently. Extend the two independent tails to two independent full copies by the conditional laws given the respective tails. When both tails agree, the only height error is at most the oscillation of the original and right copy on $[0,n]$, with expectation $O(\sqrt n)$. On failure use Hölder and the spatial supremum bound at order $k$ to pay $C_k\sqrt m(\log m)^{-(1+\epsilon)(1-1/k)}$. Taking $k>(1+\epsilon)/\epsilon$ gives (QR1).
2. Suppose the increment field is a translation-equivariant function of independent marks indexed by the integers. Assume redrawing the marks on the opposite side of a cut changes an increment $j$ sites from that cut in $L^1$ by at most $C(1+j)^{-1/2}(\log(2+j))^{-1-\epsilon}$ on either side, for some $\epsilon>0$. Redrawing each opposite side with independent fresh marks gives the required independent copies. The triangle inequality and summation over $0\leq j\leq m$ give (QR1). For $j<\sqrt m$ the sum costs $O(m^{1/4})$, and for larger $j$ retain the logarithmic factor.

## Proof

**Proved step 1. The comparison.** Take integer $T$, write $S=S(T)$ and $W=2S^2/D$, and take $j$ nearest $vT$. For a positive radius $L$ rounded to a site set
$$
 U(x)=Z_d(x+j,T)-Z_d(x,0),\quad
 V=Z_d(2j,2T)-Z_d(j,T),\quad H_L=X(L)-X(-L),\quad
 A(T,L)=\tfrac12\mathbb E[U(0)H_L^2].
$$
For $L=RW$, with $R$ large and $R\leq S^{1/4}$, we claim for each $k\geq1$ and some $\eta>0$,
$$
\begin{aligned}
 &|A(2T,L)-2A(T,L)|+\sup_{L\leq L'\leq4L}|A(T,L')-A(T,L)|\\
 &\leq C_k S^3\left[R^{-k}+RS^{-\eta}
         +R^{3/2}(\log S)^{-1-\delta/2}\right].
 \end{aligned}
\tag{QR2}
$$
Constants can depend on the hypotheses, $d,\delta$ and the indicated orders. Put $J=U(L)-U(-L)$. The increment of the intermediate row is $H_L+J$, so stationarity gives $\tfrac12\mathbb E[V(H_L+J)^2]=A(T,L)$. Correcting the final position from $2j$ to the nearest to $2vT$ costs $O(RS^2)$ by the spatial bounds. Thus
$$
 2A(2T,L)-4A(T,L)=-\mathbb E[VJ(2H_L+J)]+O(RS^2).
 \tag{QR3}
$$

**Proved step 2. Independent copies.** Apply (QR1) at two cuts within $[-L,L]$ with $m=\lceil20L\rceil$. The three independent copies reproduce the original centered increments internal to their respective intervals inside $[-4L,4L]$ up to expected uniform error $CS\sqrt R(\log S)^{-1-\delta}$. Indeed split at the left cut and then split the right-hand copy at the right cut using the conditional law of that coupling given the right-hand copy, independently of the left copy. Repinning within each interval costs a factor at most two. By interpolation with the spatial supremum bound in $L^2$ the error in $L^\rho$ for some $\rho>1$ close enough to one is at most
$$
 CS\sqrt R(\log S)^{-1-\delta/2}.
$$

Use independent copies of the noise, retaining the original on the interior of each respective interval in moving coordinates up to time $2T$. Leave a fixed collar wider than the dependence range at the cuts, filling each complement independently conditional on the retained noise. The three complete copies are independent. At sites $x=0,\pm L$ at distance at least $L/3$ from the cuts, the change $U(x)$ is within
$$
 C_k S\left[R^{-k}+S^{-\eta}+\sqrt R(\log S)^{-1-\delta/2}\right]
 \tag{QR4}
$$
of that in its corresponding copy in $L^\rho$. The same holds for duration $2T$ with displacement $2j$, hence also for $V$ when the central site is used.

Indeed the moment and box bounds of Section 2 hold in these units for durations $T,2T$ at slopes $d,d\pm 1/S$. Section 11 gives a selected radius within a factor two and all three ratios of units are bounded above and below there. Split time into a bounded number of pieces of that duration or shorter. Changes therefore have all fixed norms $O(S)$ and centered oscillations in moving boxes of width $O(L)$ have norms $O(S\sqrt R)$. The deterministic slope corrections are $O(S)$ by the shape conclusion of Theorem 1.1.

Use a cylinder of radius $L/5$ centered on the observation line. Pin the rows at its initial center. Take two extra independent stationary rows of slopes $d\pm1/S$, lowered there by $L/(10S)$. For $R$ large their mean margins on collars and at the terminal exceed $L/(30S)$. The oscillation bound gives failure probability $O_k(R^{-k})$ for every $k$. To use the random base discrepancy in the cylinder comparison, round up the shift to an integer and take a union over integers up to $S^2+1$. Larger discrepancies have probability $O_k(S^{-k})$ for every $k$ by $R\leq S^{1/4}$ and the spatial moments. At order $p$ the maximum of these errors of evolving maxima costs $O_p(S^{2/p}T^\alpha)$ by summing $p$th powers. Since $\alpha<1/3$ and $T=S^{3+o(1)}$, take $p$ large enough that this is $O(S^{1-\eta})$ for $\eta=(1-3\alpha)/4$. On either exceptional event use Hölder and the change moments. Compare in both directions, proving (QR4).

**Proved step 3. Cancellation.** In (QR3) use cuts at the sites nearest $\pm L/2$. Replace $V$ by its central copy, $J$ by the difference from the two outer copies and $H_L$ by the sum of three copied increments. The first two variables are centered and independent. The third is a sum of a central and an outer variable. The copied expectation vanishes. By Hölder each replacement costs at most the bound in (QR4) times $C S^2R$ since the remaining factors have all fixed norms bounded by $C_p S\sqrt R$. For the radii comparison cut at $\pm L$. In
$$
 \mathbb E U(0)\{2H_L(H_{L'}-H_L)+(H_{L'}-H_L)^2\}
$$
the central copy supplies $U(0),H_L$ and the outer copies supply the centered difference. This copied expectation also vanishes. Increasing the decay order proves (QR2).

**Proved step 4. Positivity and summation.** For each fixed $R$,
$$
 \lim_{T\to\infty} A(T,RW)/S^3
 =\tfrac12\mathbb E[(S_1 B)(0)(B(R)-B(-R))^2],
$$
where $S_1$ is the reference transition and $B$ is independent Brownian motion of variance rate two pinned at zero. Use the joint initial and final stationary row limit of Theorem 1.1 with the moment bounds for uniform integrability. The right side tends to one as $R\to\infty$ by the reference response calculation in Sections 6 and 7, since the reference mean at zero vanishes.

Take $a=\min(1,\delta/8)>0$, $R_T=(\log S)^a$ and $L_T=R_T W$. Sum the comparison of radii (QR2) over successive doublings from fixed $R$ to $R_T$. The inverse-power terms sum to $O_k(R^{-k})$. The increasing terms sum to at most a constant times their final values, tending to zero. First send $T\to\infty$ and then $R\to\infty$. This proves
$$
 A(T,L_T)/S^3\longrightarrow1.
 \tag{QR5}
$$
Since $L_{2T}/L_T\to2^{2/3}$ by regular variation, (QR2) and (QR5) with $k>2/a$ give, for $\delta_*=\min(1/2,\delta/4)$,
$$
 \left|\frac{A(2T,L_{2T})}{2A(T,L_T)}-1\right|
 \leq C(\log T)^{-1-\delta_*}.
$$
Take logarithms and sum at $T=2^n$. Thus $A(T,L_T)/T$ has a finite strictly positive limit along these times, and so does $S(T)^3/T$ by (QR5). Regular variation extends this convergence to all real $T$. For example squeeze by a fixed finite grid of ratios in $[1,2]$ using monotonicity of $S$, then refine that grid. The identity $S(T)^3/T=D^2 S(T)^2G(1/S(T))$ proves the asymptotic for $G$. Apply Theorem 1.1 to $\Delta$. Bound each one-sided derivative at $d+u$ by secants to $d+u\pm\epsilon |u|$ and let $\epsilon$ decrease after taking $u\to0$.

**Proved obstruction to using only the normalized shape.** For $|u|<e^{-3}$ put $b(0)=0$ and $b(u)=u^2\log(1/|u|)$ otherwise. Then $b''(u)=2\log(1/|u|)-3>0$ off zero and $b'(0)=0$. Both the power test and the compact uniform shape limit hold since $z^2\log(1/|z|)$ is bounded on every compact. Yet $G(r)/r^2$ diverges, with nonsummable dyadic relative error $\log2/\log(1/r)$. This example concerns the deterministic shape argument. Whether the remaining microscopic assumptions force finite positive curvature without a rate like (QR1) remains open here.
