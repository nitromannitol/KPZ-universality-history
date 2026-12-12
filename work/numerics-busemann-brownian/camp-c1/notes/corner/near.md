# The number and separation of competing terminal sites

Let $(D_i,B_i)_{i\in\mathbb Z}$ be i.i.d. pairs, allowing arbitrary dependence within each pair. Assume that $D$ has density between fixed positive multiples of $e^{-\lambda_+x^+-\lambda_- x^-}$ on $\mathbb R$, with $\lambda_+,\lambda_->0$, and that $B\ge0$ with $\mathbb P(B>x)\le C_0 e^{-c_0 x}$ for $x\ge0$. Write $d=\mathbb E D$, $S_0=0$, $S_i-S_{i+1}=D_i$. For arbitrary deterministic finite rewards $R_i$ on a nonempty finite set $J$, put
$$
 H_i=R_i+S_i+B_i,\qquad
 A(u)=\{i\in J:H_i\ge\max_{j\in J}H_j-u\},\qquad N(u)=|A(u)| .
$$
The following statements are author claims.

**Theorem 1.** Proved. For every integer $k\ge1$, $u\ge0$ and $L\ge64$,
$$
 \mathbb E N(u)^k\le C_k(1+u)^{2k},\qquad
 \mathbb P(\operatorname{diam} A(u)\ge L)\le C\frac{u}{\sqrt L}.
 \tag{NM1}
$$
The constants depend only on the displayed law bounds and on $k$ when indicated. This includes the whole family of [the velocity interpolation](velocity.md), with constants independent of its parameter. Random rewards independent of this family are allowed by conditioning.

For example, at the terminal line of (VE9), (NM1) applies with the rewards given by arbitrary realized bulk passage values from one fixed root. It does not compare two maximizing columns chosen with different reward vectors without a bound on the change in the rewards.

## A sparse version of the walk comparison

If $J$ has pairwise distances at least $l\ge1$ and all $B_i=0$, then
$$
 \mathbb E N(u)\le C(1+u^2/l). \tag{NM2}
$$
In the proof of (VE1), use $b_j(0)\le1+2j/l$ in place of $2j$. In the absorption step use the supremum of $b_j(u)/(1+j/l)$ over the same range of $j$. The ratio of the denominators at $2^{r+1}j$ and $j$ is at most $2^{r+1}$, so exactly the same coefficients in (VE4) work.

Here is a resampling consequence. Let $L\ge1$ be an integer. Take any finite collection of disjoint integer intervals $C$ of length at most $K L$ with distances between different intervals at least $L$. Keep only intervals intersecting $J$. Let $a_C,b_C$ be their left and right endpoints. Write
$$
 Z_C=\max_{a_C\le j\le b_C+1}|S_j-S_{a_C}+d(j-a_C)|
                     +\max_{a_C\le j\le b_C} B_j.
$$
This depends only on the pairs inside $C$. It has
$$
 \mathbb P(Z_C\ge v\sqrt L)\le C_K e^{-c_K v}\qquad(v\ge0). \tag{NM3}
$$
For the centered walk use both signs of its exponential martingale, stopping at the first exceedance or the interval length. Normalization costs at most $e^{C K L\theta^2}$ at $|\theta|$ small by the uniform exponential moments, so choose $|\theta|=c/\sqrt L$. For the marks bound the union over $KL$ sites by $C_0 K L e^{-c_0 v\sqrt L/2}$ at threshold $v\sqrt L/2$. For $v\ge1$ absorb the factor $L$ by reducing the exponent, and for $v<1$ use the bound one.

Let $Y_C$ be any nonnegative function of the pairs in $C$. For $0\le u\le\sqrt L$ we claim
$$
 \sum_C\mathbb E[Y_C\mathbf1_{\{A(u)\cap C\ne\varnothing\}}]
 \le C_K\sum_{v\ge0}(1+v)^2
           \sup_C\mathbb E[Y_C\mathbf1_{\{Z_C\ge v\sqrt L\}}],
 \tag{NM4}
$$
where $v$ on the right runs over integers. In each $C$ choose a deterministic $j_C$ maximizing $R_j-dj$ on $J\cap C$, breaking ties by the first index. For this particular $C$ resample its pairs by an independent copy. Write $\widetilde S$ for the resulting walk. With probability at least $1/2$, the new $\widetilde Z_C$ is at most $K'\sqrt L$ for a constant $K'$ by (NM3). On this event, if $C$ met $A(u)$ before resampling and $Z_C<(v+1)\sqrt L$, then
$$
 R_{j_C}+\widetilde S_{j_C}
 \ge \max_{C'}(R_{j_{C'}}+\widetilde S_{j_{C'}})
             -C_K'(1+v)\sqrt L .
 \tag{NM5}
$$
Indeed the original best marked score in $C$, relative to $S_{a_C}$, is at most $R_{j_C}-d(j_C-a_C)+Z_C$. The new unmarked score there loses at most another $\widetilde Z_C$. Every old unmarked score at another representative is at most its marked score, since the marks are nonnegative. Its change relative to the common reference on the left of $C$ is at most $Z_C+\widetilde Z_C$, by the change in the sum across $C$. This proves (NM5), including when the original anchor $0$ is inside $C$ since only differences were used.

Now split according to $v\sqrt L\le Z_C<(v+1)\sqrt L$. Intersecting the original event with $\widetilde Z_C\le K'\sqrt L$ costs at most the factor two when bounding its contribution from above by the contribution on the intersection. The event (NM5) is independent of the original pairs in $C$, including $Y_C$ and $Z_C$. Its probability uses the unaltered product law. Thus after summing over $C$, the sum of those probabilities is bounded by $C_K(1+v)^2$ by (NM2) on the representatives. This proves (NM4).

## A gap between two groups

Take two nonempty disjoint subintervals $C^1,C^2$ of a given cell $C$, with the first to the left of the second. Assume $C$ is their integer convex hull and the gap $G=C\setminus(C^1\cup C^2)$ has at least $c_*L$ indices. In each group use only the rewards on $J\cap C^i$. Omit a choice if either group contains no reward. Write $M_1,M_2$ for the two maxima of the marked scores and $N_1,N_2$ for the numbers of sites within $u$ of the respective maxima. The latter two variables depend on disjoint groups of pairs. The difference $M_1-M_2$ is a function of their internal pairs plus $\sum_{j\in G}D_j$, so at fixed groups
$$
 \mathbb P(|M_1-M_2|\le u\mid (D_j,B_j)_{j\notin G})\le C_{c_*} u/\sqrt L .
 \tag{NM6}
$$
Use the upper density bound (VE2), enlarged for bounded lengths by the one-site density bound. Including the mark of each site in its own group ensures this independence even when its two coordinates are dependent.

If $G$ can be divided into two consecutive pieces each of length at least $c_* L/3$, then also
$$
 \mathbb P(|M_1-M_2|\le u,\ Z_C\ge v\sqrt L)
 \le C_{K,c_*} e^{-c_{K,c_*}v} u/\sqrt L. \tag{NM7}
$$
Indeed $Z_C$ is at most the sum of the four corresponding local quantities in (NM3) over the two groups and the two pieces of the gap. On the event in question one of these quantities is at least $v\sqrt L/4$. Retain that event and condition on the pairs outside a gap piece other than this part. The unused gap piece supplies (NM6), and then (NM3) controls the retained event. Sum the four bounds.

For later use, a finite number of families of such cells, depending only on $k\ge2$, suffice to cover every ordered $k$-tuple of sites of diameter in $[L,2L)$ when $L\ge32k$. More precisely, the sites of each tuple lie entirely in the two outer groups of one cell, with at least one in each group. Each family has the spacing and length conditions of (NM4), and $c_*$ may depend on $k$ only. To see this, divide the line into consecutive blocks of length $b=\lfloor L/(8k)\rfloor$, lying between $L/(16k)$ and $L/(8k)$. Sort the tuple, retaining repetitions. A consecutive gap of size at least $L/(k-1)$ occurs in the sorted list. Take the first outer group from the block of the first tuple element to the block immediately before this gap in the list, both endpoint blocks included. Take the other group from the block immediately after the gap to the block of the final tuple element. Thus the unused whole blocks between the groups have length at least $L/(k-1)-2b\ge L/(2k)$. The total length of these blocks and both groups is at most $2L+2b\le3L$. The positions of the four endpoint blocks relative to the first one have only a bounded number of choices depending on $k$. For each choice divide the possible first block indices into residue classes modulo $100k$. Cells in the same resulting family then have distance at least $L$. Keep only cells intersecting the finite support in both groups. The gap is long enough for (NM7).

## Proof of the theorem

First take $k=2$ in the cell construction. If two points of $A(u)$ have separation in $[L,2L)$, then some cell meets $A(u)$ and its two group maxima differ by at most $u$. Apply (NM4) with $Y_C=\mathbf1_{\{|M_1-M_2|\le u\}}$ and use (NM7). For $L\ge64$ and $u\le\sqrt L$ the resulting probability is at most $C u/\sqrt L$. Sum over the scales $L,2L,4L,\ldots$. If $u>\sqrt L$ the desired bound follows by increasing $C$. Noninteger $L\ge64$ may be rounded down. This proves the diameter assertion.

For the first moment with marks, use (NM4) on singleton cells of length one separated by at least one, with $Y_C=1$, when $u\le1$. For general $u$ the same proof of (NM4) permits $u>\sqrt L$ by replacing $(1+v)^2$ on the right with $(1+v+u/\sqrt L)^2$, directly by (NM2). Applying (NM3) to these singleton cells proves $\mathbb E N(u)\le C(1+u)^2$.

Proceed by induction on $k\ge2$. Set $A_k(M)$ equal to the maximum of one and the supremum of $\mathbb E N(u)^k/(1+u)^{2k}$ over all deterministic rewards on supports of cardinality at most $M$ and all $u\ge0$. This quantity is finite for any fixed $M$. The lower-order bounds are uniform in $M$ by induction. For $0\le p\le k$, Hölder interpolation gives for an internal group count
$$
 \mathbb E N_j^p\le C_k(1+u)^{2p} A_k(M)^{(p-k+1)^+}.
 \tag{NM8}
$$
For $p\le k-1$ use the bound at $k-1$, and on the last interval interpolate between the exponents $k-1$ and $k$.

Count the ordered tuples in $N(u)^k$. Those of diameter less than $L_0=\lceil32k(1+u)^2\rceil$ number at most $N(u)(2L_0+1)^{k-1}$. Their expectation is at most $C_k(1+u)^{2k}$ by the first moment. For each dyadic multiple $L$ of $L_0$ use the cell construction for tuples of diameter in $[L,2L)$. If a tuple has $p$ entries in the first group and $k-p$ in the second, $1\le p\le k-1$, then up to a factor at most $2^k$ its count in a cell is bounded by
$$
 \mathbf1_{\{A(u)\cap C\ne\varnothing\}}Y_C,
 \qquad Y_C=N_1^p N_2^{k-p}\mathbf1_{\{|M_1-M_2|\le u\}}.
$$
Take $r=1+1/(4k)$. Both $pr,(k-p)r$ are at most $k$, and the sum of their positive excesses over $k-1$ is at most $k(r-1)=1/4$. By (NM6), independence of the group counts and (NM8),
$$
 \mathbb E Y_C^r\le C_k (u/\sqrt L)(1+u)^{2kr} A_k(M)^{1/4}.
$$
Use Hölder and (NM3) in (NM4) to sum over cells. The expectation for this scale is bounded by
$$
 C_k(u/\sqrt L)^{1/r}(1+u)^{2k} A_k(M)^{1/(4r)}.
$$
Here the exponent in the tail sum over $v$ is reduced by the positive factor $1-1/r$. The sum over $L$ is bounded by $C_k(1+u)^{2k} A_k(M)^{1/(4r)}$ by the definition of $L_0$. Consequently
$$
 A_k(M)\le C_k(1+A_k(M)^{1/(4r)}).
$$
This implies a bound independent of $M$, concluding the induction.

## A version with derivative marks

Under the interpolation (VE5), for each fixed $r\ge1$, $q>0$, choose its exponent $p\ge\max(2,rq)$. Then
$$
 \left\|\sum_{i\in A(u)}|V_s(D_i,T_i)|^q\right\|_r
 \le C_{q,r,p}(1+u)^2. \tag{NM9}
$$
Indeed condition on $D$, write $Q_i=R_i+\max(S_i,S_{i+1})$, and separate the possible values of $T_i$ into intervals $[l,l+1)$. An index counted in this interval must be within $u+l+1$ of the maximum of $Q$. The conditional $L^r$ norm of its marked contribution is at most $C e^{-cl}$ by (VE6) and $rq\le p$. Sum these conditional bounds over all such sites and then take the $L^r$ norm over $D$. Use (NM1) for $Q$, which has the form in Theorem 1 with $B_i=D_i^-$ and so meets the same hypotheses. Summing over $l$ proves the claim.

The near-maximal score count and the diameter concern the terminal line in an independent product comparison. No bound on the same quantities with a stationary Busemann walk in place of the independent input has been proved here. These estimates do not determine the sign in (VE10) or (SW12).
