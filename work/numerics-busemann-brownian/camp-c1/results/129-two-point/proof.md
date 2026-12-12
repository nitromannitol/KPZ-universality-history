# The shape and the two Brownian limits for two-point laws above one half

Use independent identically distributed real vertex weights on the square lattice. The path steps are $e_1,e_2$ and $L(x,y)$ counts the maximal score from $x$ to $y$ omitting the terminal vertex. Let $g$ be the homogeneous shape,
$$
 f(v)=g(v,1-v),\qquad b(d)=\max_{0\le v\le1}(f(v)-dv).
$$
We use the directed site critical probability $p_c$ of [93](../93-bounded/proof.md).

**Theorem 1.** Suppose the law is supported on two points $a<b_*$ and has upper probability
$$
                    1/2<\mathbb P(\omega=b_*)<p_c .
$$
Then $f$ is strictly concave and locally $C^{2,\eta}$ with $f''<0$ on $(0,1)$, for some $\eta>0$ on each compact subinterval. At every fixed $v\in(0,1)$ with $d=f'(v)$ let
$$
              \mu=(b(d)+d,b(d)).
$$
Almost surely for all sites $x,y$ and all terminal sequences going to infinity in direction $(v,1-v)$,
$$
                 B(x,y)=\lim_n \big(L(x,z_n)-L(y,z_n)\big)
$$
exists, with expectation $\mu\cdot(y-x)$. Write $S_j(k)=B(0,ke_j)-k\mu_j$. For a finite number $D(d)$ satisfying
$$
               D(d)\ \ge\ (\mu_1-b_*)^2+(\mu_2-b_*)^2>0,\qquad
                   D(d)\ge d^2, \tag{BT1}
$$
we have
$$
 \left(n^{-1/2}\big(S_1(\lfloor nt\rfloor), S_2(\lfloor nt\rfloor)\big)\right)_{0\le t\le1}
 \ \Longrightarrow\
    \big(\sqrt{(1-v)D(d)}\,W_1(t),\,\sqrt{vD(d)}\,W_2(t)\big)_{0\le t\le1}
                    \tag{BT2}
$$
in $D([0,1],\mathbb R^2)$ in the $J_1$ topology, for independent standard Brownian motions $W_1,W_2$. The diffusivity is locally Hölder continuous, and the variance and adjacent covariance estimates (B6) of [114](../114-oblique/proof.md) hold on compact slope intervals including zero.

We give the implication used for the theorem separately. It leaves three input estimates on ordinary profiles or passage times and only involves bounded laws. It is useful because a strong bound on the locations of near maxima on long intervals is no longer required.

## 1. Sufficient estimates

Let a general bounded nonconstant law have top atom mass less than $p_c$. Suppose the following estimates hold locally uniformly in the difference label $d$ on an open set of labels. Use the antidiagonal profile $H_i=B((-i,i),0)$ of [94](../94-rectangles/proof.md) at that label, and $Z_i=H_i-H_0-di$.

1. Both increment tails of [95, (D3)](../95-doubling/proof.md) are bounded below for every fixed threshold in units of $\sqrt k$ at all sufficiently large lengths $k$.
2. The diameter bound [127, (P17)](../127-accumulation/proof.md) holds for consecutive intervals with **zero** offsets, uniformly with constant independent of the span parameter $R$.
3. After (D1)–(D2) have defined the scales (G1) of [96](../96-geometry/proof.md), the ordinary single-seed term of [128, (A13)](../128-double/proof.md) holds with some fixed positive $\kappa$ on each compact, independent of the fixed window parameter. This is for a deterministic interval of seeds of length at least $W/B$, averaged over that interval. Arbitrary fixed offsets independent of the slab are allowed. No displaced estimate is assumed.

We claim that on that open set all contacts are singletons and the conclusions of [114](../114-oblique/proof.md) and [116](../116-drift/proof.md) apply, allowing $d=0$. The lower bound in this implication is
$$
                 D(d)=d^2+2\lim_{k\to\infty}q_k(d)\ge d^2,\qquad
                D(d)=\lim_{k\to\infty}\mathbb E Z_k^2/k>0 . \tag{BT3}
$$
In particular (D3) with one positive threshold supplies uniform positivity once the variance limit exists. Below, compact sets have a slightly enlarged compact neighborhood in the same open set. This permits the comparisons using nearby slopes.

### Contacts, geometry and ordinary passages

First [93](../93-bounded/proof.md) and [94](../94-rectangles/proof.md) apply on all bounded slope intervals. They give differentiability, the one-sided spread of the directional contacts, stationary moments (BL1)–(BL2), identification for every interior direction, and (AR3)–(AR4) with their age bound. In particular
$$
             \mathbb E Z_k^2-\mathbb E Z_{k-1}^2=d^2+2q_k(d).
$$
With hypothesis 1, the argument of 95 §§2–6 gives (D1)–(D2) and singleton contacts on the open set. Only the initial proof of (D3) used the exclusion of zero. This yields the scale powers and all the conclusions of 96. Their inputs from the stationary profile are the centered moments, (D3), scale comparisons for nearby slopes and ordinary path exchange. In particular a strictly negative path event can be imposed on a fixed window. Apply 127 Theorem 1 with hypothesis 2. It gives [98, Theorem 1](../98-gains/proof.md) on this compact without requiring (P1) from 97.

This supplies both the gain and loss events for [99](../99-intervals/proof.md). The short-scale displacement bound, gains in separate tubes and moving interface of 99 only use 96 and this conclusion of 98. Thus (S1)–(S2) and the disjoint path separation estimates of [100](../100-separation/proof.md) apply. The near-linear interval estimates of [105](../105-probabilities/proof.md) use the same short scales, a path visiting the tested region and independent resampling. The subsequent conditional connection tests of [106](../106-connections/proof.md) use the core comparison, the gain and loss events, positive association and the upper path penalties. There are no uses of nonzero $d$ in these estimates beyond the inputs just supplied.

### The estimates at two lists

In [101](../101-cut/proof.md) the displaced mass bound (C1)–(C3) already permits every slope. At zero drop the factor $d^2$ times the ordinary probability. In [102](../102-seeds/proof.md), the proof of (A1) and the displaced part of (A2) works with the present estimates of 96. Indeed, averaging the initial image path over seeds uses only (G4) and exchange. The shifted-list change is bounded by the gradient comparison in 96 §3 and (BL1). The resulting $-d^2$ terms are nonpositive and can be discarded. Hypothesis 3 supplies the missing ordinary probability bound **with coefficient one**. Decrease $\kappa$ to be below $1/6$ if necessary.

Now [103](../103-starts/proof.md) uses the separation and passage estimates to obtain the interval of admissible starts at one of its prescribed cuts. In [104](../104-reports/proof.md), keep the tests on path positions, earlier entrances and later continuations. Its location estimates use (G2), (G5), (D2), and stationary moment and order bounds, all available including at zero. The conditioning in (E7) of 104 gives a fresh slab for the estimates just checked, after fixing the list offsets and taking the indicated deterministic seed interval. In that step apply the new ordinary probability bound and the old displaced mass bound. This gives (E2)–(E3) there with $d^2$ multiplying $a_*$ replaced by **one**. The upper bounds are for the passing densities. No comparison at a seed selected using the weights in that fresh slab is invoked.

### Passage to the comparison

Apply the age localization of [107](../107-age/proof.md). The upper estimate at the deterministic earlier cut uses the **displaced** part of (C3) of 101, without dividing by $d^2$. Hence the same duration range is allowed. In [108](../108-slacks/proof.md) the sum of depths at strict changes comes from the two connections tests and disjoint alternatives. The lower probabilities for filling a price bracket in [109](../109-brackets/proof.md) only need the ordinary interval prescriptions and upper path penalties, with all old maximizers required at the marks. In [110](../110-tests/proof.md) use the new (E2) in the one-step cost estimate for the next report. The passage that used $d^2$ bounded away from zero now uses coefficient one. The cap parameter, denoted $a$ there, may be chosen sufficiently small that
$$
                   W_i^{-\kappa}\le C e^{-aN}
$$
for all the tested levels. In fact $W_i\ge c n^{\zeta/2}$, $N=\lfloor\log_2 n\rfloor$, and any $a<\kappa\zeta(\log 2)/2$ suffices for this condition. The parameter $\kappa$ here is independent of the window. Also retain the separate upper bounds on $a$ of 109–110. The visibility requirements for renewed fillings are unchanged since the proof uses the same passing tests and a uniform bound at every interval center.

The frequency argument of [111](../111-frequency/proof.md) now uses these upper estimates, the bracket lower estimates and the bound on distinct changes. It permits an arbitrarily small fixed positive cap exponent with the stated order of choices. This gives the ordinary frequency and displaced power cutoff. The aligned histories and full-density overlap in [112](../112-overlap/proof.md) use the same laws in each filling and the same two-mark success and lowest-parent choices. Thus [113](../113-comparison/proof.md) applies. In its retained martingale argument the positive exponents can be small. Choose the main band, then the fine band, and take the moment parameter above one sufficiently close to one as in (C14) there. This proves the comparison (C4) of 113 on the compact. Its profile-test version (F3) of 116 follows as well. Indeed the error for filling a hidden box with the lower support endpoint is uniform over sites and the other estimate at each individual site is summable against the nonnegative Lipschitz coefficients, as in 116 §1.

### Limits, variance and curvature

Apply (C4) to the constant test to get $|q_k-\delta(d)|\le C k^{-\alpha}$ with $0<\alpha<1/2$. Summing (AR3) gives (BT3) and an error $O(k^{1-\alpha})$ for $\mathbb E Z_k^2-D(d)k$. In particular the first hypothesis gives the required strictly positive lower bound on compacts by taking threshold one. This positivity is obtained before differentiating the drift. Uniform boundedness follows from (BL1).

Use [114, §§2–4](../114-oblique/proof.md) with this comparison. The signed Taylor calculation uses (AR4), the moment bound, the tests of (C4) and the power error on distant pairs. The adjacent correction produces $d^2$, the two ordered comparisons produce $2\delta(d)$, and the diagonal neighborhoods have vanishing normalized size. The resulting characteristic function equation allows zero for the first summand of $D$. The process on the antidiagonal converges to a two-sided Brownian motion with rate $D$, by the finite-dimensional test and the moment tightness estimate there. The characteristic errors (B8) of 114 are uniform after dividing by $\sqrt n$ and taking the maximum over $k\le n$, by (G2), (G8) and sufficiently high fixed moments. The axes therefore give the negative of the two-sided process at $-(1-v)t$ and $vt$, up to these vanishing errors and rounding. This proves (BT2), including the stated independence. The same estimates in second norm give (B6) of 114. Coupling labels by order and interpolating the one-edge differences in 114 §2 gives local Hölder continuity of $D$.

Finally apply (F2)–(F3) and the changed drift calculation of [116](../116-drift/proof.md). The smooth test bounds and the positive projection of the Gaussian drift use the uniform upper and positive lower bounds on $D$, its Hölder continuity, (G2)–(G4) and (F3). The centered supporting plane removes the linear part before taking second differences. The comparison there of differences on successive short intervals inside a larger drift scale gives locally Hölder continuous $b''>0$ on the open set. Since $b'=-v$, inversion gives $f''=-1/b''(d)$ with the stated regularity on the corresponding contacts. This proves the implication.

## 2. Application to two points

Subtract $b_*$ from the weights and divide by $b_*-a$. This normalizes the law to the one in 126. On any compact of labels, hypothesis 1 follows from (T16) of 126, hypothesis 2 from 127 Theorem 2, and hypothesis 3 from 128 Theorem 1. Hence (BT3) applies everywhere. In the normalized law (T15a) identifies a further lower bound by the sum of the squares of the two means. The original process has its centered heights multiplied by $b_*-a$, its shape on the simplex transformed by multiplication by $b_*-a$ and addition of $b_*$, and both means transformed in the same way. Thus the two lower bounds become exactly (BT1). Strict negativity of the normalized shape on the simplex by [93, §4](../93-bounded/proof.md) ensures strict positivity even at the central direction. A nontrivial affine subinterval would have one common support label, excluded by singleton contacts. This proves Theorem 1.

This proof does not cover upper probability $1/2$ at the central direction. The sign used for the nonlinear tests in 126–128 needs the strict probability ratio. The variance lower bound alone at equality does not establish these three sufficient estimates.
