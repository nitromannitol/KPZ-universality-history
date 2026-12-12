# The length of a cell visit under a first moment bound at one slope

Use [Theorem 11](cells.md) at the selected mean $a$ and assume
$$
 c n^\alpha\le \mathbb E|S(0,n)|\le C n^\alpha
 \qquad(n\ge1)
 \tag{CS56}
$$
for one $0<\alpha<1$. This is (WC1) in [21](../../results/21-counts/STATUS.md) at that one mean. Write $M(k)=\min\{2^i:w_{2^i}(a)\ge k\}$, $W=w_T(a)$.

**Theorem 12. Conditional author proof pending check.** Under (CS56), for every $\epsilon>0$, $T>K\ge1$,
$$
 \frac1T\sum_{s=T}^{2T-1}\mathbb E D_K(s)
 \le C_\epsilon T^\epsilon K^{1+\alpha} W^{\alpha-1}\frac{M(K)}{T}.
 \tag{CS57}
$$
This holds also in the two applications to conditional covariance in Theorem 11. If the tangent deficit has both lower and upper quadratic bounds near the selected contact and $\alpha=1/2$, then
$$
 \frac1T\sum_{s=T}^{2T-1}\mathbb E D_K(s)
 \le C_\epsilon K^3 T^{-4/3+\epsilon}.
 \tag{CS58}
$$
For example the horizon $T=\lceil K^{33/16+\delta}\rceil$ for any fixed $\delta>0$ sufficiently small then supplies a cut with loss at most $C_\delta K^{1/4-\delta}$. These assumptions are unproved here. The proof uses (CS2) to find a usable width for the stationary upper profile, (CS15) for a comparison of competing paths, and the killing argument in [the ordered-rank extinction proof](../moments/extinction.md).

## A fresh slab that can kill the interval

**Step 1. An ordinary comparison, conditional on (CS56).** Let $D>0$ be fixed. For every sufficiently large integer $v$ there are deterministic $l\le C_D M(v)$ and $p_D>0$, the latter independent of $v$, such that with probability at least $p_D$ in $l$ ordinary rows the following holds. For all lower starting columns $i$, and all accessible $y\in[-v/8,v/8]$ on first entrance to the top row,
$$
 R_i^l(y)+D v^\alpha
      < \max(R_i^l(-v),R_i^l(v)).
 \tag{CS59}
$$
The scores use $-\infty$ at inaccessible columns. To verify this, use Step 3 of [the record comparison](records.md), with $D^\pm=\pm v$, and a common terminal. We detail why records and their spacing are unnecessary. By (PF14), (PF2), (WC2) in 21 and bounded doubling,
$$
 \Lambda(v)\asymp v^\alpha,\quad w_{M(v)}\asymp v,\quad
 c y/x\le M(y)/M(x)\le C(y/x)^\nu
 \qquad(y\ge x\ge1)
 \tag{CS60}
$$
for some $\nu\ge1$. Let $m'=M(16v)$, $s=M(\lceil v/H\rceil)$ for a large constant $H$, and $l=s+m'$. Choose an integer midpoint $v'$ among the cheap displacements at $m'$. Take the terminal at $j_s+v'$ on row $l$. The first side connections from $\pm v$ to $\pm v+j_s$ at first entrance on row $s$ use cheap displacements. So do the last connections to the terminal. By (TU4), each of the four scores is at least $-B v^\alpha$ except on probability at most $1/16$ with $B$ chosen independently of $H$. By reversal and (TU2) increase $B$ to make the maximum from any start in the last slab to that terminal at most $Bv^\alpha$ with the same probability of failure. In the first slab require all paths confined to $|x-\rho r|\le v/3$ at relative row $r$, starting within $v/8$ of zero, to score at most $-(D+3B+1)v^\alpha$. This decreasing event has probability bounded below for each fixed $H$ by (WC3), since $A_s\asymp(v/H)^\alpha$ and $w_s\asymp v/H$. By (TU2) the probability that any path from those starts leaving that tube, or from either side leaving its tube of radius $v/4$, scores above $-(D+3B+2)v^\alpha$ is less than $1/16$ by taking $H$ large. Indeed its bound has the form $C(1+H)\exp[-c H+C'(D+3B+2)H^\alpha]$. The complementary event is decreasing, hence retains its bound conditional on the central decreasing event. Require the first side connections in their own tubes, independently of this central event, costing at most $1/16$ extra by the escaping bound. The last slab is independent as well. Thus with probability bounded below both side starts score strictly more than $D v^\alpha$ above every central start to the common terminal. Reverse the slab as in [the proof of (DM4)](../direction/extinction.md). One lower start then beats every center score at both side columns. From a start farther left compare using the left side and exchange path tails at the intersection, and from a start farther right use the right side. This gives (CS59) including the accessibility assertion.

**Step 2. A width for the stationary comparison, conditional on (CS56).** Fix a small $\tau>0$, let $L=\lceil K T^\tau\rceil$, and consider a deterministic site $x$ on any fixed row at or below level zero. Use any two copies of the stationary profile as in [the cell proof](cells.md). Center the profile on the row in each copy by adding $a$ times the column. At all but probability $C_J T^{-J}$, with any prescribed fixed $J>0$, there is a dyadic width $v$ with $32K\le v\le L$ such that in **both** copies the following hold. The increase over the centered height at $x$ is at most $C v^\alpha$ anywhere within $2K$ columns, and at least $-C v^\alpha$ exactly $v$ columns to either side. The constant $C$ may depend on $J,\tau$.

Indeed take $N=\lfloor\log_2 L\rfloor$ and use all indices $i$ with $L T^{-\tau/3}\le2^i\le 2^N$. For large $T$, these indices lie in $[\epsilon_1 N,N]$ and number at least $4\epsilon_1 N$ for sufficiently small fixed $\epsilon_1$ depending on $\tau$, since $K\le T$. By (CS60) they satisfy (CS1) with $A_i^*=2^{i\alpha}$. Apply (CS2) in each copy separately at sufficiently large exponent, leaving a positive number of common indices satisfying the required lower comparison at both endpoints. For the interior upper bound use (PF2) in each copy on radius $2K$ and (CS60), since the ratio of the smallest candidate width to $2K$ grows at least as a fixed positive power of $T$. All candidate widths exceed $32K$ for large $T$. These inequalities for two profiles imply the same upper and lower comparisons for their maximum with any relative additive shift, using the maximizing label at $x$ for the lower comparisons. The successful width can be selected using just the upper rows.

## From the horizontal count to the antidiagonal cut

**Step 3. Reduction to rows, conditional on (CS56).** We may suppose $K\le W T^{-2\tau}$ with $\tau$ small. For $WT^{-2\tau}<K\le W$, (CS60) gives
$$
 (K/W)^{1-\alpha}M(K)/T\ge c T^{-2\tau(1-\alpha+\nu)}
$$
since $M(W)\asymp T$ by (WC2). For $K\ge W$ the left side is at least a positive constant. The elementary bound $\mathbb E D_K(s)\le C K^{2\alpha}$ by (PF3) therefore implies (CS57) in the omitted range if $2\tau(1-\alpha+\nu)<\epsilon$.

For all $s$ and starts in Steps 1–2 of [the cell proof](cells.md), require in addition that every winning terminal index be within $C T^{1-\sigma}$ of $t_*s$ for a fixed $\sigma>0$. This costs $C_J T^{-J}$ for all $J$. Indeed $K\le W$ and $w_{4T}\le C T^{1-\delta}$ by (CS12). Apply (PF16) on the first $4T$ rows from each start and use the relation $x+y=0$ on the terminal level to locate every terminal, allowing the $K$ starting offsets. Thus the relevant $r,c$ of (CS52) satisfy $r\le C T^{1-\sigma}$ and
$$
 \theta T\le h:=s-c\le 3T,
$$
with $\theta>0$ fixed sufficiently small. We may restrict (CS52) to such terms at a further additive cost $O(T^{-12})$.

After translating $w_c$ to zero the center lies at $(-c,-h)$ and the two exterior starts lie on its row. For fixed $r$ and threshold shift $\alpha'$ in (CS52), let $J_h$ be the set of columns $i\le h$ such that the path from $(i,-h)$ in the translated combined profile $H^{\alpha'}$ uses a terminal in $[0,r)$ on level zero. In this proof the prime on $\alpha'$ distinguishes a threshold from the exponent in (CS56). Write $n_h=|J_h|$. The sets are intervals by planarity. They are finite almost surely by the same assertion in the two individual fields. For instance a path to the cell must reach row zero in column at least zero, while first entrances from starts tending to $-\infty$ on this fixed row tend to $-\infty$ by order and stationarity. For $h\ge\theta T$ the target cell lies entirely above this row since $r=o(T)$. Every path to the cell from below must hit this row first in a member of $J_h$. In particular emptiness persists at increasing $h$.

Before enlarging the sum in (CS52), use the original exclusions for the exterior horizontal starts, which imply $-c\in J_h$, $1\le n_h\le2K-1$ by order. The translated law in these coordinates is the same for each $c$. For each fixed $h$, summing over the possible $c=s-h$ as $s$ varies gives distinct tested columns $-c$. Consequently after summing (CS52) over the window of $s$, for each $r,\alpha'$ the cell probabilities can be bounded in total by
$$
 \sum_{\lceil\theta T\rceil\le h\le3T}
      \mathbb E[n_h\mathbf1_{\{1\le n_h\le 2K-1\}}]
 \le 2K\sum_{\lceil\theta T\rceil\le h\le3T}
      \mathbb P(1\le n_h\le 2K-1).
 \tag{CS61}
$$
As in (CS53) no union bound over possible terminal columns is needed.

**Step 4. Duration of the small widths, conditional on (CS56).** For $h_0=\lceil\theta T\rceil$ one has
$$
 \mathbb P(n_{h_0}>0)\le\min(1,C r/W).
 \tag{CS62}
$$
Indeed a winning path from that row to the cell starts at a column $\le r-1$, so in its winning individual label some terminal in the cell is used from level $-(h_0-r)$ by continuation. Apply the union bound with $p_{h_0-r}$. The bound $p_{\lfloor c T\rfloor}\le C_c/W$ at every fixed $c>0$ follows from (WC7) and the count in Step 2 of [the antidiagonal conversion](../moments/extinction.md). Explicitly start at $(i,-i)$ for $0\le i\le q$, with $q=\lfloor c_1 T\rfloor$ for sufficiently small $c_1$. Except on probability $O(T^{-4})$ all reach row $q$ within $\lfloor c T\rfloor$ steps by (PF16) and (CS12). Their row-zero first entrances then lie in $[0,q+\lfloor c T\rfloor]$. Distinct endpoints at the tested step require distinct row-$q$ first entrances. These are among the entrances from the stated interval on row zero, with order preserved. The expected number of changes among the latter is $O(T/w_q)$ by (WC7). Divide by $q$ and use (WC2) to obtain the bound.

Uniformly for $h$ in (CS61), the probability that either individual label has a ray to the cell from any column $i<-C_0 T$ on row $-h$ is $O_J(T^{-J})$ for every fixed $J$ and a sufficiently large fixed $C_0$. Indeed such a ray would force first entrance on row zero at a nonnegative column from $-\lfloor C_0 T\rfloor$ in that field by order. Use (PF16) and (CS12). Therefore except on probability $O_J(T^{-J})$ every potential member of $J_h$ satisfies the tests of Step 2 on its row, by a union bound over $[-C_0 T,r]$ and a larger exponent there. All membership tests and the successful-width tests on this row are measurable in the data of the two fields on or above the row.

At $1\le n_h\le2K-1$ outside that exception pick any member of $J_h$ and a successful width $v$ in Step 2. Apply (CS59) with $D$ exceeding twice the constant in Step 2, using the next $l\le C M(L)$ rows below. These comparisons exclude the entire interval $J_h$ since it lies within $2K$ of the chosen center and both outside columns have the required lower comparison. The columns tested on the row are all less than $h$ for large $T$, since $r+L=o(T)$ by $K\le W T^{-2\tau}$ and (CS12). Paths to them from lower rows use only common fresh weights. The ordinary event can be sampled in the first field on the whole slab, conditionally independent of both upper profiles. Thus with probability at least $p_D$ every lower path from the prescribed further row misses the target, and the same is true still lower. For $M'=\lceil C M(L)\rceil$ we have shown
$$
 p_D\,\mathbb P(1\le n_h\le 2K-1)
 \le\mathbb P(n_h>0)-\mathbb P(n_{h+M'}>0)+O_J(T^{-J}).
$$
Summing and using (CS62) gives a bound on (CS61) of
$$
 C K M(L)\min(1,r/W) + O_J(T^{-J+2}).
$$

**Step 5. Conclusion, conditional on (CS56).** The dyadic sum in the version of (CS52) just proved uses
$$
 \sum_{r\text{ dyadic}}\Lambda(r)\min(1/r,1/W)
       \le C W^{\alpha-1}
$$
by (CS60). Hence after division by $T$ the result is at most $C K^{1+\alpha} M(L) W^{\alpha-1}\log^B(2T)/T$ plus the negligible errors. Use (CS60) for $M(L)\le C T^{\tau\nu}M(K)$ and take $\tau$ sufficiently small to absorb both this power and the logarithms into $T^\epsilon$. This gives (CS57). Under both quadratic bounds, (TU1) gives $w_T\asymp\sqrt{T A_T}$ since the deficit sublevel length at level $A_T/T$ is comparable to its square root. Thus (WC2) gives $W\asymp T^{2/3}$ and $M(K)\asymp K^{3/2}$ at $\alpha=1/2$. Substitution proves (CS58).

**First gap.** The estimate is on the signed loss from replacing the observations by their predictors below a distant cut. The one-slope hypothesis and the sign comparison for those predictors are open.

