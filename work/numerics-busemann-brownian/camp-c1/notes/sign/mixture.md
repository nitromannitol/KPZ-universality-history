# The variation of the conditional mean across lower starts

Use the independent uniform $[0,1]$ model and the selected direction $t=t_*$ of [01, Corollary 2](../../results/01-moments/proof.md). Write $a:=\mu_1$ and
$$
 S(i,n):=B(ie_1,(i+n)e_1)-an,\qquad v(n):=\mathbb E S(0,n)^2.
$$
As in [05](../../results/05-slab/proof.md) let $\mathcal F_T$ be the sigma field of the weights in rows at least $T$, and put
$$
 A_T(i,n):=\mathbb E[S(i,n)\mid\mathcal F_T],\qquad
 C_T(m,n):=\mathbb E[A_T(0,m)A_T(m,n)].
$$
Let $p_s$ be the probability that recovering paths from zero and $(1,-1)$ have distinct vertices after $s$ steps as in [11](../../results/11-basins/proof.md), and put $p_0:=1$. Write $\Lambda(n):=\Lambda_a(n)$ and $0<\beta<1$ for the scale and growth exponent of [20, (PF1)–(PF3)](../../results/20-profile/proof.md). Statements below have author status pending check.

**Theorem 1.** Proved. There is a fixed $K>0$ such that with
$$
 d_T:=p_{T-1}\log^K(2T),\qquad
 \theta:=\frac{1-\beta}{2-\beta},
$$
the following hold for every integer $T\geq1$ and all positive integers $m,n$. The constants $C$ depend only on the model, direction and the constants of (PF2). For every $\epsilon\in(0,1)$ a subscript $\epsilon$ also permits dependence on $\epsilon$.
$$
 \begin{aligned}
 \mathbb E|A_T(1,n)-A_T(0,n)|&\leq C\Lambda(n)d_T,\\
 \mathbb E|A_T(0,n)|&\leq C\Lambda(n)\min(1,n d_T)^\theta,\\
 \mathbb E A_T(0,n)^2&\leq C_\epsilon\Lambda(n)^2\min(1,n d_T)^{\theta(1-\epsilon)} .
 \end{aligned}
 \tag{MX1}
$$
With $N:=m+n$ and $Z:=\sum_{j=0}^{n-1}A_T(j,m)$, one has
$$
 \left|C_T(m,n)-\frac{\mathbb E Z^2}{mn}\right|
 \leq C_\epsilon\Lambda(m)\Lambda(n)
          \min(1,N d_T)^{1-\epsilon}.
 \tag{MX2}
$$
In particular the conditional contribution $C_T(m,n)$ is bounded below by the negative of the right side.

The geometric input is the entrance count in [11, (BA3)](../../results/11-basins/proof.md). We also use the profile bound [20, (PF2)](../../results/20-profile/proof.md) and the path displacement tail [20, (PF16)](../../results/20-profile/exits.md). The new step is to take the pointwise maximum of a terminal profile and a translate of it after adding a constant. Each entrance for this maximum is an entrance for one of the two profiles. The positions where the two evolved profiles exchange order are controlled by this count. Integrating over the constant bounds the spatial variation of the conditional mean of a block.

![The two profiles and possible paths to their maximum](mixture.svg)

The entrance set for the higher of the two terminal profiles lies in the union of their individual entrance sets. The two end points of a block can change winning profiles only at distinct entrances, except at ties.

## Step 1. Two translations of the same terminal profile, proved

Let $P_y:=-B((0,T),(y,T))+ay$, so $P$ is $\mathcal F_T$-measurable with stationary increments. Let $\mathcal T$ be the random lower slab map
$$
 (\mathcal T P)_i:=\max_{y\geq i}\{R_i^T(y)+P_y\},
$$
where $R_i^T(y)$ is the first-entrance reward centered by the supporting plane as in [19, Proposition 1](../../results/19-tilts/basic.md). The weights of the map are independent of $P$. Recovery, or [20, Step 2 of (PF16)](../../results/20-profile/exits.md), gives
$$
 (\mathcal T P)_i-(\mathcal T P)_{i+n}=S(i,n).
$$
Let $Q_y:=P_{y+n}$ and $\Delta_i:=(\mathcal T P)_i-(\mathcal T Q)_i$. Translating the lower slab gives
$$
 \mathbb E[\Delta_i\mid\mathcal F_T]=A_T(i,n).
 \tag{MX3}
$$
One translates only the independent lower weights for the second conditional expectation. The two maps defining $\Delta_i$ use exactly the same lower weights.

Write $K_P(i),K_Q(i)$ for the maximizing entrance columns in the two maps. Their laws agree since $Q-Q_0$ has the same law as $P$. Almost surely the entrances exist by recovery and are unique, by the continuity of the fresh weights as in [09, Step 1](../../results/09-labels/proof.md). Each map is nondecreasing in $i$ by planar path exchange. For $s\in\mathbb R$ let $K_s(i)$ be an entrance when the upper profile is $\max(P,Q+s)$. If two different columns maximize, take the smallest. The maximum exists, is the larger of the two separate maxima and has entrance in $\{K_P(i),K_Q(i)\}$. Planar exchange gives the same monotonicity for $K_s$. In detail, if starts $i<j$ use respective columns $u>v$, the first-hit paths must intersect. Exchanging their tails gives the two other optimal paths, so $v$ was available to the smaller start too.

## Step 2. The change of winner, proved

Each of the three entrance maps $K$ is stationary under simultaneous translation of its input and output indices. In fact shifting the profiles together by $j$ and subtracting $P_j$ from both preserves their joint law, including the additive constant $s$ in the maximum. Almost surely $K(i)\to\pm\infty$ as $i\to\pm\infty$ by monotonicity and stationarity of $K(i)-i$. Hence
$$
 \mathbb P(K(0)\neq K(1))=\mathbb P(0\in K(\mathbb Z)).
 \tag{MX4}
$$
Indeed each occupied column has exactly one last preimage. Sum the probabilities of $K(0)=y<K(1)$ over $y\in\mathbb Z$ and translate the indices by $-y$.

For $K_P$ the probability on the left of (MX4) is at most $p_{T-1}$. If the first step from zero is east then the paths have the same entrance. Otherwise compare the paths from $(0,1)$ and $(1,0)$ without conditioning on the first step. A meeting by level $T$ would force equal entrance columns, since a path hitting row $T$ cannot do so below level $T$ from either start. The probability of distinct vertices at level $T$ is $p_{T-1}$. This applies equally in law to $K_Q$. Thus for every fixed $s$,
$$
 \mathbb P(K_s(0)\neq K_s(1))\leq2p_{T-1},
 \tag{MX5}
$$
by the inclusion of occupied columns and (MX4).

When $s$ is strictly between $\Delta_0$ and $\Delta_1$, different profiles win at these starts. If their maximizing entrance columns were identical, the sign of $P_y-(Q_y+s)$ at that column would decide both choices in the same way. Thus the event is included in the event of (MX5). For $L>0$, denoting truncation to $[-L,L]$ by a subscript $L$, integration gives
$$
 \mathbb E|(\Delta_1)_L-(\Delta_0)_L|\leq4L p_{T-1}.
 \tag{MX6}
$$
The integration uses only the maximum of the two profiles. The occupations of two separate maps alone would not detect a change from one winning profile to the other.

## Step 3. Removing the truncation, proved

Compare the two maxima at each of their maximizing columns to get
$$
 P_{K_Q(i)}-Q_{K_Q(i)}
 \leq\Delta_i\leq
 P_{K_P(i)}-Q_{K_P(i)} .
$$
For every $u\geq1$, by [20, (PF16)](../../results/20-profile/exits.md) and $w_T\leq C T$ in [19, (TU1)](../../results/19-tilts/basic.md), both entrances are in $[i,i+C uT]$ except with probability at most $C\exp(-c u^\nu)$ for some $\nu>0$. Each deterministic $P_y-Q_y$ has the law of $S(0,n)$. Thus by a union bound and (PF2), decreasing $\nu$ if necessary,
$$
 \mathbb P(|\Delta_i|>u\Lambda(n))
 \leq C T(1+u)e^{-c u^\nu},\qquad u\geq1.
 \tag{MX7}
$$
Take $L=C_0\Lambda(n)\log^K(2T)$ with $K,C_0$ sufficiently large. Integration of (MX7) gives $\mathbb E(|\Delta_i|-L)^+\leq C\Lambda(n)T^{-2}$. Since $p_{T-1}\geq1/T$ by [11, (BA3)](../../results/11-basins/proof.md) and the bound of $T$ on the number of preimages at that level, (MX3) and (MX6) give the first inequality of (MX1).

## Step 4. Spatial averaging, proved

Let $h\geq n$ be an integer. The first bound of (MX1) controls the error on replacing $A_T(0,n)$ by its average over the first $h$ starts. By interchanging the two sums in this average we get
$$
 \begin{aligned}
 \mathbb E|A_T(0,n)|
 &\leq C h d_T\Lambda(n)
 +\frac1h\mathbb E\left|\sum_{i=0}^{n-1}A_T(i,h)\right|\\
 &\leq C\Lambda(n)\left[h d_T+(h/n)^{\beta-1}\right].
 \end{aligned}
$$
We used (PF2) and conditional Jensen. For $n d_T<1$ take $h=\lceil n(n d_T)^{-1/(2-\beta)}\rceil$. For larger $n d_T$ use (PF2) directly. This gives the second bound of (MX1). All finite norms of $A_T(0,n)$ are at most the corresponding constant times $\Lambda(n)$ by (PF3) and Jensen. Interpolating the first norm with a sufficiently high finite norm gives the last bound.

For (MX2) write
$$
 Z=\sum_{j=0}^{n-1}A_T(j,m)=\sum_{i=0}^{m-1}A_T(i,n).
$$
The first inequality of (MX1), the triangle inequality and the uniform moment bounds give
$$
 \mathbb E|A_T(0,m)-Z/n|\leq C\Lambda(m)\min(1,N d_T),\qquad
 \mathbb E|A_T(m,n)-Z/m|\leq C\Lambda(n)\min(1,N d_T).
$$
The differences have bounded moments of all finite orders in the corresponding units. Interpolating with a high finite norm gives the same bounds in norm $1+\epsilon/2$ with exponent $1-\epsilon$ on the minimum. In the product replace each term in turn and apply Hölder's inequality to its difference and the other factor. This proves (MX2).

## At a height chosen by the tested variance

**Corollary 2.** Proved. There are $c,\eta>0$ such that for every sufficiently large $N$, setting $T:=1+\lfloor N^{1-\eta}v(N)\rfloor$ gives
$$
 \mathbb E A_T(0,n)^2\leq C N^{-c}\Lambda(n)^2
 \qquad(1\leq n\leq N),
 \qquad
 C_T(m,n)\geq-C N^{-c}\Lambda(m)\Lambda(n)
 \qquad(m+n=N).
 \tag{MX8}
$$
In particular [05, (B3)](../../results/05-slab/proof.md) gives
$$
 \left|C(m,n)+k_T(0)-k_T(m)-k_T(n)+k_T(N)\right|
 \leq C N^{-c}\Lambda(m)\Lambda(n).
 \tag{MX9}
$$
Here $k_T(d)$ is the covariance of two heights at distance $d$ after subtracting their conditional means as in [05](../../results/05-slab/proof.md). With $N=n$ and the same choice of $T$ in terms of $n$, the variance decomposition gives
$$
 0\leq v(n)-2(k_T(0)-k_T(n))\leq C n^{-c}\Lambda(n)^2.
 \tag{MX10}
$$

Indeed $N^{3/5}\leq v(N)\leq N^{2-\delta}$ for some $\delta\in(0,1/2]$ at large lengths by [17](../../results/17-variance-power/STATUS.md) and [20, (PF2)](../../results/20-profile/proof.md). Apply [18, (DW1)](../../results/18-delayed/proof.md) with $V=v(N)$. This gives $p_{T-1}\leq N^{-1-\eta}$, so $N d_T\leq C N^{-\eta/2}$. Use (MX1) with $\epsilon=1/2$ for the variance and (MX2) for the one-sided covariance. Cauchy–Schwarz and the first bound of (MX8) give (MX9). The residual of a horizontal sum equals a difference of the height residuals by additivity as in [05](../../results/05-slab/proof.md), giving (MX10).

## What remains

The contribution in (MX2) has a nonnegative main term at heights large compared to the length in units $1/p_{T-1}$. The exact (B4) target still requires control of $-k_T(0)+k_T(m)+k_T(n)-k_T(m+n)$ jointly with this term. The power in (MX8) is relative to $\Lambda(m)\Lambda(n)$ and does not give absolute error $O((m+n)^\gamma)$ with $\gamma<1/4$. The conditioning concerns the entire upper half-plane, so (MX1) does not give the natural predictor condition [projective, (J1)](../projective/REPORT.md).
