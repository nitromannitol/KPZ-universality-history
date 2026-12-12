# How much a maximizing path can use in one column

Use independent weights $\omega=\operatorname{Exp}(a)+\operatorname{Exp}(b)$ as in [32](../32-scale/slabs.md). Consider an integer rectangle of side lengths at most $C T$ for $T\ge1$. A maximizing path uses ordinary up-right steps and maximizes the sum of all vertex weights on the path between its given endpoints. Including or omitting the endpoint weights gives the same paths.

**Lemma 1.** Fix $C,c>0$. Except with probability at most $C_q T^{-q}$ for every fixed $q\ge1$, simultaneously for every maximizing path $\pi$ in the rectangle whose horizontal displacement is at least $c T$,
$$
 \sum_i \left(\sum_{(i,j)\in\pi}\omega_{i,j}\right)^2
 \le C' T .
 \tag{LM1}
$$
Constants can be chosen for each required $q$. The starting and ending vertices of the paths are not prescribed. The bound concerns the sum of squares, not a maximum uniform in the column index.

## 1. Marked positions along a path

Translate the rectangle into $[0,C T]^2$. Write $u=i+j$ for the level and $i$ for the column, so $u$ goes up one per step and $i$ stays or goes up one. The following elementary estimate will be used twice. At an integer spacing $D$ partition by the indices
$$
 \lfloor u/D\rfloor=m,\qquad \lfloor i/D\rfloor=b .
$$
Suppose bins are marked by tests with probabilities at most $p_0$, with the tests from any distinct time indices $m$ in one residue class modulo five mutually independent. Let $1\le D\le C_1 T$, $C_1$ fixed. For $l\ge1$ the probability of some up-right path visiting marks at $l$ distinct time indices of a fixed residue class is at most
$$
 \big[C_2 (T/(D l))^2 p_0\big]^l .
 \tag{LM2}
$$
For the count choose the $l$ increasing indices among at most $1+2 C T/D$ and the $l$ weakly increasing spatial indices among $1+C T/D$ choices with repetitions. Use the elementary binomial bound $\binom Nl\le(e N/l)^l$, and the fact that $l\le1+2CT/D$ if possible. At any fixed choice multiply the probabilities. This gives (LM2). One path can visit at most two spatial bins in each time bin.

Here is a convenient summation. Use dyadic parameters $R\ge R_0$ and tests as above for $D=R$ or $D=1$, each with probability at most $C_m R^{-m}$ for every $m>0$. For any fixed $P>1$, except with probability $C_q T^{-q}$ every path visits at most $10 T R^{-P}$ marked bins for each such $R$ with $D\le C_1 T$. Indeed use $l=\lceil T R^{-P}\rceil$ in (LM2) and sum over the five residue classes. The bound per class is at most
$$
 (C_m' R^{2P-m})^{\lceil T R^{-P}\rceil}.
$$
Choose $m$ sufficiently large, then $R_0$ large for the base to be at most $1/2$. Below $R=T^{1/(2P)}$ the exponent is at least $\sqrt T$. Above that threshold sum the bases over dyadic $R$. This proves the assertion for any required $q$.

For $D=1$ mark weights at least $R$ and take $P=6$. The exponential tail and this summation give simultaneously for **all** up-right paths
$$
 \sum_{z\in\pi}\omega_z^4\le C' T
 \tag{LM3}
$$
outside the indicated loss, by summing the dyadic bounds with factors $(2R)^4$ and allowing the bounded weights below $R_0$.

## 2. Runs in a single column

Choose $0<\gamma<1/8$ smaller than the minimum possible horizontal fraction of the paths in the lemma, using their length bound $2CT$. For a positive-length segment the horizontal fraction is the horizontal displacement divided by its number of steps. Take the compact band $[\gamma/2,3/4]$ of fractions. The corresponding ratios of horizontal to vertical displacement yield a compact set of labels $p$ in $(m_0,\infty)$ by [33](../33-growth/shape.md). Take $\zeta>0$ as in (SG7) on this set and fix $0<\beta<\min(\zeta,1/2)$.

At dyadic size $R$ use $D=R$. Mark a bin if some maximizing path segment starting in this bin, of length $L\in[R,2R)$ and horizontal fraction $f$ in the band, has a vertex at step $s$ whose horizontal displacement from its start differs from $f s$ by more than $R^{1-\beta}$. One can use all vertices of the full lattice for this test. The probability at each bin is at most $C_m R^{-m}$ for every $m$. To see it fix the two endpoints. With vertical displacement $l$ of order $R$, choose the label with $\rho$ equal to the horizontal displacement divided by $l$. The number of rows is $l+1$, the endpoint column lies within $O(1)$ of $\rho(l+1)$, and $w_{l+1}\le C R^{1-\zeta}$ by (SG7). The optimal score relative to $p$ and $\mu_2$ in the convention of 32 has negative part bounded in every fixed norm by $C_q A_{l+1}$. This follows from (SG13) and the log concave cdf bound for the negative tail as in [33, targets](../33-growth/targets.md). In detail the first absolute moment is bounded by $C A_{l+1}$ using the mean and the upper tail of (SW12), and the cdf secant argument of 32 then gives every fixed negative moment bound in the sense of moments of the negative part. A deviation as stated has transverse displacement $|i-\rho j|$ from the starting characteristic at least $R^{1-\beta}$ in relative coordinates, since $i-f(i+j)=(1-f)(i-\rho j)$. By [SW12](../32-scale/paths.md) this costs every inverse power of $R$ unless the optimal score is below $-c R^{\zeta-\beta}A_{l+1}$, which has the same type of probability bound. There are $O(R^4)$ choices of endpoints, absorbed by choosing the powers higher. The test uses only levels from $mR$ through $(m+3)R$ for time index $m$, so the independence in §1 holds.

Let $r_i$ be the number of vertices in a nonempty column of the path $\pi$. If $r_i$ is large, take its vertical segment of $r_i-1$ steps. Enlarge it inside $\pi$ to nested segments by doubling the number of steps until reaching the full path, with the last increase by a factor at most two. Each segment can be obtained by adding steps on either or both sides. The first segment in this succession of horizontal fraction at least $\gamma$ has fraction at most $(1+\gamma)/2$, since its child of at least half its length has fraction less than $\gamma$.

Descend again from this segment to the vertical run. For a parent of length $L\in[R,2R)$ with fraction in the band and no mark at its starting bin of size $R$, the child's fraction differs by at most $4 R^{-\beta}$, by the two endpoint errors and its length at least $L/2$. Parent segments are optimal for their own endpoints. The sum of these allowed differences is at most $C_\beta (r_i-1)^{-\beta}$ over the descent, since the lengths grow geometrically in the other direction except at the last enlargement. For large $r_i$ this is smaller than $\gamma/2$. All smaller segments before the first crossing have fraction below $\gamma$. Thus without a mark the fractions would stay in the band all the way to the vertical run, which is impossible. There is a marked bin where one of the containing segments starts, with $R\ge (r_i-1)/2$.

Assign each sufficiently large run to one such marked bin, choosing the lower threshold on $r_i$ so $R\ge R_0$. For a single bin of size $R$ all assigned runs lie in an interval of at most $3R+1$ levels of the path since the containing segments start in its time bin and have length less than $2R$. The runs are disjoint sets of vertices. Their total contribution to $\sum_i r_i^3$ at this bin is at most $C R^3$. Use §1 with $P=6$ and sum over dyadic $R\le 2CT$ to conclude, including the bounded shorter runs,
$$
 \sum_i r_i^3\le C' T
 \tag{LM4}
$$
simultaneously on the paths in the lemma, with the asserted probability. Finally
$$
 \sum_i \left(\sum_{(i,j)\in\pi}\omega_{i,j}\right)^2
 \le\sum_{(i,j)\in\pi} r_i\omega_{i,j}^2
 \le \left(\sum_i r_i^3\right)^{1/2}
           \left(\sum_{z\in\pi}\omega_z^4\right)^{1/2}.
$$
Equations (LM3) and (LM4) prove (LM1). $\square$

