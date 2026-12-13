# Ordered slope covariance for the full weight class

Let the i.i.d. weight law have an absolute moment $r>5$ and subcritical top mass. Use the stationary factor from [117](../117-limits/proof.md) in arriving coordinates, and the notation
$$
          Z^d[i,j]=H_j^d(0)-H_i^d(0)-d(j-i).
$$
The fields at different labels use common weights. The backward paths from the lower label travel farther to the left by [149](../149-strict/proof.md). This gives an estimate in the order in which their cones around the two velocities separate. The proof extends the ordered part of [09](../09-labels/proof.md) to the full law class by a product resampling calculation.

**Theorem.** For $i<j\le k<l$, $a<b_*$ and $0<\epsilon<r-5$, put
$$
          Y=Z^a[i,j],\qquad Z=Z^{b_*}[k,l],\qquad g=k-j.
$$
For 1-Lipschitz real functions $F,G$,
$$
       \left|\operatorname{Cov}(F(Y),G(Z))\right|
                     \le C_\epsilon(1+g)^{5-r+\epsilon}.         \tag{DB1}
$$
The constant can be taken uniform for labels in a compact set with $b_*-a$ bounded below by a positive constant. One may replace **one** function, say $G$, by a locally absolutely continuous function satisfying
$$
         |G'(z)|\le 1+|z/R|^\eta,\qquad
            R\ge1+\|Z\|_2,\qquad 0<\eta\le\eta_0(r,\epsilon),
                                                                 \tag{DB2}
$$
a.e., with the same conclusion. The case of the other function uses $1+\|Y\|_2$ instead. This estimate does not require (UM1).

## 1. Deterministic control of the directions

An ordinary recovering path of slope $a$ from a fixed station has its displacement fraction to the left at age $m$ close to $v(a)$ on an event of large probability. Specifically, for each fixed small $\delta>0$ and any $\zeta>0$, the probability that any such path at any age $m\ge T$ has fraction differing by at least $\delta$ is
$$
                         \le C_{\delta,\zeta} T^{2-r+\zeta}.       \tag{DB3}
$$
Constants are uniform on the label compact and in the station. We verify the use of [209 §§3–4](../209-selected-level/proof.md) in the original measure. Use all ordinary tests for the one root at dyadic $n=2^u T$ in those sections, with the error exponent there chosen small compared with $\zeta$. The probability of failure is as claimed by (T2) of [115](../115-tail/proof.md). For intermediate ages one can use the same comparisons from $m$ to $2m$ for any $m\ge T$, by rounding **up** to the next dyadic test. The cost $C m^{1-\epsilon'}$ only changes by a constant factor, with $\epsilon'>0$ the error exponent of the test.

Indeed for the fractions along the path at $m,2m,4m,\ldots$, successive jumps are smaller than $\delta/8$ for large $T$ by the strict concavity argument in (SL6). They tend to the contact, since the path is recovering. Take $\delta$ smaller than one quarter of the distance of the contacts to the endpoints. If the first fraction is outside the distance $\delta$, this sequence must cross a band from distance $3\delta/4$ to $\delta/4$ on one side. Between the last index on the far side of the band before the first passage to the near side and that first passage, the fractions stay in a fixed interior compact by the jump bound. The absolute derivative change there is bounded below by a positive constant, by strict decrease and continuity of $f'$ on the compact. But the geometric sum of (SL7) from 209 on such a stretch is $O(T^{-\rho})$ with $\rho>0$, a contradiction. This proves (DB3).

For our ordered labels we have $v(a)-v(b_*)\ge4\delta$ with one such small $\delta>0$, by compactness. Consider two environments of the correct product marginals, with any dependence. If at an age $s\ge T$ any one of the two recovering paths from $i,j$ in the first at slope $a$ and either path from $k,l$ in the second at slope $b_*$ have a common station, at least one of the four tests of (DB3) fails. In fact the left origins travel farther left by at least $2\delta s$ on good tests. At any age $s<g$ an intersection is impossible even without the tests. Throughout, one can use any fixed measurable choice of a recovering path at each root, including in case of ties.

## 2. Interpolation by replacement at independent sites

For completeness let $U,V$ be any two square-integrable real functions on a countable i.i.d. product. Use three independent copies $W,W',W''$ and independent uniform variables $\theta_z$ at the sites. Write $W^p_z=W_z$ for $\theta_z\le p$ and $W'_z$ otherwise. For a site $z$ let $\Delta_z U(W)$ be $U(W)$ minus its value when just $W_z$ is replaced by $W''_z$, and use the same replacement value for $\Delta_z V(W^p)$. Then
$$
 \operatorname{Cov}(U,V)
   =\int_0^1 \frac1{2p}\sum_z
       \mathbb E\big[\mathbf1_{\theta_z\le p}
                          \Delta_z U(W)\Delta_z V(W^p)\big]\,dp .   \tag{DB4}
$$
For functions of finitely many variables differentiate $\mathbb E U(W)V(W^p)$ with respect to $p$. At one site the derivative term is the difference with that site common versus independent, with the selectors elsewhere left as sampled. Interchanging the two independent values at that site gives the two-difference formula divided by two. Integrate from zero to one. In particular with $V=U$ the summands in the integrated identity are nonnegative **in expectation**. Given the selector set containing $z$, condition also on the common coordinates and the replacement there. The two differences for $U$ then have the same conditional mean and are conditionally independent.

Here is an explicit justification of absolute summability of the expected terms and passage to general functions. At a fixed $p,z$ the bilinear expectation with the indicator is positive semidefinite by that same conditioning and is continuous in second norm, since each array has its product marginal even conditional on the selectors. Approximate by conditional expectations on increasing finite sets. Fatou for squares bounds the integrated sum for $U,U$ by $\operatorname{Var}U$. Cauchy–Schwarz first for each bilinear form and then for the integrated sum bounds the sum of the absolute **expectations** in (DB4), with its weight, by $\sqrt{\operatorname{Var}U\operatorname{Var}V}$. Thus the integrated form is continuous on the two second-norm spaces and (DB4) follows by approximation. The estimate below bounds the sum also with absolute values inside expectations for the particular tests.

## 3. Intersections in one dyadic block of ages

Use (DB4) with $U=F(Y),V=G(Z)$. The second norms are finite by 117 for $\eta$ small enough that $2+2\eta<r-1$. Only sites in the two pairs of backward cones matter, by the factor construction. On the selector event for a site $z$ the value there is the same in both fields. By symmetry of this value and $W_z''$ we may bound the absolute expectations by twice the restriction to $W_z\ge W_z''$. Ties contribute zero.

For this orientation a change in $Y$ has absolute value at most $W_z-W_z''$, and is zero unless a selected recovering path from one of $i,j$ in the original $W$ visits $z$. Indeed the input differences immediately before that layer are unchanged. Using a common pin there, each output decreases by an amount in $[0,W_z-W_z'']$, and an optimizing path avoiding $z$ permits no decrease at that output. This argument works for genuine atoms and all ages, since the two recursions from a finite depth use identical previous differences in the product coupling. The same assertion holds for $Z$ in $W^p$. Thus at a fixed $p$ we can use the **same four paths over all sites** in bounding the restricted sum. The fields have the correct marginals separately for this entire collection. We need no direction estimate conditioned on a chosen value being large.

Fix an integer $T\ge1$, take ages $T\le s<2T$, and let $B_T$ be the event of an intersection between the two families in this range. Let $L_T\ge1$ be one plus the maximum of $|W_z|+|W_z''|$ over sites in the corresponding parts of the four cones, at most $C T^2$ choices. Uniformly in $p$,
$$
        \mathbb P(B_T)\le C_\zeta T^{2-r+\zeta},\qquad
                           \|L_T\|_r\le C T^{2/r}.                \tag{DB5}
$$
There are at most $2T$ possible visits by the first pair in the entire range. Dropping the indicators on the restricted terms after the above bound, the sum of absolute expectations for these ages before multiplication by $1/(2p)$ is at most
$$
        C T\,\mathbb E\left[
            \mathbf1_{B_T} L_T^2
                   (1+|Z(W^p)/R|^\eta+L_T^\eta)\right].
                                                                 \tag{DB6}
$$
This uses (DB2) on the segment to the replaced value. In the case of two Lipschitz functions use only the first term in parentheses. The proof for (DB2) on the other function uses $Y(W)$ in the same estimate.

For the term $L_T^{2+\eta}$ use Hölder with its available $r$th moment for $L_T$. The exponent of $T$ including the front factor is at most
$$
       1+2(2+\eta)/r + (2-r+\zeta)(1-(2+\eta)/r)
                               \le 5-r+\eta+\zeta .
$$
For $L_T^2|Z(W^p)/R|^\eta$, the upper exponent is
$$
          1+4/r+(2-r+\zeta)(1-2/r-\eta/2)
                        \le 5-r+\zeta+(r-2)\eta/2 .
$$
The Hölder exponents are valid for sufficiently small positive $\eta$. Choose $\zeta,\eta_0$ so that both powers are less than $5-r+\epsilon/2$. For $p\in[(2T)^{-r-2},1]$ the integral costs a logarithm, absorbed by the remaining $\epsilon/2$.

For the omitted $p$ range keep the selector indicator for each term. Conditional on that site being common, $W,W^p$ each still have the original marginal, and the independent replacement has its ordinary law. The absolute conditional expectation of the product of differences is bounded by a constant using the single weight moment and $\|Z\|_2/R\le1$ as in (DB6), without the intersection constraint. The indicator thus gives $p$, cancelling the denominator. With $C T^2$ sites the integrated contribution is $O(T^{-r})$. For age zero there are boundedly many sites and the same crude argument applies over the entire range of $p$.

Finally sum over dyadic $T$ with $2T>g$, including age zero only for $g=0$. This proves (DB1) and its extension since $5-r+\epsilon<0$.

## 4. A reduction at one label

Fix $a<d<b_*$ with the two slope gaps bounded below and the labels on a compact set. For $I=(a,d]$, $L=(d,b_*]$, write
$$
         M_{[i,j)}(I)=\sum_{x=i}^{j-1} M_x(I,0)
$$
as in [208](../208-slope-collisions/proof.md). The fields here use one common product. We obtain
$$
\begin{split}
 \operatorname{Cov}(Z^d[i,j],Z^d[k,l])
    &=(j-i)(l-k)|I||L|-
       \mathbb E[M_{[i,j)}(I)M_{[k,l)}(L)]\\
    &\hspace{12mm}+ O_\epsilon((1+g)^{5-r+\epsilon}).              \tag{DB7}
\end{split}
$$
In fact covariance of the two masses expands as
$$
 \operatorname{Cov}(Z^d[i,j]-Z^a[i,j],Z^{b_*}[k,l]-Z^d[k,l]).
$$
All terms except the one at the repeated label are controlled by (DB1), since each has its strictly lower label on the left. The means of the masses are interval lengths times the corresponding slope lengths. This proves (DB7).

In particular with $q_{k+1}$ the stationary area of (U2) of 117 at slope $d$ and $k\ge1$,
$$
       q_{k+1}=k|I||L|-
                   \mathbb E\left[M_0(I,0)\sum_{j=1}^k M_j(L,0)\right]
                         + O(1).                                  \tag{DB8}
$$
Indeed the covariance on the left of (DB7) for index intervals $[0,1)$ and $[1,k+1)$ is $\tfrac12(V(k+1)-V(k)-V(1))=q_{k+1}-q_1$. The bounded error includes $q_1$, controlled by 117. If the two slope intervals have a fixed positive gap, the same expansion directly gives that their expected product differs from the product of their means by $O_\epsilon((1+g)^{5-r+\epsilon})$, for arbitrary block lengths. At a shared endpoint proving a uniform lower bound by the mean product minus a constant in (DB8) remains open. By (U2) and decrease of $q_k/k$ it is equivalent to the upper linear bound on $V(k)$, weaker than (UM1). $\square$
