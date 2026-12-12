# Directional limits and a signed identity with unbounded weights

Use the hypotheses and notation of [115](../115-tail/proof.md). Thus the weights are i.i.d. real, $\mathbb E|\omega_0|^r<\infty$ for $r>5$, and mass at the essential supremum is below $p_c$. We omit the final vertex in $L$. Use $M$ for the truncation level as there, with $M=\infty$ for the given law. Drop the subscript $M$ for the given law. Set $\xi(v)=(v,1-v)$ and
$$
 I_d=\arg\max_{0\le v\le1}(f(v)-dv),\qquad
 \mu(d)=(b(d)+d,b(d)).
$$

**Theorem 1.** For each fixed $d\in\mathbb R$, almost surely simultaneously over all vertex pairs and all sequences tending to infinity whose accumulation fractions are in $I_d$,
$$
            B^d(x,y)=\lim_z[L(x,z)-L(y,z)]
 \tag{U1}
$$
exists, independently of the sequence. In particular this holds at each fixed interior direction $v$, with $d=f'(v)$, and $\mathbb E B^d(0,e_i)=\mu_i(d)$. The bounds (T1) of 115 apply to $B^d$. On the common weights, for $M_j\to\infty$ and $d_j\to d$, the increments of $B_{M_j}^{d_j}$ converge in $L^p$ for each $1\le p<r-1$ to those of $B^d$. Here $M_j=\infty$ is allowed.

Use the antidiagonal notation of [94](../94-rectangles/proof.md) for each of these fields. In particular
$$
 H_j(t)=B^d((-j,j-t),0),\quad J_j=H_{j+1}(0)-H_j(0),\quad
 Z_j=H_j(0)-H_0(0)-jd,\quad V(k)=\mathbb E Z_k^2 .
$$
The integral $\mathcal D_{ij}$ is [94, (AR1)–(AR2)](../94-rectangles/proof.md) with the given weight distribution and Lebesgue integration over the entire plane. For the ordered translation of $H=H(0)$ from $H_l$ to $H_{l+1}$ in order of increasing $l$, $M_j(F)$ is the expected integral $F\,dH_j$ along that translation. Write $q_k=\mathcal D_{0k}(1)$ and $q_k^{\ge S}$ for the restriction to ages at least $S$.

**Theorem 2.** For $k\ge1$ and continuously differentiable functions $F$ of finitely many heights, invariant under a common translation with bounded first derivatives, we have
$$
 \begin{split}
 V(k)-V(k-1)&=d^2+2q_k,\qquad q_k\ge0,\qquad q_k/k\downarrow0,\\
 M_j(F)-d\,\mathbb E F(H)
     &=\sum_{l>j}\mathcal D_{jl}(\partial_l F)
            -\sum_{l<j}\mathcal D_{lj}(\partial_l F).
 \end{split}\tag{U2}
$$
Also, on each compact interval $I$ of labels,
$$
           \lim_{S\to\infty}\sup_{d\in I,\ M_0\le M\le\infty,\ k\ge1}
                      \frac{q^{\ge S}_{k,M}}{k}=0 .
 \tag{U3}
$$
Here the fields and integrals for finite $M$ are those of 93 and 94. These conclusions give a variance floor $V(k)\ge k d^2$. Neither $q_k=O(1)$ nor a power rate in (U3) is asserted for the general weight law.

## 1. Identifying the directional limits

Use [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, v1](https://arxiv.org/pdf/2611.33433v1) ([local copy](../../sources/2611.33433v1.pdf)). Their assumptions (A1)–(A3) hold by nondegeneracy and the absolute moment of order $r>5$. Their shape agrees with (T2) by the shape limit, and $g$ is differentiable in the interior. As in 115, every $I_d$ is a compact interval strictly in $(0,1)$, and each such plane has the indicated slope. Different labels have disjoint, strictly ordered contact intervals, as a common point would have two distinct supporting slopes. The same facts for finite $M$ follow from 93.

Take any sequence of cutoffs tending to infinity and first consider a fixed countable collection of labels, including $d$ and labels tending to it from each side. Use a joint subsequential stationary limit from [115, §6](../115-tail/proof.md). For one field $C$ in the limit, with label $e$, let $\mathcal I$ be the invariant sigma field of joint lattice translations and $\nu_i=\mathbb E[C(0,e_i)\mid\mathcal I]$. For each $u\in\mathbb Z_+^2$ the ergodic theorem on the ray gives
$$
               C(0,nu)/n\to \nu\cdot u
$$
almost surely and in first norm. Indeed the limit is invariant under all fixed shifts $z$ because the difference of the two ray sums is $C(nu,nu+z)-C(0,z)$ of bounded first norm. Conditioning on $\mathcal I$ identifies the limit. Domination and (T2) imply $\nu\cdot \xi(w)\ge f(w)$ for all $w$ simultaneously by continuity. At a fixed $w\in I_e$ the means give equality in expectation, hence almost surely. Differentiability there identifies $\nu=\mu(e)$ almost surely.

The ray statement extends to
$$
       \sup_{y\ge0,\ |y|_1=n}|C(x,x+y)-\mu(e)\cdot y|=o(n)
                  \quad\text{almost surely}
 \tag{U4}
$$
for every fixed $x$. For fixed integer $K$ bracket $y$ coordinatewise by multiples of $\lfloor n/K\rfloor$ of lattice vectors in $[0,2K+1]^2$, at distance at most $2n/K$. Each connecting cocycle increment in the positive direction is at least the corresponding passage time, bounded below by $m_\infty$ times the connecting distance minus $o(n)$, uniformly by (T2) on dyadic squares and the deterministic single-path mean bound on $g$. Thus additivity bounds the limsup of the normalized error by $C_e/K$. Send $K$ to infinity. On every recovering path, equality with ordinary passage and (U4) put every accumulation fraction in $I_e$.

For horizontal neighbors $x,y=x+e_1$, the difference $L(x,z)-L(y,z)$ decreases weakly as $z$ moves right on a target antidiagonal by crossing. At an endpoint of the recovering path from $x$ for a smaller label it is at least the increment at that label by equality from $x$ and domination from $y$. At an endpoint of the path from $y$ for a larger label it is at most the corresponding increment. Their accumulation sets bracket $I_d$ strictly. Thus the two bounds apply eventually to every sequence under consideration, and they bound the stationary increment at $d$ by order. For vertical neighbors use the reversed order. The expected bracket widths tend to zero by continuity of $\mu$. Their nonnegative infimum therefore vanishes almost surely. Taking countable intersections over labels and sites and summing edges gives (U1) on the extended space, equal to the limiting field. The simultaneous convergence property can be expressed using entry into arbitrarily small rational neighborhoods of the compact contact interval and Cauchy bounds over countable sets of lattice targets. Equivalently use the diameters over all sufficiently distant targets in one such neighborhood for each prescribed accuracy. This is a property of the weights. The limit is a translation-covariant measurable function of them. This proves the assertion in their original probability space, with (T1) and the means by 115. There is no common probability-one assertion for all real $d$.

For fixed labels the argument identifies every joint subsequential limit with the original weight field and its measurable directional fields. Including the original weights alongside the truncated ones leaves them equal in the limit by the coordinatewise convergence. Including the true fields as well, the marginal on the original weights and those fields remains fixed. Thus the two copies agree in every subsequential limit, giving convergence in probability on the same weights and convergence in the asserted norms by uniform integrability. For varying $d_j$, on finite cutoffs use monotonicity of both edge types with the mean difference between nearby labels bounded by $|d_j-d|$ on either edge. Indeed $b_M$ has secants between $-1$ and $0$. The same order holds on the true weights for each countable set by the joint construction. Interpolation with (T1) handles the varying labels, also for $M_j=\infty$.

## 2. Counting adjacent marked intervals

We first work with finite $M$. Recall the mechanism in [94, §3](../94-rectangles/proof.md). In station and time the height update uses the maximum of the two parents at stations $i-1,i$ plus the arriving weight. At time zero take ordinary independent input differences from the preceding layer of the stationary field. With $A_i$ the maximum of its two parents, put $A_{i+1}+W_i$ at $i<0$, $A_1+u,A_1+v$ at $0,1$ and $A_i+W_i$ at $i>1$. Use independent ordinary arriving weights afterwards. Integrate over $u,v$ against
$$
          K_M(u,v)=F_M(\min(u,v))(1-F_M(\max(u,v))),
$$
where $F_M$ is the weight cdf. This is a single finite measure on experiments with all later layers available. Its mass is the weight variance, by integration over the square between two independent copies with factor $1/2$. At age $s$, write $Q$ for the profile then in this experiment.

At each age choose the smallest winning station on the altered layer for each output. These choices are ordered by crossing. Off a plane null set, simultaneously for the countably many stations and ages, if a marked station is chosen then all winners use it. In fact the three classes, two marked and the remaining stations, have distinct gradients in the two mark variables at fixed unmarked data. The finite maxima are differentiable almost everywhere. Hence the two marked intervals are finite and consecutive when both are present. Each is contained in the forward cone of its mark. From age to age a missing interval cannot return since a winning ancestry restricts to a winner at every intermediate station. Define $r_s,t_s$ to be their lengths, allowing zero. When both are positive let $p_s$ be the last station of the first interval. Denote integration over the experiment measure by $\int d\lambda_M$.

By shifting the altered station and using stationarity, for any age set $S$,
$$
 \begin{split}
        q_{k,M}^{S}
        &=\sum_{s\in S}\int N_k(r_s,t_s)\,d\lambda_M,\\
 N_k(r,t)&=\min\{k,r,t,(r+t-k)^+\}.
 \end{split}\tag{U5}
$$
Indeed $N_k$ counts output pairs at separation $k$ with the first and second marked ancestors respectively. In particular $N_1$ is the indicator that both are present. For $k=1$ the same translation with a profile test gives
$$
 \mathcal D_{01,M}(F)=\sum_{s\ge0}\int_{\{r_s t_s>0\}} F((Q_{p_s+i})_i)\,d\lambda_M
 \tag{U6}
$$
for nonnegative translation-in-height invariant tests. Future layers after age $s$ remain independent under the underlying experiment. The sum of the surviving masses is $q_{1,M}$, uniformly bounded by [94, (AR3)](../94-rectangles/proof.md) and (T1).

## 3. Uniform estimates on the surviving mass

First,
$$
       \lim_{k\to\infty}\ \sup_{d\in I,\ M_0\le M<\infty} q_{k,M}/k=0 .
 \tag{U7}
$$
For a fixed label and $M=\infty$, $V(k)/k^2\to0$ by the mean ergodic theorem, since $J$ is a function of the weight field equivariant under a nonzero spatial translation of that field, an ergodic transformation. For finite $M$, $q_{k,M}/k$ is nonincreasing and is bounded by $V_M(k)/(k(k+1))$ by (AR3). Failure of (U7) would give a sequence with $k\to\infty$ and ratio at least some $\epsilon>0$. Bounded cutoffs are ruled out by the gamma estimate of 93, since the support diameter and both means are uniformly bounded in that case. Pass to $M\to\infty$ and to convergent labels $d_j\to d$. At every fixed length $l$, eventually $q_{l,M}/l\ge\epsilon$ along this sequence, so Theorem 1 gives $V(l)\ge l(l+1)\epsilon$ at $d$, a contradiction.

Second, for each integer $K\ge2$,
$$
       \sup_{d\in I,\ M_0\le M<\infty}
       \mathcal D_{01,M}\left(\max_{|i|\le K+2}|Q_i-Q_0|^2\right)
               \le C_K<\infty .
 \tag{U8}
$$
For $i\ne0$ use the test of (AR4) at $j=0$
$$
       F(h)=f_N(Y),\qquad Y=h_1-h_0+\operatorname{sgn}(i)(h_i-h_0),
       \quad f_N(y)=\int_0^y\min(t^2,N)\,dt .
$$
The signs of the partial derivatives at all $l\ne0$ make the right side a sum of nonnegative terms, including $\mathcal D_{01,M}(\min(Y^2,N))$. The left side is bounded by $C_K$ since $|f_N(y)|\le |y|^3/3$, the motion of the tested edge has variation $|J_0|$, and every tested difference along it is bounded by a fixed sum of neighboring absolute increments. Their fourth moments are uniformly bounded by (T1), as $r>5$. Monotone convergence and the choice $i=1$ first give a second moment for $Q_1-Q_0$, then the same for $Q_i-Q_0$ by subtraction. Summing proves (U8).

Third, fix $K$ and $H>0$. If both intervals survive at age $s$, the shorter has length less than $K$, and
$$
                  \max_{|i|\le K+2}|Q_{p_s+i}-Q_{p_s}|\le H,
 \tag{U9}
$$
there are $L<\infty$ and $\epsilon_0>0$ depending only on $K,H$ and the weight law such that, conditionally on this history, the probability of losing one of the intervals by $s+L$ is at least $\epsilon_0$ uniformly in $M$. Choose two separated bounded positive-probability weight ranges inside $[-M_0,M_0]$, enlarging $M_0$ initially as needed, with a low range $[a,a+\delta]$ and a high range with lower endpoint $b>a+5\delta$, $\delta>0$. They can be chosen common to all cutoffs.

Write $[u,v]$ for the shorter interval. On each layer $s+n$, $1\le n\le L$, require all sites $[u,v+n]$ to have low weights, and both flanking sites $u-1,v+n+1$ to have high weights. The probability is bounded below uniformly by a positive constant for fixed $K,L$. All paths from $[u,v]$ in this period remain in the low region and have score, including initial height, at most $Q_{p_s}+H+L(a+\delta)$. At each possible endpoint $z\in[u,v+L]$ one of the two starts $u-1,v+1$ can spend at least $L/3$ steps on its high flank, then enter the cone to reach $z$, for $L\ge 6(K+2)$. Indeed from the left take all stationary steps first, with number $L-(z-u+1)$, then increase at each step. From the right first increase for $z-v-1$ steps and then remain fixed. The larger of the two indicated numbers is at least $(L-(v-u)-2)/2$, and the corresponding path is feasible. Both starts are in the range of (U9). Its score is at least $Q_{p_s}-H+La+(L/3)(b-a)$, strictly larger for sufficiently large $L$. Thus the shorter interval has no winning descendants. This argument uses strictly better scores even at atoms.

## 4. Summing over ages

Let $a_s=\int{\bf1}_{r_st_s>0}\,d\lambda_M$. It is nonincreasing and $a_S\le q_{1,M}/(S+1)$. In the sum of surviving masses from $S$ onwards, the part with both lengths at least $K$ is bounded by $q_{K,M}/K$ by (U5), since then $N_K=K$. The part failing (U9) is at most $C_K/H^2$ by (U6) and (U8). In the remaining part, each mass at age $s$ is at most $(a_s-a_{s+L})/\epsilon_0$ by the extinction estimate. Hence
$$
       q^{\ge S}_{k,M}/k\le q^{\ge S}_{1,M}
            \le q_{K,M}/K + C_K/H^2+
                        \frac{L q_{1,M}}{\epsilon_0(S+1)} .
 \tag{U10}
$$
Use (U7), then choose $H$, then $S$. This proves the finite-cutoff uniform bound.

At each fixed age there are only finitely many possible altered stations for the tested pair, and finite cones suffice to compute all tested coordinates. For Lebesgue almost every pair of integration coordinates $K_M=K_\infty{\bf1}_{[-M,M]^2}$, dominated by the integrable weight kernel. Under the common coupling the ordinary finitely many differences and weights converge in probability by Theorem 1. Along any subsequence take a further almost surely convergent subsequence. Conditional on the limiting data, off the null set of ties between **different** gradient classes, the indicators of the marked winners converge because the winning class has a strict advantage over all other classes. The output profiles converge modulo constants by continuity of the maximum. Dominated convergence proves convergence of the fixed-age integrals for bounded continuous tests invariant under common height shifts. The nonnegative finite sums for the original law therefore obey the same uniform tail estimate by monotone convergence, giving (U3). All full integrals on such tests converge for fixed separation by the uniform tail bound.

On the left of (AR4) convergence follows from Theorem 1, bounded first derivatives and uniform integrability of products of two local increments. Apply the just-proved convergence on the right to each first derivative. Taking limits in (AR3) at each fixed $k$ and then using (U7) proves the remaining assertions of (U2). The nonincrease also follows directly from (U5), valid in the limit. The finite measure of experiments and (U5) for the original law follow by exactly the same finite-cone argument as in §2. No rate in spatial ergodic convergence or uniform bound on unnormalized $q_k$ was needed.
