# Prediction from the full past for the uniform Busemann field

Take the stationary Busemann field $B$ of [81](../81-diagonal/proof.md) for i.i.d. uniform $[0,1]$ weights, at the contact fraction $v=v(d)$ for a fixed real slope $d$. Consider a direction $u$ among $e_1,e_2,e_1-e_2$. Take either order on its line, and let $I_j$ be the sequence $B(ju,(j+1)u)$ or its reversal $B((-1-j)u,-ju)$. Use
$$
 X_j=I_j-\mathbb E I_j,\qquad S_k=\sum_{j=0}^{k-1}X_j,\qquad
 \mathcal F_\infty=\sigma(I_j:j<0).
$$
For random elements $X,Y$ let $\beta(X,Y)$ be the total variation distance of their joint law from the product of their laws, with the supremum over events convention. We use intervals of integers including their left endpoint and excluding their right endpoint.

**Theorem 1.** There exist $C<\infty$ and $\eta>0$, uniform on each compact interval of slopes, with the following properties.
1. For $n,g\ge1$ and $g\ge n^{1-\eta}$,
$$
 \beta\big((I_j)_{j<0},(I_j)_{g\le j<g+n}\big)\le C g^{-\eta}.
 \tag{PR1}
$$
2. For every $n\ge1$,
$$
 \left\|\,\max_{0\le k\le n}
       |\mathbb E[S_k\mid\mathcal F_\infty]|\,\right\|_2
         \le C n^{1/2-\eta}.
 \tag{PR2}
$$
In particular
$$
 \sum_{n\ge1} n^{-3/2}\|\mathbb E[S_n\mid\mathcal F_\infty]\|_2<\infty .
 \tag{PR3}
$$

We first prove a finite-window bound on the joint laws of the exact increments. We couple the profiles on an earlier layer by the strong approximation of [82](../82-approximation/proof.md). Disjoint Brownian increments there are independent. The fresh-strip estimate of [83](../83-smoothing/proof.md) allows the coupling error to be absorbed before observing the windows. For the extension beyond a finite past we use the information method of [the projective notes, Theorems 41–42](../../notes/projective/entropy.md), giving the argument for both geometries. This yields a power below $1/2$. The specific power below $1/3$ in [the original (J1)](../../notes/projective/REPORT.md) remains a stronger requirement.

## 1. Exact observations on separated windows

In the original up-right coordinates write
$$
 s(z)=z_1+z_2,\qquad p(z)=z_1-vs(z).
$$
For a finite nonempty vertex set $E$, let $\mathcal B(E)$ denote the vector of all $B(x,y)$ with $x,y\in E$. Let $E_1,E_2$ have their union contained in a rectangle of side lengths at most $N$ in the $(p,s)$ coordinates. Suppose the two closed intervals spanned by $p(E_i)$ are at distance at least $N^{1-\epsilon}$. There exists a sufficiently small $\epsilon>0$ depending only on the compact slope interval such that
$$
               \beta(\mathcal B(E_1),\mathcal B(E_2))\le C N^{-\epsilon}.
 \tag{PR4}
$$
We prove this for $N$ sufficiently large. Decreasing $\epsilon$ gives the same assertion with the new condition and bound.

Use the coordinates of 83, in which the time and station of $z$ are $-s(z)$ and $-z_1$, and the transverse coordinate before scaling and recentering is $-p(z)$. Use the first dyadic $T$ with $W=w_T\ge N^{1-2\epsilon}$. By [78, (10.1)](../78-uniform/tex/kernel.tex) and [81, Section 3](../81-diagonal/proof.md) we have
$$
 W\asymp N^{1-2\epsilon},\qquad
 c N^{(1-2\epsilon)/(1-\lambda)}\le T\le C N^2,\qquad A\asymp\sqrt W
 \tag{PR5}
$$
for a fixed $\lambda>0$. Choose $2\epsilon<\lambda$. Translate the time origin so the latest observation has time $T$, making all the times at least $3T/4$. Recenter the transverse coordinate by a common translation. Center the heights by subtracting the plane of slope $(d,b(d))$ in station and time. Height differences plus the known plane increments determine the cocycle values.

Enlarge each spanned transverse interval at both ends by $N^{1-\epsilon}/4$ in unscaled units. They remain disjoint. On the initial layer use all stations in the two enlarged intervals as two sets of inputs $S_i$, pinning the centered profile separately at one deterministic station in each. For each window restrict the paths from its input set to the corresponding enlarged interval throughout, in moving coordinates. In the stationary realization the observations agree with those from the restrictions except with probability at most $C\exp(-c N^\theta)$ for some $\theta>0$. Indeed the ray estimate in [78, Section 10, comparison by crossing](../78-uniform/tex/kernel.tex) bounds each path's deviation over at most $T$ steps by a random multiple of $W$ with a stretched exponential tail. The ratio of the margin to $W$ is at least $c N^\epsilon$. There are at most $C(N+1)^2$ sites under consideration since the coordinate change has bounded inverse. A restricted maximum agrees whenever a true ray is retained.

Instead of using restrictions on the fresh weights, for each window take its own independent full fresh array with inputs still on $S_i$. To check the joint error, extend the fresh weights on each disjoint interval to a full independent array by separate independent weights. Each input has the stationary marginal on its interval and is independent of these arrays, since the initial differences use only weights at and before the initial time. We can extend one input at a time to a stationary profile for the preceding path bound, for instance by using the whole original profile. In each marginal the restricted maximum again agrees with the unrestricted one from $S_i$ on the same high probability event of confinement in the extended system. Thus we only incur the above error twice. The two observations now use independent fresh arrays given their inputs.

It remains to replace the joint input law by independent stationary inputs. In an interval of at most $C N$ stations covering both inputs, apply (SA1) of 82, pinned at a deterministic station. The Brownian increments restricted to $S_1,S_2$ are independent. Conditional on each restricted Brownian vector, use the coupling of (SA1) to draw a stationary input pinned on that interval, using independent auxiliary draws on the two intervals. This uses only finite vectors, which have regular conditional laws. Their new inputs are independent. In the original coupling subtracting the pin for each interval separately at most doubles the supremum error. Thus the old and new inputs can be coupled so that
$$
 \sum_{i=1}^2\mathbb E\|h_i-h'_i\|_\infty\le C N^{1/2-c_0}
 \tag{PR6}
$$
for some fixed $c_0>0$. This construction is independent of the new fresh arrays.

Set $R=N^{4\epsilon}$ and let $P$ be the exponent of (TS1). Choose $\epsilon$ smaller if necessary so that
$$
            4P\epsilon<1,\qquad (4P+3)\epsilon<c_0 .
$$
Both the observation and input windows are in $|x|\le R$ in the coordinates scaled by $W$ from (PR5). We have $T\ge C R^P$ for large $N$. All four pinned inputs are bounded by $RA$ except on probability $C N^{-2\epsilon}$, using the maximal moment bound (SA4) of 82 on intervals of length $C N$ and $RA\ge c N^{1/2+3\epsilon}$. By (PR6) and Markov's inequality they differ by at most $A R^{-P}$ on each corresponding input set except on probability at most $C N^{-2\epsilon}$. On success the two fresh-strip laws, conditionally on the coupled inputs, differ by at most $C/R$ in each window by (TS1). Products cost at most the sum and averaging preserves this bound plus the failure probability. Using independent inputs and fresh arrays gives a product law, with both marginals within the confinement error from the desired ones. This proves (PR4).

## 2. Information across a cut

Let $h_k$ be the differential entropy of a length $k$ vector of increments and let $h_0=0$. Let $\mathsf I$ denote mutual information, defined by relative entropy of the joint law with respect to the product. We show that the entropies are finite, nonnegative and for every $n,m\ge1$,
$$
  \mathsf I\big((I_j)_{-n\le j<0};(I_j)_{0\le j<m}\big)
       \le C\log^P(2+n)
 \tag{PR7}
$$
with $P$ finite. We first take the unreversed sequence. It suffices to treat $e_1$ and $e_1-e_2$, since coordinate exchange treats $e_2$. Reversal will follow because the left side is $h_n+h_m-h_{n+m}$.

### 2.1. Two independent sets of data

Write $x_i=iu$, $W_i=\omega_{x_i}$ and use the following upper sites $z_i$, upper region and increments $A_i=B(z_i,z_{i+1})$.
* For the row $u=e_1$, take $z_i=(i,1)$ and the upper region $y_2\ge1$.
* For $u=e_1-e_2$, take $z_i=(i,1-i)$ and the upper region $s(y)\ge1$.

All the $A_i$ are functions of the upper region by the simultaneous point-to-point limit. Write $J_i=B(x_i,z_i)$ for the row. The row recursion and the layer recursion, respectively, give
$$
 \begin{array}{ll}
 I_i=W_i+(A_i-J_{i+1})^+,\qquad
 J_i=I_i+J_{i+1}-A_i &\text{on the row},\\[2mm]
 I_i=W_i-W_{i+1}+A_i^+-A_{i+1}^- &\text{on the layer},
 \end{array}
 \tag{PR8}
$$
where $a^-=\max(0,-a)$. Indeed on the row the two possible successors are $x_{i+1}$ and $z_i$, and on the layer they are $z_i,z_{i+1}$. Write recovery with heights $B(y,0)$ and subtract the two heights to obtain the identities. On the row $J_m$ uses the upper region and the row at indices at least $m$.

Choose $T_*=\lceil C_*(2+n)^3\rceil$ and $N_*=2T_*+10$, with fixed $C_*$ sufficiently large. Put in $L$ all upper weights at sites $y$ with $p(y)<0$ and $s(y)\le T_*$. Put in $R_*$ the remaining upper weights and $W_i$ for $i\ge m$. These two collections are independent, and the $W_i$ for $-n\le i<m$ are independent of both. For $i\ge N_*$ all $A_i$ are known to $R_*$, since a path from $z_i$ or $z_{i+1}$ cannot enter $L$. On the row it starts too late. On the layer it starts with $p\ge i-1$ and can lose at most one unit per step to time $T_*$. Likewise $J_m$ on the row is known to $R_*$ when $m\ge N_*$.

Write $X=(I_i)_{-n\le i<0}$ and $Y=(I_i)_{0\le i<m}$. Given $L,R_*$ the map in (PR8) from the missing uniforms to $(X,Y)$, in decreasing order of indices, is triangular with diagonal one. It is invertible by successive translations. Thus the conditional joint density is one on a set of volume one, and each marginal density is at most one by the same successive generation, averaging over the later independent uniforms when needed. In particular the unconditional entropies are nonnegative and finite, the upper bound following by comparison with independent two-sided exponential densities and the finite absolute first moments from [78, Section 5](../78-uniform/tex/match.tex).

### 2.2. Accuracy and cost of a message

Set $\delta_0=(2+N_*)^{-5}$. We will give both sides one countable-valued message $M$ of entropy at most $C\log^P(2+n)$ with the following properties.
* With $L,M$ we know the $A_i$ for $-n\le i\le0$ to precision $2\delta_0$. With $R_*,M$ we have the same precision for $0\le i\le N_*$.
* The message includes $J_0$ on the row or $W_0$ on the layer, rounded to precision $\delta_0$. It includes the similarly rounded $J_m$ on the row if $m<N_*$.

With these data the conditional support of $X$ given $L,M$ has volume at most $(1+C(n+1)\delta_0)^n$. Indeed, for fixed later coordinates in $X$ the missing value $J_{i+1}$ on the row is determined to within $C(n+1)\delta_0$ by the second identity in (PR8) using the actual later $I_j$. The allowed interval for $I_i$ has length at most $1+C(n+1)\delta_0$. On the layer one recovers $W_{i+1}$ to the same precision by the second line of (PR8). Iterate the section bounds. With $R_*,M$ the corresponding volume for $Y$ is at most $(1+C(N_*+1)\delta_0)^{N_*}$. If $m>N_*$, all the steps at indices at least $N_*$ are exact and their intervals cost length one. This gives
$$
 h(X\mid L,M)+h(Y\mid R_*,M)\le C.
$$
Independence of $L,R_*$ implies $\mathsf I(L;R_*\mid M)\le H(M)$, where $H$ is discrete entropy. Also $h(X,Y\mid L,R_*,M)\ge-H(M)$ since the initial conditional entropy is zero. The chain rule yields
$$
 \begin{split}
 \mathsf I(X;Y)
 &\le H(M)+\mathsf I(X,L;Y,R_*\mid M)\\
 &=H(M)+\mathsf I(L;R_*\mid M)+h(X\mid L,M)+h(Y\mid R_*,M)
               -h(X,Y\mid L,R_*,M)\\
 &\le 3H(M)+C .
 \end{split}
 \tag{PR9}
$$
These conditional entropies are finite since before the discrete message the densities are bounded by one and the absolute moments are finite. Conditioning on a discrete message of finite entropy costs at most its entropy.

### 2.3. Building the message

For a large power $B_0$ put $Q=(\log(2+n))^{B_0}$, increasing by a fixed multiplier if necessary. Cover the needed adjacent pairs of upper sites by dyadic intervals of indices $[D,2D]$ and $[-2D,-D]$, with $D$ running over powers of two up to the needed ranges. Send the two pairs straddling or adjacent to zero separately. Here and below sending a scalar means sending its downward rounding to the $\delta_0$ grid. We may include full outer intervals. For $D\le Q^{B_1}$ send the increments in that interval directly, where $B_1$ is a sufficiently large fixed power.

For a larger $D$ take the first dyadic $T_D$ with $w_{T_D}\ge D/Q$. Use the same cutoff for either sign. Then
$$
 w_{T_D}\asymp D/Q,\qquad c (D/Q)^{1/(1-\lambda)}
                \le T_D\le C D^2 .
$$
Choose $B_1$ so large that $T_D\ge 16D+16$ whenever these intervals are used. Increasing the fixed multiplier in $Q$ handles the constants. We can take $C_*$ large enough that $T_D\le T_*$ for the left intervals, since the largest such $D$ is at most $n$. Follow the stationary recovering paths from all the $z_i$ of this interval to the common layer $s=T_D$ in the original coordinates. Their durations lie in $[T_D/2,2T_D]$. With failure probability at most $(2+n)^{-20}$ over all intervals together, they all stay on their assigned side, $p<0$ on the left and $p\ge0$ on the right, with $|p|\le C D$. In fact the initial $p$ has the appropriate sign and magnitude at least $cD$ for large $D$, since $v$ stays bounded away from both endpoints. Apply the stationary ray bound of 78 §10 with width at most $C D/Q$ and a union over polynomially many starts. With sufficiently large $B_0$, $C\exp(-c Q^\theta)$ absorbs the union and the indicated error power. The same statement holds for $n$ bounded by enlarging constants or sending all the data directly in that case.

On success the number of distinct sites reached at $s=T_D$ from one interval is at most the number of ancestors there of all sites in $|p|\le C D$ on $s=T_D/2$. This concerns all those sites, independently of how the paths from the original interval were selected. Cover this intermediate window by $C Q$ intervals of scale $w_{T_D/2}\asymp D/Q$. By the third count in [78, Proposition 12.1](../78-uniform/tex/counts.tex) the expected number needed on the success event is at most $C Q$ per interval of indices. We use stationarity in the reflected layer coordinates, in which ancestors are in the increasing direction of the original $s$.

![Data for the entropy comparison](message.svg)

*Figure 1. The two sides reconstruct ordinary passage values to lists on an earlier layer in the recursion. The line $p=0$ separates the weights for those passages. The vertical coordinate here is the original layer index $s$.*

Send a success flag. On success, for each large interval send the ordered list of reached sites and the heights $B(y,y_0)$ for those sites relative to the first one $y_0$. From its own weights the receiver can take the maximum of the ordinary path score in the original coordinates, omitting the last weight, plus this rounded height, over the listed endpoints. Use only paths staying on the assigned side. Domination by the cocycle gives the upper comparison and a recovering path gives equality before rounding. The upper region contains all these paths, and the left receiver has the weights through the cutoff. Thus the computed height at each start differs from $B(z_i,y_0)$ by at most $\delta_0$, and taking differences gives the required precision. On failure send all the required $A_i$ directly.

For clarity, all coordinates of listed sites are polynomially bounded in $2+n$, as are the number of entries even in the worst case and the reciprocal mesh. The underlying heights used in this message have absolute values bounded by a polynomial times the maximum of unit increments on a deterministic polynomial-sized box, with the separately sent scalars added if needed. This follows by summing on the corresponding lattice paths, with signs allowed. The $J_m$ sent separately only use $m<N_*$. Every such unit variable has uniformly bounded moments of all fixed orders by 78 §5. A signed integer $q$ admits a prefix code of length at most $C\log(2+|q|)$ using the binary length in unary, then the sign and digits. Send counts before lists. The total expected cost of height entries is at most $C\log(2+n)$ times their expected count plus a constant. Indeed restrict first to a polynomial bound on the maximum with a sufficiently large exponent. The omitted expectation is bounded by the worst polynomial count, a union over the box and a sufficiently high moment. The direct small intervals cost only a power of $\log(2+n)$ in number. The large intervals have expected count on success at most $C Q\log(2+n)$ in total, and the failure message costs $O((2+N_*) (2+n)^{-20})$ in expected number. This proves the desired entropy bound, since entropy is at most the expected prefix length in bits times $\log 2$. Equation (PR9) proves (PR7).

## 3. Restoring the entire past

Set $a_j=h_{j+1}-h_j$ for $j\ge0$. Conditioning on a longer sequence and stationarity show that $a_j$ decreases to a limit $a_\infty\ge0$, since every $h_j\ge0$. In particular $h_r+h_m-h_{r+m}\to h_r-r a_\infty$ as $m\to\infty$ for fixed $r$. By (PR7),
$$
 0\le a_r-a_\infty\le (h_r-r a_\infty)/r
                   \le C r^{-1}\log^P(2+r).
 \tag{PR10}
$$
This argument uses the same entropies for both orders of the sequence.

For an integer $r\ge1$ write $\mathcal F_r=\sigma(I_j:-r\le j<0)$. If $r'\ge r$, the expected relative entropy of the conditional law of the following $\ell$ increments given $\mathcal F_{r'}$ relative to their law given $\mathcal F_r$ equals
$$
 (h_{r+\ell}-h_r)-(h_{r'+\ell}-h_{r'})
 \le \ell(a_r-a_\infty).
$$
This is the conditional mutual information by the chain rule. Dropping some of the $\ell$ increments can only decrease the error in total variation. For two probabilities with densities $f,q$ the distance in total variation is at most the square root of their relative entropy. This follows by applying Cauchy–Schwarz to the difference of the square roots times their sum, and using $\int f\log(f/q)\ge-2\log\int\sqrt{f q}$ by Jensen's inequality. Thus for $Z=(I_g,\ldots,I_{g+n-1})$, taking $\ell=g+n$, the triangle inequality gives
$$
 \beta((I_j)_{-r'\le j<0},Z)
 \le \beta((I_j)_{-r\le j<0},Z)
       + C\left(\frac{g+n}{r}\log^P(2+r)\right)^{1/2}.
 \tag{PR11}
$$
Here the distance to a product is the mean of the conditional total variation distance to the marginal, by taking positive and negative differences in the conditional densities. Passing $r'$ to infinity gives the left side of (PR1), since cylinder events approximate every event in probability under the sum of the two laws.

Fix the $\epsilon$ in (PR4), reduced to be below $1/8$. Suppose $g\ge n^{1-\epsilon/8}$. Choose $r=\lceil g^{1+\epsilon/2}\rceil$. For large $g$, $n\le g^{1+\epsilon/4}$. The vertices involved on the two intervals of (PR11) with the shorter observation fit an $(s,p)$ rectangle of side at most $N=C g^{1+\epsilon/2}$. Their projected intervals have separation at least $c g$, since the step has transverse magnitude $1-v,v$ or $1$. In particular $c g\ge N^{1-\epsilon}$ for large $g$. Equation (PR4) applies. The last error in (PR11) is at most $C g^{-\epsilon/8}\log^{P/2}(2+g)$. This proves (PR1) with some $\eta_0\in(0,\epsilon/8)$, by adjusting the constant for bounded $g$.

## 4. Maximal prediction

The maximal moments of the centered walk on all three lines are bounded by $C_l\sqrt n$ in every fixed norm $l\ge1$, by [78, (5.9) and the following sentence](../78-uniform/tex/match.tex). Reversal uses at most twice the forward maximum. Set $g=\lceil n^{1-\eta_0}\rceil$. The first $g$ partial sums contribute at most $C\sqrt g$ to the norm in (PR2) by conditional Jensen's inequality. For the next $n$ increments use the joint law of the past and this entire vector, coupled to the product law with the same past and a new vector independent of it. Conditional on the past use the common part of the conditional and marginal laws, matching the full vector except on probability $\beta$. Equivalently the conditional density is integrated against its minimum with the marginal density and the residual law is used on failure. Such conditional densities exist here. On finite pasts the densities follow from (PR8), and for an infinite past the conditional laws for the fixed block are Cauchy in mean total variation by the entropy comparison preceding (PR11). The resulting density gives the required conditional law by testing against finite past events.

All centered partial sums of the independent vector have conditional mean zero. Bound the maximum difference of the conditional means by the conditional expectation of the maximum absolute difference, zero on success of the coupling. Conditional Jensen and then Hölder give its second norm at most $C\sqrt n\,\beta^{1/4}$ by the two fourth moments of the maxima. By (PR1) this is at most $C\sqrt n\, g^{-\eta_0/4}$. Combining the two bounds gives (PR2) with a smaller common $\eta>0$. Reducing $\eta$ only restricts the range and weakens the conclusion of (PR1). Summation gives (PR3). $\square$

**Scope.** In particular this proves the summable projective estimate used for the functional limit in the [projective report](../../notes/projective/REPORT.md) for both horizontal orders. We used the positive Brownian approximation as input to obtain it. The estimate (PR1) has one finite observed block. It does not yet bound the total variation between two infinite rays. The stronger requested exponents in (J1) and the one-sided covariance (B4) are separate.
