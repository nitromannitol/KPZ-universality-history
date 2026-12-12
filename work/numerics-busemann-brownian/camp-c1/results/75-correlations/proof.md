# Pointwise decorrelation across the corner

Use [74, Theorem 1](../74-uniform/proof.md), in particular the same independent uniform law, $v=t_*$, means $(a,b)$ and variance constant $D$ on the antidiagonal. For $r=1,2$ put
$$
 X_r(z)=B(z,z+e_r)-\mu_r,\qquad
 p(z)=(1-v)z_1-vz_2,\qquad s(z)=z_1+z_2 .
$$
For two starts $x,y$ write $R=|p(y-x)|$. Here $p$ measures transverse separation, and $s$ is the change of layer. Positive integer block lengths are used below.

**Theorem 1.** For every $0<\kappa<1/2$ there is a $\theta>0$ such that for $R\ge1$,
$$
 |s(y-x)|\le R^{3/2-\kappa}
 \quad\Longrightarrow\quad
 |\operatorname{Cov}(X_r(x),X_u(y))|
                 \le C_\kappa R^{-1-\theta}\qquad (r,u=1,2).
 \tag{P1}
$$
A fixed multiplier on the right of the separation condition is allowed. Consequently on *any deterministic down-right lattice path*, two signed increments $j$ steps apart have absolute covariance at most $C(1+j)^{-1-\theta}$ for some $\theta\in(0,1/2)$. A signed increment is the centered cocycle difference in the direction of traversal. For disjoint blocks along this path of lengths $m,n$ with $g\ge0$ unused edges between them, writing $b_0=\min(m,n)$,
$$
 \sum_{i\text{ in first},\ j\text{ in second}}
  |\operatorname{Cov}(X^{\rm path}_i,X^{\rm path}_j)|
      \le C\min\{ b_0^{1-\theta},\ b_0(1+g)^{-\theta},
                        mn(1+g)^{-1-\theta}\}.
 \tag{P2}
$$
The same bound holds for the absolute covariance of the sums. This includes the adjacent horizontal blocks in (B4), and also a vertical block traversed down to zero followed by a horizontal block starting there. No common sign of the individual covariances is asserted.

## 1. Distant rows

Here and below one may reflect the field in the diagonal, exchanging the coordinates and the two means. The contact then changes from $\rho=v/(1-v)$ to $1/\rho$ and $p$ changes sign. The reflected law has the same unit and path estimates at the corresponding contact.

First, in both orientations
$$
 \Lambda(n)\asymp\sqrt n,\quad
 A_T\asymp\sqrt{w_T},\quad
 c\sqrt T\le w_T\le C T^{2/3}.
 \tag{P3}
$$
In fact [20, (PF14)](../20-profile/proof.md) and the upper variance bound in (U3) give the upper bound on $\Lambda$, and (PF2) and the lower bound for large $n$ from (U3) give the lower one. At the finitely many smaller lengths $\Lambda\ge1/4$. Now use (PF4), $A_T^2 w_T\ge cT$ of [19, (TU1)](../19-tilts/basic.md) and the quadratic gap $w_T\le C\sqrt{T A_T}$ as in [64](../64-lift/proof.md). In particular the assumption (SL10) of [27, Theorem 2](../27-selection/predictors.md) holds with $\chi=1/2$. No assumption on the density of typical slopes is needed.

For $\mathcal F_T$ the weights in rows at least $T$ write $U_T$ for conditional expectation given those weights. With $W=w_T$ in the current orientation,
$$
 \begin{split}
 \|U_T X_r(0)\|_2&\le C W^{-1/2}\log^C(2+T)\quad (r=1,2),\\
 \|U_T(X_1(j e_1)-X_1(0))\|_2
     &\le C W^{-1/2}(j/W)^{1/8}\qquad (1\le j\le W).
 \end{split}\tag{P4}
$$
These assertions translate to any starting point with $T$ measured from its row. The horizontal first estimate without the logarithm, even in any fixed finite norm, is (SL13). For the second use [27, (SL25)](../27-selection/covariances.md) at $\epsilon=1/8$, giving the first norm $C W^{-1/2}(j/W)^{3/8}$. Interpolate with the fourth norm from (SL13). The first-norm power in that interpolation is $1/3$, yielding $1/8$ in (P4).

For the vertical first estimate, set $I_{k,1}=B((k,1),(k+1,1))$. By the first upward step in [06, (I7)](../06-idle/proof.md),
$$
 B(0,e_2)=\max_{l\ge0}
   \left(\sum_{k=0}^l\omega_{(k,0)}-\sum_{k=0}^{l-1} I_{k,1}\right).
$$
Restrict to $l\le L$ with $L=\lceil C\log^P(2+T)\rceil$. The error has second norm $O((2+T)^{-10})$ using [01, (M1)](../01-moments/proof.md) for the first run, since the smaller maximum is nonnegative and the full one has finite fourth moment. For $T\ge2$, replace the rows from $T$ up by independent copies. The new maximum is independent of $\mathcal F_T$. Conditional on $\mathcal F_T$ the expected absolute change of the truncated maximum is at most the sum of $L$ conditional expected absolute changes of horizontal increments in row one. Each has second norm at most $C/\sqrt W$ by (SL12) and (P3), with $w_{T-1}\asymp w_T$ by (E1) of [65](../65-records/scales.md). This proves (P4) after increasing the constant for $T=1$.

## 2. The covariance on moving one edge

Fix $\kappa$ and the multiplier $M$ on $R^{3/2-\kappa}$. All estimates in this section are for sufficiently large $R$. For two given edges satisfying this separation, consider moving the first edge by $j$ steps in its own positive coordinate direction, where $0\le j\le h=\lfloor R^{1-\alpha}\rfloor$ for some $0<\alpha<1$. We claim the covariance changes by at most
$$
 C_{\alpha,\kappa,M} R^{-1-\alpha/16}.
 \tag{P5}
$$
The change of the other edge in its own direction has the same bound, including after this first move. Indeed throughout the two moves $|p|$ is between $R/2$ and $2R$, and $|s|\le (M+2)R^{3/2-\kappa}$, with constants enlarged if starting a new comparison.

It suffices by reflection to move a horizontal edge. Use the first dyadic height $T$ with width at least $R/\log^P(2+R)$ in these coordinates, $P$ sufficiently large fixed. By (TU6) of 19 and (P3),
$$
 W=w_T\asymp R/\log^P(2+R),\quad
 cW^{3/2}\le T\le C W^2.
$$
Both coordinate differences of the starts are $O_M(R^{3/2-\kappa})$ by the invertible linear map $(p,s)$. They are thus $o(T)$, and $h=o(W)$. Take the common conditioning cut $t$ to be $T$ rows above the higher start. Both heights from the starts to this row are in $[T,2T]$, with comparable widths by (E1).

For each of the unmoved and moved edge pair,
$$
 \operatorname{Cov}(X_r(x),X_u(y))=
    \mathbb E[(U_t X_r(x))(U_t X_u(y))]+O(R^{-10})
 \tag{P6}
$$
using the corresponding arguments and that same cut. To verify this, below the cut retain disjoint tubes of weights for the two calculations. For a start $z$ the transverse coordinate is $z_1-\rho z_2=p(z)/(1-v)$. Use all sites with this coordinate within $R/(10(1-v))$ of its initial value. The tubes for the two distinct edges are disjoint. In each field replace weights outside its tube below the cut by independent fresh variables, separate for the two fields. Conditional on the common upper rows the resulting increments are independent and have the correct conditional marginals. In both the original and replaced field every recovering path needed up to the first entrance at the common cut stays in its retained tube except with probability $O(R^{-30})$. This follows by [20, (PF16)](../20-profile/exits.md) from both endpoints, since the fixed one-step offsets cost a constant and $R/W$ is a sufficiently high power of a logarithm. On that event the two paths from a given endpoint, one in each field, can be tested in each other's maximum to the common row with an identical reward profile there. Thus the true and replaced differences agree. The uniform fourth moments absorb the exceptional events and prove (P6). The tube construction for the two comparisons need not use the same replacements.

Subtract (P6) for the two locations. Apply Cauchy–Schwarz and (P4) at the two heights, giving at most
$$
 C W^{-1}\log^C(2+T)(h/W)^{1/8}+C R^{-10}.
$$
Absorb all fixed powers of logarithms with $R^{\alpha/16}$ to prove (P5). To move a vertical edge we reflect the entire comparison, so a vertical translate is tested with distant **columns**. The two successive comparisons concern the original covariances, allowing different conditional expectations.

## 3. Averaging the edges

For $z$ such that $|p(z)|\in[R/2,2R]$, $|s(z)|\le (M+2)R^{3/2-\kappa}$, put $\mathcal V(z)=\operatorname{Var}B(0,z)$. By (U4) of 74 we have, for some $\epsilon>0$,
$$
 \mathcal V(z)=D |p(z)|+O(R^{1-\epsilon}).
 \tag{P7}
$$
In detail, we can replace $z$ by $-z$ by stationarity, so suppose $s=s(z)\ge0$. Insert the vertex $(l,-l)$ with $l=z_1-\lfloor v s\rfloor$, which differs from $p(z)$ by at most one in its first coordinate. For the first leg the variance is $V(|l|)$ from (U4), the second leg has displacement $(\lfloor v s\rfloor,s-\lfloor v s\rfloor)$, and its centered second norm is at most $C(1+s)^{1/3}$ by (PF16),(P3) and rounding at the contact. The triangle inequality in second norm thus costs $O(R^{1/2-\kappa/3})$. The two norms being compared are $O(\sqrt R)$, giving (P7) with $\epsilon=\min(\eta,\kappa/3)$ using $\eta$ of (U4).

Take $\alpha=\epsilon/4$. Replace the elementary covariance by its average over separate shifts of $0,\dots,h-1$ edges along the two positive coordinate directions. By (P5) the cost is at most $C R^{-1-\alpha/16}$. The average, for $z=y-x$, is
$$
 \frac{\mathcal V(z+h e_u)+\mathcal V(z-h e_r)
          -\mathcal V(z+h e_u-h e_r)-\mathcal V(z)}{2h^2}.
 \tag{P8}
$$
Indeed each sum over shifts is a centered cocycle difference. Expand the covariance of these two differences in variances using stationarity. All four vectors satisfy the bounds of (P7) with the same sign of $p$. Thus the linear terms cancel, and the remainder costs $C R^{1-\epsilon}/h^2\le C' R^{-1-\epsilon/2}$. This proves (P1), for example with $\theta=\epsilon/64$, enlarging the constant on a bounded interval by the unit second moments.

At distance $j$ along a down-right path the directed displacement has $p\ge\min(v,1-v)j$. Reversing downward edges into positive-coordinate edges changes each starting point by at most one and only changes the signs of the corresponding variables. The absolute layer difference is at most $j+2$. Apply (P1) with $\kappa=1/4$ at all sufficiently large distances. The individual estimates sum over all pairs to at most $C mn(1+g)^{-1-\theta}$. For a fixed edge in the shorter block at distance $l$ from its inner end, $0\le l<b_0$, the sum over the longer block costs at most $C(1+g+l)^{-\theta}$. Summing over $l$ proves both remaining bounds of (P2).

## 4. Spectral and prediction consequences

**Corollary 2.** For the stationary sequence $X_i=X_1(i e_1)$, set $c(j)=\mathbb E X_0X_j$. With $\theta$ in (P2) we have
$$
 \begin{gathered}
 \sum_{j\ge n}|c(j)|\le C n^{-\theta},\qquad
 s_X(u)=\sum_{j\in\mathbb Z} c(j)e^{-iju},\\
 c_*\le s_X(u)\le C_*,\qquad
 |s_X(u)-s_X(u')|\le C |u-u'|^\theta,\qquad
 s_X(0)=(1-v)D .
 \end{gathered}\tag{P9}
$$
Here the spectral density uses measure $du/(2\pi)$ on the circle. The orthogonal projection of $S_n=\sum_{i=0}^{n-1}X_i$ onto the closed linear span of $\{X_i:i<0\}$ has second norm at most $C n^{1/2-\theta}$. The reverse linear prediction has the same bound.

In fact the first estimate is immediate from (P1). The series converges absolutely and gives the density by its Fourier coefficients. The Hölder estimate follows from summing $C j^{-1-\theta}\min(2,j|u-u'|)$ over $j\ge1$. Its value at zero is the limit of $\operatorname{Var}(S_n)/n$ by dominated convergence in the variance identity. The positive lower bound follows away from zero by [27, (SL24)](../27-selection/covariances.md) with (P3), and also at zero by continuity. For real finitely supported $a_j$ on $j\ge1$, Parseval gives
$$
 \left\|\sum_{j\ge1}a_j X_{-j}\right\|_2^2\ge c_*\sum_j a_j^2.
$$
The scalar products with $S_n$ satisfy
$$
 |\mathbb E[X_{-j} S_n]|\le C\min(j^{-\theta},n j^{-1-\theta}).
$$
The sum of squares is at most $C n^{1-2\theta}$, by splitting at $j=n$. Duality now gives the projection assertion. Reflection of the sequence preserves the covariances, so the argument applies also in reverse. This is linear prediction. The conditional expectations in [the criterion (J1)](../../checks/helper-01/projective.md) permit all measurable square integrable tests of the corresponding ray.

## 5. Other processes and the exact remaining comparisons

Use $I_i,D_i,N_i$ of [06](../06-idle/proof.md). In this section $D_i$ is the idle time, while $D$ without a subscript is still the antidiagonal variance rate. Write $v_X(n),C_X(m,n)$ for the centered variance and adjacent covariance of 06 for any of the three sequences $X$. Put $\tau^2=1/12$.

**Corollary 3.** Both centered partial-sum processes for $D_i,N_i$ have Brownian limits with variance coefficient $(1-v)D+\tau^2$, in the normalization of (U2). Their normalized variances converge at a power rate, and their individual covariances satisfy (P2) on the index line. For $i\ge1$,
$$
 \begin{split}
 c_D(i)&=c(i)+\tfrac12(b_{i-1}-b_i),\\
 c_N(i)&=c(i)+\tfrac12(b_i-b_{i+1}),
 \end{split}\tag{P10}
$$
where $c_X(i)=\operatorname{Cov}(X_0,X_i)$ and $b_i$ is the nonincreasing sequence in 06, with stretched exponential upper bound. Moreover
$$
 C_X(m,n)-C_I(m,n)\ \longrightarrow\
 \begin{cases}
 \frac12\sum_{j\ge0}b_j,& X=D,\\
 \frac12\sum_{j\ge1}b_j,& X=N
 \end{cases}
 \quad\text{as }\min(m,n)\to\infty
 \tag{P11}
$$
with stretched exponential error in the smaller length.

Indeed (I4) gives the functional limits from (U2). For the forward implication the upper-row partial sums have the same law as the horizontal ones and are independent of the fresh sequence used in (I10), for the two choices separately. The endpoint differences disappear by the unit moments and the union bound. The variance and adjacent corrections follow from (I1),(I2), using summability and the tail of $b_j$. Taking the second difference at $i\ge1$ in (I1), with variance zero at length zero, gives (P10) since the second difference of a stationary block variance is twice its lag covariance. This proves the disjoint bound as well.

**What is still required for (B4).** For $b_0=\min(m,n)$, $b_1=\max(m,n)$ (here these symbols denote lengths), (P2) implies the desired bound in the range $b_0\le b_1^q$ for every fixed $0<q<1/(4(1-\theta))$, with $\gamma=q(1-\theta)$. The comparisons (I2),(P11) transfer it in either direction between the three sequences with only a bounded error. For arbitrary lengths the remaining signed sum for $I$ is exactly
$$
 \sum_{j=1}^{m+n-1} \min(j,m,n,m+n-j)\,c(j).
 \tag{P12}
$$
This counts the pairs with the indicated lag. Absolute summation using (P1) still allows a loss of order $b_0^{1-\theta}$.

There is an analogous improvement for the truncated strip of [28](../28-strip/separation.md). Put $H_n=B(0,ne_1)$, $V_l=B(0,le_2)$, $H^-_{m,l}=\max_{0\le j\le l}(G_m(j)-V_j)$, with $G_m(j)$ the inclusive ordinary score in the west strip from $(-m,0)$ to $(-1,j)$. For every fixed $0<\lambda<1/\rho$ and $0<\nu<1$, (WE7) now gives
$$
 |\operatorname{Cov}(H_n,H^-_{m,l})+\operatorname{Cov}(H_n,V_l)|
    \le C_{\lambda,\nu}\min(1,\sqrt{l/m})^\nu\log^P(2n+2l)
     \quad (1\le l\le\lambda m).
$$
Indeed its only moment hypothesis follows by (U3). Moreover (P2) applies to $\operatorname{Cov}(H_n,V_l)$ itself, reversing the vertical side. At the full stationary strip, with $l=\lfloor m/\rho\rfloor$, the error in [28, (WE12)](../28-strip/full.md) is at most $C(1+m)^{2/3}\log^P(2m+2n)$. The logarithmic estimate above is restricted to a strictly smaller cutoff. Neither estimate transfers a sign at that full cutoff to the accuracy required in (B4).

