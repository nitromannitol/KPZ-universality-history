# A linear bound for the variance response at product equilibrium

Use [Theorem 22](translate.md) and [Theorem 23](cuts.md) with the original tandem moving left in stationary product geometric law $\nu$ of parameter $0<z<1$. Set
$$
 \mu=z/(1-z),\quad S_n=\sum_{i=1}^n(x_i-\mu),\quad
 r_l=\mathbb E[(x_0+1)W_{-l,0}],\quad
 s_l=\mathbb E[(x_{-l}-\mu)W_{-1,0}]\qquad(l\ge1),
$$
where $x=X(0)$ and $W_{ij}$ is the mark that the ordinary queue is empty at the site where the tags from $i,j$ first meet. Put $d=\mathcal R_0((x_0-\mu)^2)$.

**Theorem 27. Author proof.** For each $\epsilon>0$ and each $n\ge1$,
$$
 \sum_{l\ge n}|s_l|\le C_{\epsilon,z} n^{-1/6+\epsilon},\qquad
 |r_{n+1}-r_n|\le C_{\epsilon,z} n^{-2/3+\epsilon}.
\tag{NZA1}
$$
The normalized response of the variance is bounded. More precisely,
$$
 \frac{\mathcal R_0(S_n^2)}{n}
 =d+\frac{2z^2}{1-z}\left(r_1-\frac1n\sum_{l=1}^n r_l-\sum_{l\ge1}s_l\right)
 +O_{\epsilon,z}(n^{-1/6+\epsilon}).
\tag{NZA2}
$$
Here $\mathcal R_0$ is the density-adjusted solution of the linear equation (NY2). These statements concern that functional alone. They do not control the nonlinear response for any fixed perturbation. Even for this functional (NZA2) leaves the Cesàro mean of $r_l$ to estimate.

## Step 1. Replacing distant initial counts

Use tags from $-1,0$ and write $T$ for their first meeting time. Let $W=W_{-1,0}$. For a finite set $A$ of initial sites at distance at least $m$ from both starting sites, replace their ordinary counts by independent copies, leaving all future clocks and other initial counts unchanged. Denote the resulting observation by $W^A$. We claim
$$
 \mathbb P(W\ne W^A)\le C_z m^{-2/3}(\log(2+m))^{2/3}.
\tag{NZA3}
$$

First compare the pair of tags up to deterministic time
$$
 t_m=\epsilon_0 m^{4/3}(\log(2+m))^{-1/3}
$$
with a sufficiently small fixed $\epsilon_0>0$. Use a single extra ordinary unit at a site $k$ of distance $l\ge m$ from the starting pair, in an otherwise stationary system. The discrepancy travels as a tag from $k$. As in Proposition 24, it cannot alter the tagged paths or the meeting mark through this time if it avoids the two unmodified paths until then. The probability of a contact by $t_l$ is at most $C l^{-6}$.

Here are details of the last bound. In the left-moving orientation the displaced location of a tag from $i$ is concentrated about $i-ct$ with $c=(1-z)^2$, by reflection in (NX3). Check the three paths on a mesh of step $l/(16c)$ up to the first mesh point at or above $t_l$. At each positive mesh point $s$ use (NX3) with $D=10$. For all large $l$ the times are between $l/(16c)$ and $2t_l$, so by choosing $\epsilon_0$ small the width $C_{10}s^{3/4}(\log(2+s))^{1/4}$ is at most $l/8$. The number of mesh times is $O_z(1+l^{1/3})$. Monotonicity of each path in time bounds its displacement from the deterministic location throughout the intervening intervals by $l/8+l/16<l/4$, including the first interval. Thus distinct paths initially at distance at least $l$ cannot have met. A union bound proves the estimate, with constants enlarged for bounded $l$. The function $l\mapsto t_l$ increases.

Next replace the initial count at one site $k$ by an independent geometric count, interpolating between the two integer values by single-unit changes. In a step comparing counts $b,b+1$, the contact probability is the one above with base count $b$ at $k$. The probability this step is used is at most $2z^{b+1}$, since one of the two original counts exceeds $b$. The other sites and all future clocks are independent of these two counts. Summing over $b\ge0$ bounds the probability that the observation through $t_m$ changes by at most $2z/(1-z)$ times the stationary single-unit contact probability, by the geometric probabilities $(1-z)z^b$.

Replace successive sites in $A$ one by one. At each such replacement, the other sites still have the independent product law and are independent of the clocks. Summing the contact estimates over all distances $l\ge m$ gives probability $O_z(m^{-5})$ of any change in the observations through $t_m$. If no such change occurs and the original $T$ is at most $t_m$, the full marks agree. Only the original meeting time needs to be tested. By [Theorem 26](survival.md), its tail at $t_m$ is bounded by the right side of (NZA3), proving the claim.

The same argument proves the bound $|r_{m+1}-r_m|$ in (NZA1). For the tags started at $-m-1,-m,0$, the two left ones meet by time $t_m$ except with probability $O_z(m^{-2/3}(\log(2+m))^{2/3})$ by (NYA1). The tag from 0 has not reached either of them by $t_m$ outside a further error $O_z(m^{-6})$ by localization. Thus the two marks $W_{-m-1,0},W_{-m,0}$ agree on the good event. Multiplying by $x_0+1$ and applying Hölder with arbitrarily high finite moments proves the desired inequality.

## Step 2. The signed sum of initial counts

For a dyadic block $m\le l<2m$ with $m\ge2$ choose signs $\epsilon_l\in\{-1,1\}$ so $\epsilon_l s_l=|s_l|$. Put $A=\{-l:m\le l<2m\}$ and $H=\sum_{m\le l<2m}\epsilon_l(x_{-l}-\mu)$. Then $\mathbb E[H W^A]=0$, since $H$ has mean zero and is independent of the resampled initial profile and the future clocks. By independence of the original geometric counts, $\|H\|_p\le C_{p,z}\sqrt m$ for every even positive integer $p$. Indeed in the expansion of the $p$th moment only index tuples without a singleton can contribute, using at most $p/2$ distinct indices. Therefore
$$
 \sum_{m\le l<2m}|s_l|
 =\mathbb E[H(W-W^A)]
 \le C_{p,z}\sqrt m\,
       \big(m^{-2/3}\log^{2/3}(2+m)\big)^{1-1/p}
$$
by (NZA3) with distance $m-1$. Taking large $p$ and summing over successive dyadic blocks beginning at $n$ proves (NZA1), with an arbitrarily small positive loss in the exponent.

## Step 3. Pair and block response

For $l\ge1$ apply the first identity of (NZ2) at $j=0$ to
$$
 F=(x_0+1)(x_{-l}-\mu).
$$
The first term vanishes by independence since $\mathbb E(x_{-l}-\mu)=0$. The geometric adjoint gives $\Delta_0^*(x_0+1)=(1-z)(x_0-\mu)/z$. In the remaining sum, the difference in the factor $x_{-l}-\mu$ gives the contribution of $\bar\beta_{-l,0}-\bar\beta_{-l-1,0}$ multiplied by $x_0+1$. The difference in $x_0+1$ gives the contribution of $-\bar\beta_{-1,0}$ multiplied by $x_{-l}-\mu$, since $\bar\beta_{0,0}=0$. These computations also hold for $l=1$, where both factors give terms from the same $\mathcal D_{-1}$. Conditional expectation of the marks now shows
$$
 \mathcal R_0((x_{-l}-\mu)(x_0-\mu))
 =\frac{z^2}{1-z}(r_l-r_{l+1}-s_l).
\tag{NZA4}
$$
The density adjustment is zero on this test since the derivative of the product expectation of the two distinct centered coordinates is zero.

By translation invariance the block response is $nd$ plus twice the sum of (NZA4) with weights $n-l$ over $1\le l<n$. The weighted sum of differences $r_l-r_{l+1}$ equals $n r_1-\sum_{l=1}^n r_l$. Also
$$
 \left|\frac1n\sum_{l<n}(n-l)s_l-\sum_{l\ge1}s_l\right|
 \le\frac1n\sum_{k=1}^n\sum_{l\ge k}|s_l|
 \le C_{\epsilon,z} n^{-1/6+\epsilon}.
$$
This proves (NZA2). The bound is uniform in $n$ since $0\le r_l\le1+\mu$. $\square$

