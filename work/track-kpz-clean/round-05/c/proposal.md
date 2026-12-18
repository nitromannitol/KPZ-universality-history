# Tightness from one Brownian row and a one-point bound

Let $L_{l,k}(i,j)$ maximize the arrival sum of independent identically distributed finite real weights on paths from $[i,l]$ to $[j,k]$ with station steps zero and one. Fix $0<v<1$, $\alpha,\beta>0$ and $d,b\in\mathbb R$. Use times $l/N$, positions $(i-vl)/W_N$ and centered scores
$$
 W_N=\beta N^{2/3},\qquad S_N=\alpha N^{1/3},\qquad
 K_N=\frac{L_{l,k}(i,j)-d(j-i)-b(k-l)}{S_N}.
$$
Use zero on infeasible pairs and nonpositive time gaps in the multilinear interpolation of the four lattice indices. Use $-\infty$ for them in a maximum. Sites specified in scaled units are rounded to the nearest station on the indicated cut. In $K_N(s,x,t,y)$ the entries are start time, start position, end time and end position. Constants $c,C>0$ may change between displays. They depend on the fixed law, the units, the centering and the constants of (FT1) when assumed. A subscript records additional dependence.

**Theorem 1, proved.** Suppose the following two conditions hold.

1. For every fixed $y\in\mathbb R$ and $z\ge1$,
$$
 \limsup_{N\to\infty}
 \mathbb P\left(\left|K_N(0,0,1,y)+y^2\right|>z\right)
 \le C e^{-cz}
 \tag{FT1}
$$
with the same $C,c>0$.
2. On the unit slab there is an input $B_N$, independent of the slab, with output $Y_N(y)=\max_x(B_N(x)+K_N(0,x,1,y))$. After pinning each at zero, both converge marginally on compact sets in the uniform topology to two-sided Brownian motion of variance rate two.

Then $u^5\mathbb P(\omega>u)\to0$. Tightness on compact subsets of $s<t$ in the uniform topology is equivalent to
$$
 u^5\mathbb P(\omega<-u)\longrightarrow0 .
 \tag{FT2}
$$
With this condition every subsequential limit is invariant under reversing space and time and interchanging the endpoints.

The first condition follows from hypothesis 2 of [the identification theorem](../../synthesis/04-limits.md) with its quadratic expansion and $\lambda\beta^2=2\alpha$. Its hypothesis 3 follows from the unit-slab input by changing units from $N$ to the actual integer duration and translating the slab. Conversely §1 below supplies its estimate (CL1) directly. Conditional on its identification proof, (FT1), condition 2 and (FT2) therefore suffice for the directed landscape limit in these units. Theorem 3 below recovers the quadratic shape expansion. Identification of the variance rate of a Busemann row requires separate lattice information. This removes the field tightness input. The only tail assumption left to impose separately is on the negative side. No convergence rate in either condition is used.

The positive-tail count and the lower links in §§1 and 3 specialize [the unified manuscript, lines 14410–14554](../../../../unified/kpz-unified-short.tex#L14410-L14554). For the spatial estimate we use the second terminal of [the identification argument, (CL3)](../../synthesis/04-limits.md). We make a Brownian input high at a single point outside the window. On an event of controlled probability a whole family of kernel increments is then bounded by increments of its output. This provides the modulus needed at a finite grid of times. The same order argument at a short cut keeps the two maximizing positions close to the outer endpoints.

## 1. Deterministic rounding and the two tails

**Moving endpoints, proved.** For deterministic lattice pairs with scaled duration tending to $h>0$ and scaled displacement tending to $a$, the upper limiting tail of
$$
 h^{-1/3}|K_N+a^2/h|
$$
is bounded by $C'e^{-c'z}$ at $z\ge1$, with absolute changes to the constants in (FT1). It suffices by translation and change of units to prove this for duration $N$ and scaled displacement $y_N\to y$. First prove the lower bound. Split into lengths $m=\lfloor N/2\rfloor$ and $N-m$. Vary the intermediate position in $[y_N/2-1/8,y_N/2+1/8]$ in $N$ units. For each length $r$ use the corrected lower-tail test of (FT1) at threshold $z$ in $r$ units. The set of rescaled displacements where its probability exceeds $2Ce^{-cz}$ has measure tending to zero on every fixed bounded interval by pointwise convergence of its indicator to zero. Each actual displacement represents a mesh cell of width $1/W_r$, with a change $o(1)$ in the parabolic correction for bounded positions. In particular using threshold $z+1$ at the mesh points, the bad cells occupy vanishing length. Only a vanishing fraction of intermediate stations is bad on either leg. Choose a deterministic station good for both. The two parabolic costs sum to at most $y^2+1+o(1)$ in $N$ units, by expanding the squares. Concatenation proves the lower estimate after adjusting constants.

For the upper estimate extend to duration $2N$ and fixed scaled endpoint $2^{1/3}y$ in $2N$ units. Its parabolic cost in $N$ units is $2y^2$, and the additional leg has limiting cost $y^2$. Subtract its lower bound from the upper bound of (FT1). This proves the claim. In particular estimates at fixed thresholds on compact sets of displacement and positive duration are uniform over the mesh for all sufficiently large sizes, by subsequence extraction.

**Upper weights, proved using only (FT1).** There are $J_N\asymp N^{5/3}$ sites in the middle third with scaled position in $[-1,1]$. For each site the best centered score through it, omitting its weight, exceeds $-A S_N$ in raw units with probability at least $1/2$, uniformly for all large $N$ with fixed $A$. Indeed apply the preceding bounds to both legs and use $\omega/S_N\to0$ at a single site. The omitted score is independent of that weight. Count successes also requiring $\omega>(z+A)S_N$. With $H=J_N\mathbb P(\omega>(z+A)S_N)$ the first moment is at least $H/2$ and the second at most $H+H^2$ by dropping both score tests. By Cauchy–Schwarz the full central score exceeds $z$ with probability at least $H/(4+4H)$. Thus $\limsup_N H\le C'e^{-cz}$ for large fixed $z$. Successive thresholds have ratio tending to one, so $\limsup_u u^5\mathbb P(\omega>u)\le C''(z+A)^5e^{-cz}$. Send $z$ to infinity.

**Paid endpoint, proved.** Tightness forces $\max|\omega|=o_{\mathbb P}(S_N)$ on $N\le k\le2N$, $|i-vk|\le W_N$. Indeed the arrival recursion recovers each weight by subtracting the larger of the two predecessor scores from the terminal score with fixed start zero. The centering costs $O(1)$ per step. Both predecessor distances tend uniformly to zero, so use equicontinuity in probability. Independence and the count of sites imply (FT2) by taking $N=\lfloor u^3\rfloor$. Conversely under (FT2) the maximum is $o_{\mathbb P}(S_N)$ over each compact space-time window by a union bound and the positive-tail conclusion. Thus reversal changes the field in law by a vanishing compact error, since arrival and departure differ by the endpoint weights. This proves the reversal assertion once tightness is proved.

## 2. Spatial increments on a fixed slab

**An upper estimate, proved.** On a slab of unit duration and for every pair of fixed spatial unit intervals, the upper limiting probability of a score exceeding $z$ somewhere between them is at most $C e^{-cz}$, uniformly in their locations. Extend the chosen maximizing pair one unit earlier and one unit later, to the centers of the two intervals. The two new legs are fresh and each costs at most a fixed constant with probability at least $3/4$ by §1. The enlarged pair has duration three and a nonnegative parabolic cost. This proves the assertion, increasing $C$ for bounded $z$. With one fixed terminal $y$ and starting interval $[j,j+1]$ the same argument, keeping the parabolic cost, bounds the upper limiting probability of a score above $z-c_0 j^2$ by $C_R e^{-c_R z}$ for $|y|\le R$ and a fixed small $c_0>0$. One can replace $c_0$ by $c_0/2$ and sum these bounds over every fixed finite list of integer $j$, paying only a constant since the saved half gives Gaussian decay in $j$.

**Spatial modulus, proved.** For fixed cuts separated by a duration in a compact subinterval of $(0,\infty)$, let $M_N(r)$ be the largest absolute change in $K_N$ on moving either one of its spatial endpoints by at most $r$ within $[-R,R]$, keeping the other fixed there. For $0<r<1/2$, $u>0$ and $z\ge1$,
$$
 \limsup_N\mathbb P(M_N(r)>u)
 \le C_R e^{-c_R z}+ C_R r^{-1}\exp(C_R z^2-c_R u^2/r) .
 \tag{FT3}
$$
The constants also depend on the compact interval of durations, the units and (FT1). We take $R\ge2$. By rescaling and reversal it suffices to treat terminal changes at duration one. Enlarge the window slightly to allow rounding.

Let $a$ be just left of the terminal interval, say $a=-R-1$. First force an optimizer to start to the right of all prescribed starts. Fix $M>R+4$. Set $H=z+C_R$. For some $\gamma>0$, outside an event of upper limiting probability $C_R e^{-c_R z}$, we have
$$
 K_N(x,a)\le H-\gamma x^2\quad(-M\le x\le R+1),\qquad
 K_N(R+2,a)\ge-H .
$$
Use the preceding estimate with the summation and §1 at one trial. Here we suppress the two time coordinates. For the independent input pinned at zero require
$$
 B_N(x)<1+\gamma x^2/2\quad(-M\le x\le R+1),\qquad
 B_N(R+2)>2H+3 .
$$
Its probability has lower limit at least $c_R e^{-C_R z^2}$, independent of fixed $M$. Indeed for Brownian motion the event on the negative half-line has positive probability. The parabola there dominates a line $1/2+c|x|$ for small $c>0$, and the exponential martingale bounds the probability of ever crossing that line strictly below one. On the positive half keep the path in $(-1/2,1/2)$ up to $R+1$ and use a Gaussian increment on the last unit. Use strict inequalities on the compact interval and convergence in law for the lattice event.

A maximizing start below $-M$ at $a$ would imply
$$
 Y_N(a-1)-Y_N(a)\ge K_N(-M,a-1)-K_N(-M,a)
$$
by intersecting paths, with consistent rounding. Its upper limiting probability tends to zero as $M\to\infty$ by the Brownian output and §1, since the deterministic term on the right is $2(M+a)-1$. Outside this exception the two events force a maximizing start strictly above $R$. The rightmost maximizing starts are nondecreasing in the terminal by path switching. Hence for every $x,y,y'$ in the window with $y<y'$,
$$
 K_N(x,y')-K_N(x,y)\le Y_N(y')-Y_N(y).
$$
Indeed use the optimizer at $y$ and switch with the path from $x$ to $y'$. For a lower bound force a start below $-R$ at $R+1$ by reflection of the choices, and use the optimizer at $y'$.

The event that the upper kernel increment exceeds $u$ and the kernel tests hold depends only on the slab. Multiply its probability by the probability of the input event. The result is bounded by the probability of the distant-start exception plus the probability that the output modulus exceeds $u$. The upper limit of the latter is at most $C_R r^{-1}\exp(-c_Ru^2/r)$ by Brownian reflection on overlapping intervals of length $2r$. Divide, take $N\to\infty$ first and then $M\to\infty$. The failure probability of the kernel tests is added after division. This proves (FT3).

~~~
     start cut                 terminal cut
   R+2   *  \                 * y'
             \             /
              \         /
                \    /
                   X
                /     \
       x  *  /           \    * y
                              * a
~~~

The two crossed paths give the upper increment bound. The high trial at $R+2$ forces the optimizer at $a$ to the right of $R$, and order keeps it there at $y$.

## 3. Lower bounds for short links

**Single link, proved under (FT1) and (FT2).** Uniformly over reachable links of duration $m\ge1$ and displacement bounded by $R W_m$ about the characteristic, at every $z\ge1$,
$$
 \mathbb P(K_m<-z)\le C_R e^{-c_R z}+C_R m^{-2/3} z^{-5}.
 \tag{FT4}
$$
At each fixed $m$ the left side is $o(z^{-5})$. The time and space shifts of a link have no effect on its law.

First there is a fixed $A=A(R)$ such that with probability at least $1/2$ some path between the endpoints has every subpath of centered score at least $-A S_m$ in raw units. Translate the start to zero. By §1 the full score exceeds $-C_R S_m$ with probability at least $9/10$ for large $m$. Choose a large fixed $D>2R+2$. Every path leaving the strip $|x|\le D$ hits a wall within $1/W_m$. At this hit either its prefix or its suffix must score at least $-C_R S_m/2$ if the full path attains that bound $-C_R S_m$.

To bound the prefix event, stop at the earliest qualifying end. Extend to time two in $m$ units at the same wall position, rounding to the lattice. With conditional probability at least $1/2$ the loss in $S_m$ units is at most a fixed constant, by §1 for the remaining duration between one and two. The enlarged pair has a parabolic penalty $D^2/2$. The suffix event is treated from the latest qualifying start, prepending from time $-1$. The layers up to and including the starting layer are unused by the suffix. The penalty is at least $(D-R)^2/2$. Thus both events together cost at most $1/10$ for large fixed $D$ and all sufficiently large $m$. The same stops with a large positive score threshold and the nearest integer position in $[-D-1,D+1]$ at the exterior cut give an upper bound $C_{R,D}$ on all prefix and suffix scores in the strip, with probability at least $9/10$. Subtracting these bounds proves the subpath assertion. Increase $A$ for the finitely many small $m$.

Raise the floor of the weights to $-S_m$, preserving this increasing event. Let $U(w)$ be minus the optimal centered score from the start to site $w$, in units $S_m$, on the finite graph between the endpoints. Its increase along an edge is at most $J=1+(|b|+|d|)/\alpha$. If the terminal value exceeds $z$, each complete half-open band of width $B=4(A+J+1)$ between zero and $z$ certifies failure of the subpath assertion. Indeed, on each path take the first vertex reaching the upper boundary minus $J+1$ and the last vertex below the lower boundary before that, starting the retained segment one step after that last vertex. For the first band one may start at the initial vertex if there was no earlier value below zero. All retained vertices lie in the band, and the increase exceeds $A$. The actual score on this segment is at most minus that increase by the definition of the optimizing score. Fixing just the weights in the band preserves this obstruction on every path. Distinct bands give disjoint certificates.

Here is the elementary disjoint occurrence inequality used in this step. For two increasing events $E,F$ on independent fair bits write $E\mathbin{\square}F$ for occurrence witnessed by disjoint sets of bits. At last bit zero its slice is $E_0\mathbin{\square}F_0$. At one it is contained in the union of $E_1\mathbin{\square}F_0$ and $E_0\mathbin{\square}F_1$, whose intersection contains the zero slice. Thus induction gives probability at most $(\mathbb P(E_1)\mathbb P(F_0)+\mathbb P(E_0)\mathbb P(F_1))/2\le\mathbb P(E)\mathbb P(F)$. Iterate and complement all bits for decreasing events. For real weights use independent uniforms in the quantile map and round the uniforms down on dyadic meshes, with the floor value at zero. The approximating variables increase almost surely to the floored weights. At fixed $m$ the successful path has every segment above $-(A+1)$ in the approximations with limiting lower probability at least $1/2$. The chosen width also certifies failure at $A+1$. Apply the finite-bit estimate with success probability at least $1/3$ and pass to the limit. This proves an exponential lower tail for the floored score.

Restore the original weights along a fixed-order floored optimizer. Conditional on the weights off a prescribed path, its selection is increasing in its weights, while its restoration loss is decreasing in them. The product inequality for opposite monotonicities follows by conditioning one coordinate at a time from the two-copy formula for covariance. Sum over paths. Thus the probability of restoration loss exceeding $zS_m$ is at most the corresponding probability for $m$ independent draws of $(-S_m-\omega)_+$. If their sum exceeds $zS_m$, then for some $k\ge1$ at least $k$ draws exceed $zS_m/(2k^2)$. By (FT2) the probability is bounded by
$$
 \sum_{k=1}^m (em/k)^k
 \mathbb P(-\omega>S_m)^{k-1}
 \mathbb P(-\omega>S_m(1+z/(2k^2)))
 \le C m^{-2/3} z^{-5}.
$$
Indeed $mS_m^{-5}=\alpha^{-5}m^{-2/3}$ and $\sum_{k\ge1}(C/k)^k k^{10}<\infty$. Split the budget in half to obtain (FT4). At fixed $m$ one deterministic path and (FT2) give the little-oh claim.

**All endpoints, proved.** Fix a compact endpoint box $|s|,|t|,|x|,|y|\le R$ with $t-s\ge 1/R$. Take $0<\delta<1/(100R)$ and let $m_*$ be the largest power of two at most $\delta N$. For powers of two $m\le m_*$ put a grid on layers divisible by $m$, with moving positions spaced by $\lceil m^{2/3}\rceil$ stations, rounding the moving origin on each such layer. At $m=1$ this is the full lattice. From every grid site link in both time directions to the nearest position on the next coarser grid at a time gap between $m$ and $2m$. For the bounded number of smallest scales use the full spatial grid and the nearest reachable continuation until the spacing fits in both characteristic margins. This is possible since $\min(v,1-v)m$ eventually dominates $(2m)^{2/3}+2$. On the final grid append one more such grid step of duration $2m_*$ in the same direction at the nearest moving position.

All chains stay in a fixed enlarged box. Each final displacement is $O_R(\delta^{2/3})$ in $N$ units and each total time change is between $\delta$ and $4\delta$. There are at most $C_R(N/m)^{5/3}$ links at each level. Use the raw loss budget
$$
 H S_m\log(2N/m)+\epsilon S_N m^{-1/16}
$$
for fixed $\epsilon>0$. By (FT4) the exponential errors sum to $O_R(\delta)$ for sufficiently large $H=H(R)$. The polynomial errors at level $m$ are bounded by $C_{R,\epsilon} m^{-2/3+5/16}$, summable over dyadic $m$. For each fixed $m$ the total error there tends to zero by the little-oh claim and the count. Equivalently first discard finitely many bottom levels using that claim, then bound the remaining polynomial sum by its tail. The total loss of each chain divided by $S_N$ is at most $C_R(\delta^{1/3}\log(2/\delta)+\epsilon)$. The constant includes the final step.

## 4. Comparing two time grids

**Proof of tightness, proved.** For every lattice pair in the box extend its start backward and end forward along the chains. Also form the inner pair by the opposite choices. By concatenation its score lies between the inner and outer scores up to twice the budget of one chain, outside the preceding error event. For two original pairs at distance at most $\delta/4$ in supremum norm, compare the outer pair of the first with the inner pair of the second. At each end the cuts are separated by $h\in[\delta,9\delta]$ and the corresponding spatial coordinates differ by at most $C_R\delta^{2/3}$. For fixed $\delta$ the number of such comparisons is polynomial in $1/\delta$, uniformly in $N$. All subsequent upper probability limits are taken first in $N$ at this fixed $\delta$. Grid nodes may move with $N$ by the deterministic rounding result and subsequence extraction on a compact box.

Let $X,Y$ be the two outer positions. Write $q=\delta^{1/3}$. With upper limiting failure probability $C_R e^{-c_R\delta^{-1/3}}$ per comparison, the maximizing path at the first inner cut is within $q$ of $X$, and at the second within $q$ of $Y$. Indeed, if it first meets the inner cut to the right of $X+q$, then with $K$ denoting the long kernel and $J$ the first short one, order gives
$$
 K(X+q/2,Y)-K(X,Y)
 \ \ge\ J(X+q/2,X+q)-J(X,X+q).
$$
Use the path's actual position on that cut and then the increasing differences of $J$ from crossing paths. The right side has parabolic main term $3q^2/(4h)$ and the left has bounded main term. Apply §1 to the four pairs. For the other sign replace $q$ by $-q$ in the display. For the last cut transpose and reverse the choices. All perturbed sites used for the tests are feasible for large $N$, and crossing gives feasibility at the actual cut station.

For $h\in[\delta,9\delta]$, the largest short score between positions in the enlarged box is at most $C_R\delta^{1/3}\log(1/\delta)$ with upper limiting failure probability smaller than every prescribed power of $\delta$ by increasing $C_R$. Indeed cover the box at each cut by $O_R(\delta^{-2/3})$ intervals of width $h^{2/3}$ and use the first estimate of §2 in the duration's own units. On the inner slab use (FT3) with $r=3q$, $u=\delta^{1/12}$ and $z=H_R\log(1/\delta)$. For all sufficiently small $\delta$ we have $q+C_R\delta^{2/3}<3q<1/2$. The second term decays faster than every power since $u^2/r=\delta^{-1/6}/3$. The first beats the polynomial size of the lists for large $H_R$.

Cutting the outer optimizer at both inner times now bounds its score above by the chosen inner score plus $2\delta^{1/12}+C_R\delta^{1/3}\log(1/\delta)$. Reverse the roles of the two original pairs. Taking $\epsilon=\delta^{1/12}$ gives equicontinuity in probability on the mesh. Multilinear interpolation preserves it because every vertex of a cell lies within $O(N^{-2/3})$ in scaled coordinates and all relevant pairs are feasible for large $N$. Tightness follows by §1 at fixed points and compact exhaustion.

## 5. Use of the assumptions

**Scope, proved.** Hypothesis 2 uses a single sequence of inputs, with no drift perturbation, no joint convergence of input and output, and no control at points tending to infinity. The second-terminal test excluded distant optimizers by taking $M\to\infty$ at each fixed threshold $z$, where the input probability has a positive lower bound independent of $M$. The proof uses the Brownian probability of a high value just beyond a prescribed interval and a Gaussian modulus for the output.

Besides the reversal for spatial increments, (FT2) is used to restore the floor in (FT4) and sum the bottom levels. In particular one cannot replace the little-oh condition by $O(u^{-5})$ there. For example a negative tail $c u^{-5}$ above one has maximum of order $N^{1/3}$ on $N^{5/3}$ sites with probability bounded below, contrary to the recursion in §1. On the other hand $u^{-5}/\log u$ above $e$ suffices for that step despite its infinite fifth moment by integration. Neither example decides the two one-slab hypotheses.

**What remains conditional.** At a general nonsaturated direction with the vanishing fifth tail, it remains to identify the prescribed normalization and prove the two sufficient estimates
$$
 \text{(FT1)}\qquad\text{and}\qquad
 B_N \ \text{and}\ Y_N-Y_N(0)\ \text{converge marginally on compact sets to Brownian motion.}
$$
Here $B_N$ is pinned and independent of the slab. In particular (FT1) need only hold at fixed thresholds as $N$ tends to infinity. Section 8 explains the distinction between a fixed positive tail exponent above five and a vanishing fifth tail.

# Clipping at the scale being tested

For the same normalization and the same independent array put $\widehat\omega_N=(-L_N)\vee(\omega\wedge M_N)$ and use hats for its scores. Suppose $u^5\mathbb P(|\omega|>u)\to0$. Let $1\le L_N,M_N\le C S_N$ for large $N$, with
$$
 N^{4/3}\mathbb E(\omega-M_N)_+\longrightarrow0,\qquad
 N^{2/3}\mathbb E(-\omega-L_N)_+\longrightarrow0 .
 \tag{FT5}
$$

**Theorem 2, proved.** Take nondecreasing cutoffs. Assume (FT1) at duration $N$ for $\widehat K_N$ and condition 2 of Theorem 1 on that slab with the same fixed units and centering. Then the original field satisfies both hypotheses of Theorem 1. On every compact subset of $s<t$, $\widehat K_N-K_N\to0$ in probability in the uniform norm. These tests concern one duration for each new law. In particular no estimate at a small fraction of that duration for the same law is assumed.

**Centering variant, proved.** Write the centering as $p_N\Delta t+d_N\Delta(i-vt)$ in raw coordinates. Here $\Delta t$ counts steps. Suppose $p_N=\widehat f_N(v)$ and $d_N$ is a supporting slope there for the clipped mean shape, with both bounded. For this variant take (FT1) for the clipped law at $N$ also at durations between $N$ and $3N$, with the same centering for that law. More precisely require the estimate of §1 for sequences of displacements and durations with $h\in[1,3]$ and actual duration at least $N$. Then there is a supporting slope $d$ of the true shape $f$ at $v$ such that
$$
 |p_N-f(v)|=o(N^{-2/3}),\qquad |d_N-d|=o(N^{-1/3}) .
 \tag{FT6}
$$
The conclusions of Theorem 2 hold at the true centering. Section 8 gives a version with just one duration and the clipped centering for the two light-tailed models. This version does not require monotone cutoffs. Both versions allow height and space coefficients converging to positive constants if the tests hold for convergent deterministic positions. Indeed the changes of spatial argument and height scale then tend to the identity on compact sets, so the hypotheses pass to the limiting units by substitution.

The cutoff orders are those of [the unified manuscript, lines 14556–14661](../../../../unified/kpz-unified-short.tex#L14556-L14661). The use of a connected set of boxes in the centering estimate comes from [its logarithmic pressure estimate](../../../../unified/kpz-unified-short.tex#L28563-L28634). We prove the required counting inequality below. The procedure compares one-point probabilities and one input before identifying a limit. It requires no field convergence or modulus for a family of clipped laws.

## 6. Controlling the cost of restoration

**Changing durations with fixed centering, proved.** For a prescribed pair with $m$ steps in a law clipped at $k$, removing the floor costs at most $m\,\mathbb E(-\omega-L_k)_+$ in mean by the selection argument of §3. Raising the ceiling can only increase the value. Thus for $m\le N$ with $m/N$ bounded below the lower tests for the law clipped at $m$ pass to the law clipped at $N$ with vanishing error in probability. The moving endpoint version follows directly by the good intermediate station argument of §1, using the two halves clipped at their own lengths and removing their floors. For $N<m\le3N$ split into four nearly equal pieces at positions rounding the chord and use those lower bounds. Their parabolic costs sum to the full one up to $o(1)$.

For an upper bound on a link of length $m$ with $m/N\to h\in[1,3]$ and displacement tending to $a$ in $N$ units, extend by $N$ steps so that the enlarged link has limiting displacement $a(h+1)/h$. Choose its endpoint by rounding the fixed matching position in $(m+N)$ units. Subtract the lower estimate on the new leg. The enlarged score for the law clipped at $N$ is bounded above by the score for the law clipped at $m+N$, up to the restoration error for the floor at $N$. The enlarged parabolic cost less the extra leg cost is $a^2/h$. This proves the required tests over $[1,3]$. In the centering variant they are assumed directly.

**Path scores, proved.** In a slab of $N$ layers take all paths on all subintervals starting in one spatial unit interval. In $N$ units denote the individual clipped score by $\widehat R$ and the diameter in moving position by $D$. For some $c,C>0$ and all large $N$,
$$
 \mathbb P\left(\sup_\pi(\widehat R(\pi)+cD(\pi))>z\right)
 \le Ce^{-cz},\qquad z\ge1.
 \tag{FT7}
$$
Here and through the centering comparison all constants are uniform in $N$ and in the location of the unit interval. The argument is the stopped segment proof of [the layer estimate (LC5)](../../synthesis/02-layers.md) with the ends of each tested segment restricted to nearby cells.

Partition moving space into cells of width $B$. Test for a subinterval path starting in a given cell with displacement at most $B+1$ in absolute value and either score at least $H$ or absolute displacement at least $B$ and score at least $-H$. Set $H=B^2/100$. Its probability is at most $10^{-12}$ for fixed large $B$ and then large $N$. Indeed stop at the earliest successful end and append to the nearest integer position at time two. For this relaxed test stop backward at the latest qualifying start and prepend from the nearest integer position at time $-1$. Each costs a fixed constant with conditional probability at least $1/2$ by the tests at durations in $[1,2]$. The starting layer is unused by the arrival suffix. There are $O(B^2)$ possible exterior pairs and the displacement changes by at most two. The duration-three tests bound the probability by $C B^2 e^{-c B^2}$. Uniformity under arbitrary spatial translations follows by translating to a nearest lattice station.

Cut at the first score increase of $H$ from the last cut or absolute moving displacement of $B$, and repeat. A completed piece scores at most $2H$ by the upper bound on the clipped step, taking $B$ sufficiently large. Unless its test succeeds it scores below $-H$. The incomplete end scores at most $H$. For $l$ completed pieces there are at most $2\cdot 5^l$ starting-cell lists. For a prescribed sublist of $j$ successes the probability is at most $10^{-12j}$ by stopping at each earliest successful end. Only fresh counted layers are needed for the next test. Thus the probability that some list has at least $l/4$ successes is at most $2\cdot 10^{-2l}$. Otherwise the total is at most $(1-l/4)H$. The diameter is at most $2(l+1)(B+1)$ and the total always at most $(2l+1)H$. Take $c\le H/(16(B+1))$ and sum the geometric tail, decreasing $c$ as needed.

**Positive excess, proved.** Use consecutive $N$-step slabs and columns of width $\lceil W_N\rceil$ stations, rounding the moving origin down on each layer. In each box sum $(\omega-M_N)_+/S_N$ over its sites and call this $Z$. These sums are independent with the same law, and $\|Z\|_3\to0$. Indeed the sum of the means tends to zero by (FT5). For powers two and three, values of a summand below one are bounded after taking powers by the first power. Larger values give a sum of moments $o(N^{5/3}S_N^{-5})$ by integrating the vanishing fifth tail above $S_N$. Expand the cube using independence.

On the box grid, with horizontal, vertical and diagonal adjacency, we have
$$
 \mathbb E\sup_{A\ni 0}\frac{\sum_{a\in A}Z_a}{|A|}
 \le C\int_0^\infty \sqrt{\mathbb P(Z>x)}\,dx
 \le C'\|Z\|_3=o(1),
 \tag{FT8}
$$
where $A$ ranges over finite connected sets. For indicators of mean $p$, a set of size $m$ can be toured from zero in $2m$ steps along a spanning tree. If it contains $k$ marked boxes, their order of first visit gives a list of $k$ distinct positions with summed coordinate variation at most $4m$. Counting the absolute coordinate increments by stars and bars and their signs gives at most $(Cm/k)^{2k}$ lists. The probability is therefore at most $(Cmp^{1/2}/k)^{2k}$. For a density threshold $r\ge C_0\sqrt p$ all sets of size up to $1/r$ require a mark within distance $1/r$, at cost $O(p/r^2)$. At sizes between $2^j/r$ and $2^{j+1}/r$, $j\ge0$, apply the list bound with $k=2^j$ and the larger size in the count. The sum is $O(p/r^2)$ for large $C_0$. Integration in $r$ gives the expectation bound $C\sqrt p$. Integrate the indicators over $x$, then use Markov's inequality with the third moment above $\|Z\|_3$.

In particular, on every path starting at a fixed bounded distance from zero through $k$ such slabs, the total positive excess is at most
$$
 \varepsilon_N\left(C_R+k+\sum_{j=1}^k D_j\right)
 \tag{FT9}
$$
in $N$ units with a common $\varepsilon_N=o_{\mathbb P}(1)$. Indeed the visited boxes are connected, up to adding a bounded number at the start, with size bounded by a constant times the displayed factor. Here $D_j$ is the diameter in slab $j$.

## 7. Mean shape and field comparison

**Mean shape, proved for the centering variant.** The shapes in this argument can be defined by the supremum of the means along multiples of rational vectors and concave extension. Finiteness follows from (FT8) on individual sites for $|\omega|$. Concatenation gives superadditivity. The floor estimate gives $p_N\le f(v)+\mathbb E(-\omega-L_N)_+$.

For fixed large $N$, with probability tending to one in $k$, all paths starting at zero through $k$ slabs have total clipped score plus $c'\sum_j D_j$ at most $C' k$ in $N$ units. To see this, (FT7) bounds the exponential moment at a small positive parameter of the supremum of score plus $cD_j/2$ between two prescribed columns by $C e^{-c'|i-j|}$, since their separation is at most a constant times $1+D_j$. Use independence of consecutive slabs, sum over column lists and apply exponential Markov. Use a smaller $c'$ if needed.

Choose deterministic $e_N\downarrow0$ so that the coefficient in (FT9) is at most $e_N$ with probability at least $3/4$. Combining both estimates bounds every true score by
$$
 (1-e_N/c')\,\widehat R_{\rm total}+C''e_N k
$$
on an event of probability at least $1/2$ for all sufficiently large $k$. At a rational speed $w$ take $k$ along multiples of its denominator. The clipped score divided by $k$ has upper limit at most zero in probability by its supporting line and bounded differences in the independent layers at fixed $N$. The true uncentered score per step is at least $f(w)-\epsilon$ with probability tending to one along suitable multiples, by repeating a fixed rational block with mean within $\epsilon/2$ of the supremum and using the law of large numbers. Consequently
$$
 f(w)\le p_N+d_N(w-v)+C'' e_N S_N/N .
$$
Continuity extends this inequality to interior $w$. At $v$ it gives the first part of (FT6). Every limit of $d_N$ supports $f$ there.

**Overlapping durations, proved.** Still using the centering at $N$, the true and clipped scores differ by $o_{\mathbb P}(1)$ at each deterministic pair of duration $m$ with $N\le m\le 2N$ and bounded scaled displacement. The floor estimate bounds the clipped minus the true score from above. Conversely (FT7) on two slabs and (FT9) bound the true path scores plus $c(D_1+D_2)/2$ from above by a tight variable for paths from the given start, except on an event of vanishing probability. Indeed on the second slab sum (FT7) over all initial unit cells $j$ after increasing its threshold by $C\log(2+|j|)$, with $C$ large enough to give summable tails. Since $|j|\le C_R+D_1$ this increase is absorbed by a quarter of the diameter penalty, up to a constant. Use (FT9) with coefficient at most $c/4$. The lower test at the prescribed pair thus gives tight diameters for true optimizers, and (FT9) bounds the true minus the clipped score by $o_{\mathbb P}(1)$.

For every sequence $N\le m\le 2N$, take a subsequence with $m/N$ convergent. Look at the same true score of duration $m$ and displacement $yW_m+O(1)$ in moving coordinates for fixed $y$. The just proved comparison applies to both centerings at $N$ and at $m$. Their parabolic costs in $m$ units agree in the limit. The two corrected scores each lie in $[-A,A]$ with probability at least $3/4$ for all sufficiently large $N$, with $A$ independent of fixed $y$. Subtracting on the intersection gives
$$
 \limsup_N\left|\frac{m(p_N-p_m)}{S_m}
       +y\frac{W_m(d_N-d_m)}{S_m}\right|\le 2A .
$$
The first term tends to zero. Let $|y|\to\infty$ to get $\sup_{N\le m\le 2N} |d_N-d_m|=o(N^{-1/3})$ by subsequence extraction. Summing over successive doubled intervals shows that $d_N$ converges with the error in (FT6). No differentiability of $f$ has been assumed.

**Transfer, proved.** Use the common fixed centering, permissible by (FT6) in the variant. When a change of centering adds $a_N+b_N(y-x)$ to a unit score, add $b_N x$ to the input. The output gains exactly $a_N+b_N y$ even for a distant optimizer. Both Brownian limits are preserved when $a_N,b_N\to0$. For a unit slab and all positions in a fixed bounded interval, (FT7) and (FT9) give a common tight upper bound on true path scores plus $c D/2$. At each deterministic pair the true score is bounded below by the clipped score up to $o_{\mathbb P}(1)$ by the floor estimate. Thus their difference tends to zero in probability at each such pair. Indeed both optimizers have tight diameter, so (FT9) bounds the positive difference as well. In particular the true model satisfies (FT1).

For all pairs together on this slab the positive difference is still uniformly $o_{\mathbb P}(1)$. To bound all true diameters, the uniform lower bound on true scores follows from the chains of §3 at one sufficiently small fixed $\delta$ and the finitely many inner grid pairs by §1. More precisely choose $\delta$ for a prescribed failure probability first, then the constant in the lower bound. No spatial modulus is used here.

Apply §4 to the true field. Its use of (FT3) only compares an inner kernel at the two random cut positions from above to its value at a prescribed pair. For that comparison take the clipped field at the inner slab's own duration. Its upper bound on true values is uniform, and at the prescribed pair the error in either direction vanishes. Use (FT3) for this clipped slab, which requires only its own unit test, the Brownian input and the moving endpoint bounds from §6. Reversal for the clipped slab costs vanishing endpoint errors by domination by the true absolute weights. There are finitely many choices for fixed $\delta$. This proves true field tightness.

On the unit slab the two fields thus agree up to $o_{\mathbb P}(1)$ uniformly on bounded spatial intervals by (FT3) and a finite mesh. The maximizing starts for the clipped Brownian experiment stay in a tight window for all terminals in a compact interval by the second-terminal test at its two extremes and order. Restrict the independent input to an increasing deterministic compact interval growing sufficiently slowly that kernel differences there tend uniformly to zero in probability on each fixed terminal interval. This is possible by diagonal choice. Outside put $-\infty$, or finite negative constants so large in magnitude that the probability of a competing offer in a growing finite window tends to zero, using finite cones at each $N$. This input for the true model has the required Brownian input and output limits.

Finally the uniform positive difference extends to arbitrary bounded durations separated from zero. Cover the time window by finitely many consecutive slabs. The cut proof of (FT7) bounds all subintervals starting in the test cell. The box count in (FT9) allows partial first and last slabs by the same connected set argument, adding at most a fixed number of boxes to reach the prescribed origin. Within each slab the bound in (FT7) for an arbitrary starting unit cell $j$ costs at most $X+C\log(2+|j|)$ simultaneously by a union bound with $X$ tight. The finitely many logarithms are absorbed by half the linear diameter penalty since $|j|\le C_R+\sum D_i$. True tightness gives a common lower bound in probability, hence tight diameters of all true optimizers in these windows by the remaining penalty. Then (FT9) makes the positive difference uniformly negligible. For the negative difference at arbitrary durations extend both endpoints outward to a fixed fine grid as in §3. For fixed grid size $\delta$ each connector consists of the whole chain, so its duration is between $\delta$ and $4\delta$. Thus the uniform positive difference just proved applies to all these connectors at fixed $\delta$. The clipped score on the extended pair dominates the clipped central score plus the two true connector scores up to a vanishing error. The comparison also needs equality up to vanishing errors at the exterior grid pairs. This holds by the same uniform positive bound and the pointwise floor estimate. Taking the grid finer and using true continuity in probability gives the desired uniform comparison.

## 8. Which cutoffs and which laws

**Cutoffs, proved.** The vanishing fifth tail gives $\mathbb E(\pm\omega-u)_+=o(u^{-4})$ by integration. Thus $L_N=N^{1/6}$ suffices. There is a nondecreasing ceiling $M_N=o(N^{1/3})$ satisfying (FT5). For every integer $j\ge1$ start the ceiling $N^{1/3}/j$ sufficiently late that the first expression in (FT5) is at most $1/j$ thereafter. Take these starting times strictly increasing and large enough for the ceiling to be at least one. At each transition take the running maximum of all earlier chosen values, which can only improve the bound. For each fixed $j$ the running maximum is eventually at most the larger of a fixed constant and $N^{1/3}/j$. This proves the assertion without specifying a decay rate.

If $\mathbb P(\omega>u)\le C u^{-q}$ for $q>5$ then $M_N=N^\gamma$ suffices for $4/[3(q-1)]<\gamma<1/3$. In contrast if the tail is $u^{-5}/\log u$ for $u\ge e$, then integration on $[M_N,2M_N]$ gives $\mathbb E(\omega-M_N)_+\ge c M_N^{-4}/\log M_N$ for large $M_N$. No such ceiling with a fixed $\gamma<1/3$ works for (FT5) in this example. This is a limitation of that aggregate excess estimate. It leaves open more aggressive clipping using information about the optimizing path.

**Light tails, proved.** For $\mathbb E e^{s|\omega|}<\infty$ and $s>0$, use $L_N=M_N=(4/s)\log(2+N)$. With probability tending to one the two media agree on every cone for endpoints in a prescribed compact window, including the union of all feasible starts at a prescribed layer for its terminals. Indeed a box of $O_R(N^2)$ sites suffices, with failure probability $O_R(N^{-2})$. Thus the two unit tests transfer by equality on this event with fixed centering, including for the Brownian output. This holds for standard Gaussian and $\mathrm{Exp}(1)+\varepsilon V$, with $V$ independent bounded or standard Gaussian and every fixed $\varepsilon>0$, taking $s=1/2$ by independence and the exponential moment formula. All these laws are unbounded above. Their shapes are finite by (FT8), so they have no saturated directions. This step does not establish the tests for a changing bounded law.

**One duration with the clipped slope, proved.** In Theorem 2 with nondecreasing cutoffs, let the unit tests use bounded coefficients $p_N,d_N$ as in the centering variant. Suppose only that
$$
 p_N=p+O(N^{-2/3})
$$
for a fixed $p$. Then for some $d$ the slopes satisfy $d_N=d+o(N^{-1/3})$. In particular the tests transfer to the fixed centering with coefficients $p,d$ in moving coordinates. The bounded error in normalized height affects only the constants in (FT1) and cancels when pinning. As above compensate the slope in the input.

To see this take $N\le m\le2N$ and $k=N+m$. Test the two legs of lengths $N,m$ and the direct link of length $k$, all at their own clippings and centerings. For each leg length $l$, prescribe a unit interval for its displacement $z_l$ in $W_l$ units, with all intervals in a fixed bounded set. Choose lattice displacements independently, uniformly over the two intervals. The combined displacement $z_k$ in $W_k$ units is bounded, and each atom has probability $O(1/W_k)$ by conditioning on one choice. As in §1, on all but a vanishing fraction of the mesh in bounded sets the probability that a score differs from its parabolic prediction by more than a fixed $H$ is below $1/10$. The threshold $H$ is independent of the bounded set, although the starting size need not be. Therefore one deterministic pair of displacements passes all three tests. In the common medium remove the two floors at cost $o_{\mathbb P}(S_N)$, then raise the ceilings to that of the combined link. Concatenation bounds the combined score from below. Intersect the tests with this restoration bound. In raw units, with a fixed $C$,
$$
 (d_N-d_k) W_N z_N+(d_m-d_k) W_m z_m
 \le C S_N+ S_N z_N^2+S_m z_m^2-S_k z_k^2 .
$$
Here the deterministic time errors are $O(S_N)$ by the hypothesis on $p_l$.

First take each interval in $[1,2]$ or $[-2,-1]$ to make both left-hand terms nonnegative. This gives $|d_N-d_m|\le C N^{-1/3}$ for all comparable sizes above a common threshold. Next take $m=N$ and both displacement intervals equal to $[A,A+1]$ or $[-A-1,-A]$, using the same sign rule for a fixed $A\ge1$. The last three terms on the right sum to $S_N(z_1-z_2)^2/2$, writing $z_1,z_2$ for the two displacements in $W_N$ units, since $z_k=2^{-2/3}(z_1+z_2)$. Thus $\limsup_N N^{1/3}|d_N-d_{2N}|\le C/A$ with $C$ independent of $A$. Send $A$ to infinity and sum along each doubled sequence. The earlier comparable-size bound makes the limits the same for all such sequences, first for initial lengths within a factor two and hence for all positive lengths. The geometric sum gives the stated rate.

For the logarithmic cutoffs above one may use the actual clipped mean shape and a supporting slope at $v$. The slope is uniformly bounded by concavity and the uniform bound on the shapes from (FT8). By the indicator proof of (FT8) on single sites the mean cost per step of the absolute clipping error along the worst path is at most
$$
 C\int_{L_N}^\infty\sqrt{\mathbb P(|\omega|>t)}\,dt
 \le C_s e^{-sL_N/2}=O(N^{-2}) .
$$
This bounds $|\widehat f_N(v)-f(v)|$ by taking rational limits and continuity. Hence it suffices to test each clipped law at its chosen duration with its own supporting plane. Establishing those tests at the changing cutoff remains necessary for this application.

**The logarithmic moment bound cannot hold at general fifth tails, proved.** In [the signed row estimate (HR2)](../../synthesis/05-rows.md) take just depth and horizontal length one. Starting from the slope $p>\mathbb E\omega$ in that recursion, the difference is
$$
 h_1^1-h_0^1=\omega_1+(p-h_0^1)_+ .
$$
The two summands are independent and finite, since the strong law gives a finite past supremum for every integrable law at this slope. Existence of both exponential moments of the difference at a nonzero parameter therefore implies both exponential moments of the weight at that parameter. Even with a bounded core and only one unbounded tail $u^{-5}/\log u$, (HR2) is impossible. Uniform (HR2) across clippings is impossible as well. For a positive heavy tail the positive exponential moment is bounded below by that of the clipped weight. For a negative heavy tail the negative exponential moment has in addition a factor bounded below by a positive constant, since $h_0^1\ge\widehat\omega_0$ and the weight has a fixed positive probability in some bounded interval for all large cutoffs. The obstruction concerns an estimate at all thresholds. It does not rule out a diffusive row bound at fixed moments or the two limiting tests above.

**Dependencies, proved implications and conditional applications.** The theorems here use only the displayed inputs, independence, the lattice recursion, Brownian estimates and elementary probability. The identification of the limiting law uses [the round 4 proof](../../synthesis/04-assembly.md) conditionally. For signed laws the present reduction does not invoke (HR2). For a general weight satisfying the tail test and a nonsaturated direction, (FT1) and the Brownian row statement for the original law or the changing laws in Theorem 2 remain open in this argument. In particular the estimates in [the unified theorem on all admissible directions](../../../../unified/kpz-unified-short.tex#L14398-L14408) assume a positive exponent strictly above five. The logarithmic example violates every such power bound, since $u^{q-5}/\log u$ diverges for each fixed $q>5$.

# Recovering curvature from the probability bound

**Theorem 3, proved.** Assume only (FT1) and (FT2) for the fixed original law. Let $f$ be the limiting mean shape of §7. Then
$$
 f(v+r)=b+dv+dr-\frac{\alpha}{\beta^2}r^2+o(r^2)
 \qquad(r\to0).
 \tag{FT10}
$$
In particular $f'(v)=d$ and every supporting slope at $v+r$ equals $d-2\alpha r/\beta^2+o(|r|)$. Also for every $0<p<4$ and $R<\infty$, the $p$th powers of the absolute unit-duration scores at displacements $|y|\le R$ are uniformly integrable over all sufficiently large $N$ and all such $y$. This theorem does not assume a Brownian row. The expansion is pointwise. It does not assert differentiability on an interval or a Hölder rate for the curvature.

**Changing the velocity, proved.** For every bounded sequence $a_N\to a$ put
$$
 v_N=v+a_N W_N/N,\qquad d_N=d-2a_N S_N/W_N,\qquad
 p_N=b+dv+d(v_N-v)-a_N^2 S_N/N .
$$
Center at $p_N\Delta t+d_N\Delta(i-v_N t)$, where $t$ counts lattice steps. For duration $hN$ and displacement $xW_N$ relative to $v_N$, this adds $2a_N x+h a_N^2$ to the old scaled score. Its parabolic cost is therefore $x^2/h$ by the identity $(x+ha_N)^2/h=x^2/h+2a_Nx+h a_N^2$. The tests of §1 for the new scores hold for all converging displacements and durations in $[1,3]$ with constants independent of $a$. The starting size can depend on the sequence.

**Comparison with shape, proved.** We have
$$
 |f(v_N)-p_N|\le C S_N/N
 \tag{FT11}
$$
for all sufficiently large $N$, with $C$ independent of the sequence. For the lower bound use the single-link proof of (FT4) for duration $N$ at the stations immediately on either side of $Nv_N$. It uses the tests only on durations from one to two and at fixed bounded positions in the moving frame. All constants are uniform for large $N$ since the two linear coefficients stay in fixed bounded intervals and $v_N$ stays in a fixed interior interval. Integrate the lower tail. At either lattice velocity the mean shape dominates the expected score per step, and concavity interpolates between them.

For the upper bound clip only from above at $S_N$ and repeat (FT7) in the frame $v_N$. The two segment tests there are increasing in the weights, so use the original weights for the probability estimate by extending to earlier and later cuts. Use the clipped steps only for the overshoot bound. The constants are again independent of $a$. The positive excess in (FT9) tends to zero by §1 and (FT8). As in §7, at each fixed large $N$ the total true score over $k$ slabs from zero is bounded by $C k$ in $N$ units with probability at least $1/2$ for all large $k$. Indeed use the exponential moment sum for clipped scores with the diameter penalty, and take the coefficient in (FT9) below half that penalty. The law of large numbers on repeated rational blocks gives $f(w)\le p_N+d_N(w-v_N)+CS_N/N$ for every rational $w$, hence at $v_N$ by continuity. This argument uses no supporting line assumption on the clipped law.

Taking $a_N=0$ gives $f(v)=b+dv$. For every sequence $r\to0$ of one fixed sign and every fixed $A>1$, take $N$ nearest to $(A\beta/|r|)^3$ and set $a_N=rN/W_N$. Along the sequence $a_N$ tends to $A$ or $-A$. The same proof applies along subsequences, or pass to strictly increasing $N$ along one realizing the upper limit. Dividing (FT11) by $r^2$ gives
$$
 \limsup_{r\to0}
 \left|\frac{f(v+r)-f(v)-dr}{r^2}+\frac{\alpha}{\beta^2}\right|
 \le \frac{C\alpha}{\beta^2 A^2}.
$$
Send $A$ to infinity. For a supporting slope at $v+r$ use secants to $v+(1\pm\epsilon)r$ in (FT10) and then send $\epsilon$ to zero. This proves the slope statement.

**Moments, proved.** The negative tails are covered by (FT4). In the original frame with ceiling $S_N$, use (FT7) as in the upper bound just proved. Fix a unit starting cell. The total positive excess on a path of diameter $D$ is at most the sum of the box variables $Z_j$ from §6 over $|j|\le D+3$, after shifting the column origin. The variables are independent with $\mathbb E Z_j\to0$ and for every fixed $q<5$, $q\ge2$, have bounded $q$th moment. Indeed with $J=O(N^{5/3})$ sites in a box the number above $S_N$ is binomial with bounded mean. Use $(\sum x_i)^q\le m^{q-1}\sum x_i^q$ for $m$ positive terms and condition on each designated site. The other-site count has uniformly bounded exponential moment, and
$$
 J\mathbb E(\omega/S_N-1)_+^q\le C_q J S_N^{-5}\le C_q .
$$

Fix $p<4$ and $\max(2,p+1)<q<5$. For each fixed $\lambda>0$, the probability that a sum of $k$ such variables exceeds $\lambda k$ is at most
$$
 C_{\lambda,q} k^{1-q}\log^q(2+k)
$$
uniformly in all large $N$. Indeed remove draws above $k/(A\log(2+k))$ by a union bound at this cost. The remaining variables have means below $\lambda/2$ for large $N$, variances bounded uniformly, and sizes at most that threshold. Bernstein's inequality gives at most $k^{-q}$ for $A=A(\lambda,q)$ large and $k$ sufficiently large. Increase the constant for the remaining $k$.

For $z\ge4$ group diameters first up to $z$, then from $2^j z$ to $2^{j+1}z$ for $j\ge0$. On each range the number of covering columns is at most $C(z+D)$ and comparable to $z+D$. To beat $z$ in true score either the supremum in (FT7) exceeds $z/2$ or the excess in a covering interval exceeds $z/2+cD$. Summing the geometric bounds gives upper tail at most $C_q z^{1-q}\log^q(2+z)$. This is integrable against $z^{p-1}$, uniformly in $N$. A bounded spatial interval costs only finitely many unit cells.

**Use, conditional on the identification proof.** Under the additional Brownian input in Theorem 1 the normalized variances therefore tend to the unit-duration limiting variance at the central pair. Its strict positivity follows from [the variance argument in the sharpness note](../../synthesis/04-sharpness.md). In (FT10) the curvature parameter is $2\alpha/\beta^2$. Brownian scaling gives the candidate layer variance rate $2\alpha^2/\beta$. Identifying the latter with the variance rate of an actual Busemann field needs convergence of the Busemann row with the corresponding moment control. The conclusion about passage variances uses no such identification.
