# A lower variance bound for smooth and arbitrary spatial tests

Use the independent uniform model at the selected direction $t_*$ with horizontal mean $a$, contact $\rho$ and increments $X_i=B_a((i,0),(i+1,0))-a$. Use the spectral density $s$ of [24, Theorem 1](../24-spectrum/proof.md) in measure $d\theta/(2\pi)$ and $\Lambda(n)=A_{m(n,a)}$ from [20, (PF1)](../20-profile/proof.md).

**Theorem 3. Author claim.** For each $\epsilon>0$ there is $c_\epsilon>0$ such that for almost every $\theta$ with $0<|\theta|\le 1/2$, writing $n=\lfloor1/|\theta|\rfloor$,
$$
 s(\theta)\ge c_\epsilon n^{-1-\epsilon}\Lambda(n)^2 .
 \tag{NY15}
$$
There exist $\eta,c>0$ with
$$
 \begin{split}
 &s(\theta)\ge c |\theta|^{1/3-\eta}
       \quad\text{for almost every }\theta\in[-\pi,\pi],\\
 &\mathbb E\left|\sum_i b_i X_i\right|^2
       \ge c\sup_{v>0} v^2\,\#\{i:|b_i|\ge v\}^{2/3+\eta}
 \end{split}
 \tag{NY16}
$$
for every finitely supported complex vector $(b_i)$. In particular for every nonzero continuous real function $f$ of compact support the variance of $\sum_i f(i/n)X_i$ is at least $c_f n^{2/3+\eta}$ for all sufficiently large $n$.

The new estimate is a lower bound on the sum of the residual covariances in (NY17) below. Use the earlier record of the cost as a function of width. At that scale [Proposition 2, (NY11)](record-high.md) supplies an event on which passage is profitable for every needed pair of entrance and exit columns. The event concerns a single tube with width comparable to the record width. Conditioning a tube on this event increases the score along a prescribed part of the actual maximizing path. This avoids any requirement of a gap from a competing route. We sum the resulting covariances over horizontal translates and consecutive groups of rows.

## Proof

**Proposition 3. Author claim for all horizontal means on compact intervals.** For Steps 1–4 take independent uniform weights and any label $a$ in a compact interval $I\subset(1/2,\infty)$ as in [20](../20-profile/exits.md), choosing any contact $\rho$. Use the record condition [Proposition 1, (NY2)](record-cost.md) with $0<\alpha<\min(\beta,1/3)$ and $B$ fixed. Take a sufficiently large record $H$ and write $W=w_H$, $A=A_H$. For every integer $q\ge1$ put $T=qH$. Let $D_T(i)$ be the residual from [20, Theorem 2](../20-profile/exits.md), with covariance $k_T(j)=\mathbb E[D_T(0)D_T(j)]$. We will prove
$$
 \sum_{j\in\mathbb Z} k_T(j)\ge c q W A^2 .
 \tag{NY17}
$$
The constant can depend on the compact interval and the fixed record parameters.

**Step 1. A path score.** The sum is finite and each term is nonnegative by (PF16).

Use the recovering path from zero through first entrance into row $T$. Let $K_l$ be its first column in row $lH$ for $0\le l\le q$. Let $R_l$ be its centered reward between first entrances in rows $lH$ and $(l+1)H$, counting the first vertex and omitting the last one. With $C_T=\sum_{l=0}^{q-1}R_l$ we have
$$
 \mathbb E C_T^-\le C A_T\le C q A .
 \tag{NY18}
$$
Indeed $C_T=X_T(0)-P_T(K_q)$ in [20, Step 2 of Theorem 2](../20-profile/exits.md), with $X_T(0)$ the centered value to the anchor $(j_T,T)$ and $P_T$ the top profile pinned at that column. The estimates (PF16) and (TU1) control $|X_T(0)|/A_T$ and $|K_q-j_T|/w_T$ in first norm. The bound (PF17) controls the positive part of $P_T$ at this random argument after allowing a linear cost in the latter distance. Use (TU14) to finish.

**Step 2. A positive fraction of slab crossings in expectation.** We claim that for large enough fixed $D$ and $F_0$,
$$
 \sum_{l=0}^{q-1}\mathbb P\{H\psi_a((K_{l+1}-K_l)/H)\le D A,\ R_l\le F_0 A\}
 \ge q/2 .
 \tag{NY19}
$$
The paths are selected from the environment. We first bound the cost of summing over possible cells, as in [17, Step 1 of the rare event test](../17-variance-power/tests.md).

Use cells $I_{l,k}$ of $W$ consecutive columns with $k\le(x-\rho lH)/W<k+1$. Let $k_l$ be the cell index of $K_l$ and put $L=\sum_{l=0}^{q-1}|k_{l+1}-k_l|$. On slab $l$ let $Y_{l,k}$ be the nonnegative part of
$$
 \sup_{\pi}
 \{R(\pi)/A+c_0 |d(\pi)-\rho H|/W\}
$$
over every crossing of those $H$ rows from a start in $I_{l,k}$, with horizontal displacement $d(\pi)$. By (TU2) the variables have a uniform exponential moment for fixed sufficiently small $c_0$, since the last entrance changes the deviation by at most $\rho$. For fixed cell indices the variables in different slabs are independent. Therefore for every fixed $u>0$,
$$
 \mathbb E \sum_{l=0}^{q-1} Y_{l,k_l}\le C_u q+u\,\mathbb E L .
 \tag{NY20}
$$
In fact for small $\theta>0$ the expected sum over lists $a_0=0,a_1,\ldots,a_q\in\mathbb Z$ of
$$
 \exp\left(\theta\sum_{l=0}^{q-1} Y_{l,a_l}
       -\theta u\sum_{l=0}^{q-1}|a_{l+1}-a_l|\right)
$$
is at most $C_{\theta,u}^q$ by independence and the summable weights at each jump. Bound the sum from below by the term of the selected list and apply Jensen to its logarithm. The integrability of $L$ follows already from (PF16) at $T$. On this list $C_T/A+c_0(L-q)\le\sum_l Y_{l,k_l}$. Taking $u=c_0/2$ in (NY20), (NY18) yields
$$
 \mathbb E L+\mathbb E\sum_{l=0}^{q-1}|R_l|/A\le C q ,
 \tag{NY21}
$$
since the sum of the absolute scores is twice the sum of the positive parts minus $C_T$.

Let $Z_{l,k}$ be the indicator of the event in (NY4) in slab $l$ for the entire starting cell $I_{l,k}$. For each large fixed $b>0$ take $D$ sufficiently large that $\mathbb E e^{b Z_{l,k}}\le2$ by (NY4). In the sum over lists use the exponent $b\sum_l Z_{l,a_l}-\sum_l|a_{l+1}-a_l|$. The expected sum is at most $C_1^q$ with an absolute $C_1$, so (NY21) gives $\mathbb E\sum_l Z_{l,k_l}\le C_2 q/b$ with $C_2$ independent of $b,D$. If the shape test in (NY19) fails, then either $Z_{l,k_l}=1$ or $R_l<-D A/4$. Use (NY21) for the latter count and for $R_l>F_0 A$. Taking $b$ large, then $D,F_0$ large and the lower threshold on $H$ sufficiently large proves (NY19).

**Step 3. Increasing the passage score inside a tube.** For each $l$ and $z\in\mathbb Z$ use (NY11) on slab $l$ with base column $z$ and parameters $D,F=F_0+1$. Denote the event by $E_{l,z}$ and its indicator centered by its mean by $Z'_{l,z}$. Define
$$
 p_l(z)=\mathbb E[D_T(0) Z'_{l,z}].
$$
Let $G_l$ be the event inside the probability in (NY19). Then
$$
 p_l(z)\ge p A\,\mathbb P\{G_l,\ z\le K_l<z+W\}.
 \tag{NY22}
$$
Indeed the upper rows at and above $T$ are independent of $Z'_{l,z}$, so the covariance equals that for the centered height $X_T(0)$ to the upper anchor. This height is monotone in all the weights in the deterministic tube by its maximum representation.

Couple the given tube to a new tube conditioned on $E_{l,z}$, leaving all exterior weights fixed. The new weights can be taken coordinatewise at least the originals. To see this, enumerate the finitely many tube sites and use the original uniforms successively to sample the conditional quantiles of the new weights given the earlier new values. The conditional density at each step is proportional to the probability of $E_{l,z}$ over the remaining uniforms at the specified current and earlier values. This probability is nondecreasing in the current value since the event is increasing. The conditional distribution function is therefore at most that of the uniform. This proves the required domination and the conditional joint law.

Under this coupling the height never decreases. On the event on the right of (NY22), the original path enters the slab at an allowed start and leaves at an allowed displacement. The new tube has a path between this very pair with score at least $(F_0+1)A$, while the original segment had score at most $F_0 A$. Concatenating with the original prefix and suffix gives a gain of at least $A$. Taking expectation and multiplying by $\mathbb P(E_{l,z})\ge p$ proves (NY22).

**Step 4. Using orthogonal tests.** By (NY19)–(NY22), $p_l(z)\ge0$ for every $l,z$, and
$$
 \sum_{l=0}^{q-1}\sum_{z\in\mathbb Z}p_l(z)\ge p q W A/2 .
$$
The tests $Z'_{l,z}$ are centered of second norm at most one. Within each residue class of $z$ modulo $d_0=\lceil2 R W\rceil+1$ they are pairwise independent across distinct $(l,z)$ because the tubes are disjoint in counted vertices. By Bessel's inequality in each class, summing over classes,
$$
 \frac1M\sum_{l=0}^{q-1}\sum_z
       \left(\sum_{i=1}^M p_l(z-i)\right)^2
 \le \frac{d_0}{M}\mathbb E\left(\sum_{i=1}^M D_T(i)\right)^2 .
$$
Here we used stationarity under horizontal translation. The right side tends to $d_0\sum_j k_T(j)$ by absolute summability. For a given $l$ the left sum is
$$
 \sum_{u,v}p_l(u)p_l(v)(1-|u-v|/M)^+ .
$$
It tends increasingly to $(\sum_z p_l(z))^2$. Summing over $l$ and applying Cauchy–Schwarz to the preceding lower bound proves (NY17).

**Step 5. Transfer to the spectral density at $t_*$.** Return to the direction of Theorem 3. At this direction $w_H\le C\sqrt{H A_H}$ by the quadratic gap of [15, (AT1)](../15-all-lengths/proof.md) and (TU3). This and $H\le C A_H^2 w_H$ give $A_H\ge c w_H^{1/3}$. Fix $\epsilon>0$ and take $\alpha<\min(\epsilon/4,1/3,\beta)$. For a large integer $m$ choose $r\le m$ maximizing $\Lambda(r)/r^\alpha$ over $1,\ldots,m$. Put $T=m(m,a)$ in the two-argument notation of (PF1), $H=m(r,a)$, and again $A=A_H$, $W=w_H$. These heights are dyadic and $H\le T$. By (PF2), (PF4) and the definition, $W\asymp r$, $w_T\asymp m$, and (NY2) holds at $H$ with fixed $B$ since on $r\le u\le W$ the ratio $\Lambda(u)/A$ is bounded. By this lower bound, $\Lambda(m)/m^\alpha\to\infty$, so $r\to\infty$. The ratio $q=T/H$ is an integer at least $c m/W$ by (TU15). Consequently (NY17) gives
$$
 \sum_j k_T(j)\ge c m A^2
       \ge c m (r/m)^{2\alpha}\Lambda(m)^2
       \ge c m^{1-2\alpha}\Lambda(m)^2 .
 \tag{NY23}
$$

For $n=\lfloor1/|\theta|\rfloor$ large, take $m=\lfloor n/\log^K n\rfloor$, with $K$ sufficiently large for the tail exponent in (PF16). By that bound,
$$
 \sum_{|j|>n/2} k_T(j)
 \le C w_T A_T^2 e^{-c (n/w_T)^\delta}
 \le C m \Lambda(m)^2 e^{-c'(\log n)^{K\delta}}
$$
for some $\delta>0$. Choose $K\delta>1$. On the remaining terms $\cos(j\theta)\ge1/2$ and the terms $k_T(j)$ are nonnegative. Thus for large enough $n$ the real part of the Fourier series of $k_T$ is at least a fixed fraction of the last bound in (NY23). By [24, Step 1 of Theorem 1](../24-spectrum/proof.md) the spectral density dominates this series times $|1-e^{\mathrm i\theta}|^2$ almost everywhere, simultaneously at every integer $T$. Finally $\Lambda(m)\ge c(m/n)^\beta\Lambda(n)$ by (PF2), and every fixed power of $\log n$ is absorbed by $n^{\epsilon-2\alpha}$. This proves (NY15) near zero. On the remaining frequencies use the positive lower bound from the first row in 24.

By [17, (PA2)](../17-variance-power/proof.md) and (PF3), $\Lambda(n)^2\ge c n^{2/3+\eta_0}$ for some $\eta_0>0$. Taking $\epsilon<\eta_0$ and decreasing $\eta$ if needed proves the first bound of (NY16) with $0<\eta<1/3$. For the other, put $\gamma=1/3-\eta$, let $I=\{i:|b_i|\ge v\}$ of cardinality $k>0$, and choose $d_i=b_i/|b_i|$ there, zero elsewhere. As in [24, Step 4](../24-spectrum/proof.md), $|\widehat d|\le k$ and Parseval give
$$
 \int_{-\pi}^\pi |\widehat d|^2/s\,\frac{d\theta}{2\pi}
 \le C k^2\int_0^{1/k}x^{-\gamma}\,dx+C k^{1+\gamma}\le C' k^{1+\gamma}.
$$
Weighted Cauchy–Schwarz and $\sum_i b_i\overline{d_i}\ge k v$ prove (NY16). A nonzero continuous test has at least $c_f n$ mesh points uniformly bounded away from zero in absolute value for sufficiently large $n$. $\square$

This gives a power lower bound at each frequency. A positive lower bound independent of frequency, the signed estimate (B4) and a Brownian limit remain open.
