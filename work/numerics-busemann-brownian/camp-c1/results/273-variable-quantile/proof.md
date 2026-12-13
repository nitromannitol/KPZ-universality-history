# Ordinary scores at a variable spatial quantile

Use the weight law, stationary fields and shape notation of [272](../272-one-quantile/proof.md). Fix $1/2\le\beta<1$, and a compact range of slopes, allowing the reflection of that range. Take a positive function $A$ on $[1,\infty)$ with
$$
       A(1)\ge1,\qquad
          l^{1/2}\le A(lw)/A(w)\le l^\beta
                           \qquad(w\ge1,\ l\ge1).
                                                               \tag{VQ1}
$$
Write $h(w)=A(w)/w$. Assume on a closed interval $I$ within the allowed range, for some sufficiently small fixed $\epsilon>0$,
$$
                  \mathbb P(M_k^a>A(k))\le\epsilon
                     \qquad(k\ge1,\ a\in I).                  \tag{VQ2}
$$
Here and below $k$ in a spatial interval of stations is integral. The constants including $\epsilon$ are independent of $A,I$. We allow dependence on the weight law, compact range and $\beta$.

For a center $d$, real $w\ge1$, integer $T\ge1$ and slope radius $s$, require
$$
       h=h(w)\le s\le1,\qquad [d-2s,d+2s]\subset I,\qquad
                             T m(d,s)\le w .                 \tag{VQ3}
$$
Use transverse coordinates $x=(i-v(d)t-c_*)/w$ for any real $c_*$. The score $R_d$ has the convention of [266](../266-maximum-quantile/proof.md), with either endpoint charge. Use all subpieces of the slab $[0,T]$ with at least one endpoint in $|x|\le1$ unless explicitly restricted. Put $Z=s/h\ge1$, $\alpha=2/\beta>2$.

**Theorem.** Uniformly under (VQ1)–(VQ3), with $w$ sufficiently large and $\kappa>0$ fixed small,
$$
 \begin{split}
       T w\,\mathbb P(\omega>z A(w))&\le C z^{-\alpha}
                                                   &&(z\ge C_0),\\
       \mathbb P\left\{\sup_\pi
             \big(R_d(\pi)/A(w)+\kappa\operatorname{diam}_x\pi\big)>z\right\}
                          &\le C z^{1-\alpha}       &&(z\ge1),\\
       \mathbb P\left\{\sup_\pi R_d(\pi)>s w\right\}
                          &\le C_\gamma Z^{-\gamma} &&(2<\gamma<\alpha).
 \end{split}                                                     \tag{VQ4}
$$
Also, with arriving charge, let $C_l$ be the largest $R_d$ of a path of duration $l$ to a prescribed station on cut $T$ with the input free. Then
$$
            \mathbb P\left(\max_{0\le l\le T}(-C_l)>z A(w)\right)
                         \le C z^{-r}\qquad(z\ge1).             \tag{VQ5}
$$
The reversal holds for initial charge from a prescribed station. Thus there is a fixed quantile bound for the displacement in units of $w$ and absolute score in units of $A(w)$ of every maximizing path to one prescribed endpoint, simultaneously at all durations. In the third line of (VQ4) the larger tilt $s$ is essential to this proof when $\beta\ge2/3$.

## 1. Origin and height tests

We give the uniformity details for extending §§1–2 of 266. In this section take $h\le r_0\le1$, $[d-r_0,d+r_0]\subset I$, $|e-d|\le r_0/2$, and any integer duration $t\ge1$. Write $D=w+t m(d,r_0)$. The origins of the stationary winners at slope $e$ to station $j$ are all within $C_\eta D$ of $j-tv(d)$ off probability $\eta$, with $\eta$ a small fixed numerical constant and $\epsilon$ sufficiently small in terms of it.

Indeed use [264](../264-characteristic-center/proof.md) with radius $r_0/2$ at $e$. In its proof (AC5) use, for step $\rho\le r_0/8$ and duration $u$,
$$
         R=\left\lceil C_{\eta,\beta}
                    \left(w(r_0/\rho)^{1/(1-\beta)}
                                    +u m(e',2\rho)\right)\right\rceil
$$
at the tested label $e'$ in that proof. This is at least $w$. Hence
$$
          A(R)/R\le h(R/w)^{\beta-1}
                        \le C_{\eta,\beta}^{\beta-1}\rho .
$$
The signed single increment off probability $2\epsilon$ is bounded by $A(R)$ by translating the reverse displacement. This verifies (MC2) of [263](../263-median-origin/proof.md) with any required fixed small error on choosing the constant large and $\epsilon$ small. The time term there is also small. In the dyadic summation of 264 with $p=1/(1-\beta)$ and $\rho_l=(r_0/8)2^{-l/(2p)}$, the first term after division by the doubled time is now at most $C(w/t)2^{-l/2}$. The averages of the variation terms are still summable with sum at most $C m(d,r_0)$, as all intervals used lie in the stated band. Thus the median bound is $C D$. A final use of the radius estimate at $e$ gives the claim, allowing $t m(d,r_0)$ for the velocity change and rounding. No bound by a power with exponent $\beta$ at lengths below $w$ is needed.

Use station $i$ at the start and $i+\lfloor t v(d)\rfloor$ at the end. For the difference of the stationary heights at $e$ centered by their own plane between these two sites the absolute value is at most
$$
                               C A(D)                         \tag{VQ6}
$$
off a small fixed probability $\eta_1$. To verify this, use the two windows in (MQ5) of 266, with integer radius $\lceil C_\eta D\rceil$ and error height $C' A(D)$. The spatial tests at those lengths and at three times the radius follow from (VQ2) and (VQ1), and the error of the origin tests is at most $\eta$ each. In the product comparison the upper input cost uses the maximum in (VQ2), and the lower cost at a slab-selected station uses just the independent single-increment test. Thus the same squaring inequality with error $C(\epsilon+\eta)$ holds. Median iteration by fixed steps gives (VQ6) about the median for any fixed required accuracy, first reducing $\eta$ and then $\epsilon$. The additive comparison at $t,2t$ costs $C A(2D)$, including the rounding error. The sum to center at zero is finite with the required bound, since
$$
              \sum_{l\ge0}2^{-l} A(w+2^{l+1}t m(d,r_0))
                            \le C_\beta A(D).
$$
The terminal median divided by duration tends to zero as in 266, for each fixed choice of data.

Apply these statements with $r_0=h$, $e=d$, $t\le T$. In the arriving convention a path to a prescribed end exists with $|\Delta x|\le H$ and $R_d\ge-H A(w)$ off probability $1/8$, by recovery and (VQ2) on the input window. Here $H$ is a uniform constant. As in 266 §3 this gives both directions of extension, with either charge convention and success probability at least $3/4$, increasing $H$. Indeed the cost to switch the charge is controlled on $O(w)$ possible endpoint stations by $w A(w)^{-r}\le w^{1-r/2}$. The resulting existence tests only use the charged layers of the path, including when later used in a search.

Finally, for any small radius $h=h(w)\le1$ with the required slope margin we have
$$
                      m(d,h)\ge c/A(w)^2 .                   \tag{VQ7}
$$
In [257, (SQ5)](../257-spread-quantiles/proof.md) take slope step $h/2$ and length $\lceil Cw\rceil$. The thresholds $A(\lceil Cw\rceil)$ work on the required band, since the ratio to $h\lceil Cw\rceil$ is at most $C^{\beta-1}$. Fix $C$ large, and reduce $\epsilon$ once for the two tails. This proves the assertion, also for $h$ through one since 257 places no smallness restriction on its step. Consequently $T\le C w A(w)^2\le C A(w)^4$ under (VQ3).

## 2. Upper quantiles on boxes

Let $L\ge1$ and $q=1$ or $q=Z$. For paths with both endpoints in $|x|\le L$, at any two cuts in the slab,
$$
       \mathbb P\left\{\sup_\pi
             \big(R_d/A(w)+(q/4)|\Delta x|\big)
                         > C(L^\beta+q)\right\}\le1/4 .        \tag{VQ8}
$$
Here the supremum includes the choice of cuts. First fix the two cuts. In the arriving convention use the stationary fields at $e=d\pm qh/2$. Use the sign making $(e-d)\Delta x$ nonpositive on each of the two displacement classes. The plane contribution to $R_d$ in units of $A(w)$ is at most
$$
                    q-(q/2)|\Delta x|
$$
by $T m(d,qh)\le w$ and $b'=-v$. At the reference stations near $x=0$ the height cost is $C A(w)$ by (VQ6) with $r_0=qh$. A bounded amount of station rounding is covered by (VQ2) and the signed single test. At the later cut use the upper spatial maximum within $\lceil 2Lw\rceil$ stations. At the earlier cut use a single lower test at the starting station of the best ordinary path for each sign, chosen by the slab independently of the starting differences. Both errors cost at most $C L^\beta A(w)$ by (VQ1). The same holds by reversal for the other charge. Thus the fixed-cut error can be made at most $1/8$ by the fixed numerical choices in §1. The latest-start and earliest-end searches of 266 §3 use the two extensions in §1. Each enlarges the corresponding window by $H$ and costs at most $H(1+q/4)$ in the test. Their total probability factor is at most $(4/3)^2$. This proves (VQ8).

Single steps in the width-two box at $q=1$ give $Tw\mathbb P(\omega>C_0 A(w))\le C$. For $z\ge C_0$ repeat with
$$
      w'=w(z/C_0)^{1/\beta},\qquad h'=h(w'),\qquad
                  T'=\lfloor T w'/w\rfloor .
$$
Indeed $h'\le h$, $T'm(d,h')\le w'$ and $A(w')\le(z/C_0)A(w)$. This proves the first line of (VQ4) with the claimed exponent.

## 3. Separate penalties in the inner and outer boxes

Write $p_{L,q}(u)$ for the probability of exceeding $u$ in the test of (VQ8) by a path **entirely** in $|x|\le L$. For every $P>\alpha$,
$$
              p_{L,q}(u)\le C_P\left[
                   \left(\frac{L^\beta+q}{u}\right)^P+
                                      L u^{-\alpha}\right]
                                  \qquad(u>0).                  \tag{VQ9}
$$
Indeed for $u\ge C'(L^\beta+q)$ the splitting at the first crossing of $u/4$ in 266 §4 gives
$$
              p_{L,q}(u)\le p_{L,q}(u/4)^2+C L u^{-\alpha}.
$$
Outside the exceptional event of a single step of test value greater than $u/4$, the two pieces have test values greater than $u/4$ and disjoint charged sites. The displacement contribution for a step is at most $q/(4w)$, and the plane cost is bounded in unscaled units on the compact. Thus the exceptional event requires $\omega>c u A(w)$ at one of $O(LTw)$ sites, covered by the first line of (VQ4). On the grid $u_j=4^j C''(L^\beta+q)$ the initial error is at most $1/4$ by (VQ8), and the additive errors are uniformly small for large $C''$ since $\alpha\beta=2$. Take a fixed number of steps to reach below $4^{-P}$ and remain there. Then replace each square by $4^{-P}$ times its argument and sum with ratio $4^{\alpha-P}$ after weighting the additive terms. This gives (VQ9), by monotonicity also between grid points and by enlarging $C_P$ below the initial grid threshold.

With $q=1$ take $\kappa=1/16$. As in 266 §4 sort by dyadic $n\le z+\operatorname{diam}_x<2n$. Each path lies in the box of radius $4n$. Cutting at a point farthest from the constrained end, the sum of the two absolute displacements is at least half the diameter. For a strict witness of the second line of (VQ4) the sum of the two tests in (VQ8) is therefore greater than $c n$. The probability in this bin is at most $2p_{4n,1}(cn/2)$. Take $P$ sufficiently large that $P(1-\beta)>\alpha-1$ and sum over dyadic $n\ge z/2$.

For the third line choose $0<\delta<\alpha-\gamma$ and let $L_0=Z^\delta$. Paths of diameter at most $L_0$ lie in $|x|\le 2L_0$, since one endpoint has $|x|\le1$. The probability of the score test on this class is at most
$$
             p_{2L_0,1}(Z)\le C_P
                     \big[ Z^{-P(1-\delta\beta)}+Z^{\delta-\alpha}\big].
$$
Here take also $\delta<1/2$. For larger diameters take $n=2^j L_0$, $j\ge0$, and test $n\le\operatorname{diam}_x\le2n$. Use the same cut into two pieces but now with $q=Z$. The sum of the two tests exceeds $c Z n$, since the raw score in units of $A(w)$ exceeds $Z$. Hence the error in this bin is at most
$$
     2p_{4n,Z}(c Z n/2)\le C_P
             \big[ n^{-P(1-\beta)}+Z^{-\alpha} n^{1-\alpha}\big] .
$$
Take $P$ sufficiently large that both $P(1-\delta\beta)$ and $\delta P(1-\beta)$ exceed $\gamma$. The dyadic sum gives the third bound of (VQ4). The second penalty has only been used to test excursions beyond the growing inner box.

## 4. Lower affine scores

Use the argument of [270](../270-affine-stop/proof.md) with $w,A(w)$. For the initial upper bound on the probability of a maximum deficit, use one full path from §1 and the second line of (VQ4) to confine that path and bound all its prefix scores above on a common event of probability at least $5/8$. The exponent $\alpha-1>1$ suffices here. With the endpoint as transverse center, subtraction now bounds all its suffix scores below by $-C A(w)$. Stopping at the first deficit larger than $z A(w)/4$, the one-station overshoot error is at most $C T (zA(w))^{-r}\le C' z^{-r}$ by (VQ7). The unused layers are independent as in 270 §2. The same squared probability recursion proves (VQ5). The simultaneous fixed quantile for scores and displacements follows by combining (VQ5) and the second line of (VQ4), taking $c_*$ through the prescribed end. $\square$
