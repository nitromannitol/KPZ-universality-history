# Three paths at a selected loss

Use the ordinary price and level experiment of [288](../288-loss-resampling/proof.md), with the affine line $H_i(0)=di$ and final time $T$. Denote the value of terminal zero by $F$, that of terminal $k$ by $G$, and the priced maximum by $\mathcal M=\max(F,G+\lambda)$. In the level measure (LR1) a loss at age $s$ has cut time $t=T-s$ and satisfies
$$
      \mathcal L_s<u<\mathcal L_{s-1}.
$$
The boundary at the next cut is $x$, and the boundary on the cut $t$ is $x-1$. There are three paths associated with the loss. Select them with a fixed priority among tied maximizers for each endpoint problem.

1. $P$ is an optimal history to station $x$ at time $t$.
2. $L$ starts at $(x,t)$, stays at $x$ at $t+1$, then optimizes to zero.
3. $D$ starts at $(x,t)$, moves to $x+1$ at $t+1$, then optimizes to $k$.

In fact both first children are accessible. The left one is strictly left preferring and the right one strictly right preferring. Let $a,b$ denote their respective winning continuations including the child weights, with the price on the right. Then $a<b$ and
$$
                  H_x(t)+b>H_x(t)+a>u .
$$
The paths $L,D$ after their first steps have different strict preferences along their whole lengths. Write $D_j$ for the station of $D$ at $t+j$ and $P_j$ for that of $P$ at $t-j$.

## 1. Upper deviations off the paths

Take any test determined by the price, level, cut, station, the selected paths and **the weights on their union**. With these data given, the test is an increasing Borel event in the other weights. Suppose its ordinary independent probability in these other weights is at most $p$ for every such choice. Then
$$
               \mathcal P_R\{\text{test}\}\le 2R^2 p .           \tag{LP1}
$$
The test may depend on the geometry, and the estimate pays no factor for a number of possible ages or station positions. It also holds with the shell in (LR1) replaced by $0<\mathcal M-u\le2R$.

Indeed fix the price and absolute level. Expand by the cut, $x$ and the three proposed paths, and condition on the weights on them. The requirement of that selection, strict loss and $\mathcal M\le u+2R$ is decreasing in all remaining weights. To verify this, decrease any of the other weights. All three designated paths still have their old values and win with the old priorities. The two children keep their preferences and the same scores. Therefore the two successive boundaries stay fixed, with the same $a<b$. The earlier left maximum cannot increase, and the candidate $H_x(t)+a$ remains above $u$. Also the full maximum cannot increase and remains above $u$. Price ties can be excluded at every such comparison almost surely in the integrations. Equivalently use strict preference inequalities for the children and at their parent, and the fixed-left-set formula for $\mathcal L_s$, which are valid off the price null sets. The boundaries at accessible sites are then specified without any other tie conventions.

The covariance inequality between a decreasing and an increasing event under the remaining product measure gives the conditional bound by $p$ times the probability of the selection. For one variable the inequality follows from the sign of the product of two differences and for finitely many by conditioning successively. Sum and integrate. The selected measure retaining only the upper gap bound has mass at most $2R^2$ by the strict-loss triangle in 288. This proves (LP1). In particular, among any $O(R^{3+\delta})$ positions chosen outside the paths from the stated data, a weight above $cR$ has summable mass on dyadic shells if $0<\delta<r-5$ and $c>0$.

## 2. Increasing weights on the future side

On a loss, increase any collection of weights with stations $i\ge D_j$ at times $t+j$, $1\le j\le m\le s$, by a total of $v$. Keep $\lambda,u$ fixed. The following facts will be used.

* No path winning the left preference from any site at time $t$ can use a strictly increased weight. Indeed consider the last increase visited. From there the path ends to the left of $D$, hence meets $D$ at or after that increase. At this meeting the old continuation along $D$ to $k$ is strictly better than any continuation to zero after pricing. Its value can only have increased, and the tested continuation to zero has no further increases. This gives a strict contradiction. The same argument applies from later sites to a winning path that uses an increase after its first site.
* Thus the left-restricted maximum at time $t$ cannot increase. A newly left-preferring station would require either an improved left path or a decreased right score, neither possible. The older comparison $\mathcal L'_s<u$ follows, using primes for the changed array. At $t+m$ the preferences are unchanged and heights can only be higher. The old left maximum there was above $u$ since it was already above $u$ at $t+1$. Consequently there is a new crossing between $t$ and $t+m$ in the sense of a strict loss, apart from level endpoints. Its time $t'$ satisfies
$$
               t\le t'<t+m,\qquad 0<\mathcal M'-u\le2R+v .
                                                               \tag{LP2}
$$
Here and below the original gap is at most $2R$.
* At time $t+1$ the station $x+1$ retains right preference by the first observation. At that time any station $i\le x+1-m$ cannot reach an increased site, since $D_j\ge x+1$ and only $j-1$ steps are available. The new station $x'$ at $t'+1$ lies within $m$ of $x$. To verify this, recall that the stations reaching zero at $t+1$ form $[-(s-1),0]$, containing $x$. If $x-m$ is accessible and left preferring, follow its left winning continuation to $t'+1$, so $x'\ge x-m$. If $x-m<-(s-1)$ then $x'\ge -(s-1)$ by accessibility. Following the right continuation from $x+1$ gives $x'\le x+(t'-t)$ in either case.

A stronger conclusion holds throughout the following deterministic set relative to $x,t$,
$$
      \mathcal C=\{(x+l,t+j):1\le j\le s,\quad l\ge j\}.      \tag{LP3}
$$
Such sites are weakly to the right of $D$ since $D_j\le x+j$. None can be used from station $x$ at $t+1$, which thus retains its left preference and score. In particular the strict loss at time $t$ and the station $x$ themselves are unchanged. This part includes the outer ray $l=j$. Only strict $l>j$ is guaranteed to avoid all three paths.

## 3. Bounds for lower deviations

For $j\ge1$ and any integer $l$, with $C$ independent of the offsets, $R,K\ge1$,
$$
 \begin{split}
  &\mathcal P_R\{s\ge j,\ x+l\ge D_j,\ \omega(x+l,t+j)<-K\}\\
  &\qquad\le C c_{j,l}\,
             \mathbb E[(R+|\omega|)^2\,;\ \omega<-K],\qquad
          c_{j,l}=\begin{cases}1& l\ge j,\\ j^2&l<j.\end{cases}
 \end{split}                                                    \tag{LP4}
$$
In fact expand by $t,x$ and replace an old sample $\alpha<-K$ by an ordinary sample in a fixed bounded interval with value at least $-K$. The total replacement probability can be taken at least $1/2$ as in [288 §2](../288-loss-resampling/proof.md), using the total mass bound instead if $\mathbb P(\omega<-K)\ge1/4$. The total increase is at most $|\alpha|+C$. Relax the requirements to (LP2) with $m=j$, $|x'-x|\le j$, using $t'=t,x'=x$ if $l\ge j$. Drop the bounded restriction on the new sample and sum on a common ordinary new array and the separate subprobability law of $\alpha$. At fixed price and level there is a unique new strict loss if any, and at most $j(2j+1)$ old choices, or one on (LP3). The price-level triangle of gap $2R+|\alpha|+C$ proves (LP4).

Take also any deterministic finite set $E$ of $N\ge1$ offsets $(j,l)$ with $l\ge j\ge1$. Let $w$ be its vector of weights in (LP3) on $s\ge\max_E j$. For a decreasing event $A$ on the vector take $p_B(A)$ as in [289](../289-off-path-block/proof.md), using independent samples conditioned to be at most $B\ge1$, of positive conditioning probability. Then
$$
  \mathcal P_R\{s\ge\max_E j,\ w\in A,\ \min_E w\ge-K\}
            \le \tfrac12(2R+N(K+B))^2 p_B(A).                  \tag{LP5}
$$
Indeed expand again by $t,x$, making the sites fixed. Use exactly the ordered coupling of 289 §2 on these sites, holding fixed all coordinates above $B$. The conditional price for $A$ is bounded by $p_B(A)$. On the old event the increase is at most $N(K+B)$, so (LP3) retains the same loss and station. After relaxing to this requirement and the resulting gap bound there is just one choice of $t,x$ on the new array. This proves (LP5). The null exceptions for levels and prices in the replacements are harmless by Fubini since each replacement at proposed indices can be made independently of price and level.

## 4. A two-sided cost beside the boundary

Fix $\rho>0$, $0<\gamma<2$, $\rho+\gamma<r-2$, and $c>0$. Except for a summable measure on dyadic shells, simultaneously for all integers $1\le m\le R^\rho$, $1\le l\le\min(s,R^\gamma)$ one has
$$
     \sum_{j=1}^l\left(
           \omega(x+m+j,t+j)-\omega(x+m+j-1,t+j)\right)\le cR .
                                                               \tag{LP6}
$$
The first sites lie strictly outside the three paths and the second sites belong to (LP3). To prove the bound put $B=K=R^{1-\epsilon}$ with $\epsilon>0$ so small that $\rho+\gamma+2<r(1-\epsilon)$. By (LP1) and (LP4) the measure of a first weight above $K$ or a second weight below $-K$ over the whole array of offsets is at most $C R^{\rho+\gamma+2-r(1-\epsilon)}$. For a sum of first weights exceeding $l\mathbb E\omega+cR/2$ with none above $K$, test this upper deviation for the weights truncated to $[-K,K]$. This is increasing and is covered by (LP1). For a sum of second weights below $l\mathbb E\omega-cR/2$ with none below $-K$, use the lower deviation after truncation from below at $-K$ in (LP5). Under either comparison law, individual variance is bounded and total mean error is $O(R^\gamma K^{1-r})=o(R)$. Bernstein's inequality bounds each comparison probability by $C\exp(-c'\min(R^{2-\gamma},R^\epsilon))$. These estimates absorb the polynomial number of tests and the polynomial prefactors, giving (LP6).

## 5. Application to the spatial shift of one

At a contributing level to $G_m^+$ of (SD3) in [285](../285-spatial-deletion/proof.md) for shift one, here $m=s-1$, let $y$ be **any** station with $y>x$ and $h_y+z_y>u+R/2$, using $h=H(t)$ and $z_i$ the priced continuation from that cut. The displaced right test at $i=y-1\ge x$ gives
$$
               z_y-z_{y-1}>R/2+d.                             \tag{LP7}
$$
An optimal continuation from $y$ goes to $k$. If it starts with $l$ steps to the right, the next step must be a stay unless the whole path moves right. That last case is impossible because $x<y$ also reaches $k$ in $s$ steps. Follow from $y-1$ with $l+1$ steps right and then the original suffix. This gives an upper bound on $z_y-z_{y-1}$ by the sum in (LP6) with $m=y-x$, including the empty sum when $l=0$. Consequently, outside a uniformly summable measure, for all large $R$, **every** such $y$ satisfies
$$
             y-x>R^\rho
              \quad\text{or every optimal continuation from }y
                      \text{ starts with more than }R^\gamma
                                  \text{ right steps}.         \tag{LP8}
$$
Use $c=1/4$ and bounded $d$. This applies in particular to the unpriced winner for $k$ when its station is strictly beyond $x$. The estimates reflect to the other orientation and are uniform for the high clips of 288. The case of a winner through $x$ is not covered by (LP7). $\square$

**Stationary use.** All assertions with tests on finitely many layers hold with stationary input and the sum over all ages as well. For clarity in (LP1) take a fixed finite preceding time horizon for the paths $P$, choose an optimal past path from the profile at that horizon and use only tests of subsequent weights, allowing dependence on the pinned initial profile. Conditional on the latter the entire argument is unchanged. The tests in (LP2)–(LP8) use at most the profile on the indicated cut and the later weights. Bound the sum through age $S$ using the independent stationary-difference profile at its first cut. Translation of the common pin just translates the absolute level, so these terms are consistent in $S$. Now take monotone limits. No infinite-history conditioning on a path of prescribed probability zero is required.
