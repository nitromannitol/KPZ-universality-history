# Amplifying free-line scores after clipping

Work under the assumptions of [117](../117-limits/proof.md). Use the original law for all planes and velocities. In particular at label $d$, put
$$
    R_d(\pi)=\sum_\pi\omega -d(i_{\rm end}-i_{\rm start})
                                   - b(d)(t_{\rm end}-t_{\rm start})
$$
with arriving charge. Use the scale function $A$, slope compact and exponent $\beta$ of [273](../273-variable-quantile/proof.md), with (VQ1)–(VQ2). For width $w$ and integer $t\ge1$ suppose (VQ3) there holds with $T=t$, $s=A(w)/w$. Write $x=(i-v(d)u-c_*)/w$ at station $i$, time $u$ for any real $c_*$. Let $F_j^d(u)$ be the score at station $j$ at time $u$ from the affine line of slope $d$ at time zero.

Take $U\ge1$ and use a hat to indicate the array obtained by clipping each weight to $[-U,U]$. Only the array in the score changes, so $\widehat R_d$ still uses $b(d)$ of the original law.

**Theorem.** Fix $C_1<\infty$. For all sufficiently large $w,L$, assume
$$
            U\le C_1 A(w),\qquad
                  Ltw\,\mathbb P(|\omega|>U)\le c_1               \tag{CA1}
$$
for a sufficiently small fixed constant $c_1>0$. For each $P<\infty$ and prescribed station $j$,
$$
       \mathbb P\!\left(\max_{1\le u\le t}
           |\widehat F_j^d(u)-dj-u b(d)|> L A(w)\right)
                                 \le C_P (1+t)^3 L^{-P}.         \tag{CA2}
$$
For a single duration $t$, in the natural coupling we have
$$
    \mathbb P(\widehat F_j^d(t)\ne F_j^d(t))
      \le C_P(1+t)^3 L^{-P}+ C L^{1-2/\beta}
                                  +C Ltw\,\mathbb P(|\omega|>U).
                                                                  \tag{CA3}
$$
Constants are uniform as in 273, allowing dependence also on $C_1$. There is no spatial or stationary estimate assumed for the clipped law.

## 1. Scores of pieces in a box

Use an arbitrary fixed shift $c_*$. By (VQ8) with $q=1$, the probability of a path with both endpoints in $|x|\le L$ and
$$
          R_d(\pi)/A(w)+|\Delta x|/4>C(1+L^\beta)
$$
is at most $1/4$. Restrict to paths entirely inside the box. The clipped probability of this event is at most $1/3$ by (CA1), since only $O(Ltw)$ sites are tested for such paths. Let $p(z)$ be the clipped probability with threshold $z$ in place of $C(1+L^\beta)$.

For $z$ larger than a fixed constant depending also on $C_1$, every one-step piece has test score at most $z/4$. This follows from (CA1), the fixed plane bounds and $|\Delta x|\le 1/w$ per step. At the first prefix with test score above $z/4$ the score is at most $z/2$. By subadditivity of the absolute displacement the suffix then also has score above $z/4$ for any witness to the event at $z$. Arrival charging separates the two sets of charged sites. Both strict tests are increasing in the independent clipped weights, with disjoint path certificates, so by the product bound of [92](../92-full/tex/paths.tex),
$$
                               p(z)\le p(z/4)^2 .
$$
Choose $z=L/100$. Iterating down to the initial quantile, the ratio of $z$ to that threshold grows at least as $c L^{1-\beta}$. Hence $p(L/100)\le C_P L^{-P}$ for every $P$.

For all paths to station $j$ in the slab it suffices to check boxes centered through each possible vertex in the backward cones of $(j,u)$, $1\le u\le t$, choosing $c_*$ to give that vertex coordinate zero. There are $O((1+t)^2)$ such vertices. Off the summed error, partition a path from its initial site, cutting each time the absolute transverse displacement from the last cut first reaches $L/2$. Each complete piece has displacement at most $L/2+1/w$, stays in the prescribed box about its start, and has $\widehat R_d/A(w)\le L/100-L/8$. The possible last incomplete piece has $\widehat R_d/A(w)\le L/100$. This proves the upper estimate in (CA2). Moreover any path with a complete piece has $\widehat R_d/A(w)<-L/12$.

## 2. Lower scores and coupling

For a prescribed station on the **last** cut let $C_u$ be the best $R_d$ over paths of duration $u$ to it with input free. By (VQ5) and the second line of (VQ4) there is a fixed $B$ such that with probability at least $7/8$, simultaneously for all $0\le u\le t$, $C_u\ge-B A(w)$ and all maximizing paths stay in the box $|x|\le B$ centered through that final station. Indeed first bound the deficits, then bound the supremum of the penalized scores to bound the diameters. Increase $B$ to cover both bounds. By (CA1) for $L\ge B$ the event of no alteration inside this box costs at most $1/8$ in exceptional probability. Thus
$$
       q(B):=\mathbb P\{\min_{0\le u\le t}\widehat C_u<-B A(w)\}
                                                     \le1/4 .
$$
For $z$ greater than a fixed constant reveal the clipped layers backwards to the first duration at which the free score drops below $-z A(w)/4$. Its overshoot is at most $z A(w)/4$ by extending a previous path by one step using a clipped weight. At the stop select a winning input station. The unused layers are independent, and a path to this input with score at least $-z A(w)/4$ for each remaining duration prevents crossing below $-z A(w)$. The shorter remaining horizon only decreases the test probability. This proves $q(z)\le q(z/4)^2$. In particular $q(L/20)\le C_P L^{-P}$. At each of the output times of (CA2) use the corresponding shorter horizon or translate the layers to test a duration ending at time $t$. The union bound proves the lower part of (CA2).

For (CA3), §1 and this lower bound show that all clipped winners to the prescribed endpoint lie in $|x|\le L$ about its line, outside the first error there. Indeed a complete piece would reduce the score below the lower bound, and without one the entire path stays within $L$ of the end. For the original law apply (VQ5) at threshold $\kappa L/4$ and the second line of (VQ4) at $\kappa L/2$ with $\kappa$ from 273. Then all winners stay in this same box, with error $C(L^{-r}+L^{1-2/\beta})\le C' L^{1-2/\beta}$. If there is no alteration in the box, the two maxima agree. The union over these sites proves (CA3). $\square$
