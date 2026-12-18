# Constructing the reference field from the one-time limit

Let $D_n,S_n$ be as in [the reference argument](proposal.md). For a continuous random sheet $S$ let $\mathcal S_h(x,y):=h^{1/3}S(h^{-2/3}x,h^{-2/3}y)$ denote a sheet of duration $h>0$. In this note the limiting sheets of distinct durations need not be coupled until we specify such a coupling.

**Theorem, conditional on a single input.** Suppose that the random vectors of values of $S_n$ on each finite list of rational pairs converge in law in Euclidean space. Then $S_n$ converges locally uniformly in law to a continuous $S$. There is a unique law on continuous fields on $s<t$ with independent increments over disjoint open time intervals, marginal kernel $\mathcal S_h$ at every duration $h>0$, and almost sure metric composition simultaneously in all spatial coordinates and all $s<u<t$. This is the classical directed landscape in the convention of [the released §1.2](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec01.tex#L46-L78).

The sole specialized input here is the rational finite-dimensional part of the sheet convergence in [Dauvergne, Ortmann and Virág, Theorem 1.3](https://arxiv.org/pdf/1812.00309v7#page=3). The conclusion is their Definition 10.1 and Theorem 10.9. We give an alternative proof to specify how little of the reference construction is needed. The fixed-time vertical argument of [Section 4](proposal.md#4-version-using-only-convergence-of-the-sheets) then yields the local copies without importing DOV, Theorem 11.1. Here the assertion about one input concerns the reference field. The last transfer from separate LPP transition laws in the third draft still uses DZ.

## 1. A Brownian bound on a compact sheet

**Step 1a, proved under the stated finite-dimensional convergence.** Tightness of $S_n(0,0)$ gives the uniform exponential bound by the matrix identity and log-concavity argument in [Section 1, Steps 1–2](proposal.md#1-the-one-point-law-and-the-symmetries). Brownian scaling in that proof gives the one-point limit with parabolic correction at each pair. These calculations use no existence of a four-parameter field.

For fixed $b\geq1$ and all sufficiently large $n$, put on the same $n$ rows two independent inputs with slopes $b,-b$ in the normalization of [the one-row lemma and its scaling](proposal.md#2-one-brownian-row-and-the-stationary-profile). Denote their scaled outputs by $Y_+,Y_-$. Each output has Brownian increments of variance rate two, with respective drifts $b,-b$. They share the rows so no independence between the outputs is assumed.

Fix an integer $L\geq1$. If an optimizer of $Y_+(-L)$ starts at $i\leq L$, then exchanging tails gives
$$
 Y_+(-L)-Y_+(-L-1)\leq S_n(L,-L)-S_n(L,-L-1).
$$
If an optimizer of $Y_-(L)$ starts at $i\geq-L$, then
$$
 Y_-(L+1)-Y_-(L)\geq S_n(-L,L+1)-S_n(-L,L).
$$
All required comparisons are feasible for large $n$. The limiting upper probability of either event is at most $C(L)e^{-c(L)b}$ by the Gaussian increments and the one-point bounds, splitting at $b/2$ and $-b/2$ respectively. On their complement, for every $-L\leq u\leq v\leq L$ take a maximizing start for $Y_+(u)$ at least $L$ and one for $Y_-(v)$ at most $-L$. These choices exist by exchanging tails of oppositely ordered optimizers from the same input, since both new paths must also be optimal. Comparing to a fixed start $|x|\leq L$ gives
$$
 Y_-(v)-Y_-(u)\leq S_n(x,v)-S_n(x,u)\leq Y_+(v)-Y_+(u).
$$
For the upper bound use the large start at the earlier terminal, and for the lower bound the small start at the later terminal. For fixed $b$ both Brownian moduli of continuity tend to zero in probability as the mesh vanishes. Send $b$ to infinity after taking the upper limits in $n$ and then in the mesh. The same holds for the other coordinate by the flip of the finite sheets. Joint equicontinuity in probability and tightness at zero give compact tightness. Values on rational pairs determine every continuous subsequential limit, proving the asserted convergence.

**Step 1b, proved under Step 1a.** Write $R(x,y):=S(x,y)+(y-x)^2$. The law of $R$ is invariant under separate translations of the two arguments. Indeed translating by $(a,b)$ and rescaling the raw abscissa interval by $d:=1+2(b-a)n^{-1/3}$ gives
$$
 S_n(x+a,y+b)\ \overset{\rm law}=\sqrt d\,S_n(x/d,y/d)
 +2n^{2/3}(\sqrt d-1-(b-a)n^{-1/3})
 +2(y-x)n^{1/3}(d^{-1/2}-1).
$$
In the limit the deterministic terms sum to $(y-x)^2-(y+b-x-a)^2$. Also $R(x,y)$ and $R(-y,-x)$ agree in law as processes by reversing rows.

For each $p\geq1$, uniformly over $x,y\in\mathbb R$ and $0<l\leq1$,
$$
 \left\|\sup_{0\leq v\leq l}|R(x,y+v)-R(x,y)|\right\|_p\leq C(p)\sqrt l.
 \tag{SO1}
$$
In fact we get this simultaneously for $0\leq x\leq 1$ and $y=0$. Use Step 1a with $L=1$, $u=0$. By Brownian reflection the limiting upper probability that $|S_n(x,v)-S_n(x,0)|$ exceeds $3b\sqrt l$ somewhere on $0\leq v\leq l$, $0\leq x\leq1$ is at most $Ce^{-cb}$. The open-set inequality transfers this bound to $S$. Restoring the parabolic term costs at most $3l$. This proves (SO1) by integration. Applying the flip to the first argument and using the one-point estimate also bounds the supremum of $|R|$ on every unit square by the same exponential tail with changed constants. In particular the corrected sheet is bounded by a random multiple of $\log(2+|x|+|y|)$ by summing over integer squares.

## 2. Composition at one fixed cut

**Step 2, proved under Step 1.** For positive rational $h,k$, the composition of independent sheets of durations $h,k$ has the sheet law of duration $h+k$. Use $n$ with $nh,nk$ integral. Take consecutive blocks of exactly $nh,nk$ rows. At the interfaces use raw abscissae $s+2xn^{-1/3}$ with $s=0,h,h+k$ and center the scores as in (112) of DOV, multiplying by $n^{1/6}$. Each row belongs to just one block. Denote these three normalized kernels by $U_n,V_n,T_n$ for the first, second and combined blocks. The first is distributed as $h^{1/3}S_{nh}(h^{-2/3}x,h^{-2/3}y)$ in the notation for the finite sheets, and analogously for the other blocks. Thus they have the prescribed individual limits, and the first two are independent for every $n$.

Fix endpoints $x,y$. If a maximizing cut $i$ is at least $A$, then
$$
 T_n(x+1,y)-T_n(x,y)
 \geq U_n(x+1,i)-U_n(x,i)
 \geq U_n(x+1,A)-U_n(x,A).
$$
The first inequality keeps that cut and the second exchanges tails. For fixed $A$ and large $n$ all pairs in these tests are feasible. The left side is tight and the right side converges with limiting law $(2(A-x)-1)/h+O_{\mathbb P}(1)$ as $A\to\infty$. Use $x-1,-A$ at the other end. Thus on every finite list of endpoints the cut can be restricted to a compact set with arbitrarily small limiting error. Exact composition holds at the interface before taking limits. Compact convergence gives the assertion on finite lists, and the logarithmic bounds give continuity of the composed sheet by confining maximizers on compact windows.

Construct the field on rational times by assigning independent kernels to adjacent intervals of each finite ordered time set and obtaining all other kernels by composition. Associativity and the just proved law give consistency. The construction is measurable by taking rational suprema. Countable extension gives one event of probability one on which all rational-time compositions hold, simultaneously for real spatial endpoints, by spatial continuity. For every real $b$, shearing the position at time $s$ by $bs$ and adding $2b(y-x)+b^2(t-s)$ to the sheared kernel preserves this field in law. Indeed each independent slab has this invariance by Step 1 and the correction is additive through cuts. In particular the corrected field $Q(s,x;t,y)+(y-x)^2/(t-s)$ is shear invariant. Here $Q$ denotes the field constructed on rational times.

## 3. Continuous extension

**Step 3, proved under Steps 1 and 2.** On boxes $|s|,|t|,|x|,|y|\leq M$ with $t-s\geq1/M$, $M\geq2$, spatial changes of size $l\leq1$ have $L^p$ norm at most $C(p,M)l^{1/2}$ by (SO1) and scaling, subdividing when necessary. Rational time changes $0<\delta\leq1$ have norm at most $C(p,M)\delta^{1/3}$.

To prove the latter estimate it suffices by the flip to extend the terminal time by $\delta$. Let $A(z):=Q(s,x;t,z)$. The change is
$$
 \sup_z \{ A(z)-A(y)+Q(t,z;t+\delta,y)\}.
$$
The trial $z=y$ controls its negative part. On $z=y+\delta^{2/3}w$ for $w\in[j,j+1]$ divide by $\delta^{1/3}$. The supremum there is at most $Z_j-(|j|-1)_+^2$ for $Z_j\geq0$ with $\|Z_j\|_q\leq C(q,M)(1+|j|)$ for every $q\geq1$. Indeed the corrected short kernel after division has bounded moments on the whole interval by Step 1. For the corrected first kernel telescope over at most $|j|+1$ intervals of length $\delta^{2/3}$ using (SO1). The parabola of the first kernel contributes at most $C(M)|z-y|$ before scaling. For $|j|\geq2$ the expected $p$th power of the positive part is therefore bounded by
$$
 \frac{\mathbb E Z_j^q}{(|j|-1)^{2(q-p)}}\leq C(p,q,M)(1+|j|)^{2p-q}.
$$
Use $q>2p+1$ and sum. This proves the time estimate.

Choosing $p>12$ gives a continuous version by Kolmogorov's theorem on a countable cover by closed boxes with rational endpoints away from the diagonal. One may first extend from dyadic points. The increment estimates give agreement at each rational point by convergence in probability, hence simultaneous agreement on this countable set. The corrected field has finite supremum moments of every order on each compact box. Indeed a dyadic level of mesh $2^{-j}$ has $O_M(2^{4j})$ edges and their maximum has norm $O_{p,M}(2^{-j(1/3-4/p)})$, summable for the same $p$. Spatial continuity gives agreement on all rational times for all real spatial endpoints. Marginal laws, independence of disjoint slabs, shear and translation invariance of the corrected field extend by continuity, approximating adjacent intervals with consistent cuts.

For simultaneous composition one must localize the intermediate position uniformly. Fix bounded endpoint windows and bounded times, with both cut durations bounded below by $1/M$. For a free spatial coordinate in $[j,j+1]$, the supremum of the absolute value of the corrected kernel over these choices has $p$th moment at most $C(p,M)(1+|j|)^2$ when the other endpoints and times have modulus at most $M$. To see this, subdivide the two time coordinates into intervals of length at most $(1+|j|)^{-1}$. In each of the $O_M((1+|j|)^2)$ resulting boxes choose a translation and shear sending the two spatial centers at one admissible pair of times to zero. The speed is at most $C(M)(1+|j|)$, so the whole transformed box lies in a fixed compact set separated from the diagonal. Apply the just proved moment bound and sum. Markov's inequality and summability for $p>3$ now give an almost sure $O(1+|j|)$ bound on both corrected kernels. The quadratic penalties confine maximizers uniformly because the sum at cut position zero has a finite lower bound on each compact window by continuity. Continuity therefore extends composition to all triples in the windows. Exhaust by integer $M$. Uniqueness follows from the rational-time construction.
