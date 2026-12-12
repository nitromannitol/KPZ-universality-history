# A choice of anchor sites for an entropy bound

Use the selected uniform model and hypothesis (WC1) of [the density calculation](hidden.md), including Lemmas 45–47 there, and (PF1), (PF3), (PF16), (WC2), (WC7) as in [Theorem 41](entropy.md). All statements are conditional author claims. To avoid overloading $m$, write $m_*(D)=m(D,a)$ of (PF1) for an integer $D\ge1$. In particular
$$
 D\le w_{m_*(D)}\le C D,\qquad m_*(D)\le C D^3 ,
$$
and $m_*$ is nondecreasing and dyadic. Write $B^c$ for the cocycle centered by its mean. For $n\ge1$ set
$$
 T_*=2m_*(n),\qquad N_*=n+1+\lceil(1+\rho)T_*\rceil,
 \qquad H=2m_*(N_*)+1,\qquad P=(0,H).
$$
The left receiver has all weights at $0\le r<T_*$ and $x<\rho r$. The right receiver has all other weights at heights at least zero. These are independent sources. For every $i\ge N_*$, the right source determines $B^c((i,0),P)$ by the point-to-point representation, since both starts avoid the left source. Also $H\le C(n+2)^9$.

We seek to represent the left heights $B^c((i,0),0)$, $-n\le i<0$, and right heights for $1\le i\le m$ with any $m\ge1$. The heights are equivalent to the increment blocks since the value at zero is zero. In the construction the middle starts are $i\in[-n,N_*)\setminus\{0\}$ outside a finite buffer about zero. The adjective refers only to the deterministic cutoff $N_*$ on the right. They will be assigned anchor sites on levels strictly above row zero. It is harmless to include extra starts on the right when $m<N_*$. A path to an anchor stops on first entering the anchor row and omits the last vertex. Use its centered score as in Lemma 45.

## Proposition 48. Placement and coding

There is a discrete label $\mathcal B$ with a prefix code of expected length $O(\log(2+n))$ that determines the following choices. The retrieval of a list of columns may also use the specified receiver's own weights. Write $r$ for the dyadic indices $1\le r\le m_*(N_*)$.

1. The buffer is $[-D_0,D_0]$ where $D_0$ has all finite moments bounded independently of $n,m$. Neither receiver will use a weight at any buffer site on row zero to reconstruct the middle heights.
2. A used index $r$ has a dyadic integer parameter $b=b_r\ge2$, a common height $h_r$, and an interval of rows $[t_r,e_r)$ of length $l=l_r$. We have
$$
 r\le h_r-l<h_r<t_r=h_r+l<e_r=h_r+2l\le2r,
 \qquad r/(C b^2)\le l\le r.
 \tag{D48.1}
$$
Use the strip $|x-\rho s|\le2b w_r$ at height $s$. The weights of this strip in $[t_r,e_r)$ form the set $\mathcal D_r$. These sets are disjoint for different indices. The column lists of the anchors at $(x,h_r)$ are recoverable from the label and each side's own weights in rows $[h_r-l,t_r)$ only. In particular they are fixed when any of the weights of $\bigcup_r\mathcal D_r$ change. An invalid rank is treated by a fixed default convention. The total number of anchors at this index is at most $b^2$. Setting $b_r=1$ for unused indices, we have $\sup_{r,n,m}\mathbb E b_r^q<\infty$ for every fixed $q<\infty$.
3. For a middle start on a given side, consider all anchors on that side reachable by a path using only that receiver's weights, excluding buffer sites on row zero. The maximum over such paths of the centered score plus $B^c(z,0)$ at the terminal anchor $z$ equals the desired centered start height. Every maximizing path is a prefix of the true recovering path, by domination and uniqueness. When several anchors attain the maximum, use the earliest anchor in order of increasing $r$, breaking ties within a row by column.
4. At each used $r$, all anchor continuations through row $e_r$ stay in the strip specified above and are pairwise disjoint through $[t_r,e_r)$. The continuation of each anchor there avoids every recovering path from a middle start whose winning anchor is later in this order, up to that winner. For another winner in the same row its prefix ends before $t_r$, so there is no condition on that prefix in the interval.
5. For every used index, the absolute centered anchor heights and $|B^c((x,e_r),0)|$ throughout the top of the strip are bounded by $b^4 A_r$. All centered scores from any anchor in this group to first entrances on row $t_r$ confined to this strip are at most $2 b^4 A_r$. We can require
$$
 l\ge C_{45}(1+4 b^4 A_r/A_l)^{p_{45}}
 \tag{D48.2}
$$
using the constants in Lemma 45.

All assertions of the proposition concern the true field and the labels first chosen from it. During the density comparison the labels are held fixed.

### Step 1. Eligible levels and guard sites

For every integer $i\ne0$ try dyadic $r\le m_*(|i|)$, from largest to smallest. Require the recovering path from $(i,0)$ to stay within $|i|/2$ of the line $x=i+\rho s$ through its first entrance on row $2r$. Assign it to the largest such $r$. If none succeeds it is initially designated for the buffer. The largest absolute index with no success has finite moments of every order, by (PF16) at height two and a union bound. Call the set of starts assigned to $r$ before buffering $G_r$.

For every $p<\infty$, uniformly in $r$,
$$
 \mathbb P\left(\sup_{i\in G_r}|i|>u w_r\right)\le C_p u^{-p}\qquad(u\ge1).
 \tag{D48.3}
$$
In fact when $|i|>u w_r$ with sufficiently large $u$, a start in $G_r$ must have failed the test at $2r$ because $r$ is strictly below $m_*(|i|)$. For starts with $|i|$ between $v w_r$ and $2v w_r$, failure at $2r$ implies a deviation of at least $v w_r/2$ through level $4r$. Partition this interval on each side into a bounded number of intervals of length at most $v w_r/8$, allowing integer endpoints. By order, there must be a deviation at least $v w_r/4$ from one of the endpoint lines. Apply (PF16) with $w_{4r}\le C w_r$ from (D45.1), then sum over $v=u,2u,4u,\ldots$. This proves (D48.3).

For a trial dyadic $b\ge2$ abbreviate $W=w_r$ and $A=A_r$. Impose all of the following tests.
* All $i\in G_r$ satisfy $|i|\le b W/10$.
* The two paths from columns $\pm\lceil b W\rceil$ deviate at most $b W/4$ up to first entrance on row $2r$.
* The number of distinct first entrances to row $r$ from all starts in $[-\lceil b W\rceil,\lceil b W\rceil]$ is at most $b^2$.

Failure has probability at most $C_p b^{-p}$ for every fixed $p$. Use (D48.3), (PF16), and (WC7) after covering the starting set by $C b$ intervals of length $W$. In particular paths from outside the tested interval cannot meet an assigned path before its first entrance on row $2r$, since assigned paths stay within $3bW/20$ of $x=\rho s$ and the guard paths stay farther out.

### Step 2. Choosing a time interval and a list

Take $M=4 b^2$ and $l=\lfloor r/(3M)\rfloor$. Only allow trials with $r\ge C_* b^{p_*}$, choosing constants large enough that (D48.1) and (D48.2) hold. Such constants exist since (D45.1) gives $w_r/w_l\le C b^2$, $A_r/A_l\le C b^{2\alpha}$ once $r\ge6M$. For $j=0,\ldots,M-1$ consider the intervals of rows from $s_j=r+3jl$ up to $s_j+3l$, with candidates $h=s_j+l$, $t=s_j+2l$, $e=s_j+3l$. Impose the test
$$
 |B^c((x,s),0)|\le b^4 A
 \quad\text{at }s=s_j,h,t,e\text{ and } |x-\rho s|\le2bW
 \tag{D48.4}
$$
at every candidate interval. At a fixed $s$, (PF16) gives the bound in every finite norm $C_q A$ at $x=\lfloor\rho s\rfloor$, using (D45.1). By (PF3) under (WC1) the corresponding horizontal maximum of differences over radius $2bW+2$ has $q$th norm at most $C_q b^\alpha A$. There are at most $C b^2$ choices of $s$, so failure of (D48.4) costs at most $C_p b^{-p}$ for any fixed $p$ by taking $q$ sufficiently large.

In each first double interval $[s_j,t)$ make the lists of Lemma 47, separately in each half $x<\rho s$ and $x\ge\rho s$, with the strip of radius $2bW$ about $\rho s$. Require both half scores to be at least $-2 b^4 A$. Test that every list length $N$ satisfies $\log(2+N)\le C b^P$ for a fixed sufficiently large $P$. The failure probability is at most $C_p b^{-p}$ for every fixed $p$. Indeed in (D47.1) we use $R=2b W/w_l\le C b^3$ and $F=2b^4 A/A_l\le C b^6$. The polynomial exponent in that lemma can be taken independent of the moment order. Its proof bounds the count by a polynomial in $R+F$ up to a random term with all moments bounded uniformly, using the same $\delta$ there. Apply a union bound over at most $2M$ lists.

The number of distinct first entrances from the tested start interval is nonincreasing in the entrance height. Its total decrease from $r$ to $2r$ is at most $b^2$. Therefore there is a candidate $j$ where the count does not decrease from $h$ to $e$. Use the first such $j$. In particular paths from these starts with distinct first entrances on row $h$ cannot merge through the counted rows before $e$.

### Step 3. The random parameters and the buffer

For each $r$ use the least allowable dyadic $b$ for which all tests succeed. Declare the level bad if there is none. For large $r$, testing the largest allowable $b$ gives probability of a bad level at most $C_p r^{-p}$ for each fixed $p$. On good levels the selected $b$ has all finite moments uniformly, by testing the preceding dyadic value. The largest $|i|$ assigned to any bad level has all finite moments. Indeed (D48.3), $w_r\le C r$ and Cauchy–Schwarz give a summable bound on each positive moment of the sum over dyadic $r$ of the largest assigned distance times the bad-level indicator.

Let $D$ be at least one and the largest of these exceptional distances and those with no successful level. Choose $D_0$ to be the first integer at least $D$ such that the path from $(-D_0-1,0)$ starts vertically. Then $D_0$ has all finite moments by (M1) in 01. For instance if $D\le R/2$ and $D_0>R$, the path from $(-\lfloor R\rfloor-1,0)$ has a horizontal run of at least $\lfloor R/2\rfloor$ steps, up to a bounded adjustment. By order, every start farther left avoids the row-zero buffer as well. Starts strictly to its right on the positive side avoid the buffer by directedness.

### Step 4. Recovering the column lists and checking separation

Use a level $r$ only if it has a middle start in the stated range after the buffer is imposed. There are $O(\log(2+n))$ possible dyadic levels. At a used level take precisely the distinct first entrance columns on row $h$ of its assigned middle starts. On the left, $2r\le T_*$ since the distance of a left start is at most $n$. All their paths stay in the strictly left half by the initial tests. Similarly every assigned right path stays in the right half. They remain within the strip through row $e$ by the guard estimates. Each prefix between rows $s_j$ and $t$ is optimal among paths with the specified endpoints and restrictions. Its two scores are at least $-2 b^4 A$ by recovery and (D48.4). Thus every chosen column belongs to the receiver's list of Step 2. All the upper bounds in item 5 follow by domination and (D48.4).

Domination bounds all the path scores plus the anchor values in item 3. The designated path of each middle start attains its value, so the stated maximum is exact. The equality condition forces recovery on each step. If a prefix to a winning anchor of strictly larger index $r'$ met the hidden portion of a selected path at $r$, then its start lies between the guards by Step 1. Both paths must have the same first entrance on row $h$ by the choice of $j$ in Step 2. This earlier anchor was admissible on the prefix to the larger index, which stays on the same side until it reaches its winning anchor. For opposite sides the stated intersection is impossible since the prefix stays on its own side. In the same-side case this contradicts the winning order. Distinct anchors at one level stay disjoint in the stated rows by the same count test.

The label encodes $D_0$, a used flag at each dyadic level, and at each used level the parameters $b,j$ and the two sublists of ranks in the lists of Step 2. Include the lengths before sending the ranks. A prefix code costs at most $C\log(2+D_0)+C\sum_r (1+b_r^{P+3})$ bits by the integer code in Theorem 41. Its expectation has the desired bound. $\square$

### Additional right starts

For each requested right start $i\ge N_*$ outside the buffer, allow all the right anchors as above and an extra candidate,
$$
 B^c((i,0),P)-B^c(0,P),
$$
placed last in the winning order. The candidate uses only the right source except for the common height $B^c(0,P)$ that is subtracted. It can be computed by optimizing to the first entrance on row $H$ with terminal heights relative to $P$. Item 3 still holds, as this extra candidate is the true centered height. Item 4 also holds if a winning extra candidate uses the whole recovering path through first entrance on row $H$ as its prefix. Indeed the same guard and count test applies to any such path meeting a selected hidden segment. If it met that segment it would have the same first entrance on row $h_r$, making that earlier right anchor eligible and tied, which excludes an extra winner. All paths from this extra start stay inside the right receiver's source and avoid the buffer deterministically.
