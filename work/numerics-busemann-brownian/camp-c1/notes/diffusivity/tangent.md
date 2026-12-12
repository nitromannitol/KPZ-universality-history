# Gaussian time increments of spatial sums near the characteristic

Use [the shorter-time estimate](mesoscopic.md), including its single-mean hypothesis (DMe1). Set $H_0=0$, $\Gamma(0)=0$, and use $W=w_M$. For integers $n,M\ge1$ let
$$
 \mathcal H_{n,M}(x,h/M)=\frac{P_n(H_h)(x)}{W},\qquad h=0,1,\ldots
$$
with linear interpolation in time and space. Horizontal displacement in $H_h$ is the characteristic one, with the two nearest columns averaged as in (DMe1).

**Theorem 1. Conditional author claim pending review.** Suppose $n,M\to\infty$ and $W/n\to0$. The deterministic functions
$$
 g_M(t)=\frac{\Gamma(\lfloor Mt\rfloor)}{W^2},\qquad t\ge0
$$
are precompact for locally uniform convergence and all their limits are continuous. Every sequence has a subsequence such that $P_n(X)\Rightarrow Z$ on compact intervals and $g_M\to g$ locally uniformly. Along any such subsequence,
$$
 (P_n(X),\mathcal H_{n,M})\ \Longrightarrow\ (Z,\mathcal H)
 \tag{DTa1}
$$
locally uniformly in law, where $\mathcal H$ is a centered continuous Gaussian field independent of $Z$, with
$$
 \mathbb E[\mathcal H(x,t)\mathcal H(y,s)]
 =\frac{|x|+|y|-|x-y|}2\,
   \frac{g(t)+g(s)-g(|t-s|)}2 .
 \tag{DTa2}
$$
Here $g(0)=0$ and $g(t)>0$ at every $t>0$. If the width is comparable to $h^{2/3}$ then $g(t)\asymp t^{4/3}$. No exact time exponent or uniqueness of $g$ is assumed or concluded.

For a smooth compactly supported real function $\phi$, write
$$
 Q_h X_i=\int_0^1\big\{B_a((i+d_h(u),h),(i+1+d_h(u),h))-a\big\}\,du .
$$
With the same time interpolation, jointly in (DTa1),
$$
 \begin{split}
 \frac nW\,\frac1{\sqrt n}\sum_i\phi(i/n)(Q_h X_i-X_i)
 &\ \Longrightarrow\ \int_{\mathbb R}\phi''(x)\mathcal H(x,t)\,dx ,
 \qquad h/M\to t .
 \end{split}
 \tag{DTa3}
$$
The variance of the right hand side at time $t$ is $g(t)\int (\phi')^2$. Thus the tangent of the smoothed horizontal field is Gaussian on this time regime. Its initial state $Z$ need not be Gaussian by this argument.

## Proof

**Step 1. Temporal increments and covariance.** For integers $h\ge k\ge0$ and $l=h-k$, additivity gives
$$
 H_h(i)-H_k(i)
 =\int_0^1 H^{k}_{l}(i+d_k(u),\{\rho k+u\})\,du ,
$$
where $H^{k}_l(j,v)$ is the centered characteristic increment from $(j,k)$ through $l$ rows with horizontal displacement $d_l(v)$. For $l=0$ the formula vanishes. For $l>0$, summing over a spatial interval of $m$ columns, the integral equals the sum of the translated field $H_l$ based on row $k$ shifted horizontally by $\lfloor\rho k\rfloor$, up to an error of $p$th norm $\le C_p\sqrt{w_l}$ for every finite $p\ge1$. Indeed replacing $d_k(u)$ by $\lfloor\rho k\rfloor$ costs at most two end terms for each $u$ by telescoping, each of norm $\le C_p\sqrt{w_l}$ by (PF16), and $u\mapsto\{\rho k+u\}$ preserves Lebesgue measure. By (DMe4) the $p$th norm of the sum of the differences over those $m\ge1$ sites is therefore at most $C_p\sqrt m\, w_l$.

For any fixed $K>0$ and $h,k\le K M$, (DMe12) gives
$$
 \sum_j(1+|j|/W)^\eta
      |\mathbb E[H_h(0)H_k(j)]|\le C_K W^2.
 \tag{DTa4}
$$
For explicit justification use a common partition of row ranges by $0,1,2,4,\ldots$, adjoining cuts at $h,k$ when positive, so the ratio of successive positive cut heights is at most two. The proof of (DMe12) applies to both fields, using their respective $M_H$ on each common range. The bounds summed for the product follow by the geometric mean of the sums for each separate field. For these sums $w_h,w_k\le C_K W$ by (DMe7), so the individual weights using $w_h,w_k$ in (DMe2) dominate the desired one up to a constant. Inserting at most two extra cuts changes only the bound on the number of ranges per dyadic width group. A zero field costs nothing.

For every fixed $h,k$ take variances of the preceding difference of sums over $m$ sites, divide by $m$ and send $m\to\infty$. The error from the end terms tends to zero by (DMe4). The absolute summability just proved yields
$$
 \sum_j\mathbb E[H_h(0)H_k(j)]
 =\frac{\Gamma(h)+\Gamma(k)-\Gamma(|h-k|)}2 .
 \tag{DTa5}
$$
In particular the triangle inequality applied to those sums gives
$|\sqrt{\Gamma(h)}-\sqrt{\Gamma(k)}|\le\sqrt{\Gamma(|h-k|)}$.
By (DMe3) and (DMe7), on $[0,K]$ the square roots of $g_M$ are uniformly bounded and satisfy
$$
 |\sqrt{g_M(t)}-\sqrt{g_M(s)}|
 \le C_K(|t-s|+1/M)^{\nu_0}.
$$
The same bound with $|t-s|^{\nu_0}$ holds for the linear interpolations of the square roots by splitting at mesh points. This gives the asserted compactness. The lower bound for a fixed $t>0$ follows from (DMe3) and (DMe7), using $w_M/w_{\lfloor tM\rfloor}\le C_t$ for $t\le1$ and the other growth bound for $t>1$ (or comparability when the indices are equal). The case of widths comparable to $h^{2/3}$ follows directly.

**Step 2. Tightness.** For integers $h,k\le KM$ the first paragraph gives uniformly on any fixed compact $x$ interval
$$
 \|\mathcal H_{n,M}(x,h/M)-\mathcal H_{n,M}(x,k/M)\|_p
 \le C_{K,p}(|h-k|/M)^{\nu_0}.
$$
Here use (DMe7) for $l\le M$ and comparability for $M<l\le KM$. Spatial interpolation is a convex combination. At fixed mesh time the spatial increment bound is $C_{K,p}|x-y|^{1/2}$ by (DMe4). Splitting at mesh points extends both bounds to the interpolated process. The continuity criterion in two parameters at $p$ with $p\min(\nu_0,1/2)>2$ proves tightness on compact rectangles. The horizontal process is tight by (PF3) under (DMe1) as in [22](../../results/22-gaussian/proof.md).

**Step 3. Finite-dimensional laws.** At fixed finitely many spatial and temporal points it suffices by Step 2 to use times $h_j/M$ with $h_j=\lfloor M t_j\rfloor$. Each fixed test of these evaluations is a weighted sum of the fields $H_{h_j}$ divided by $\sqrt n W$ as in the proof of Theorem 2 of [the shorter-time estimate](mesoscopic.md). The limiting variance and covariances follow from (DTa4)–(DTa5) by spatial overlap, exactly as in (DMe16). More explicitly, if $b_i,b'_i$ are bounded interval weights with boundedly many jumps, including possible single-site endpoints, then $|\sum_i b_i(b'_{i+j}-b'_i)|\le C\min(|j|,n)$ for $j\ne0$. Thus replacing their shifted overlap by the unshifted one costs $O((W/n)^\eta)$ in the normalized covariance. For spatial partial sums the limiting overlap of the signed scaled intervals is $(|x|+|y|-|x-y|)/2$.

For Gaussianity and independence use the proof of (DMe6). We give the changes. Omit the zero times, so each remaining $w_{h_j}\asymp W$ with constants depending on the fixed times. Choose $T_j=2^{k_j} h_j$ the first such height with $w_{T_j}\ge W (n/W)^\lambda$, with $0<4\lambda<1$. Each such width is comparable to this threshold by (DMe7), and the maximum $T$ of the $T_j$ has the same property. Replace the horizontal test by its predictor on $\mathcal F_T$. Replace each height by $L_{T_j}H_{h_j}$ and localize each of these on rows below $T_j$ at transverse radius $(n/W)^\lambda w_{T_j}$. The second norm errors tend to zero by (DMe5) and the single-site localization in (DMe6). All replacements of heights are independent of the horizontal predictor. Split into blocks of length $\lceil W(n/W)^{4\lambda}\rceil$ with intervening gaps larger than twice the maximum retained radius. The discarded normalized sum tends to zero in second norm by (DTa4) and the approximation estimate. Different retained blocks have disjoint sets of sites because the same $\rho$ is used for every height. Each normalized block has third norm at most $C(n/W)^{(4\lambda-1)/2}$ by (DMe4), conditional contraction and the same localization in third norm. Thus the sum of their third moments tends to zero. The independent Gaussian replacement from (DMe6) completes the proof of (DTa1)–(DTa2).

**Step 4. The horizontal observable.** Additivity gives
$$
 Q_h X_i-X_i=H_h(i+1)-H_h(i).
$$
After summation by parts, the left hand side of (DTa3) equals the discrete integral with coefficients $n(\phi((i-1)/n)-\phi(i/n))$ against increments of $\mathcal H_{n,M}$ on the spatial mesh. A second summation by parts makes the coefficients on the values of $\mathcal H_{n,M}(i/n,h/M)$ equal to
$$
 n\{\phi((i-2)/n)-2\phi((i-1)/n)+\phi(i/n)\}.
$$
These approximate $\phi''(i/n)/n$ uniformly with total absolute error $O_\phi(n^{-1})$ by Taylor's theorem. Tightness and local uniform convergence in law now prove the asserted convergence on compact time intervals. The variance follows from (DTa2) by integration by parts. $\square$

## Fixed-time interpretation

Let $Y_{i,r}=J_{i,r}+\rho X_{i,r}$ for the translated centered edge increments on row $r$. For each fixed positive integer $h$, $H_h(i)$ summed over any spatial interval differs from $\sum_{r=0}^{h-1}Y_{i,r}$ summed over that interval by terms at the two ends with second norms bounded in terms of $h$ alone. Indeed telescope along the vertical step at $i+d_r(u)$ followed by the horizontal steps on row $r+1$ to $i+d_{r+1}(u)$, then average over $u$. Each shifted sum differs by boundedly many end terms from its unshifted version, and the average number of horizontal steps is $\rho$. The sum of $X_{i,r+1}-X_{i,r}$ over the interval is also a difference at the two ends by the cocycle identity. This proves the assertion. Consequently spatial sums of the $Y$ on any finite list of rows, normalized by square root of length, converge jointly to a stationary Gaussian sequence whose partial sums have variance $\Gamma(h)$, independent of each subsequential limit of $P_n(X)$. To justify this fixed-time use of Step 3, include all heights through the largest tested row plus one. Their widths are now bounded positive constants. The same block proof applies with $W=1$ and covariances determined by (DTa5). This conclusion does not commute the limits in the spatial and temporal sizes. The growing-time conclusion uses the characteristic shifts in $H_h$ explicitly.


## An exact symmetric variance comparison

Let $V(d,h)$ be the variance of $B_a(0,(d,h))$, including negative horizontal displacements, and let $p_h=\{\rho h\}(1-\{\rho h\})$. Put $v(j)=V(j,0)$, $c(j)=\mathbb E[X_0 X_j]$. For every integer $j$ and $h\ge1$ one has
$$
 \begin{split}
 F_h(j)&=\frac12\int_0^1
  \{V(d_h(u)+j,h)+V(d_h(u)-j,h)\}\,du-v(j)\\
 &=\mathbb E[H_h(0)H_h(j)]+p_h c(j).
 \end{split}
 \tag{DTa4a}
$$
Indeed for each fixed displacement $d$ the displayed symmetric variance difference is the covariance of the corresponding two unaveraged characteristic increments. This follows by expanding the covariance of two height differences with the two starts on row zero and the two ends on row $h$. Averaging that covariance differs from the covariance of the averaged heights by $p_h$ times the covariance of the differences between the two choices at each site. Those differences are translated $X$ increments on row $h$. In particular
$$
 \sum_{|j|\ge D}|F_h(j)-p_h c(j)|
 \le C w_h^2 (w_h/D)^\eta
 \quad(D\ge w_h)
 \tag{DTa6}
$$
by (DMe2). At an exact integer characteristic displacement this is a power bound on the tail of the symmetric correction itself.

For $e_j^h=\mathbb E[H_h(0)X_j]$ there is also an exact expression
$$
 F_h(j)=\sum_{l>j}(e^h_{l-1}-e^h_{-l}),\qquad j\ge1 .
 \tag{DTa7}
$$
Indeed $Q_hX_i=X_i-H_h(i)+H_h(i+1)$ has covariance sequence $c+p_h\Delta c$, with $\Delta g(j)=g(j-1)+g(j+1)-2g(j)$. Expanding gives
$$
 \Delta F_h(j)=e^h_{j-1}-e^h_j+e^h_{-j-1}-e^h_{-j}.
$$
Sum once and then again towards positive infinity, using mixing and (DMe2), to obtain (DTa7). Thus at every fixed $h$ with $p_h\ne0$, absolute power summability of this primitive is equivalent to (AD1) by (ASp5) of [the annulus proof](shell.md). The obstruction is the term $p_h c(j)$. Cancelling rounding by taking $p_h=0$ also removes this term from the identity, so this special summability does not by itself imply (AD1).

