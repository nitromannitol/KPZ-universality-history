# A limitation of the spatial integral and the interval counts

This is an example about finite windows. It separates the purely spatial conditions below from the moment upgrade needed for (UM1). It supplies no counterexample law for the LPP problem.

**Claim.** For each sufficiently large $n$ there exists a profile $H$ with stationary centered increments, with all single-increment absolute moments uniformly bounded in $n$, satisfying these conditions on every window of diameter at most $n$.

* The integral formula (U2) in [117](../117-limits/proof.md) at $d=0$ holds with positive, shift-covariant measures $\mathcal D_{ij}$. Here we mean the identities for all the indicated tests in the window and all $j$ in that window. No specific source of the measures is stipulated.
* For $1\le k\le n$, writing $V(k)=\mathbb E(H_k-H_0)^2$,
$$
       c\le q_k=\mathcal D_{0k}(1)=\tfrac12(V(k)-V(k-1))\le C ,
 \qquad q_k=\sum_{r=1}^n \lambda_r N_k(r,n),\quad
       N_k(r,n)=\min(k,r,n,(r+n-k)^+),\qquad \lambda_r\ge0.       \tag{FT1}
$$
In particular $q_k/k$ is nonincreasing. The last equality concerns masses only.
* For either sign and each fixed $a>0$,
$$
              \mathbb E(\pm(H_k-H_0)-a\sqrt{k})^+\ge c_a\sqrt{k}.
$$

Yet for numerical $c>0$,
$$
 \mathbb P\!\left\{\max_{0\le j\le n}|H_j-H_0|
                                  \ge c\sqrt{n\log n}\right\}\ge c ,
 \qquad
       \frac{\mathbb E|H_n-H_0|^p}{n^{p/2}}
                       \ge c_p(\log n)^{p/2-1}\quad(p>2).          \tag{FT2}
$$
The example is a mixture and depends on the window size. We impose no mixing, no recursion, no slope coupling and no representation of the measures by the altered layers of 117.

## 1. Two positive integral formulas

Take first independent increments with density $\tfrac12 e^{-|x|}$. Pin the heights arbitrarily. In the ordered translation from $H_l$ to $H_{l+1}$ use $M_j(F)$ of 117. On the segment translating $j$, the two gaps $u,v$ immediately before and after coordinate $j$ sum to the original increment $H_{j+1}-H_j$. Integration in the moving height gives these gaps signed density
$$
    \tfrac12 e^{-|u|-|v|}\operatorname{sgn}(u)\mathbf1_{\{uv>0\}}.
$$
All other gaps are fresh independent copies. Relative to two independent Laplace gaps this density is $\operatorname{sgn}(u)+\operatorname{sgn}(v)$. Integration by parts in the two gaps gives the derivative sums over $l\ge j$ and over $l>j$. Since $\sum_l\partial_l F=0$ this is exactly
$$
 M_j(F)=\sum_{l>j}\mathbb E\partial_l F(H)
                   -\sum_{l<j}\mathbb E\partial_l F(H).
$$
All tests are taken modulo a common shift. Their linear growth and bounded derivatives justify integration by parts with a pin to the left of the affected gaps and tests. Thus here $q_k=1$ for all $k$.

For another example fix $L\le 2n$, an integer, and $M>0$. Use the periodic sequence $b$ of period $P=10n$ consisting of the triangular pulse $b_i=M(1-|i|/L)^+$ around zero and its translates by multiples of $P$. Take $H_i=b_{i+s}$ with uniform integer $0\le s<P$. Trace all $P$ ordered translations as one closed path of the coordinates of any test window. Write $x_i(t)$ for the moving heights, linear over each segment. Put $y_i(t,a)=\min(x_i(t),a)$ for $0\le a\le M$. Integrating first the change with $a$ of the line integral, and integrating the mixed term by parts around the closed path, gives
$$
 M_j(F)=P^{-1}\int_0^M\int
       \sum_l \partial_l F(y)
          \big(\partial_t y_j\,\partial_a y_l-
                      \partial_a y_j\,\partial_t y_l\big)\,dt\,da .
                                                               \tag{FT3}
$$
Equivalently apply the plane integral formula separately on the polygons where $y$ is affine. Tangential terms on internal boundaries cancel. At $a=0$ the path is constant.

For $j<l$ the determinant is nonnegative. Indeed, while $j$ moves below $a$ and $l$ lies above $a$, the move at $j$ has to be rising or constant. The index for $l$ is still unshifted, at or to the right of the new index for $j$. It cannot belong to a subsequent pulse by the window restriction. When $l$ moves below $a$ and $j$ lies above $a$, the already shifted index for $j$ is at or to the left of the starting index for $l$, so the move has to be falling or constant. These cover all nonzero terms off sets of area zero. This defines the required positive measures by integration at $y$ with the indicated determinant. They can be taken on full profiles by including all the other coordinates in their current states during the moves at $j,l$. Only those two moves contribute. The construction commutes in law with station shifts by uniform phase.

For either example take $j=0,F=H_k-H_0$ as a function of the tested coordinates. Integrating along the move gives $\mathcal D_{0k}(1)=(V(k)-V(k-1))/2$ by stationarity of increments.

## 2. Choosing the mixture to obtain the counts

With probability $1/2$ use the independent Laplace gaps. Otherwise take $a_0=\lceil n^{2/3}\rceil$ and
$$
 \alpha_L=L^{-2}-(L+1)^{-2}\quad (a_0\le L<n),
 \qquad \alpha_{2n}=8/n^2 ,
 \qquad S=\sum_L L^2\alpha_L,\qquad M=\sqrt{P S}.
$$
Unlisted weights $\alpha_L$ are zero. Draw $L$ with probability $L^2\alpha_L/S$ and then use the pulse with those data. Since $S\asymp\log n$, the pulse gradients have size at most $M/a_0=o(1)$.

For $0\le k<n$ the covariance of two pulse increments at lag $k$, averaged over the pulse component, is
$$
  \gamma(k)=\sum_L\alpha_L g_L(k),\qquad
  g_L(k)=
     \begin{cases}
      2L-3k & 0\le k\le L,\\
      k-2L  & L< k\le 2L,\\
      0     & k>2L .
     \end{cases}
$$
Indeed two length-$L$ stretches of opposite gradients give $2(L-k)^+$ equal-sign and $\min(k,L,(2L-k)^+)$ opposite-sign overlaps. The coefficient is $(L^2\alpha_L/S) M^2/(P L^2)$. At $2\le k<n$,
$$
 \gamma(k)-\gamma(k-1)=
          \sum_{L\ge\lceil k/2\rceil}\alpha_L-4\sum_{L\ge k}\alpha_L\le0
$$
by telescoping, since the tail at $1\le j\le n$ is $\max(a_0,j)^{-2}+7/n^2$. At lag $n-1$ the $2n$ term contributes at least $8/n$, while the possible negative contributions have sum in absolute value at most $n\lceil(n-1)/2\rceil^{-2}<8/n$. Thus the slopes $\gamma(k)$, $1\le k<n$, are nonnegative and nonincreasing.

For the full mixture, put $q_0=0$. We have $q_1=1/2+\gamma(0)/4$, $q_{k+1}-q_k=\gamma(k)/2$ for $1\le k<n$. Since $\gamma(1)\le\gamma(0)=O(1/a_0)$, the first difference at zero dominates the next one. Also $V(n)\le C n$. For the latter bound use, in the pulse component,
$$
 \mathbb E(H_n-H_0)^2\le4\mathbb E H_0^2
                 \le C\sum_L L^3\alpha_L\le C' n.
$$
Thus $q$ is increasing weakly and concave on $\{0,\ldots,n\}$ with $q_n\le V(n)/n$ by the chord from zero. Taking $\lambda_r$ equal to the drop in slope at $r$ with zero slope beyond $n$ gives (FT1), since $N_k(r,n)=\min(k,r)$ there.

The positive-part lower bounds follow from the Laplace component alone by the classical central limit theorem for large $k$ and the positive density on the line for each remaining $k$. Finally with conditional probability tending to one in the pulse component, $L\le n/8$, by the size of $S$. A center in $[n/4,3n/4]$ then forces the maximum in (FT2) to reach $M$. This phase event has probability bounded below. For the last bound in (FT2) take $L=2n$, of conditional probability $32/S$. When zero is within distance $n/8$ of a center, $|H_n-H_0|\ge 3M/8$, on a set of phases of fixed positive probability. This gives (FT2). $\square$
