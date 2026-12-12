# Two competing points on a sequence of scales

Take i.i.d. uniform weights, the interval assumption [(DT1)](diagonal.md) on stationary sums and a horizontal mean $a\in I$ as there. Let $\rho=\rho(a)$ and $\mu=(a,b(a))$. For $z$ on level zero (the antidiagonal through zero), write
$$
 Y(z)=B_a(z,0)+\mu\cdot z.
$$
Fix $0<c_1<C_1<\infty$. For any finite deterministic set $\mathcal I\subset\mathbb Z_{\ge0}$, choose integers $d_i^+,d_i^-$ with
$$
 c_1 2^i\le d_i^\pm\le C_1 2^i,\qquad
 z_i^+=(d_i^+,-d_i^+),\qquad z_i^-=(-d_i^-,d_i^-)
       \qquad(i\in\mathcal I).
$$

**Theorem 3. Conditional author proof pending check.** For every $A_0<\infty$ there are $C,c>0$ depending only on the data above including $A_0$, independent of the choices of points, labels in $I$ and sets of scales, such that
$$
 \mathbb P\!\left\{\max\{Y(z_i^+),Y(z_i^-)\}\le A_0 2^{i\beta}
          \text{ for every }i\in\mathcal I\right\}
 \le C e^{-c|\mathcal I|}.
 \tag{CT4}
$$
By translation, the same estimate holds centered at any deterministic site.

The proof uses a variant of [the extinction argument, (DM4)–(DM5)](../direction/extinction.md). The two side points are compared to a single terminal in a finite ordinary slab. One of the two ordinary paths must cross the actual recovering path from the center. This removes the need to inspect the stationary heights on the far end of each slab. A further estimate for prefixes of ordinary paths makes the trials at a fixed spacing independent up to exceptional events. We use [(DL5), (DL6), (DL11)](../direction/balanced.md), [the version of (BX3) for arbitrary heights](../moments/allscales.md), [the one-point lower tail (AT5)](../../results/15-all-lengths/proof.md) as checked in [the propagation argument](../moments/propagation.md), and [the simultaneous negative event (DK7)](../direction/barriers.md).

## Ordinary paths in separate slabs

A path from $(x,r)$ through $m$ rows to column $y$ means one ending at its first entrance to row $r+m$, with that final weight omitted. Its centered score is the sum of counted weights minus the centering $a(y-x)+b(a)m$. These centered scores add on concatenation. Put $w_m=w_m(a)$ and $A_m=A_m(a)$ as in (DL5). Write $R_{r,m}(x,y)$ for the best of the centered scores, with value $-\infty$ for an unavailable endpoint.

**Step 1. An estimate inside a slab, conditional on (DT1).** Let $t\to\infty$ be a reference width, and suppose that $w_m\asymp t$ and $A_m\asymp t^\beta$, with fixed comparison constants. Suppose two side starts $D^-,D^+$ satisfy
$$
 -C_2 t\le D^-\le-c_2 t,\qquad c_2 t\le D^+\le C_2 t
$$
with $c_2>0$. There is a fixed $B$ such that for any fixed $F>0$, for all sufficiently large $t$ and $v=\lfloor\rho m\rfloor$, with probability at least $p=p(F)>0$,
$$
 \begin{aligned}
 \sup_{|x|\le c_2 t/8} R_{0,m}(x,v)&\le -F t^\beta,\\
 \sup_{x\in\mathbb Z} R_{0,m}(x,v)&\le B t^\beta,\\
 \min_\pm R_{0,m}(D^\pm,v)&\ge-B t^\beta .
 \end{aligned}
 \tag{CT5}
$$
This is uniform over the permitted starts and heights. The constants $p,B$ may depend on $c_2,C_2$ and the width comparisons.

For clarity, split at $s=\lfloor\epsilon m\rfloor$ with $0<\epsilon<1/4$ small. Set $y^\pm=D^\pm+\lfloor\rho s\rfloor$. Choose $B_0$ so each of the following four failures has probability at most $1/16$, uniformly in any fixed such $\epsilon$ for sufficiently large $t$.

* Some centered score through the last $m-s$ rows to $v$ exceeds $B_0 t^\beta$.
* One of the scores $R_{s,m-s}(y^\pm,v)$ is below $-B_0t^\beta$.
* One of the scores $R_{0,s}(D^\pm,y^\pm)$ is below $-B_0 t^\beta$.
* Some centered score through the whole slab to $v$ exceeds $B_0 t^\beta$.

For the upper estimates reverse the counted vertices by a half turn to make $v$ the start and use (BX3). For the lower estimates, the displacements in the last part are within $C_2 t+2$ of $\rho(m-s)$ and in the first within one of $\rho s$. Apply (DL11), (DL5) and (AT5). Indeed $w_{m-s}\asymp t$, $A_s,A_{m-s}\le C t^\beta$, and the first absolute moment of each score is bounded by its mean cost plus twice the expected positive part of the ordinary maximum. Take $B=2B_0$ in (CT5).

In the first $s$ rows take the center tube $|x-\rho r|\le c_2 t/3$ and two side tubes $|x-\rho r-D^\pm|\le c_2 t/4$. These are disjoint. For each center start in (CT5) and either side start, leaving its corresponding tube requires displacement at least $c_3 t$ from the line of slope $j_s/s$ through the start for $\epsilon$ small, since $|j_s-\rho s|\le C w_s$. By (BX3), the probability that any such path leaves its tube and scores above $-(F+2B_0+1)t^\beta$ is at most
$$
 C(1+L)\exp\{-c(c_4 L-C'(F+2B_0+1)L^\beta)\},
 \qquad L=t/w_s.
$$
Indeed $A_s\asymp w_s^\beta$, and at most $C(1+L)$ intervals of $w_s$ starts cover the center. By (DL5), $L\ge c\epsilon^{-\delta}$, so fix $\epsilon$ sufficiently small that this probability is at most $1/16$.

Impose the event that all center paths through the first part confined to their tube score at most $-(F+B_0)t^\beta$. By (DK7) it has probability at least $p_1>0$, since now $L$ is also bounded above by a fixed constant. The event is decreasing and involves only the center tube of the first part. Conditional on it, the two upper estimates and the bound on high-scoring escaping paths still hold with their stated failure bounds, by Harris's inequality. The lower estimate for the last part is independent of this event. In the first part require the side lower estimate for paths confined to their side tubes. Its unconditional failure probability is at most $1/8$ by the escaping bound and the original lower estimate. It is independent of the imposed center event. Thus a conditional union bound gives probability at least $p_1/2$ for (CT5), using the split at first entrance. All uses of unbounded families of paths in this argument can be obtained by truncating to finitely many columns and taking limits.

**Step 2. Simultaneous prefix estimates, conditional on (DT1).** There are independent nonnegative variables $Z_j$ for integers $j\ge-1$ with $\mathbb P(Z_j>z)\le C e^{-c z}$, and constants $\xi,c_5,C>0$, such that almost surely for all $l=2^N$, $N\ge1$,
$$
 \sup_{x\in\mathbb Z}
 \left\{R_{0,l}(0,x)+c_5 w_l^{\beta-1}|x-\rho l|\right\}
 \le C w_l^\beta\sum_{j=-1}^{N-1}2^{-\xi(N-j)}(1+Z_j).
 \tag{CT6}
$$
Use consecutive slabs with initial row $r_j=2^j$ and height $m_j=2^j$ for $j\ge0$, and a first slab $r_{-1}=0,m_{-1}=1$. Abbreviate $v_j=w_{m_j}$. By (BX3), (DL5), (DL6) and a union bound there is a $Z_j$ as above, measurable only in its slab, such that simultaneously for all integer starts $x$ and ends $y$,
$$
 R_{r_j,m_j}(x,y)
 \le v_j^\beta\left[Z_j+C\log(2+|x-\rho r_j|/v_j)
                       -c_6 |y-x-\rho m_j|/v_j\right].
 \tag{CT7}
$$
Indeed partition the starts according to $\lfloor (x-\rho r_j)/v_j\rfloor=k$. For each such interval (BX3) bounds the score plus the centered endpoint displacement with an exponential tail after normalization, uniformly in $k$. The change of reference line costs only a fixed constant in this normalization. Use a threshold increased by a sufficiently large multiple of $\log(2+|k|)$ and sum over $k$. Taking a positive part of the corresponding supremum gives the claimed independent variables.

On a path from zero let $D_j$ be the absolute centered displacement in slab $j$. Its starting deviation from $\rho r_j$ is at most $\sum_{k<j}D_k$. Bound the logarithmic term in (CT7) by $C_\epsilon+\epsilon |x-\rho r_j|/v_j$. By (DL5),
$$
 \sum_{j>k}v_j^{\beta-1}\le C v_k^{\beta-1}.
$$
Taking $\epsilon$ small absorbs all displacement costs from the logarithms after summation into half the negative term in (CT7). The other half dominates $c_5 w_l^{\beta-1}|x_{\rm end}-\rho l|$ since $v_j\le C w_l$ for $j<N$. Finally $v_j^\beta\le C 2^{-\xi(N-j)} w_l^\beta$ by (DL5) with a suitable $\xi>0$. This proves (CT6).

## Placing the comparisons

**Step 3. Events implying an excess on one side, conditional on (DT1).** Take $t=2^i$, $M=M_a$ as in [the thin interval proof](inner.md) and let
$$
 h_i=M(t),\qquad l_i=M(t/H),\qquad m_i=h_i-l_i
$$
for a large fixed power of two $H$, to be chosen. We use only sufficiently large $i$, depending on $H$. Thus $l_i\gg t$ as $i\to\infty$ by (DL5), and $l_i\le h_i/2$ by [(MV45)](../moments/annuli.md) for $H$ large enough. We have $w_{m_i}\asymp t$ uniformly in such $H$ and $i$. Put
$$
 b_i=\lfloor\rho l_i\rfloor,\qquad v_i=b_i+\lfloor\rho m_i\rfloor,
 \qquad D_i^\pm=\pm\lfloor(1+\rho)d_i^\pm\rfloor.
$$
These side offsets obey (CT5) with some fixed $c_2,C_2$. In the slab between rows $l_i$ and $h_i$ impose (CT5), with start columns translated by $b_i$ and thus final column $v_i$. Fix $B$ as in (CT5), take $F>A_0+B+4$ positive, and let $p>0$ be the resulting bound. This choice is independent of any further enlargement of $H$.

The desired prefix event at $i$ consists of
$$
 \sup_x\{R_{0,l_i}(0,x)+c_5 w_{l_i}^{\beta-1}|x-\rho l_i|\}\le t^\beta
 \tag{CT8}
$$
and the existence from each $z_i^\pm$ of a path to column $b_i+D_i^\pm$ at first entrance on row $l_i$ with centered score at least $-t^\beta$ confined on its counted vertices to $|x-\rho r-D_i^\pm|\le c_2 t/4$. Assume these events and (CT5) hold. Then
$$
 R_{0,h_i}(0,v_i)\le (1-F)t^\beta .
$$
In fact a path entering row $l_i$ at distance at most $c_2t/8$ from $b_i$ satisfies the estimate by (CT8) and (CT5). For any other entrance its prefix loses at least $c_7 H^{1-\beta}t^\beta$ from the displacement term in (CT8), using $w_{l_i}\asymp t/H$. Take $H$ large enough for this loss to exceed $(F+B)t^\beta$ and use the second estimate in (CT5). Each side point can on the other hand reach $(v_i,h_i)$ with centered score at least $-(1+B)t^\beta$.

Consider the recovering ray from zero up to first entrance on row $h_i$. If the column is at least $v_i$ then the ray meets the side path from $z_i^+$, and if it is at most $v_i$ it meets the one from $z_i^-$. Indeed both paths start on level zero, and their order cannot reverse while disjoint. At the earlier of their entrance levels a path that has not yet reached the row has strictly larger column than the one that has. At a meeting $P$ the centered optimal score from zero to $(v_i,h_i)$ is at least the centered score of the prefix of this recovering ray up to $P$ plus the centered score of the side suffix. If $P$ is on row $h_i$ it is their common terminal. The prefix score is $B_a(0,P)-\mu\cdot P$, while the side prefix from $z_i^\pm$ has score at most $B_a(z_i^\pm,P)-\mu\cdot(P-z_i^\pm)$. Subtraction and additivity give
$$
 Y(z_i^\pm)\ge(F-B-2)t^\beta>A_0t^\beta
$$
for the side meeting the ray. There is no condition on the stationary heights on row $h_i$.

**Step 4. Counting trials, conditional on (DT1).** At $i$ the displacement required for each side prefix differs by at most two from $\rho$ times its height $l_i\pm d_i^\pm$. The heights are comparable to $l_i$ for all sufficiently large $i$ depending on $H$, with widths comparable to $t/H$. By (DL11) and (AT5) the probability either score falls below $-t^\beta$ without confinement is at most $C e^{-c H^\beta}$. The probability of a path of at least that score leaving its side tube is at most $C\exp[-c(c_8 H-C' H^\beta)]$ by (BX3), exactly as in Step 1. Thus the event of failure of either confined connection has probability at most $C e^{-c H^\beta}$ for all sufficiently large $H$ and then large $i$. This event uses only the corresponding two tubes.

Now restrict to a subset $\mathcal J$ of $\mathcal I$ with indices sufficiently large and spaced by at least a fixed $L=L(H)$. By taking a largest residue class after discarding the bounded initial segment we may have $|\mathcal J|\ge (|\mathcal I|-C_H)/L$. Choose $L$ large enough so that distinct indices use disjoint slabs $[l_i,h_i)$, and so that $N_i=\log_2 l_i$ are distinct, by (MV45). We can also ensure that all pairs of side tubes indexed by distinct $i$ are disjoint, since on either such tube $3 c_2 t/4\le |x-\rho r|\le(C_2+c_2/4)t$. Consequently the (CT5) events are mutually independent. The failures of side connections are mutually independent as well. We need no independence between these two collections.

Write $n=|\mathcal J|$. By the exponential bound for sums of independent indicators the probability of fewer than $pn/2$ successes of (CT5) is at most $e^{-c(p)n}$. For $H$ large the probability of at least $pn/5$ side-connection failures has the same bound. For (CT8), any failure implies by (CT6)
$$
 \sum_{j<N_i}2^{-\xi(N_i-j)}(1+Z_j)\ge c H^\beta
$$
with the sum starting at $-1$. Sum these nonnegative left sides over $\mathcal J$. The coefficient of any $1+Z_j$ is bounded by a constant because $N_i$ are distinct, and the sum of all coefficients is at most $C n$. The exponential moment of this sum at some fixed small positive parameter is at most $\exp(C'n)$ by independence and the uniform exponential tails. Hence for $H$ sufficiently large the probability of at least $pn/5$ failures of (CT8) is also at most $e^{-c(p)n}$. This choice of $H$ is valid since $p$ was fixed earlier. Except for the union of these three exceptional events, at some index the comparison of Step 3 applies, provided $n>0$. Adjusting constants for bounded $|\mathcal I|$ proves (CT4).

