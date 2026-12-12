# The power comparison down to the open endpoint $1/3$

Use [the corner comparison](../../results/corner.md) with the horizontal and vertical axes named as there. The centered horizontal sum west of zero is $A_n$, the centered upward vertical sum is $V_k$, the horizontal ray at zero generates $\mathcal H$, and
$$
 h_n=\mathbb E[A_n\mid\mathcal H],\qquad j_k=\mathbb E[V_k\mid\mathcal H],\qquad b_n=\|h_n\|_2,\qquad d_k=\|j_k\|_2\,.
$$
Write $\lambda=(1-t_*)/t_*$, $k_0=\lfloor\lambda n\rfloor$. All constants below may depend on the law, the chosen direction, the exponent and the initial power bound in the proof.

**Theorem 1.** Proved under the inputs and Theorem 1 of [the corner comparison](../../results/corner.md). For every $1/3<a<1/2$, the bound $b_n=O(n^a)$ is equivalent to $d_n=O(n^a)$. Each can be required just at dyadic lengths.

The argument replaces the deterministic near region of width $n^{3/4}\log(2n)$ in that comparison by a conditional mean estimate with width $n^{2/3}$ up to logarithms. The ordinary strip weights are integrated out before the second norm is taken. The moment estimates come from the same block decomposition as (PC2), with an intermediate exponent instead of the fourth moment.

**Step 1. Two maximal bounds, proved under either power bound.** Let $M_l^v$ and $M_l^h$ denote the maxima over the two axes as in Lemma 2 of the corner comparison. Both sequences $b,d$ are subadditive by that comparison, so dyadic power bounds imply all-length bounds. Fix $\max(a,3/8)<a_0<1/2$. Under either power bound, the corner comparison gives $b_n\leq C n^{a_0}$. Taking $2<p_0<4(1-a_0)$ in the proof of [the power transfer, Step 1](transfer.md), with horizontal reverse variables, gives $\|M_l^h\|_{p_0}\leq C\sqrt l$. Indeed that argument for maxima needs only the strict inequality $p_0<4(1-a_0)$ and $p_0>2$. By (PC1) and the finite moments of [01](../../main/results/01-moments/proof.md) on the exceptional event,
$$
 \|M_l^v\|_{p_0}\leq C\sqrt l\log(2l)\,.
 \tag{FA1}
$$

For a second estimate fix $1-2a<\theta<1/3$ and put $p=2+2\theta$. For $L\geq1$ let $K(L)=1+\sup_{1\leq r\leq L} b_r/r^a$. There is a fixed $C_2$ such that
$$
 \|M_l^v\|_p^{p/2}\leq C K(C_2 l)\,l^{a+\theta}\qquad(l\geq1)\,.
 \tag{FA2}
$$
To see this, interpolate the two norm bounds of (PC2) with the same nonnegative variables $Y_r$ there. For a horizontal maximum of length $m$,
$$
 \|Y_r\|_p^{p/2}\leq \|Y_r\|_2^{1-\theta}\|Y_r\|_4^{2\theta}
 \leq C m^{p/4} r^{-(1-\theta)/2}(b_r+r^{-1})
 \leq C m^{p/4} K(2m) r^{a-(1-\theta)/2}\,.
$$
Here $r$ is dyadic and at most $2m$. The exponent of $r$ is positive because $\theta>1-2a$. Summing the norms geometrically before raising to $p/2$ gives $\|M_m^h\|_p^{p/2}\leq C K(2m)m^{a+\theta}$. Use (PC1) at $m=\lceil C_1l\rceil$, discarding the exceptional set at bounded cost, and absorb $l^{p/4}\log^{p/2}(2l)$ since $p/4<a+\theta$. This proves (FA2). Both bounds apply, with adjusted constants, to two-sided maxima based at a fixed anchor, by translation and terminal subtraction.

**Step 2. Displacements and conditional loss, proved under (FA1).** Translate the strip $[-n,-1]$ to $[0,n-1]$ for [the power transfer, Steps 2–4](transfer.md). In the original coordinates write $G(k)$ for the optimal path weight from $(-n,0)$ to $(-1,k)$, including both endpoints, $R(k)=G(k)-n\mu_1-k\mu_2$, $D(k)=V_k-V_{k_0}$ and
$$
 U=\max_{k\geq0}R(k),\qquad M=A_n+V_{k_0}=\max_{k\geq0}(R(k)-D(k))\,.
$$
Let $J,K$ be the respective maximizing exits and $Y=1+\mathbb E|J-\lambda n|+\mathbb E|K-\lambda n|$. The strip weights are independent of both the vertical ray and the horizontal observing ray. Write $\mathbb E_s$ and $\mathbb P_s$ for integration over the strip with the vertical profile fixed. Then
$$
 \|h_n+j_{k_0}\|_2\leq\|\mathbb E_s M\|_2\,.
 \tag{FA3}
$$
We record the changes needed to [the power transfer, Step 3](transfer.md) since (FA1) has a logarithm. First $Y\leq C n^2$ by (FT6) there and the exponential tail of $J$. Choose $1<q<2p_0/(p_0+2)$. In the annuli in that step, the extra factor $\log(2l)$ costs at most $C\log(2Y)$ after summing, because the power $1/2-1/q+1/p_0$ is strictly negative. Hence
$$
 \|M-U\|_q+|\mathbb E U|+\mathbb E|R(K)-U|\leq C\sqrt Y\log(2n)\,.
$$
In the quantile comparison at probability $s$, the term $C\sqrt d s^{1-1/p_0}$ costs the additional factor $\log(2d)\leq C(\log(2n)+\log(1/s))$ since $d=\lceil32Y/s\rceil$. The geometric sum still gives $\mathbb E|U|\leq C\sqrt Y\log(2n)$. Thus the comparison with opposite tilts of size $\alpha$ yields
$$
 \alpha(Y-1)\leq C(n\alpha^2+\sqrt Y\log(2n))\quad(0<\alpha\leq\alpha_0)\,.
$$
Taking $\alpha=\alpha_0n^{-1/3}$ gives $\sqrt Y\leq C n^{1/3}\log(2n)$.

Let $z=\mathbb E_s[U-R(K)]\geq0$ and $B_*=n^{1/3}\log^2(2n)$. By the same conditioning argument as (FT9), since $\sqrt Y\log(2n)\leq C B_*$,
$$
 \mathbb P_s(|K-k_0|>l)\leq C\min(1,\sqrt{n(B_*+z)}/l)\qquad(n^{2/3}\leq l\leq n)\,.
 \tag{FA4}
$$
Also the lower comparison $\mathbb E_s M\geq\mathbb E U-\mathbb E_sD(J)$ gives $\|(\mathbb E_sM)^-\|_2\leq C B_*$. Indeed by (FA1), the norm of the second term is at most $C\mathbb E[\sqrt{|J-k_0|+1}\log(2+|J-k_0|)]\leq C\sqrt Y\log(2n)$ by Cauchy–Schwarz and the exponential tail of $J$ beyond $C n$.

**Step 3. A small coefficient, proved under either power bound.** Fix $0<\delta<\min(1,\lambda/4)$, to be chosen small. For each sufficiently large $n$ depending on $\delta$, [the fixed-cone bound (DC12)](../../main/notes/corner/REPORT.md) shows that $|K-k_0|>\delta n$ has probability $O_{\delta,D}(n^{-D})$ for every $D$. Indeed one first ensures entrance by a fixed multiple of $n$ steps, then takes the union over intermediate entrance levels with horizontal fraction a fixed distance from $t_*$. The contribution of $D(K)$ from this event is at most one in second norm for all sufficiently large $n$ depending on $\delta$, by conditional Jensen and a polynomial fourth-moment bound. The latter follows from $D(K)=R(K)-M$, bounded weights, (FT6) and 01.

For the positive part use $\mathbb E_s M=\mathbb E U-z-\mathbb E_sD(K)$ and $\mathbb E U\leq0$. The region $|K-k_0|\leq n^{2/3}$ costs $C n^{1/3}\log(2n)$ in second norm by (FA1). For the annuli $l<|K-k_0|\leq 2l$, $l=2^j n^{2/3}<\delta n$ and $j\geq0$, put $Z_l=\max_{k\geq0,\ |k-k_0|\leq 2l}|D(k)|$. Choose $0<\eta<(a-\theta)/\theta$ and $\delta_l=(1-2^{-\eta})(l/(\delta n))^\eta$, with sum at most one. As in (FT10), (FA4) gives
$$
 Z_l\mathbb P_s(|K-k_0|>l)-\delta_l z
 \leq C\frac{\sqrt{nB_*}}l Z_l+
 C\min\left(Z_l,\frac{nZ_l^2}{l^2\delta_l}\right)\,.
$$
The sum of the first terms costs at most $C B_*$ in second norm by (FA1) and geometric summation. For the second terms interpolate the minimum with exponent $\theta$ on the quadratic bound and apply (FA2). After increasing $C_2$ for the two-sided anchor, each second norm is at most
$$
 C\left(\frac{n}{l^2\delta_l}\right)^\theta\|Z_l\|_p^{p/2}
 \leq C K(C_2\delta n) n^\theta l^{a-\theta}
       (\delta n/l)^{\eta\theta}\,.
$$
The power $a-\theta-\eta\theta$ is positive. Therefore for all sufficiently large $n$ depending on $\delta$,
$$
 \|h_n+j_{k_0}\|_2
 \leq C n^{1/3}\log^2(2n)+C\delta^{a-\theta} K(C_2\delta n)n^a\,.
 \tag{FA5}
$$
The constants on the right are independent of $\delta$.

**Step 4. Closing the comparison, proved.** If $b_n=O(n^a)$ then $K$ is bounded. Take $n=\lfloor k/\lambda\rfloor$ for large $k$ in (FA5). The norm of $j_k-j_{k_0}$ stays bounded by stationarity and conditional Jensen because $|k-k_0|$ is bounded. This gives $d_k=O(k^a)$. Conversely if $d_k=O(k^a)$ then fix $\delta$ with $C_2\delta<1$ and $C\delta^{a-\theta}<1/2$. Divide (FA5) by $n^a$ and absorb the first term into a constant since $a>1/3$. Taking the maximum over $1\leq n\leq N$, including the finitely many small lengths at a fixed cost, gives $K(N)\leq C'+K(N)/2$ for every $N$.

**Open.** No initial power bound is obtained. At $a=1/3$ the inequalities $1-2a<\theta<a$ become incompatible. Neither the import of a rate through the endpoint nor (J1) follows.
