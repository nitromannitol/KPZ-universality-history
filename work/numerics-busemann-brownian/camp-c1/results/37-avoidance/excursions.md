# Stationary fluctuations on a list of scales

Use the model of [34](../34-ages/ancestry.md), uniformly over horizontal labels $p$ in a compact interval in $(m_0,\infty)$. Write $\lambda=\mu_2/p$, $v=1/(\rho p+\mu_2)$ and $r=1/p$. Stationary ordinary heights in upstream order are $Z_k=D_{-k}$. Use $S(x,y)=B(x,y)-(p,\mu_2)\cdot(y-x)$ in the event array. The positive rates satisfy $0<a/b<1/2$.

**Lemma 1.** For each fixed $K<\infty$, there are $\gamma>0$ and $l_0<\infty$ such that
$$
 P\{S(0,le_1)<-K\sqrt l\}\ge\gamma,\qquad l\ge l_0 .
 \tag{AV1}
$$
For bounded one-Lipschitz functions $f,g$ of modulus at most one and $1\le l\le L$, let $U_l=S(0,le_1)/\sqrt l$. Then
$$
 |\operatorname{Cov}(f(U_l),g(U_L))|
       \le C(l/L)^{1/4}.
 \tag{AV2}
$$

**Proof of (AV1).** Write $N(t)$ for the ordinary count at one station, $N^\circ(t)$ for the count in the post-event law, $\varepsilon=a/b$. For $\theta>0$ write $z=e^\theta-1$, $m(t)=E e^{\theta N(t)}$, $m^\circ(t)=E e^{\theta N^\circ(t)}$. By [L2](../../checks/c2-0411/lower.md) checked in [29](../29-clock/check-input.md) and summation of the cdf differences,
$$
 0\le m(t)-m^\circ(t)\le z\varepsilon m^\circ(t).
$$
By [N3](../../checks/c2-0411/counts.md), $m'(t)=rz m^\circ(t)$ almost everywhere. All moments here are finite by clock domination. Therefore
$$
 \exp\{rt(z/(1+\varepsilon z)-\theta)\}
 \le E e^{\theta(N(t)-rt)}
 \le\exp\{rt(z-\theta)\}.
 \tag{AV3}
$$
The exponent on the left is at least $c rt\theta^2$ for small positive $\theta$ since $\varepsilon<1/2$. Given $A>0$, put $\theta=h/\sqrt{rt}$ with fixed $h$ so large that $e^{ch^2}>2e^{hA}$. By Cauchy–Schwarz and the upper estimate at $2\theta$, the probability of $N(t)-rt>A\sqrt{rt}$ is bounded below by a positive constant for large $t$. Choose $t=lp-K\sqrt l$ for $K\ge0$, and $A$ large enough so the event forces $N(t)\ge l+1$. Since $N(t)\preceq N^\circ(t)+1$, the probability of $N^\circ(t)\ge l$ has the same lower bound. The $l$th event time has the law of $B(-le_1,0)$ and no atom, by the event construction with continuous clocks. This proves (AV1), including smaller thresholds by monotonicity.

**Proof of (AV2).** Take $m$ with $w=w_m\asymp\sqrt{l L}$ by (SG1), and replace all rows at and above $m$ by an independent copy, denoting the new variables by primes. For $I_i=B((i,0),(i+1,0))$ we have
$$
 E|I_0-I_0'|\le C/\sqrt w .
 \tag{AV4}
$$
Here are details of the variation argument from [21, Step 3](../21-counts/counts.md) for the present weights. On starts $0\le i\le w$ take the difference of the two bottom profiles (SW19), using the common reference column $j_m$ at row $m$. Its total variation is $\sum_{i=0}^{w-1}|I_i-I_i'|$. List successive alternating maxima and minima, including the ends of the varying part and omitting repetitions of a level. For each maximum use the first optimizer and for each minimum the second. The chosen entrance columns along this list are strictly increasing. Indeed if the column of an earlier start were at least that of the next, the two paths intersect up to first entrance. Exchanging the tails, their sum of optimal values is at most the sum with the assignments of the upper profiles interchanged, contradicting the strict increase or decrease of the difference. The cost for the start and endpoint in the centered path scores is additive and cancels in the swap.

At each maximum the profile difference is at most the upper profile difference at the chosen entrance. At each minimum it is at least that upper difference. Hence the variation is bounded by twice the length of the list times the largest absolute upper difference at its entries. For a constant profile difference the variation is zero. The length has bounded second moment by [SG15](../33-growth/counts.md) applied to both fields. The other factor has second norm at most $C\sqrt w$ by the two extreme paths in each field in [SW18](../32-scale/match.md), (SW11) and (SW20), summing over dyadic ranges of the maximum entrance distance with Hölder. This uses the same independence of the lower rows and stationarity under common horizontal shifts as in (SW19). Taking expectations and dividing by $w$ proves (AV4).

Consequently $E|U_l-U'_l|\le C\sqrt{l/w}$. Replace $U_L$ by $S((j_m,m),(j_m+L,m))/\sqrt L$ on the original row-$m$ profile. The error has first norm at most $C\sqrt{w/L}$ by adding the two characteristic displacements and using (SW18), (SW11). The new large and small variables are independent, since only the new large variable uses original rows at and above $m$. Lipschitz continuity and boundedness give (AV2). $\square$

## Uniform upper control at an arbitrary position

Write $d_j=\lfloor n2^{-j}\rfloor$, $1\le j\le M$, using $n\to\infty$ first with $M$ fixed. For each $k$ put
$$
 A_{k,j}=\frac{Z_{k+d_j}-Z_k-\lambda d_j}{\sqrt{d_j}} .
$$

**Lemma 2.** There is $K_0<\infty$ such that for every fixed $B<\infty$,
$$
 \lim_{M\to\infty}\limsup_{n\to\infty}
 P\{\exists |k|\le Bn:\ \#\{1\le j\le M:A_{k,j}>K_0\}>M/2\}=0 .
 \tag{AV5}
$$

**Proof.** At a fixed origin the joint upper exponential bound for counts at $t_j=d_j/v$ is
$$
 E\exp\left(\sum_j u_j[N(t_j)-rt_j]\right)
 \le \exp\left(r\int_0^{\max t_j}
     [\exp(U(s))-1-U(s)]\,ds\right),
 \qquad U(s)=\sum_{j:t_j>s}u_j,\quad u_j\ge0 .
 \tag{AV6}
$$
Indeed in the expectation of the exponential of the counts restricted to $(s,\max t_j]$ with the original right endpoints, removing its first point costs the factor $\exp(U(s))-1$ times the exponential on the remaining suffix. Thus differentiation in the lower endpoint gives $-r(\exp(U(s))-1)$ times the post-event suffix exponential expectation, by the same insertion argument as (N3). This latter expectation is at most the ordinary suffix expectation by the joint order (N1). Integrate the differential inequality with terminal value one and subtract the means. The calculation can be taken in integral form by summing over jumps with their suffixes. All exponentials on a finite interval are bounded in expectation by those of the rate-$b$ opportunity count.

By (ST1) and (ST5) of [30](../30-stations/transport.md), for fixed $M$ the vector $A_{0,j}$ differs in probability by $o(1)$ from the centered counts in (AV6) divided by $\sqrt{d_j}$. Here and below those bounds hold uniformly in the compact interval of labels with some exponent $\theta<1/2$. In the proof of (ST1), replace (ST3) by (SW18), (SW17) and (SG7), which yield the bound with exponent $(1-\zeta)/2$ on the required characteristic displacements. The inversion uses only that bound, the axis moments and the clock orders, with $p,\lambda,v,r$ in compact subsets of $(0,\infty)$.

For each subset $J\subseteq[1,M]$ of indices take $u_j=h/\sqrt{d_j}$ there and zero elsewhere with fixed $h>0$. In the limit at fixed $M$ the exponent in (AV6) is at most $C h^2 |J|+o(1)$ since
$$
 \sum_{j,k\in J}\frac{\min(d_j,d_k)}{\sqrt{d_j d_k}}
 \le C|J|
$$
by geometric summation. Exponential Markov with $h$ a sufficiently small constant times $K_0$ bounds the limiting upper probability that $A_{0,j}>K_0/2$ for all indices in $J$ by $\exp(-c K_0^2 |J|)$. The approximation in probability allows, for instance, the smaller threshold $K_0/3$ for the counts. The same bound holds at any translated origin by stationarity.

Use a spatial grid of mesh $\lceil n2^{-2M}\rceil$ in and just beyond $[-Bn,Bn]$. It has at most $C_B 2^{2M}$ points for large $n$. A union bound over the grid and at most $2^M$ subsets of size at least $M/2$ gives a vanishing bound as $M\to\infty$ for large fixed $K_0$. To extend to all positions, use the first bound of (ST1) and the dyadic maximum argument of (SW20) on grid intervals and their translates by each $d_j$. The $u$-norm of each maximum of centered changes on these intervals is at most $C_u\sqrt{n2^{-2M}}$ for large $n$. Relative to $\sqrt{d_j}$ this costs at most $C_u 2^{-M/2}$. Union bounding the tails over the $C_B(M+1)2^{2M}$ intervals with $u>6$ allows the slack $K_0/2$. This proves (AV5). $\square$


## A lower excursion from a fixed endpoint

Here use downstream indices and put
$$
 B_{k,j}=\frac{D_{k+d_j}-D_k+\lambda d_j}{\sqrt{d_j}} .
$$

**Lemma 3.** For every fixed $K>0$,
$$
 \lim_{M\to\infty}\limsup_{n\to\infty}
 \sup_{k,\ J:\,|J|\ge M/2}
 P\{ B_{k,j}\ge -K\text{ for every }j\in J\}=0 ,
 \tag{AV7}
$$
where $k\in\mathbb Z$ and $J\subseteq\{1,\ldots,M\}$. The probability refers to each prescribed choice. The result also holds for the stationary clock process with the two phase rates interchanged.

**Proof.** Translate station $k$ to zero. Use [SP4](../36-separation/ties.md) with $i=-d_j$ in the ordinary law obtained by the gap weighting (AG4). With $l_j=-\lfloor-(\rho+\lambda)d_j\rfloor$ this gives jointly at each fixed $M$,
$$
 B_{0,j}=\frac{\sqrt{l_j}}{p\sqrt{d_j}}U_{l_j}+o_P(1)
$$
in that weighted law. The estimates in (SP4) are uniform on the compact label interval by the same uniform inputs. The coefficients are bounded above and away from zero. Choose $K'$ large enough that $U_{l_j}<-K'$ would give a leading term below $-K-1$. Take $f(x)=\min(1,(-K'-x)^+)$. Under the event law (AV1) gives $E f(U_{l_j})\ge\gamma$ for $n$ sufficiently large at each fixed $M$. The variance of the sum of these tests over $J$ is at most $C|J|$ by (AV2) and the geometric ratios of the lengths. Thus the probability of no positive test is at most $C_K/|J|$. Changing to the gap weighting costs at most a constant times its square root by Cauchy–Schwarz. The errors in the approximation vanish at fixed $M$ uniformly over the prescribed choices. This proves (AV7).

For the interchanged phases, the ordinary joint law of the departures is the same. One can use the transfer proof checked in [29](../29-clock/check-input.md) directly. In the periodic event description, arbitrary positive phase rates in either order give the identical i.i.d. sum law of service durations for each station and arriving label, up to the period. The speed comparison, recovery and identification of the limiting event array use that sum law. The local clock limit and the gap change in (AG4) then give the ordinary departure law. None of these steps uses the odds estimate (L3). We use (L2) above only on the original ordering of the phases. $\square$

