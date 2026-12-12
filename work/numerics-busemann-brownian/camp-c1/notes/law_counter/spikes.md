# Sparse spikes in a slab of arbitrary width

Use the i.i.d. signed vertex model of [Theorem 1](moments.md), with $\mathbb E|\omega_0|^p<\infty$ for some $p>4$. Fix $0<t<1$, write $B=B_t$, $\mu=\mathbb E B(0,e_1)>m$, and let $S_k=B(0,ke_1)-k\mu$. For a positive integer $H$ consider all the sites in rows $0,\ldots,H-1$. For $u\ge1$ put $q=\mathbb P(|\omega_0|>u)$ and $T_i(u)=\mathbb E[|\omega_0|^i\mathbf1_{\{|\omega_0|>u\}}]$ for $i=1,2$. Assume $q<1$. Generate independently in the slab a small draw $Y$ of law $F$ given $|\omega_0|\le u$, a Bernoulli variable $Z$ of parameter $q$, and a tail draw $V$ of law $F$ given $|\omega_0|>u$. Use independent triples at all sites, independent also of all weights outside the slab. The original weight is $X=(1-Z)Y+ZV$, taking $X=Y$ if $q=0$. Let $\mathcal G$ contain precisely all small draws and all outside weights.

To define the process with all spikes deleted, use the original boundary $U(i)=-B((0,H),(i,H))$ for every integer $i$. This uses only weights at heights at least $H$ by the point-to-point limit. For slab weights $W$ let
$$
P_j(W)=\sup_{\pi}\left(\sum_{x\in\pi,\ x_2<H} W_x+U(i)\right),
\tag{LC7}
$$
where $\pi$ ranges over finite up-right paths from $(j,0)$ first reaching height $H$ at $(i,H)$. Let $S_k^Y=P_0(Y)-P_k(Y)-k\mu$. The upper boundary and centering are unchanged.

**Theorem 2. Proved, author claim pending review.** For every pair of positive integers $n,H$,
$$
\begin{aligned}
\mathbb E\left|S_n-\mathbb E[S_n\mid\mathcal G]\right|^2
&\le 8nH T_2(u),\\
\mathbb E\max_{0\le k\le n}\left|S_k-\mathbb E[S_k\mid\mathcal G]\right|^2
&\le 16nH(1+\lceil\log_2 n\rceil)^2 T_2(u).
\end{aligned}
\tag{LC8}
$$
If $m+2T_1(u)<\mu$, then the suprema defining $S_k^Y$ are attained and
$$
\mathbb E\max_{0\le k\le n}|S_k-S_k^Y|\le 4nH T_1(u).
\tag{LC9}
$$
For $p>5$, $u=\sqrt n$ and $H=\lceil n^{3/2}\rceil$, the two right sides in (LC8) are $o(n)$ and the right side in (LC9) is $o(\sqrt n)$. Thus the functional limit in distribution of $n^{-1/2}S_{\lfloor n\cdot\rfloor}$ is unchanged under either approximation at these scales. A subsequential statement about variance divided by $n$ transferring to zero or to infinity is preserved by the conditional expectation approximation.

The square integrability used here is from [Theorem 1](moments.md). The mechanism is planar ordering. For any fixed site, the starting points that admit a maximizing path through that site form an interval. A site can change a difference of two passage values only near an endpoint of this interval. Summing over translates before using any probability estimate keeps an entire row at cost proportional to $n$, even when its width is infinite.

## Proof

**1. The boundary variational formula, proved.** The original process satisfies
$$
P_j(X)=B((j,0),(0,H)).
\tag{LC10}
$$
Domination and additivity give the upper bound for every path. A path following recovering steps reaches height $H$ almost surely by the bound for $R_1$ in (LC1) and a countable union over sites. This gives equality and attainment.

Here is a common argument ensuring attainment when some sites are modified. Suppose $m+2T_1(u)<\mu$. For every site $|X-Y|\le 2|X|\mathbf1_{\{|X|>u\}}$, so the i.i.d. upper envelope $W^+=\max(X,Y)$ has mean $m^+\le m+2T_1(u)<\mu$. By horizontal ergodicity, $U(i)/i\to-\mu$ almost surely as $i\to\infty$. For each fixed $j$, the strong law in each of the finitely many rows gives, uniformly over the paths in (LC7) ending at $(i,H)$,
$$
\sum_{x\in\pi,\ x_2<H} W_x^+\le m^+(i-j+H)+o(i).
$$
Indeed a path visits an interval on each row. Every centered partial sum through column $i$ starting at $j$ is bounded in absolute value by $o(i)$ uniformly over the stopping column by the strong law. Taking differences bounds the centered contribution of every subinterval by twice that maximum. The objective consequently tends to $-\infty$ uniformly over all choices $W_x\in\{X_x,Y_x\}$. The path going vertically from $(j,0)$ supplies a common finite lower bound by using $\min(X_x,Y_x)$. Thus for each finite set of starts all the suprema are maxima over a common finite random set of paths. The same reasoning applies to any single finite change of an original environment without the additional assumption, using $m<\mu$ and the strong law for $X$.

**2. One site, proved.** Fix a realization with the preceding attainment property. Suppose two configurations differ only at $x=(i,h)$, where the two values are $a$ and $b$. Write $P_j(v)$ for (LC7) with value $v$ there, and $D_j=P_j(a)-P_j(b)$. We claim
$$
\sum_{j\in\mathbb Z}\max_{0\le k\le n}|D_j-D_{j+k}|^r
\le 2n |a-b|^r,\qquad r=1,2.
\tag{LC11}
$$
For a fixed value $v$ the set $A(v)$ of starting indices admitting a maximizing path through $x$ is an interval of integers, possibly empty or unbounded. Indeed take $j_1<j<j_2$ with $j_1,j_2\in A(v)$ and choose the two maximizing paths through $x$. A maximizing path from $j$ crosses one of them at or before level $i+h$, where level means the sum of the coordinates. If it reaches height $H$ by that level, then it has crossed the path from $j_1$, since at its start its second coordinate is no higher and at the end it is higher. Otherwise at level $i+h$ it is at or to the left of $x$, giving a crossing with the path from $j_1$, or at or to the right, giving a crossing with the path from $j_2$. In this last case the path from $j$ is at or to the left of $(j_2,0)$ at level $j_2$. These crossings use that the difference of first coordinates changes by at most one per level. Interchanging tails at a crossing preserves optimality since each tail maximizes the same continuation value there. Hence $j\in A(v)$.

For each $j$, $P_j(v)$ is the maximum of a constant and an affine function of slope one, allowing a missing option. Its derivative almost everywhere is $\mathbf1_{\{j\in A(v)\}}$. The exceptional values can be discarded for all countably many $j$ together. For an interval $A$, at most $2n$ indices $j$ have $\mathbf1_A(j)\ne\mathbf1_A(j+k)$ for some $0\le k\le n$. Integration between $a$ and $b$ gives (LC11) for $r=1$, and $|D_j-D_{j+k}|\le|a-b|$ gives $r=2$.

**3. A row and the conditional projection, proved.** Suppose the joint law of the slab, the proposed single-site changes, and the boundary differences is invariant under horizontal translation. The boundary can be recentered by an additive constant after each shift. Write $\Delta_x S_k$ for the change of $P_0-P_k$ when changing the value at $x$ from $a_x$ to $b_x$. For each $0\le h<H$,
$$
\sum_{i\in\mathbb Z}\mathbb E\max_{0\le k\le n}|\Delta_{(i,h)} S_k|^r
\le 2n\,\mathbb E|a_{(0,h)}-b_{(0,h)}|^r,\qquad r=1,2.
\tag{LC12}
$$
Indeed shift each term to site $(0,h)$. Its starting index becomes $-i$, so summation and (LC11) give the estimate by Tonelli.

Condition on $\mathcal G$ and resample one pair $(Z_x,V_x)$ independently. The new $X'_x$ and $X_x$ are conditionally i.i.d. given $Y_x$. Thus
$$
\mathbb E|X_x-X'_x|^2=2\mathbb E\operatorname{Var}(X_x\mid Y_x)
\le2\mathbb E|X_x-Y_x|^2\le8T_2(u).
$$
Apply the conditional Efron-Stein inequality to $S_n$, which belongs to $L^2$ by (LC1). The inequality has factor $1/2$ for independent resampling. For countably many pairs, project onto the first $M$ of them together with $\mathcal G$. Jensen's inequality bounds each resampling cost of the projection by that of the original variable. Letting $M\to\infty$ gives the stated version by $L^2$ martingale convergence. Combining (LC10), (LC12) and the factor $1/2$ gives the first bound in (LC8).

For the maximal version put $J=\lceil\log_2 n\rceil$ and $Q_k=S_k-\mathbb E[S_k\mid\mathcal G]$. The same bound applies to the increment over every translated interval of the same length. For each $k\le 2^J$, decompose $[0,k)$ into aligned dyadic intervals, at most one of each length. Cauchy-Schwarz gives
$$
\max_{k\le2^J}|Q_k|^2\le (J+1)\sum_{j=0}^J\sum_{\ell=0}^{2^{J-j}-1}
|Q_{(\ell+1)2^j}-Q_{\ell 2^j}|^2.
$$
The expectation of each inner sum is at most $8\cdot 2^J H T_2(u)$. Since $2^J<2n$, the second bound follows.

**4. Deleting spikes, proved.** Assume the extra mean condition in (LC9). Give every site $x$ in the slab an independent uniform clock $C_x$ on $[0,1]$, independent of all draws and the exterior. Replace $X_x$ by $Y_x$ at time $C_x$. By Step 1, for the finitely many starts $0,\ldots,n$ the relevant paths use a common finite set of sites almost surely, uniformly over time. No two clocks coincide almost surely. Thus the maximum discrepancy is bounded by the sum over all sites of the maximal absolute change at each individual clock ring.

Condition on $C_x=s$, using independent clocks for every other site. The law for a single change at $x$ is the same as taking the entire random slab at time $s$, forcing the value at $x$ to $X_x$ for the before value, and to $Y_x$ for the after value. The proposal at every site is the pair $(X_x,Y_x)$ and these pairs together with the configurations and boundary differences are horizontally stationary. The estimate (LC12) uses only the environment off the changed site and this pair. Integrating (LC12) at $r=1$ over $s\in[0,1]$ and summing rows gives the expected maximal discrepancy at most
$$
2nH\,\mathbb E|X_x-Y_x|\le4nH T_1(u).
$$

**5. Consequences, proved.** For $u=\sqrt n$ one has $T_i(u)\le n^{(i-p)/2}\mathbb E|\omega_0|^p$. With $H=\lceil n^{3/2}\rceil$ and $p>5$, the squared maximal bound in (LC8) divided by $n$ is at most $C n^{(5-p)/2}\log^2(2n)$ and the bound in (LC9) divided by $\sqrt n$ is at most $C n^{(5-p)/2}$. The latter mean condition holds for all sufficiently large $n$. Both normalized maximal discrepancies converge to zero in probability, hence also in the Skorokhod metric on $D[0,1]$. The first line of (LC8) controls the difference of variances for the projection by orthogonality.

## Scope

The result allows infinite horizontal width for a finite height. It does not estimate the effect of changing the upper boundary to a stationary boundary for the clipped law or of deleting spikes above the slab. The $L^2$ statements are for resampling or conditional projection. The bound for actual deletion in (LC9) is in $L^1$. The projection retains the conditional mean effect of the spikes.
