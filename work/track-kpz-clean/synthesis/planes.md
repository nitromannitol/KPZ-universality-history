# A test on interfaces grown from planes

Start an interface at $H_i^q(0)=qi$. Choose an integer time uniformly between zero and $N-1$, independently of the dynamics, and observe the height differences along that row. We give conditions on these finite experiments which imply a common directed landscape limit. No invariant measure is prescribed.

## The test

Use update (CG1) of the [Gaussian note](correlated.md), allowing the Gaussian part to vanish. Suppose the value of $F_{0,0}$ on the zero vector has all moments. For some fixed $\tau>0$ assume that almost surely
$$
 z\longmapsto \exp\{F_{i,t}((\tau\log z_j)_{j\in J})/\tau\}
 \tag{FPX1}
$$
is subadditive on positive vectors. Examples include maxima with added scores and logarithms of weighted sums of exponentials at any positive temperature at most $\tau$. In the latter case the transformed map is a weighted norm of exponent at least one, allowing some zero weights. The rule can vary at each update.

In the experiment write $\eta_i=H^q_i-H^q_{i-1}-q$ and $X_m=\sum_{i=1}^m\eta_i$. In a fixed block $1,\ldots,m$, give the observation weight proportional to $\exp(\sum_i h_i\eta_i)$, including the randomness in the observation time. Write $\operatorname{Var}_h,\operatorname{Cov}_h$ for this law. The conditions concern an open bounded interval about $d$. At each slope $q$ one may choose an unbounded sequence $N\to\infty$ common to all tests at that slope.

**Variance under a uniform field.** For fixed $a>0$ and $C<\infty$, uniformly in $q$ and $m\geq1$, suppose
$$
 \limsup_{N\to\infty}\sup_{|z|\leq a}\frac1m
 \operatorname{Var}_{(z/\sqrt m,\ldots,z/\sqrt m)}X_m\leq C\,.
 \tag{FPX2}
$$
Require the indicated laws and variances to exist for sufficiently large $N$ at each $m,q$.

**Variance and separation at one slope.** At $d$ assume that $\lim_{m\to\infty}\limsup_{N\to\infty}|m^{-1}\operatorname{Var}_0 X_m-D|=0$ for some $D>0$. Fix $l\geq2$ disjoint intervals $I_1,\ldots,I_l$ of sites in the block. Put $X(I)=\sum_{i\in I}\eta_i$. Give $I_j$ the field $z_j/\sqrt m$ with $|z_j|\leq a/(4l)$ and the complement zero. For each $l$ and every $\delta>0$ assume
$$
 \lim_{m\to\infty}\limsup_{N\to\infty}
 \sup_{\operatorname{dist}(I_i,I_j)\geq\delta m}
 m^{-1}|\operatorname{Cov}_h(X(I_i),X(I_j))|=0\,.
 \tag{FPX3}
$$
The supremum is over the intervals, the fields just specified and the indicated pairs. One may replace this second test by the absolute covariance bound and positive lower variance of (SR2) in the [static argument](response.md), imposed with upper and lower limits in $N$ at each fixed block size.

## Theorem

**Conditional on the common proof.** Under these tests the speed $b(q)=\lim_{t\to\infty}t^{-1}\mathbb EH_0^q(t)$ exists, with error in the expectation at most $C'\sqrt t$ before dividing by $t$, locally uniformly in $q$. Write $G(r)=(b(d+r)+b(d-r))/2-b(d)$. Under either of the following assumptions the conclusions of [Theorem 1.1](../manuscript/unified/unified.pdf) hold.

* The Gaussian field has finite range in space and $\limsup_{r\downarrow0}G(r)/r^p=\infty$ for some finite $p>2$. In this case the assumption on $G$ can be omitted in each of the forcing cases of Theorem 19.1, for instance when the Gaussian variables are independent over all sites and have positive variance.
* The covariance of the Gaussian field is $o(|i|^{-1/2})$ and $0<c_0 r^2\leq G(r)\leq C_0r^2$ near zero.

In particular $v=-b'(d)$ exists and $G$ varies regularly at zero with index two. For $T=S/(D^2G(1/S))$ and $W=2S^2/D$, subtract the mean plane $di+b(d)t$ in the frame moving at $v$ and use height unit $S$ and space unit $W$. For the continuous limiting initial profiles and common linear bound of Theorem 1.1 the joint limit at all the specified starting times is evolution by one directed landscape. If $b''(d)>0$, then $S\sim(D^2 b''(d) T/2)^{1/3}$.

The proof combines the [construction from planes](../estimates/equilibrium/lattice.md), [two-point test](response.md) and [comparison of separated cylinders](correlated.md). It derives stationarity, the spatial moment bounds and the Brownian row. It does not establish the finite tests for every growth law.

## Proof

**Proved.** Translation of a deterministic starting plane changes it by a constant. Thus the row of increments is stationary in space at every time, with $\mathbb E\eta_i=0$. All moments at fixed times are finite by induction on the finite dependence cone, since order and constant shifts give Lipschitz constant one for the supremum norm. For a fixed $m$, integrate (FPX2) twice. For sufficiently large $N$ this gives
$$
 \mathbb E\exp(z X_m/\sqrt m)\leq \exp((C+1)z^2/2)\qquad (|z|\leq a/2)\,.
 \tag{FPX4}
$$
Tightness at a single site gives tightness of the time averages on the countable product of increments, by allocating summable error probabilities to the coordinates. Along a convergent subsequence the limit has the stated mean and spatial moment bounds, by (FPX4) and uniform integrability. It is invariant. Indeed updating a bounded continuous cylinder test and integrating over the next layer gives a bounded continuous cylinder test by locality and Lipschitz continuity. The discrepancy of the time averages before and after one step is at most twice the supremum norm of the test divided by $N$.

Use this invariant row independently of the future layers. Translation and repinning now give stationary space-time increments. Unit time moments follow from the finite input list, the Lipschitz bound and the moment assumption at zero. The mean speed of this height is also $b(q)$. For the comparison at the origin after $t$ steps, the error from starting with the deterministic plane instead is bounded by the supremum initial difference over distance $t\max_{j\in J}|j|$. Dyadic subdivision and any moment above two from (FPX4) bound its expectation by $C'\sqrt t$.

**Proved.** At $d$ pass (FPX3) to the limiting row for each fixed choice of intervals and fields. The squared exponential weight has bounded expectation for large $N$ by Hölder with $l$ factors and (FPX4) on the individual intervals. All fixed polynomial moments are uniformly bounded, so the weighted moments of orders at most two pass by uniform integrability. The normalizing constant is at least one by Jensen. The same bounds apply to the limit. This proves (FPX3) for that row with the upper limit in $N$ removed. The positive limiting variance passes in the same way. Under the alternative (SR2) pass each finite sum at the same small step fields, then use stationarity at zero field to get a positive summable covariance and the limiting variance as in the static note. Here summability is absolute and positivity concerns the sum.

For separated intervals, (FPX3) makes every mixed second derivative between distinct coordinates of the log moment generating function of their normalized sums tend uniformly to zero on the indicated cube. Integrate on line segments parallel to the coordinate axes. The joint moment generating function factors in the limit. The proof of (SR4) and the subsequent subdivision argument now give the spatial Brownian limit and variance rate $D$.

**Proved reduction.** By homogeneity, monotonicity and subadditivity in (FPX1), the image of a sum of positive vectors is at most the sum of the images. Iterate from the sum of the exponentials of three inputs. It dominates the exponential of their maximum. Returning to the heights bounds the error in evolving their maximum by $\tau\log 3$, uniformly in time. The additive Gaussian variable at a site multiplies both sides by the same positive number. Finite input range gives the comparison on cylinders by induction.

**Conditional conclusion.** In the finite-range case these are precisely the remaining inputs to Theorem 1.1 and, when applicable, Theorem 19.1. In the second case use (CG2). No differentiability of the invariant law in $q$ is used.

A different test [at one deterministic time](../estimates/equilibrium/slants.md) compares the law of two adjacent blocks of the same length with the law after interchanging them. It uses moment bounds and a lower power estimate on the growth rate. It avoids exponential moments.
