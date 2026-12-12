# Nearby ranks in the two slope differences

Consider the three strict supporting labels $t_0>t_1>t_2$ and the nonnegative differences $U,V,A,B$ of [Theorem 4](meeting.md). Use
$$
 d_U=\mathbb E U_0,\qquad d_V=\mathbb E V_0,\qquad
 \lambda=\frac{\mathbb E A_0}{d_U}-\frac{\mathbb E B_0}{d_V},\qquad
 F=d_Ud_V\lambda>0 .
$$
Keep the middle label $t_1=t_*$ fixed. Allow arbitrary strict supporting outer labels in $[a,1-a]$ for fixed $0<a<\min(t_*,1-t_*)$. The constants below may depend on $a$ and the middle label. Write
$$
 x_{l,i}=(i,l-i),\qquad
 Q_{l,i}=u(x_{l,i+1})-u(x_{l,i}),\qquad
 R_{l,i}=v(x_{l,i+1})-v(x_{l,i}),
$$
using $u=B^0(\cdot,0)-B^1(\cdot,0)$ and $v=B^1(\cdot,0)-B^2(\cdot,0)$ as in Theorem 4. Thus $Q_{l,i}=U_z+A_z$ and $R_{l,i}=V_z+B_z$ for $z=x_{l-1,i}$. Let $U[c,d)$ and $V[c,d)$ denote horizontal sums on row zero with integer indices $c,\ldots,d-1$.

**Theorem 22.** Author proof pending the lead's check. For every integer $K\ge1$,
$$
 \mathbb E[V_0 U[1,K+1)]\ \le\
 \sum_{i=1}^K\mathbb E[R_{0,0}Q_{0,i}]
 \ \le\ C F K^3\log^{14}(2+K+1/F).
 \tag{MV1}
$$
In particular, for $m,n\ge1$ and $N=m+n$,
$$
 \operatorname{Cov}(V[-m,0),U[0,n))
 \le d_Ud_V mn\left(C\lambda N^2\log^{14}(2+N+1/F)-1\right).
 \tag{MV2}
$$
The constant is uniform in the two outer labels. When the term in parentheses is negative, this gives strictly negative covariance of the two discrepancy sums. The conversion to the covariance for the middle label in [Theorem 4, (MC9)](meeting.md) has constants depending on the separation of the labels.

The method counts visits of a pair of ranks after its first descent to distance $K$. The intensity of these first descents equals $F$ even when the expected number of subsequent short visits is large. The remaining middle interval is a basin of the maximum of three shifted profiles from [Theorem 13](shocks.md). This allows the time decomposition and the score of [11, (BA4)–(BA12)](../../results/11-basins/proof.md) with the modification for growing widths in [(G1)](../diffusivity/growing.md).

## First descent and the surviving interval

**Step 1. Ranks on antidiagonals, author proof.** Use the half-open inverse convention from Theorem 4 on an antidiagonal,
$$
 u(x_{l,X_l})\le s<u(x_{l,X_l+1}),\qquad
 v(x_{l,Y_l})\le r<v(x_{l,Y_l+1}),\qquad
 H_l=X_l-Y_l .
$$
Here $s,r$ vary in $\mathbb R$ with Lebesgue measure. The conventions at endpoints of intervals do not affect any integrals. The partitions exist by the ergodic theorem in direction $(1,-1)$, since both increment means are positive. Almost surely for all finite ranks,
$$
 \frac{X_l}{l}\longrightarrow\frac{\mathbb E A_0}{d_U+\mathbb E A_0},\qquad
 \frac{Y_l}{l}\longrightarrow\frac{\mathbb E B_0}{d_V+\mathbb E B_0}
 \qquad(l\to\pm\infty).
$$
Indeed at $x_{l,\lfloor bl\rfloor}$ for rational $b$ the first potential is
$l((d_U+\mathbb E A_0)b-\mathbb E A_0)+o(|l|)$ almost surely by the ergodic theorem for an integer shift and a bounded rounding displacement as in Theorem 4. The second has the corresponding formula. Compare with rational slopes on either side of the displayed limits. The first limit is strictly larger than the second by $F>0$.

In descent from level $l$ to $l-1$ a rank in $Q_{l,i}$ moves to index $i-1$ on the initial subinterval of length $A_z$ and stays at $i$ on the remaining subinterval of length $U_z$, where $z=x_{l-1,i}$. This follows by splitting at $u(z)$, between $u(x_{l,i})$ and $u(x_{l,i+1})$. For $R_{l,i}$ the two lengths are $B_z,V_z$. In particular $|H_l-H_{l-1}|\le1$. Once $H_l\le0$, it stays nonpositive in descent, since an increase through zero requires $U_zB_z>0$, excluded by recovery. Thus each pair has exactly one passage from gap one to zero. If it occurs in this descent with $Y_l=i$, the area of such rank pairs is $V_z A_{z+e_1-e_2}$. Its expectation is $F$ by [Theorem 4, Step 1](meeting.md), after translating the common cell.

For fixed $K\ge1$, each pair also has exactly one first descent to gap $K$ from higher levels, at the largest $l$ with $H_l=K$. Define the finite measure
$$
 \nu(d\omega\,ds\,dr)
 =\mathbf1_{\{Y_0=0,\,X_0=K,\,H_l>K\ \forall l>0\}}
   \,\mathbb P(d\omega)\,ds\,dr.
$$
Then
$$
 \nu(1)=F,\qquad
 \sum_{i=1}^K\mathbb E[R_{0,0}Q_{0,i}]
      =\int\sum_{j\ge0}\mathbf1_{\{1\le H_{-j}\le K\}}\,d\nu .
 \tag{MV3}
$$
For the first identity, partition the first descents at $(l,Y_l)=(0,0)$ by the site $(l',Y_{l'})$ of the subsequent passage from one to zero, using the upper level $l'$ of that passage. Translate each such site to $(0,0)$ by the lattice vector $x_{l',Y_{l'}}$. This shifts the two ranks by the corresponding potential values and preserves Lebesgue measure. The translated disjoint alternatives exhaust all first descents preceding a passage at $(0,0)$, including equality of the two sites when $K=1$. The expected area of the latter passage is $F$. For the second identity partition the pairs with $Y_0=0$, $1\le H_0\le K$ by the site of their first descent to $K$. Translate that site to zero. The tested levels now range over $-j$ for $j\ge0$. Summing over the old horizontal sites of the first descent removes the restriction on $Y_{-j}$. This gives exactly the right side. The partitions are countable, so both exchanges of summation and integration use only nonnegative functions.

**Step 2. The three profiles, author proof.** The restriction defining $\nu$ uses only levels $\ge0$, because all the potential values there are differences from the origin given by the point-to-point limits of [01](../../results/01-moments/proof.md). Hence conditionally on those levels and the two ranks, the weights at levels $<0$ are fresh independent uniforms under $\nu$. In the following estimates all integrals with respect to $\nu$ include its mass $F$. Its environment marginal has density at most $R_{0,0}Q_{0,K}$. Consequently, for any event $D$ of the environment,
$$
 \nu(D)\le C\mathbb P(D)^{1/2}.
 \tag{MV4}
$$
The fourth moments used here and the unit tails with exponent $1/4$ used below are uniform over the three labels. This follows by the ordering of the two increments between their values at the fixed labels $a,1-a$ and [01, (M1)](../../results/01-moments/proof.md).

Define the height
$$
 h(z)=\max\{B^2(z,0)+r,\ B^1(z,0),\ B^0(z,0)-s\}.
$$
With $\nu$-probability one the maximizing label at every site is unique by continuity of the rank measure, even if a difference of cocycles has an atom. On every layer $-j$ with $j\ge0$ let $A_j'$ be the interval of indices where the middle term wins, and $N_j=|A_j'|$. The inequalities for winning are $v(z)>r$ and $u(z)<s$, giving
$$
 A_j'=(Y_{-j},X_{-j}]\cap\mathbb Z,\qquad
 N_j=(H_{-j})_+,\qquad A_0'=[1,K]\cap\mathbb Z .
 \tag{MV5}
$$
Every individual height obeys the maximum update with fresh weights at $j\ge1$, so $h$ obeys the same update. The paths maximizing $h$ from layer $-j$ end in $A_0'$ precisely for starts in $A_j'$. Indeed one can maximize first over paths and then over the three terminal labels, or in the opposite order. A middle winner uses the actual recovering path of $B^1$, unique by [09, Theorem 1, Step 1](../../results/09-labels/proof.md). The same argument gives uniqueness of the path for the other two cases. Thus $A_j'$ is a basin as in [11](../../results/11-basins/proof.md). It is known before drawing the weights on layer $-j$, it is contained in $[1-j,K]$, and it stays empty once empty. Also $N_{j+1}\le N_j+1$ by the two choices of a successor.

For $T\ge1$, if $N_T>0$ then at least one of the $K$ original sites on level zero is reached from level $-T$ by an actual recovering path of the **middle** label. Each site has probability $p_T$ of this event under $\mathbb P$ by [11, (BA3)](../../results/11-basins/proof.md). Thus
$$
 \nu(N_T>0)\le \min\{F,C\sqrt{K p_T}\}
 \le \min\{F,C\sqrt K\, T^{-1/6}\}.
 \tag{MV6}
$$
Use (MV4) on the union of these events, and [11, (BA14)](../../results/11-basins/occupancy.md) with $\beta=2$, which follows from the unit second moment and the triangle inequality.

## Occupation of small widths

**Step 3. A score on one dyadic time block, author proof.** Write $T=1,2,4,\ldots$, $J_0=[T,2T)\cap\mathbb Z$, $D=2+T+K+1/F$ and $\ell=\log D$. We will prove
$$
 \int M_{J_0}\,d\nu
 \le C K^3\ell^{13}\nu(N_T>0)+C D^{-10},
 \qquad
 M_J=\sum_{j\in J}\mathbf1_{\{1\le N_j\le K\}}.
 \tag{MV7}
$$
The estimate is immediate for $T\le C_0 K^3\ell^{13}$ with any fixed sufficiently large $C_0$, by persistence of emptiness. We give the score argument in the remaining case.

Put $h_{j,i}=h(x_{-j,i})$, $w_{j,i}=\omega_{x_{-j,i}}$ and $R=C_1 K\ell^4$. Simultaneously for $j\in J_0$, $1-j\le i\le K$,
$$
 |h_{j,i}-h_{j,i-K}|<R/2
 \tag{MV8}
$$
except on a set of $\nu$-measure at most $D^{-40}$, after increasing $C_1$. Indeed a difference of maxima with the same shifts is bounded in absolute value by the largest absolute difference of the component heights. Each difference is a sum of $2K$ signed unit increments. Apply the tail of Step 2 at a sufficiently large multiple of $\ell^4$, a union bound over at most $C(T+K)^3$ terms, and (MV4). Similarly, for $L=\lceil C_2\ell\rceil$ with $C_2$ sufficiently large, every up-right path segment of $L$ consecutive vertices in the range $j\in J_0$, $1-j\le i\le K$ has at least $L/2$ weights in $[1/128,127/128]$, outside a set of $\nu$-measure at most $D^{-40}$. For this use a union bound over $C(T+K)^2$ first vertices, at most $2^L$ paths and $2^L$ subsets of the vertices, with probability at most $(1/64)^{L/2}$ for a specified subset of at least $L/2$ weights outside the range. Use (MV4) again.

As in (BA4) put $\phi(y)=\min(1,\max(0,1/2+y/(2R)))$ and set $F_j'=0$ when $N_j=0$, $F_j'=1$ when $N_j>K$, and otherwise
$$
 F_j'=\max_{i\in A_j'}\phi(h_{j,i}-h_{j,i-K}).
$$
For $i\in A_b'$ the tests $F_j'$ and $\mathbf1_{\{N_j>0\}}$ are nondecreasing on varying $w_{b,i}$ alone, up to null sets on the slice. In fact the optimal suffix through that site is fixed by the earlier data at times smaller than $b$, including the terminal shifts. Raising the weight can only enlarge the subsequent basins since paths through this site use the middle label. For width at most $K$ the reference for each old term remains outside the basin, so its height stays fixed. An increase to width above $K$ makes the test one. These are also the hypotheses giving the derivative in (BA5). More explicitly, on (MV8) at a visit of time $j\ge b$,
$$
 \partial_{w_{b,i}} F_j'
 =\frac{1}{2R}\mathbf1_{\{x_{-b,i}\text{ belongs to the path from the maximizing index at }j\}}
 \quad (i\in A_b')
 \tag{MV9}
$$
almost everywhere. Maximizing indices are unique when all visit gaps are unclipped, by fixing earlier levels and using the independent center weights at time $j$. The maximum over path scores is piecewise affine and there are finitely many path comparisons for the tested indices on each block. References outside the basin cannot use the indicated site. These observations justify the derivative and monotonicity on the almost every slice used below.

For each dyadic subinterval $J\subset J_0$ write $a_J,b_J$ for its first and last times. Put $L_J'=0$ at $J_0$ and otherwise $L_J'=\mathbf1_{\{N_{b_{\widehat J}}>0\}}$ with $\widehat J$ the parent interval. Define
$$
 E_J=\{N_{b_J}>0,\ L_J'=0\},\qquad
 D_J=\{N_{a_J}>0,\ L_J'=0\}.
$$
For $24 L\le m\le|J|$ let $G$ be the maximum of $L_J'$ and the average of the $m$ smallest $F_j'$ for $j\in J$. It is nondecreasing on the same slices by writing the average as a minimum over $m$-element subsets. Score disjoint windows of consecutive layers as in [(G1)](../diffusivity/growing.md). Namely let $l=\lceil m/8\rceil$, $d=\lfloor m/4\rfloor$ and $d'=d-l+1$. At a visit of rank $l$ through $d$ within $J$, if the layer is not already scored and fewer than $d'$ layers have been scored, select this and the next $L-1$ layers, stopping at the end of $J$ if needed. Let $\lambda_b'$ indicate a scored layer. It is known before drawing that layer since the visit is predictable. Every scored layer has $N_b\le K+L$ by $N_{b+1}\le N_b+1$, and at most $d'+L\le m$ layers are scored. The score
$$
 Z=\sum_{b\in J}\lambda_b'\sum_{i\in A_b'}(2w_{b,i}-1)
$$
vanishes unless $M_J\ge l$, satisfies $|Z|\le m(K+L)$, and has
$$
 \nu\{|Z|>C_3\sqrt{m(K+L)\ell}\}\le D^{-40}.
 \tag{MV10}
$$
Indeed the conditional exponential moment of a scored layer at parameter $\xi$ is at most $\exp(\xi^2\lambda_b'N_b/2)$. Iterating after removing these predictable factors gives the stated bound by Markov's inequality at both signs, since $\nu(1)=F$ is bounded uniformly.

On $E_J$ with $M_J\ge m$, every scored window is complete, as at least $m-d>L$ visits remain on starting it. At least $d'$ layers are scored since otherwise each of the $d'$ eligible visits is scored, a contradiction. At most $d+L$ visits have occurred when the last window ends. On both good events above, $G$ is an average of $m$ visit tests, at least $m/2$ of which are strictly later than all scored layers. Indeed all nonvisits have value one on $E_J$ and all visit tests lie in $(1/4,3/4)$ by (MV8). In the average each such later test gives, by (MV9), a contribution at least $c m/R$ to the derivative sum over scored sites weighted by $w_{b,i}(1-w_{b,i})$. To see this, the maximizing path stays in the basin on every scored layer and has a fixed positive fraction of weights inside $[1/128,127/128]$ in each complete window. The derivative of the average can be taken termwise here, since ties of unclipped test values at different visit times have probability zero by conditioning before the later layer. All other derivative contributions are nonnegative. The uniform integration by parts of [11, (BA6)–(BA7)](../../results/11-basins/proof.md) therefore gives
$$
 \int G Z\,d\nu
 \ge c\frac mR\left(\nu(E_J,M_J\ge m)-2D^{-40}\right).
$$
In this integration the upper data and ranks are fixed, so the density restricting the first descent does not change when a scored weight varies.

For the upper bound subtract $\mathbf1_{\{N_{a_J}>0\}}$ from $G$, which does not change the integral because the subtracted variable is known before the first scored layer. The difference is bounded by one and vanishes unless $D_J$ holds. Apply (MV10) on $M_J\ge l$ and use the deterministic score bound on its exceptional set. Combining the two estimates gives
$$
 \nu(E_J,M_J\ge m)
 \le C R\sqrt{\frac{(K+L)\ell}{m}}\,
     \nu(D_J,M_J\ge\lceil m/8\rceil)+C D^{-30}.
 \tag{MV11}
$$
All polynomial factors in the exceptional terms are absorbed here since $K,T\le D$ and $R=C_1 K\ell^4$.

**Step 4. Summing the visits, author proof.** The intervals with $E_J$ true are the maximal dyadic pieces of the initial nonempty time interval within $J_0$. There are at most $1+\log_2 T$ such intervals, and they are absent when $N_T=0$. Thus
$$
 \sum_J\mathbf1_{E_J}M_J=M_{J_0},\qquad
 \sum_J\mathbf1_{E_J}\le (1+\log_2 T)\mathbf1_{\{N_T>0\}},
 \qquad
 \sum_J\mathbf1_{D_J}M_J\le (1+\log_2 T)M_{J_0}.
$$
The last inequality follows by disjointness within each scale. Sum the left side of (MV11) over $1\le m\le|J|$ and all dyadic $J$, using the trivial bound $\nu(E_J)$ below
$m_0=\lceil C_4 R^2(K+L)\ell^3\rceil$. The constant $C_4$ can be taken large enough that $m_0\ge24L$. The trivial part costs at most $C K^3\ell^{13}\nu(N_T>0)$. The remaining term involving $D_J$ costs at most
$$
 8 C R\sqrt{\frac{(K+L)\ell}{m_0}}\,
   (1+\log_2 T)\int M_{J_0}\,d\nu,
$$
using at most eight repetitions of each rank on the right of (MV11). By increasing $C_4$, absorb it into half the left side. The at most $2T^2$ exceptional terms give (MV7).

Put $D_0=2+K+1/F$. Sum (MV7) over dyadic $T$ using (MV6). Up to $T\le D_0^{18}$ the sum costs at most $C K^3 F\log^{14}D_0$. Above that cutoff, $\sqrt K\,T^{-1/6}$ starts below $F$ up to an absolute constant, and decays geometrically along the dyadic scales. Multiplication by $\log^{13}(D_0+T)$ costs at most $C\log^{13}D_0$ in this geometric sum. The errors $C(D_0+T)^{-10}$ sum to at most $C D_0^{-9}\le C F$. Add the term $j=0$ of mass $F$ and apply (MV3). This proves the second inequality of (MV1).

For the first inequality, $V_0\le R_{1,0}$ and
$$
 U[1,K+1)=u((K+1)e_1)-u(e_1)
 \le u(x_{1,K+1})-u(x_{1,1})=\sum_{i=1}^K Q_{1,i}
$$
by vertical monotonicity of $u$. Translate by one level. Finally the products of terms in the two horizontal blocks at a fixed separation $i$ occur at most $\min(m,n)$ times, all at positive separations at most $N$. Thus their total expectation is at most $C\min(m,n) F N^3\log^{14}(2+N+1/F)$ by (MV1). Since $\min(m,n)N\le2mn$, subtraction of the mean product proves (MV2).
