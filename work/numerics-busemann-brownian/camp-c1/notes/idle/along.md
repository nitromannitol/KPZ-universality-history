# Uniform estimates along an arbitrarily late part of a ray

Take the fixed uniform-law direction $t=t_*$ with horizontal mean $a$, vertical mean $\mathfrak b(a)$ and ratio $\rho=t/(1-t)$. Use [Theorem 24](uniform.md) on real near winners, [Theorem 30](intrinsic.md) on short slabs and the estimates [19](../../results/19-tilts/STATUS.md), [20](../../results/20-profile/whole-proof-check.md). No separate hypothesis on the stationary moments is imposed.

Let $s\ge0$ be an integer and $u\ge0$. For $y$ reachable from zero, write $|y|=y_1+y_2$ and
$$
 D(y)=B_a(0,y)-L(0,y),\qquad
 \mathcal A_s(u)=\{y: |y|=s,\ D(y)\le u\}.
$$
Take $L$ omitting the terminal site. In particular every site on a recovering path from zero belongs to the corresponding $\mathcal A_s(0)$. For a path $\pi$ from $y$ to $z$, put $D(\pi)=B_a(y,z)-L(\pi)$, where $L(\pi)$ is its actual weight with the final site omitted. The ordinary quantities $A_m,w_m$ are evaluated at $a$ unless otherwise specified.

**Theorem 33. Author proof pending checks.** There are constants $C,c>0$ independent of $s$ with the following two properties.

1. For integers $1\le Q\le n$ and $w=\lceil n/Q\rceil$,
$$
 \mathbb P\left\{\exists y\in\mathcal A_s(u):
   \max_{|k|\le n}\{ B_a(y,y+k e_1)-a k\}
       > C Q\Lambda_a(w)\right\}
 \le C(1+n+u)^C e^{-c Q}.
 \tag{IAL1}
$$
Thus the height of a site selected by a nearly maximizing path is controlled on both its sides on the same row, in the direction where this site could be unusually high.
2. For integers $m\ge1$ consider paths $\pi$ starting at $y\in\mathcal A_s(u)$ and stopping on first entrance at $z$ on row $y_2+m$. Require $D(\pi)\le u$ and put
$$
 \mathcal R(\pi)=\sum_{x\in\pi,\ x\ne z}\omega_x
             -a(z_1-y_1)-m\mathfrak b(a),\qquad
 M(\pi)=\max_{x\in\pi}|x_1-y_1-\rho(x_2-y_2)|.
$$
For $R\ge1$,
$$
 \mathbb P\left\{\exists\, y,\pi\text{ as above}:
     \frac{|\mathcal R(\pi)|}{A_m}+\frac{M(\pi)}{w_m}>
              C(R+u/A_m)\right\}
 \le C(1+m+u)^C e^{-cR}.
 \tag{IAL2}
$$
In particular this gives bounds at the ordinary cost and width multiplied by $\log(2+m)$, with arbitrarily high probability in $m$, for the segment of a recovering path from any fixed earlier level $s$ through the next $m$ rows.

The key point in propagating a large excess is that the *higher* endpoint continues along the recovering path. New tests are therefore performed at other near winners with the same original starting point. A local failure at one of those random sites can be estimated by deleting a slab and using the count of Theorem 24. Only a polynomial in the size of the tested slab is lost.

![Propagation along a selected path and the local deleted slab](along.svg)

## Proof

**Step 1. Local failures at a selected site.** For any integer $d\ge1$ and every site $y$ on level $s$, let $\mathcal B_y$ be a deterministic test event measurable with respect to weights on levels $[s-d,s+d]$. Then
$$
 \mathbb P\{\exists y\in\mathcal A_s(u):\mathcal B_y\}
 \le C(1+d+u)^C \max_{|y|=s,\ y\ge0}\mathbb P(\mathcal B_y).
 \tag{IAL3}
$$
Indeed set the weights in the entire slab of these levels to zero and keep the original terminal profile on level $s+d+1$. In the resulting finite problem, take the maximum from zero to that final level with these terminal rewards. The rewards can be fixed relative to a site on that level and are measurable in the weights on and above it. In the unmodified field, the deficit of a path forced through $y$ at the cut $s$ is exactly $D(y)$ by additivity, domination and recovery. Each full score changes by at most $2d+1$. Thus $D(y)\le u$ gives a deleted-field deficit $\le u+2d+1$, and the number with deleted-field deficit $\le u+2d+1$ is bounded by $\#\mathcal A_s(u+4d+2)$. The deleted-field test is independent of $\mathcal B_y$. Sum over $y$ and use (INU1) at $k=1$, with the case $s=0$ immediate.

For any $y\in\mathcal A_s(u)$ and recovering path from $y$ to $z$, $D(z)\le u$ by concatenation and additivity. For a path with $D(\pi)\le u$ one has $D(z)\le2u$.

**Step 2. Localizing the comparison in short slabs.** Use the classes of [Theorem 30, Steps 1–2](intrinsic.md), first for $w\ge W_*$ as there. Thus $r_j=2^j n$, $q_j=Q+j$ and the threshold sequence is $t_j$, with ordinary comparison at class $j$, sign $\sigma$, and label $b=a+\sigma t_{j+1}$. In [Theorem 29, (IST3)](tails.md) the two displacements $d_\pm$ and height $H=q_j m_j$ for this comparison are deterministic. There is a fixed exponent $P$ such that
$$
 H+d_++r_j\le C r_j^P.
 \tag{IAL4}
$$
Indeed $w_{m_j}(b)\le C r_j/q_j$ by the first dyadic choice. The bounds $A_{m_j}(b)\le C w_{m_j}(b)$ and $A_{m_j}(b)^2w_{m_j}(b)\ge c m_j$ from (TU1) imply $m_j\le C(r_j/q_j)^3$. The column bound follows since $j_{m_j}(b)$ lies in the interval of $w_{m_j}(b)$ columns and $|j_{m_j}(b)-\rho_b m_j|\le C w_{m_j}(b)$, with $\rho_b$ uniformly bounded on the comparison labels.

For the test at a prescribed higher endpoint $y$, allow comparison with $y+\sigma k e_1$, $k$ in the tested class. The two required lower estimates in (IST3) are scores at the anchor $y+\sigma k e_1$ to the two specified columns. They use only weights within $C r_j^P$ levels of $|y|$. The free upper estimate is at $y$. Restrict it first to displacements $l\le C_5 r_j^P$. This restricted test has failure probability at most $C e^{-10 q_j}$ by (IST3), still using at most $C r_j^P$ levels. For a displacement $l>C_5 r_j^P$ the probability of a positive centered score at the prescribed column is at most $C e^{-c l}$. Indeed $l\ge C' H$ with $C'$ as large as needed, the ordinary shape has a linear deficit uniformly in $b$ by [19, (TU3)](../../results/19-tilts/basic.md), and [01, (M3)](../../results/01-moments/proof.md) gives the upper tail. That test uses at most $C l$ levels. Applying (IAL3) to the finite test and separately to the large displacements gives, for each fixed level $s'$ and class $j$,
$$
 \mathbb P\{\text{a comparison fails at some }y\in\mathcal A_{s'}(u),
                 \text{ some tested }k,\sigma\}
 \le C(1+r_j+u)^C e^{-10 q_j}.
 \tag{IAL5}
$$
We have used a union over $k$ and both signs, and taken $C_5$ sufficiently large since $q_j\le r_j$.

**Step 3. Propagating the high endpoint.** We will use a slightly larger fixed failure exponent $D_0$ in place of $10$ in (IAL5). This is permissible by choosing the same exponent in (IST3) throughout [Theorem 30](intrinsic.md) and then choosing $K,W_*$ there. The powers of $r_j$ in (IAL4) and (IAL5) are independent of $D_0$. Only constants change.

Suppose $y$ gives an excess in (IAL1) at $k\ne0$. For positive $k$ this is a positive excess in [Theorem 29, Step 2](tails.md) with the moving left start $y$ and anchor $y+k e_1$. For negative $k$ it is a negative excess with moving right start $y$ and anchor $y+k e_1$. Choose the initial constant in (IAL1) as in Step 2 of [Theorem 30](intrinsic.md). If the comparison succeeds, it gives a new excess greater than $t_{j+1}$ times the new length in the same sign orientation, at a strictly later class $j'$. The new higher endpoint $y'$ is the first entrance of the recovering path from $y$ to the new row. Consequently $y'\in\mathcal A_{|y'|}(u)$. The new lower endpoint is a deterministic translate of the old lower endpoint by $(d_+,H)$ or $(d_-,H)$ according to sign.

In particular the change of the level of the higher endpoint is nonnegative and at most
$$
 C r_j^P+2r_{j'}.
$$
This accounts for the old endpoint gap of at most $2r_j$, the displacement of the lower endpoint and the new endpoint gap of at most $2r_{j'}$. Summing along the successive classes, every high endpoint tested at class $j$ is on a level between $s$ and $s+C' r_j^P$, after increasing $P$ if necessary. Sum (IAL5) over those deterministic levels. With $D_0$ sufficiently large in terms of the resulting polynomial power, the sum over $j\ge0$ is at most $C(1+n+u)^C e^{-cQ}$.

An infinite sequence of successful tests is almost surely impossible. For fixed $s,n,Q$, the number of possible sites and comparison lengths at each class is polynomial in $s+r_j$, since the high site is reachable from zero and its level is in the interval just given. There is a fixed strictly positive lower bound for the subsequent slope thresholds, so [09, (L1)](../../results/09-labels/proof.md) gives a summable bound over the classes, as in Step 3 of Theorem 29. This proves (IAL1) for $w\ge W_*$. To treat $w<W_*$ use $Q'=\lfloor n/W_*\rfloor$ at sufficiently large $n$ as in Step 3 of Theorem 30, and absorb bounded $n$ by the constants.


**Step 4. A local comparison for a near segment.** Fix $m$ and write $W=w_m$, $A=A_m$. For a possible initial site $y$, let $z_0=y+(j_m,m)$, and let $R_y^{\rm ref}$ be the centered score maximizing first entrance at $z_0$. By (TU4) and the bound on the first absolute moment at $j_m$,
$$
 \mathbb P\{ R_y^{\rm ref}<-R A\}\le C e^{-cR}.
$$
The test uses $O(m)$ levels by (TU1), so by (IAL3) the same bound with factor $C(1+m+u)^C$ holds for the existence of a tested $y\in\mathcal A_s(u)$ violating this inequality.

Also, except on probability $C(1+m+u)^C e^{-cR}$, simultaneously at all $y\in\mathcal A_s(u)$ and all paths to first entrance $m$ rows higher, one has
$$
 \mathcal R(\pi)\le A\{R-c_1 M(\pi)/W\}.
 \tag{IAL6}
$$
In fact the fixed-start estimate is (TU2), with a constant adjustment for the final vertical step. Its displacement formula includes the last counted vertex, so including the final entrance changes the transverse distance by at most $\rho$. For localization restrict first to displacements $z_1-y_1\le C_6(m+R)$ and use (IAL3). Larger displacements in $[d,2d)$ for dyadic $d$ starting at a fixed large multiple of $m+R$ cost at most $C e^{-c d}$ at each prescribed start. Indeed $M(\pi)\le 2d+\rho m$, $A/W\le C$, and the large-displacement linear deficit and (M3) from Step 2 apply after decreasing $c_1$. Use (IAL3) in each such range with a deletion of $O(d)$ levels. Summing and absorbing polynomial factors in $R$ by decreasing the final exponential rate proves (IAL6).

For any tested near segment, $D(z)\le2u$ by Step 1, and comparing to $z_0$ gives
$$
 \mathcal R(\pi)\ge R_y^{\rm ref}-u-
          \{ B_a(z,z_0)-a(z_{0,1}-z_1)\}.
 \tag{IAL7}
$$
Indeed $B_a(y,z_0)$ dominates the uncentered reference score and equals $B_a(y,z)+B_a(z,z_0)$ by additivity.

**Step 5. Controlling the height at the later endpoint.** For every fixed $\epsilon>0$, except on probability at most $C_\epsilon(1+m+u)^C e^{-c_\epsilon R}$, simultaneously for all $z$ with $D(z)\le 2u$ reachable as a final entrance from any $y$ in Step 4, we have
$$
 B_a(z,z_0)-a(z_{0,1}-z_1)
       \le A\{C_\epsilon R+\epsilon M(\pi)/W\}.
 \tag{IAL8}
$$
To see this first consider $M(\pi)/W\le R$, then successively $L<M(\pi)/W\le 2L$ for $L=2^j R,\ j\ge0$. In the first case use $L=R$. In every case
$$
 |z_{0,1}-z_1|\le C L W,\qquad
 s\le |z|\le s+C(m+L W)
$$
by (TU1) and the definition of the transverse bound. Take $n'=\lceil C L W\rceil$ with this constant and $Q'=\lceil\eta L\rceil$ for a small fixed $0<\eta<1$. Use (IAL1) at each such level for the sites $z\in\mathcal A_{|z|}(2u)$. The width for that test is at most $C' W/\eta$, so (PF2), (PF4) give
$$
 C Q'\Lambda_a(\lceil n'/Q'\rceil)
 \le C'(\eta L+1)\eta^{-\beta} A,
$$
where $\beta<1$ is the fixed exponent of (PF2). Select $\eta$ so that $C'\eta^{1-\beta}\le\epsilon$. In the first case the whole right side is at most $C_\epsilon R A$, and in the other cases it is at most $A(C_\epsilon R+\epsilon M(\pi)/W)$. As $W\le C m$, the sum over levels and ranges of the failure probabilities is at most $C_\epsilon(1+m+u)^C e^{-c_\epsilon R}$. This proves (IAL8).

Take $\epsilon=c_1/2$ in (IAL8) and combine with (IAL6),(IAL7) and the reference lower bound. The result first bounds $M(\pi)/W$ by $C(R+u/A)$ and then $|\mathcal R(\pi)|/A$ by the same quantity. This proves (IAL2).

## Scope

The polynomial factor in (IAL2) depends on the length of the tested segment, not on the distance to the original start. For a deterministic site the ordinary stationary estimate [20, (PF16)](../../results/20-profile/exits.md) suffices. Here the site can instead be selected by a near-maximizing path from an arbitrarily distant origin. At this stage no covariance sign between two horizontal blocks follows.

