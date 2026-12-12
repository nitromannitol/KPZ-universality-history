# The cost of thin target intervals with a marked score

Use the selected uniform model and direction, and the notation of [the terminal estimate](fixed.md). In particular $\Lambda=\Lambda_a$ is the cost scale at the horizontal mean $a$, $p_T$ the adjacent antidiagonal probability and $Q_T$ the double occupancy probability. The letter $K$ denotes an upper bound for the two block lengths. No interval hypothesis is used.

**Theorem 8. Author proof pending check.** There are constants $\eta,\zeta>0$ and finite $C,B$ such that for every $T>K\ge1$,
$$
 \begin{aligned}
 \sum_{s=T}^{2T-1}\max_{1\le m,n\le K}b_s^{\rm in}(m,n)
  &\le C K^{2-\eta}\Lambda(K)^2 \log^B(2T) T^{-\zeta}p_T,\\
 \sum_{s\ge T}\max_{1\le m,n\le K}b_s^{\rm in}(m,n)
  &\le C K^{2-\eta}\Lambda(K)^2 T^{-\zeta/2}p_T .
 \end{aligned}
 \tag{CS29}
$$
Here $\zeta$ is any sufficiently small exponent in (CS19). When $\beta$ is a fixed exponent from (PF2), there is $\theta>0$ such that
$$
 p_T\le C T^{-1/(1+2\beta)-\theta}.
 \tag{CS30}
$$
The last conclusion also follows from [18, (DW2)](../../results/18-delayed/proof.md) with (PF3) by increasing $\beta$ if necessary. Our interest is in (CS29), which keeps the dependence on the smaller length scale $\Lambda(K)$ and has an additional saving in $K$. The proof gives a version with arbitrary base coupling as in (CS19) for the fixed-terminal visit count. Only Step 5 uses the estimate of $Q_T$ by (CS19).

Use the monotone score and occupation argument of [11, (BA4)–(BA12)](../../results/11-basins/proof.md), the scored windows of [the growing-width proof](../diffusivity/growing.md), the combined heights of [the common terminal calculation](../diffusivity/contact.md), and the local mark of [17](../../results/17-variance-power/tests.md) as restricted to a finite rectangle in [18, Step 1](../../results/18-delayed/proof.md). The uniform tail bounds in [20](../../results/20-profile/STATUS.md) allow testing every window of a sufficiently long stationary path. A union bound also counts the possible marked sites in every narrow interval before selecting any interval. There is no need to wait for a new independent mark after observing a width.

## A predictable score

**Step 1. The target, author proof.** Fix the origin on level zero as target. Use the two fields of (CS19). Let $v_{s,i}=(i,-s-i)$, $s\ge0$, and normalize the heights by $h_i^l(s)=B_a^l(v_{s,i},0)$, $l=1,2$. The combined height $h_i(s)=\max_l h_i^l(s)$ has the same maximum recursion in the common negative levels. For $s\ge1$, write $A_s$ for the set of indices whose two rays pass through the target and $N_s=|A_s|$. In this proof $A_s$ denotes a random set, distinct from the ordinary cost scale. The set is the preimage of the origin under combined maximization, since every path to the target has the same score in the two fields while the score to any other terminal is the larger of the two scores there. Each comparison involving the target is strict whenever it wins, by individual uniqueness. If both rays reach the target they have the same prefix to zero by uniqueness of the ordinary path. All intermediate vertices on this prefix are in the corresponding preimages. Each $A_s$ is an interval in $[-s,0]$ by order of paths. The size increases by at most one per step and emptiness persists. It is measurable before sampling the weights on level $-s$ because each choice of a successor is independent of the weight at its own vertex. Below level zero the two optimizations use common fresh uniforms $w_{s,i}$ at these sites. Write $\mathcal G_{s-1}$ for the data on levels at least $-s+1$ in the two fields.

Fix an integer $k\ge1$ and a threshold $R>0$. Write $c_0=a-b$, with $b$ the vertical mean, and set
$$
 X_{s,i}=h_i(s)-h_{i-k}(s)+c_0 k,\qquad
 \phi(x)=\min(1,\max(0,1/2+x/(2R))).
$$
Use the test $F_s=0$ for $N_s=0$, $F_s=1$ for $N_s>k$ and $F_s=\max_{i\in A_s}\phi(X_{s,i})$ for $1\le N_s\le k$. Call the latter event a visit. As in [11, (BA4)–(BA5)](../../results/11-basins/proof.md), each $F_s$ and each indicator of life at any depth is nondecreasing on varying a single $w_{r,j}$ with $j\in A_r$, all else fixed. Indeed every candidate optimum through the tested vertex has the target as endpoint. Increasing its weight can only enlarge later preimages. While a preimage has width at most $k$, each old reference $i-k$ remains outside it and has unchanged height. These statements hold up to null tie points on each slice. At a visit and when $|X_{s,i}|<R$ throughout the interval, the derivative of $F_s$ with respect to $w_{r,j}$ for $r\le s$, $j\in A_r$, equals $1/(2R)$ if the path from the maximizing center uses $v_{r,j}$ and zero otherwise. The maximizing center is unique by the independent fresh weights there conditional on the references. At other endpoints in the combined maximum ties need not be excluded when they involve no winning path to zero. In fact conditional on the base all comparisons between distinct successors in the fresh levels have continuous differences if the successors themselves are in fresh levels. At the base only the comparison between the target and any other terminal matters.

For a bounded test $G$ nondecreasing on these slices, nonnegative bounded predictable $\lambda_{r,j}$ (measurable in $\mathcal G_{r-1}$) and $Z=\sum_{r,j\in A_r}\lambda_{r,j}(2w_{r,j}-1)$ over a finite range of depths, the uniform score inequality gives
$$
 \mathbb E[G Z]\ge
 \mathbb E\sum_{r,j\in A_r}\lambda_{r,j}
                   w_{r,j}(1-w_{r,j})\,\partial_{w_{r,j}}G .
 \tag{CS31}
$$
Integrate by parts in each tested coordinate and discard upward jumps, exactly as in (BA6). The score has predictable coefficients even though each may depend on the other field at higher levels.

**Step 2. Three simultaneous events, author proof.** Fix $T\ge2$, $k\le 4T$ and restrict to $s\in[T,2T)$. All failures in this step have total probability at most $C T^{-30}$, increasing fixed constants if needed. Use
$$
 R=C_1 \Lambda(k)\log^{B_1}(2T)
$$
for a sufficiently large $B_1$ and $C_1$. First require all $|X_{s,i}|<R/2$ for $-s\le i\le0$. The difference of two maxima lies between the two individual differences. In one field the centered antidiagonal difference is the difference of a horizontal and a vertical centered sum of length $k$, by taking their common northeast corner. The horizontal sum has stretched exponential tails at scale $\Lambda(k)$ by (PF2), and the vertical one does as well by the proof of (CS22). Namely use (PF16) to $(\lfloor\rho k\rfloor,k)$ and subtract the centered horizontal sum on row $k$, applying (PF2),(PF4). Thus the uniform event follows by a union bound over $O(T^2)$ sites.

For sufficiently large $k\ge\log^{B_2}(2T)$ put $H=\lfloor k^{1/3}\rfloor$, where $B_2$ will be a large fixed number. Use the event $E_H$ of (ET2) with the finite restriction in [18, (DW3)](../../results/18-delayed/proof.md), and mark $x$ if $E_H$ holds in the first field translated to $x$. The mark uses only coordinates in $x+[0,H]\times[1,H]$, all on strictly higher levels. Its probability is at most $H^{-\gamma}$ with $0<\gamma\le1/12$ fixed. Write $L=\lceil C_2 H\rceil$ for $C_2$ fixed sufficiently large. We require the following two further events.

* On each level in the stated range, every interval of at most $k+L$ sites in $[-2T,0]$ contains at most $C_3 k H^{-\gamma}$ marks.
* On the first $L$ vertices of every first-field recovering ray starting at a site $v_{s,i}$ in that range with $-s\le i\le0$, the sum of $w(1-w)$ over the marked vertices is at least $c_3 L$.

For the first assertion group consecutive sites on a level by residue class of the column modulo $H+1$. The marks within a class are independent since their rectangles are disjoint. In any interval of length at most $k+L$, the failure probability of the claimed count is at most $C(H+1)\exp(-c k H^{-1-\gamma})$ by the exponential bound on a sum of independent indicators in each class, using the threshold $C k H^{-1-\gamma}$ per class. This handles even shorter intervals by increasing to the largest possible class size. Take a union bound over all intervals and levels.

For the second assertion fix a deterministic start and write $K_j$ for its first entrance column on the row $j$ above it in relative coordinates. By (PF16), (TU1) and $w_{6H}\le C H^{1-\delta}$ from (CS12), first entrance to row $6H$ occurs within $L-1$ steps and $K_{6H}\le H^2$, except on probability at most $C\exp(-c H^{c'})$ for some $c'>0$. Here $C_2$ is chosen larger than $6(1+\rho)+2$. At each such relative row $j\in[H,6H]$ the centered prefix reward $C_j$ of [17, (ET1)](../../results/17-variance-power/tests.md) obeys $|C_j|\le H^{2/3}$ with the same error bound. For the upper bound use the free maximum (TU2), since the ordinary cost at such a height is $O(\sqrt{H\log(2H)})$ by (TU1). For the lower bound (PF16) writes the centered cocycle to the deterministic point $(j_j,j)$ as this prefix score plus the centered top height at the chosen entrance column. Here $j_j$ is the least minimizing displacement at height $j$. The cocycle has the tail in (PF16), and (PF17) and the displacement bound in (PF16) give the same type of upper tail on the top height, since $|j_j-\rho j|\le C w_j$. This proves the claimed lower bound by a union bound, with no independence assumption on the chosen entrance. Therefore (ET2) in the restricted version of 18 gives at least $c_* H$ marked vertices in this segment except on stretched exponential probability. On every path of $L$ vertices from the start, fewer than $c_* H/2$ have weight outside $[\epsilon,1-\epsilon]$ except on probability $4^L(2\epsilon)^{c_* H/2}$, by counting paths and subsets. Choose $\epsilon$ sufficiently small. This proves the second assertion uniformly by a union bound over the polynomially many starts. Taking $B_2$ sufficiently large makes all errors at most $C T^{-30}$, including for the first assertion.

When $k<\log^{B_2}(2T)$ or $k$ is bounded, put $L=\lceil C_4\log(2T)\rceil$ instead and mark every site. The weight-factor conclusion follows from the same path count with a fixed fraction of $L$ in place of $c_* H/2$, choosing $C_4$ sufficiently large. The count of marks is at most $k+L$. Thus in all cases there is a deterministic bound $M_k$ on the indicated counts on these events, satisfying
$$
 L\le C M_k,\qquad
 M_k\le C k^{1-\eta}\log^{B_3}(2T)
 \tag{CS32}
$$
for $\eta=\gamma/3$ and finite $B_3$. We use $M_k=\lceil C_3 k H^{-\gamma}\rceil$ in the first case and $M_k=k+L$ in the second.

## Charging visits

**Step 3. Testing a group of visits, author proof.** We give the details for clarity because both the allowed marks and the profile estimate have changed. Take $J_0=[T,2T)\cap\mathbb Z$, splitting it successively into two intervals of lengths differing by at most one until only singletons remain. This tree has at most $C\log(2T)$ levels. Write $a_J,b_J$ for first and last depth of each interval $J$, $M_J$ for its number of visits and $M=M_{J_0}$. Write $L_J$ for the indicator of life at the final depth of the parent, zero for the root, and put
$$
 E_J=\{N_{b_J}>0,\ L_J=0\},\qquad D_J=\{N_{a_J}>0,\ L_J=0\}.
$$
The intervals where $E_J$ holds partition the initial live prefix, and there are at most $C\log(2T)$ such intervals when this prefix is nonempty. There is at most one proper child per level entirely in the prefix with the parent leaving it. Hence
$$
 M=\sum_J\mathbf1_{E_J} M_J,\qquad
 \sum_J\mathbf1_{E_J}\le C\log(2T)\mathbf1_{\{N_T>0\}},\qquad
 \sum_J\mathbf1_{D_J} M_J\le C\log(2T) M .
 \tag{CS33}
$$

For $24 L\le m\le |J|$ take $G$ equal to the larger of $L_J$ and the average of the $m$ smallest values of $F_s$ in $J$. This test is monotone as required by (CS31). Score disjoint windows of $L$ consecutive depths inside $J$ as in [the growing-width proof](../diffusivity/growing.md). Start a window at each visit of rank between $\lceil m/8\rceil$ and $\lfloor m/4\rfloor$ in $J$ which is not already in a window, while fewer than
$$
 d'=\lfloor m/4\rfloor-\lceil m/8\rceil+1
$$
depths have been selected. Truncate the last window if necessary at the end of $J$. The selected depths are predictable. Their number is at most $d'+L\le m$, and on each $N_s\le k+L$. At a selected depth score the first $M_k$ marked sites in $A_s$ in increasing column order, or all marked sites if there are fewer. This gives coefficients $\lambda_{s,j}$ equal to zero or one which are predictable because every mark uses strictly higher levels. On the good events in Step 2 no marked site of the selected interval is dropped. At most $m M_k$ sites are scored, so by the conditional exponential moment bound in [11, (BA10)](../../results/11-basins/proof.md),
$$
 |Z|\le m M_k,\qquad |Z|\le C\sqrt{m M_k\log(2T)}
 \quad\text{outside probability }C T^{-30}.
$$

On $E_J\cap\{M_J\ge m\}$ at least $d'$ depths are selected. Otherwise every one of the $d'$ triggering ranks was scored, a contradiction. Each window is complete since more than $L$ visits remain after its triggering rank. At most $\lfloor m/4\rfloor+L$ visits occur by the end of the last window. Outside the failures of Step 2 at least $m/2$ of the selected smallest values are visits after all windows, since all of $J$ is alive and every visit has $1/4<F_s<3/4$. The gap maximizers at those visits and the ordering of their unclipped values have no ties almost surely, by conditioning on the fresh center weights at the later time. For each such visit the path from its winning center follows the first field along the entire prefix to zero and belongs to the corresponding $A_r$ at every window depth $r$. The segment in each window is the restriction of the first-field recovering ray from the deepest vertex of that segment. Thus Step 2 gives weighted derivative at least $c L/R$ per window for each of these terms in the average. All remaining derivatives of $G$ are nonnegative.

Applying (CS31) gives the lower bound
$$
 \mathbb E[GZ]\ge (c m/R)
       \{\mathbb P(E_J,M_J\ge m)-C T^{-30}\}.
$$
Subtracting the indicator of life at $a_J$ from $G$ on the left does not change it by predictability of the score. The difference vanishes off $D_J$ and the score is zero unless $M_J\ge\lceil m/8\rceil$. Thus
$$
 \mathbb P(E_J,M_J\ge m)
 \le C R\sqrt{M_k\log(2T)/m}\,
       \mathbb P(D_J,M_J\ge\lceil m/8\rceil)+O(T^{-20}).
 \tag{CS34}
$$
For the additive error use the deterministic score bound and $R\le C T^\beta\log^{B_1}(2T)$ from (PF2), enlarging constants for bounded times.

**Step 4. Summing, author proof.** Sum the probabilities on the left over $1\le m\le|J|$ and all $J$. Up to
$$
 m_0=\lceil C_5 R^2 M_k\log^3(2T)\rceil
$$
use the bound $\mathbb P(E_J)$. We can take $m_0\ge24L$ by (CS32) and $\Lambda(k)\ge1/4$. The other ranks cost at most
$$
 8 C R\sqrt{M_k\log(2T)/m_0}\,\log(2T)\,\mathbb E M
       +O(T^{-18})
$$
by the last estimate of (CS33). Increase $C_5$ so the coefficient is at most $1/2$. Using the other two estimates in (CS33) gives
$$
 \sum_{s=T}^{2T-1}\mathbb P(1\le N_s\le k)
 \le C k^{1-\eta}\Lambda(k)^2\log^B(2T)
       \mathbb P(N_T>0)+O(T^{-18}).
 \tag{CS35}
$$
This proof also applies unchanged to the preimage of zero in a single field with $\mathbb P(N_T>0)=p_T$.

**Step 5. Contact and occupancy, author proof.** In (CS35) use $k=2K-1$ and $\mathbb P(N_T>0)\le Q_T$ for the first assertion of (CS29). Indeed translate the special terminal to zero as in [the proof of (TC3)](../diffusivity/contact.md). On the inner event, the antidiagonal start of index $i$ is in the common preimage and the two sites at distances $m$ to its left and $n$ to its right are outside. For horizontal observations the same exclusions hold for the antidiagonal starts by order at levels of the original starts, as in [(TH3)](../diffusivity/horizontal.md). Thus the interval has size at most $2K-1$ and the number of contributing translates is at most $K$, since the center has to be within its first $K$ sites. Monotonicity in both lengths follows from the order of terminal indices in each field. The kernel in the integral is at most $1/4$. Integrate the bound using (CS19), (PF2) and $p_T\ge1/(T+1)$, reducing $\zeta$ if necessary to absorb the additive error. The second assertion follows by monotonicity of $p_T$ and summation over dyadic intervals, absorbing the logarithms with half the gain.

For (CS30) use (CS35) in one field. For $1\le k\le4T$, since $\mathbb E N_s=1$ and $p_s$ is nonincreasing,
$$
 p_{2T}\le k^{-1}+
 C T^{-1} k^{1-\eta}\Lambda(k)^2\log^B(2T) p_T +O(T^{-19}).
 \tag{CS36}
$$
Choose $x$ strictly between $1/(1+2\beta)$ and $\min(1,1/(1-\eta+2\beta))$. For $k=\lfloor T^x\rfloor$ the coefficient of $p_T$ tends to zero by (PF2). Multiply by $(2T)^x$ and induct on powers of two, then use monotonicity to get $p_T\le C T^{-x}$. This proves (CS30).

**Scope.** Formula (CS29) gives a bound before compensation in the deep tail of the stopped identity. At $K$ on the transverse scale of $T$ the estimate need not be small compared with the variance of a block of length $K$. The sign comparison for all lengths in (B4) is unresolved.

