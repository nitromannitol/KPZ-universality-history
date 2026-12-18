# From the stationary profiles to curvature and tightness in vertex LPP

Let $\mathbf x(i,t):=(i,t-i)$ and let $L_{s,t}(i,j)$ count arrivals along paths taking station steps zero and one. In the directional limit use $L(x,y)$ counting departures. The i.i.d. weights with distribution function $F$ satisfy (B) in the released [§1](../../../../../KPZ-universality/lpp/sections/sec01.tex) at da25e8f. Their support is $[0,1]$, their distribution function is log-concave, and their density belongs to $L^{1+\eta}$ for some $\eta>0$. Write $f(v):=g(v,1-v)$ for the homogeneous shape section and $b(d):=\max_{0\le v\le1}(f(v)-dv)$. The centered score is
$$
K^d_{s,t}(i,j):=L_{s,t}(i,j)-d(j-i)-b(d)(t-s).
$$
An infeasible pair has score $-\infty$ until the final interpolation.

## Theorem B1, proved as an implication

Assume the following for every real $d$, uniformly on each compact slope interval. Constants below depend only on this interval, a fixed compact enlargement, the weight law and the constants in the assumptions.

1. There is a height field $H^d_t(i)$ with stationary differences of means given by $di+b(d)t$, satisfying
$$
H^d_t(j)=\max_i\{H^d_s(i)+L_{s,t}(i,j)\}\qquad(s<t).
$$
For each fixed integer $t$ its spatial row of differences is independent of all weights in layers strictly later than $t$. Put $Z^d_i:=H^d_0(i)-H^d_0(0)-di$. For integers $n\ge1$ and real $p\ge1$ assume $\|\max_{|i|\le n}|Z^d_i|\|_p\le Cp\sqrt n$.
2. For some $\xi>0$ and finite $D(d)\ge0$, take a standard two-sided Brownian motion $B$ pinned at zero. For every integer $n\ge1$ and every deterministic vector $(u_i)_{|i|\le n}$ assume
$$
\left|\mathbb E\max_{|i|\le n}(Z^d_i+u_i)-
\mathbb E\max_{|i|\le n}(\sqrt{D(d)}B(i)+u_i)\right|\le Cn^{1/2-\xi}.
\tag{B1}
$$

3. Assume for all sufficiently large $n$ that
$$
\mathbb E(Z^d_n)^2/n\ge d^2+c\log^{-18}(2+n).
\tag{B2}
$$
One can instead specify $D(d)>d^2$ in hypothesis 2. For conclusions other than this strict inequality, pointwise positivity $D(d)>0$ suffices.

Then the following is true.

1. On each compact subinterval of $(0,1)$ the function $f$ is $C^{2,\delta}$ for some $\delta>0$, with $-f''$ bounded above and away from zero. On each compact slope interval $b$ is locally $C^{2,\delta}$ for some $\delta>0$, with $b''$ bounded above and away from zero.
2. For each fixed $v\in(0,1)$, almost surely simultaneously for all lattice points $x,y$ and all sequences tending to infinity in direction $(v,1-v)$, the common limit $B^v(x,y):=\lim_z[L(x,z)-L(y,z)]$ exists. Here the targets obey $|z|_1\to\infty$ and $z/|z|_1\to(v,1-v)$. For $d=f'(v)$ one has $\lim_{n\to\infty}\operatorname{Var}B^v(0,(n,-n))/n=D(d)>d^2$.
3. Let $\lambda:=-f''(v)$, $\alpha:=(D(d)^2/(2\lambda))^{1/3}$ and $\beta:=(2D(d)/\lambda^2)^{1/3}$. In coordinates $s=\ell/N$, $x=(i-v\ell)/(\beta N^{2/3})$, $t=k/N$ and $y=(j-vk)/(\beta N^{2/3})$, interpolate $K^d_{\ell,k}(i,j)/(\alpha N^{1/3})$ multilinearly in the four original indices, filling all infeasible or nonpositive durations with zero. These fields are tight locally uniformly on $\{s<t\}$. Every limit has properties T1 to T4 in released [§13, Theorem 13.1](../../../../../KPZ-universality/lpp/sections/sec13.tex).

**Conditional conclusion.** Assuming also released [§14, Theorem 14.1](../../../../../KPZ-universality/lpp/sections/sec14.tex) and its normalized reference inputs, the fields converge to $(s,x;t,y)\mapsto\mathcal L(x,s;y,t)$. Under the same one-point input as in §14 the diagonal variable $(L_{0,2n}(0,n)-2nf(1/2))/(\alpha(2n)^{1/3})$ at $v=1/2$ converges to GUE Tracy–Widom. The complete input list is below.

The layer argument adapts the finite scales of [the unified draft](../../../../unified/kpz-unified-short.tex), lines 11072–11426 at fbcb42f, to log-concave distribution functions. It uses ordinary stopping times for the entire upper tail argument. The two trials for the Gaussian perturbation are the extreme points of a sublevel set of the expected cost. The curvature argument uses the clipped linear function of [the invariance principle](../../../../agents/astra-universality/results/universality.tex), Proposition with label $\texttt{power}$, and the comparison of second differences in released §12. A single comparison at fixed endpoints controls both space and time increments for tightness. The following proofs include these arguments.

## 1. Preliminary bounds, proved

For $z\in\mathbb Z_{\ge0}^2$ let $g(z):=\lim_{n\to\infty}n^{-1}\mathbb E L(0,nz)$, which exists by superadditivity. The resulting rational homogeneous function extends continuously in the interior by concavity and boundedness on the simplex. Near an axis the number of paths at displacement fraction $v$ in $T$ steps is at most $\exp(T[-v\log v-(1-v)\log(1-v)])$. Each path sum exceeds $T(\mathbb E\omega+\epsilon)$ with probability at most $e^{-2T\epsilon^2}$ by Hoeffding's inequality. This proves continuity at either axis by comparison with a prescribed path. At displacement $(n,1)$ the two boundary paths after removing the common departure weight give independent sums of $n$ weights. Their expected maximum exceeds $n\mathbb E\omega+c\sqrt n$ for large $n$ by the central limit theorem applied to their difference. Repeating this displacement proves infinite one-sided slope magnitude at the right endpoint, and symmetry handles the left. All contacts at bounded slopes thus lie in a common compact interior interval.

**Ordering two slopes, proved.** For $d<e$ there exists a coupling of their stationary rows with the uncentered nearest-neighbor increments ordered site by site. Work on the product of two copies of the space of increment sequences, each with its stationary marginal. Starting from the product law, evolve both rows through the same independent layers and average the laws of the pair over times $0,\ldots,n-1$. These averages are tight by fixed marginals on the countable product. The update on increments is continuous for each noise sample, since a new increment uses only neighboring increments and weights. A weak subsequential limit is therefore invariant under the common update by telescoping, and spatially stationary. Sample the coupled rows independently of all future weights.

Pin the two rows at zero, call them $h,g$ in slope order, and put $p_i=g_i-h_i$ and $r_i=p_i-p_{i-1}$. At duration $T$ let $I_j(\theta)$ be the rightmost maximizing start to terminal $j$ with input $h+\theta p$. It is nondecreasing in $j$ by switching, and $j-T\le I_j(\theta)\le j$. Integrating the derivative of the finite piecewise linear maximum in $\theta$ gives the difference of the two evolved increments at station $j$ as
$$
r'_j=\int_0^1\sum_{I_{j-1}(\theta)<i\le I_j(\theta)} r_i\,d\theta.
$$
For each $\theta$ these station intervals partition the initial increments. The expectation of the same integral with $|r_i|$ in place of $r_i$ equals $\mathbb E|r_0|$. Indeed translate each summand at fixed $j$ by $-i$, then sum the indicators that the interval at $j-i$ contains zero. Since $\mathbb E|r'_j|=\mathbb E|r_0|$, equality holds almost surely in the triangle inequality for every $j$.

If some two increments of opposite signs occur with positive probability, fix such indices $a<b$ and bound the oscillations of both initial heights on $[a-1,b+1]$ by a finite $K$ while keeping positive probability. For an integer $T>16(K+b-a+2)$, prescribe all weights in the cone $a\le i\le b+t$ at each layer $1\le t\le T$ to be below $1/8$, and all other weights in $a-1\le i\le b+1+T$ above $3/4$. This finite event has positive conditional probability. Every path from $[a,b]$ gains at most $T/8$. For $a\le j\le b+T$ a competitor from $a-1$ can wait then move right, spending $T-(j-a+1)$ initial steps outside the cone when this number is nonnegative. A competitor from $b+1$ can move right then wait, spending $j-b-1$ initial steps outside when nonnegative. At least one count is at least $(T-(b-a)-2)/2$. Thus no $I_j(\theta)$ lies in $[a,b]$ for every $\theta$. For each $\theta$ a single interval of the partition now contains both $a,b$, contradicting equality in the triangle inequality after integration and summation over $j$. Hence all differences $r_i$ have the same weak sign. Their spatial averages converge almost surely to $e-d>0$ by the fourth moments of hypothesis 1 and summability, so $r_i\ge0$ at all sites.

~~~
 layer T       a----------------------------b+T
               |                         /
               |      low weights     /
               |                   /
 layer 1       a----------------b+1
 layer 0   a-1 a  ........... b b+1
~~~

The low weights cover every descendant of a station in $[a,b]$. One outside competitor waits on the left, the other moves right at every step until reaching its terminal station.

**Variance rate, proved.** Tests on subsets in (B1) follow by sending unused offsets to $-\infty$. Testing at $0,n$ gives
$$
\mathbb E(Z^d_n)^+/\sqrt n=\sqrt{D(d)/(2\pi)}+O(n^{-\xi}).
$$
At $n=1$ this bounds $D$ above uniformly. Under the coupling just constructed the difference of the left sides at $d,e$ is bounded by $2\sqrt n\,|e-d|$. Choosing $n=\lceil|e-d|^{-1}\rceil$ gives the required Hölder estimate for $\sqrt D$. Testing the two signs of $Z^d_n/\sqrt n$ against a threshold $u\ge0$ in the positive-part function costs at most $Cn^{-\xi}$ for either sign. For the negative sign use centering and $(u-X)^+=(X-u)^++u-X$ with $X=Z_n^d/\sqrt n$, replacing $u$ by $-u$. Integrate the two positive-part tests from zero to $n^{\xi/2}$ and multiply by two. The omitted tails are exponentially small in $n^{\xi/2}$ by hypothesis 1 and the Gaussian bound. Hence
$$
\mathbb E(Z_n^d)^2/n=D(d)+O(n^{-\xi/2}).
$$
This proves the strict inequality under (B2), even uniformly on each compact slope interval by fixing one sufficiently large $n$. With pointwise positivity assumed instead, continuity gives a positive lower bound on each compact interval.

We use the following consequence of log-concavity for a fixed feasible score $X$. Its distribution function is log-concave. Indeed represent an independent weight by $F^{-1}(e^Y)$ where $Y$ has density $e^y$ on $y<0$. This map is increasing convex, so the epigraph of the maximum of path scores in the independent $Y$ variables is convex. Prékopa's marginalization theorem applied to its indicator times the joint density gives the assertion. The common terminal summand gives atomlessness. If $\mathbb P(X\ge-u)\ge p>0$ with $u\ge0$ and $\mathbb EX^+\le m$, then
$$
\mathbb EX^-\le C(u/p+m/p^2).
\tag{B3}
$$
Indeed the distribution function at $-u$ is at most $1-p$ and at $2m/p$ at least $1-p/2$. The secant slope of its logarithm is at least $p/(2u+4m/p)$, giving the estimate by integration to the left. Zero or coincident endpoints follow by increasing $m,u$ and passage to the limit. In particular if $\mathbb E|X|\le a$ then $\mathbb P(X<-za)\le Ce^{-cz}$ for $z\ge1$ by the same argument at $u=2a$ and $p=1/2$. This is the argument of released §3, Lemma 3.2.

## 2. A path estimate using only time intervals, proved

Fix $d$ and abbreviate $K_t(k):=K^d_{0,t}(0,k)$. Let $c_t$ minimize $\mathbb E K_t(k)^-$ over $0\le k\le t$, using the leftmost minimizer. Put $a_t(k):=-\mathbb EK_t(k)$ and, for each $T\ge1$, put
$$
A=A_T:=1+\max_{h\le T}\mathbb E K_h(c_h)^-,\qquad
I=I_T:=\{0\le k\le T:a_T(k)\le M A\},\qquad W=W_T:=\#I.
$$
Here $c_0=0$ and $M\ge4$ is a large fixed constant chosen below. By switching two paths whose endpoint orders reverse, the kernel has increasing differences in the two station indices. Taking expectations for starts $0,1$ and ends $k,k+1$ proves discrete convexity of $a_t$. Thus $I$ is an interval. Superadditivity along multiples gives $a_t(k)\ge0$.

Let $U_t(i)$ and $V_t(j)$ be the maxima with starting station $i$ and terminal station $j$ prescribed respectively, the other end free. Conditioning the stationary recursion on the slab and using Jensen gives $\mathbb EV_t(j)\le0$. A half-turn changes arrivals to departures with error at most one, so $\mathbb EU_t(i)\le1$. For $t\le T$ their expected positive parts are at most $A$ by the trial $c_t$. Concatenation gives $A_{2T}\le 2A_T$ and the bound $2A$ for the same expectations at $2T$.

Every sum of at most three preferred displacements $c_h$ for lengths summing to $T$ lies in $I$ by concatenation. Comparing two sums with the same remainder gives $|c_{r+s}-c_r-c_s|\le W$ for $r+s\le T$. Write $q=c_T/T$. The function $r\mapsto c_r-qr$ on residues modulo $T$ is additive up to $2W$, since a wrap splits at $T$. Averaging the second residue gives $|c_r-qr|\le2W$.

Let $R(\pi)$ be the sum of centered scores on a path segment and let $\operatorname{diam}_q\pi$ denote the diameter of its values of $i-qt$. We claim, simultaneously over segments in $[0,T]$ with one endpoint in a given interval of width $W$ in this coordinate, that
$$
R(\pi)/A+c\,\operatorname{diam}_q\pi/W\le X,\qquad
\mathbb P(X>z)\le Ce^{-cz}\quad(z\ge1).
\tag{B4}
$$

**Step 2a, proved.** For $W$ consecutive starts at time zero, the probability of some $U_T(i)>zA$ is at most $C/z$ when $z\ge 8(M+1)$. Prepend a slab of length $T$ from the single start whose translated interval $I$ covers these stations. Conditional on the maximizing station, the incoming score loses at most $2(M+1)A$ with probability at least $1/2$ by Markov's inequality and the bound on its positive part. Use $\mathbb E U_{2T}^+\le2A$ to conclude.

**Step 2b, proved.** Fix an integer $D_0\ge64$, a small $\epsilon>0$ and $H=\epsilon D_0M$. In one cell of width $D_0W$ in the moving coordinate, consider the event that a segment starting there at some time and ending by $T$ has score at least $HA$ or has absolute moving displacement at least $D_0W$ and score at least $-HA$. Its probability can be made smaller than $10^{-12}$ by first fixing $\epsilon$ sufficiently small, then $D_0$ and then $M$ sufficiently large.

To see this, stop at the first possible end and append $c_{T-t}$ if the stopping time is $t$. This loses at most $2A$ with conditional probability at least $1/2$ and changes the moving displacement by at most $2W$. For the resulting relaxed event ending at $T$, stop backwards at its latest possible start and prepend the preferred displacement, with the same bounds. In this reverse stopping test the layers up to and including the selected start are fresh because segments count arrivals. It suffices, at a factor four in probability, to test the whole slab with start interval enlarged by $2W$ on either side and thresholds relaxed by $4A$ in score and $4W$ in distance.

The probability of a free score above $HA/2$ anywhere in that interval is at most $CD_0/H$ by Step 2a once $\epsilon D_0$ is large. For a right displacement, move the start $i$ up to the next grid station $i'$ of mesh $\lfloor D_0W/8\rfloor$. There are boundedly many possible grid stations. Except with probability $C/H$ the preferred score from every grid station is at least $-HA$. A path ending at $j$ as in the relaxed right displacement event has $j\ge i'+c_T+D_0W/2$. Switching at a meeting with the preferred path from $i'$ and subtracting the free score from $i$ yields $K^d_{0,T}(i',j)\ge-4HA$.

For this fixed $i'$ put $y=c_T+\lfloor D_0W/2\rfloor$. If $y>T$ there is no event. Otherwise, on the event of a score at least $-4HA$ to some station at or beyond $i'+y$, compare with a preferred displacement ending at $i'+y$. The latter test at threshold $-2A$ has probability at least $1/2$ and both events are increasing, hence their joint probability is at least half the first probability by positive association. If the first event has probability $p>0$, the unwanted free score at the second start is at most $4A/p$ except with probability $p/4$. Switching therefore gives
$$
\mathbb P(K_T(y)\ge-(4H+2+4/p)A)\ge p/4.
$$
By (B3) we have $a_T(y)\le C(H/p+1/p^2)A$. Convexity from $c_T$ through the first station to the right of $I$, at distance at most $W$, gives $a_T(y)\ge cD_0MA$. Thus $p\le C(\epsilon+(D_0M)^{-1/2})$. For a left displacement round the start down and use $c_T-\lfloor D_0W/2\rfloor$ in the same switching inequality with the orders reversed. All constants in these probability estimates are independent of the three choices. Take $H$ also larger than the maximal absolute centered step score plus one.

**Step 2c, proved.** Cut a path each time since the last cut its score first reaches $HA$ or its absolute moving displacement first reaches $D_0W$, whichever occurs first. Each completed segment has score at most $2HA$. Unless it realizes the event of Step 2b it has score below $-HA$. A last incomplete segment has score at most $HA$. Call a completed segment successful when the segment itself realizes one of the two tests. For $l$ complete segments there are at most $2\cdot 5^l$ possible lists of their starting cells, since each cut moves at most $D_0W+1$. For a fixed list and $m$ specified successful events in their chronological order the probability is at most $10^{-12m}$. Indeed stop at the earliest completion of the first specified event anywhere in its cell. The others must still be realizable afterwards. Conditional on this time, the event with the next prescribed cell uses only fresh weights and has probability at most the full-slab bound, since its allowed times form a deterministic subinterval. Iteration proves the bound. This proof requires no estimate counting the possible cut times.

Consequently the probability of some path with $l$ completed segments and at least $l/4$ successes is at most $2\cdot10^l10^{-3l}$. Otherwise its score is at most $(1-l/4)HA$. The diameter is at most $2(l+1)(D_0W+1)$. Choose the diameter coefficient $c$ in (B4) at most $H/[16(D_0+1)]$. Outside this exceptional event the left side of (B4) is bounded by $2H$, and even on the event it is at most $4H(l+1)$. Summing over $l$ proves (B4) for the starting cell, and rotation gives it for a terminal cell.

## 3. Comparing space and height, proved

We show that
$$
cT^{1/4}\le A_T,\qquad c A_T^2\le W_T\le C A_T^2.
\tag{B5}
$$
For the last inequality take the extreme displacements of $I$ as two trials to a common fixed terminal. Give the first start stationary price zero after centering the row there. The expected maximum of the two trials is at least $-2(M+1)A+\mathbb E(Z^d_{W-1})^+$ by subtracting both negative parts. It is at most zero by stationary evolution. The two-site test of §1 bounds $\sqrt W$ by $CA$.

For every duration $h\le T$, every prescribed terminal $j$, and $i_0=j-c_h$, put
$$
J_h(j):=H^d_h(j)-H^d_0(i_0)-dc_h-hb(d)
=\max_i\{K^d_{0,h}(i,j)+Z^d_i-Z^d_{i_0}\}.
$$
The trial at $i_0$ has negative part with exponential tail in units $A$ by (B3) and the bound on its positive part. For every fixed $\delta>0$ the variable
$$
Y:=\sup_i\left\{\frac{|Z^d_i-Z^d_{i_0}|}{A}-\delta\frac{|i-i_0|}{W}\right\}
$$
has tail $Ce^{-c_\delta\sqrt z}$ at $z\ge1$. On $|i-i_0|\le W$ use hypothesis 1. On $lW<|i-i_0|\le2lW$ use it at radius $2lW$ with moment order a small multiple of $(z+\delta l)/\sqrt l$ and sum over dyadic $l$. Choosing $\delta$ below half the diameter coefficient in (B4) and using $|qh-c_h|\le2W$ shows that both $J_h(j)/A$ and $V_h(j)/A$ have bounded moments of every fixed order. Every maximizing path for either stays within $LW$ of the line of speed $q$ through its terminal except with probability $Ce^{-c\sqrt L}$. For $V_h$ the error is $Ce^{-cL}$ since the row term is absent.

**Step 3a, proved.** The free maximum $V_T(0)$ has variance at least $cT/W$. Fix a large constant $L$ so its optimizing path stays inside the last tube with probability at least $3/4$. Let $S$ be the sum of centered weights in this deterministic tube. For every feasible path, at least half of its $T$ counted sites have weights at most $1-2a$ with probability tending to one simultaneously, for some $a>0$. Indeed there are $2^T$ paths to the terminal, and the union bound costs at most $4^T\mathbb P(\omega>1-2a)^{T/2}$. For a site in the tube, condition on all other weights and use an independent copy of this weight in the covariance identity with two copies. The product of differences is nonnegative. If the actual path visits this site with weight at most $1-2a$ and the copy exceeds $1-a$, the product is at least $a^2$ by testing that path. Summing gives $\operatorname{Cov}(V_T(0),S)\ge cT$. The variance of $S$ is at most $CTW$. Cauchy–Schwarz and the upper second moment just proved give $T\le CA^2W$ for large $T$, proving the lower bound on $A$.

**Step 3b, proved.** Suppose along a sequence $W=o(A^2)$. Then $A$ tends to infinity. Uniformly over $h\le T$, the variable $J_h(j)$ has mean zero and
$$
\|V_h(j)-J_h(j)\|_1=o(A).
$$
Indeed on the localization event the error is at most the row oscillation within $(L+2)W$ of $i_0$, of first norm $O_L(\sqrt W)$. The complement costs at most $CAe^{-c\sqrt L}$ by Cauchy–Schwarz. Take the sequence limit before $L\to\infty$.

Translate the terminal by an integer $m>3LW$ with $m\le 3LW+2$. Then $\|J_h(j)-J_h(j+m)\|_1\le C\sqrt m$ by the two rows. Restrict each $V_h$ to its tube of radius $LW$ and floor at $-LA$, taking this floor if no path remains. These two restricted variables are independent copies. Their respective first norm errors from $V_h$ are at most $CA(1+L)e^{-cL}$ by localization, the lower trial and the second moment bound. An integrable variable's first absolute deviation from its mean is at most its expected absolute difference from an independent copy. The triangle inequality, with the preceding comparison to $J_h$, therefore gives $\sup_{h\le T}\mathbb E|V_h(0)|=o(A)$. Rotation gives the same for $U_h$.

Choose $h$ realizing $A-1$. Let $k$ be a deterministic median of the optimizing displacement for $U_h(0)$. For each fixed $\epsilon>0$ and some fixed $C_1$, on each side of $k$ separately, including $k$, the probability of a score at least $-\epsilon A$ to a displacement within $C_1W$ of $c_h$ on that side is at least $1/4$ for large indices. This follows from the preceding first moment and (B4) applied from the fixed start, since the maximizing score is at least $-\epsilon A$ with probability tending to one. In particular $|k-c_h|\le C_1W$. Rotate the left event about the midpoint from station zero to station $k$ on the two cuts. In arrival convention this gives a test of probability at least $1/4$ for a score at least $-\epsilon A-1$ from a station in $[0,2C_1W]$ to $k$. By association this and the right event hold together with probability at least $1/16$. Switching gives a path to $k$ from zero and a remainder with start within $2C_1W$ of zero and end within $C_1W$ of $c_h$.

All such remainder scores are bounded above by $J_h(c_h)$ plus the centered oscillations on these two row intervals by the stationary recursion. This upper bound is $o(A)$ in first norm. Thus $\mathbb P(K_h(k)\ge-3\epsilon A-1)\ge1/32$ eventually. Since $\mathbb E K_h(k)^+=o(A)$, (B3) gives $\limsup \mathbb E K_h(k)^-/A\le C\epsilon$ with absolute $C$. Letting $\epsilon$ decrease contradicts the minimizing choice of $c_h$.

The median comparison and independent tubes are indicated below. The vertical direction is time and the horizontal direction is station.

~~~
   independent restrictions                  median comparison
         j         j+m                         k       r >= k
      |  *  |   |   *  |                       *       *
      | /   |   |  /   |                        \     /
      |/    |   | /    |                         \   /
      |     |   |/     |                           X
      |     |   |      |                         /   \
      |     |   |      |                        *     *
      shifted by m > 3LW                        0     l >= 0
~~~

The left diagram uses coordinates moving at speed $q$. In the right diagram exchanging the two tails at a meeting gives the prescribed connection to $k$.

## 4. Curvature without comparing neighboring widths, proved

Continue with the same $T,d,A,W$ and put $j=c_T$. The direction has yet to be identified. Let $G$ be independent Brownian motion of variance rate $D(d)$ on the real line and define
$$
F(z):=\mathbb E\max_i\left\{K^d_{0,T}(i,j)/A+G(i/A^2)+zi/A^2\right\}.
$$
All maxima here range over feasible starts. For $e=d+z/A$ stationarity gives exactly
$$
P(z):=\frac{T}{A}[b(d+z/A)-b(d)]+\frac{jz}{A^2}
=\mathbb E\max_i\left\{K^d_{0,T}(i,j)/A+Z^e_i/A+zi/A^2\right\}.
\tag{B6}
$$
There are constants $z_0,\epsilon>0$ such that
$$
\sup_{|z|\le z_0}|P(z)-F(z)|\le C A^{-\epsilon},\qquad
\sup_{|z|\le z_0}\sum_{l=0}^3|F^{(l)}(z)|\le C,\qquad F''(0)\ge c.
\tag{B7}
$$

**Step 4a, proved.** For sufficiently small fixed $z_0$, (B4) and (B5) absorb the tilt in half the diameter penalty in either maximum. Use the row estimate in §3 for the remaining penalty, also valid for Brownian motion by Gaussian maximal bounds. The trial at zero and (B3) give uniform moments of all orders and an error $Ce^{-c\sqrt L}$ in second norm on restricting either maximum to $|i|\le LA^2$ for $L\ge1$. This uses only the paths at $d$. Take $L=\log^4(2+A)$. Apply (B1) at $e$ conditionally on the slab, then use the same Brownian sample with coefficient $\sqrt{D(d)}$ instead of $\sqrt{D(e)}$. With $\nu>0$ a Hölder exponent of $\sqrt D$, the errors are bounded by
$$
C\left(e^{-c\sqrt L}+ A^{-2\xi}(1+L)^{1/2}+A^{-\nu}\sqrt L\right).
$$
One may reduce $\xi$ to at most $1/4$. Every $0<\epsilon<\min(2\xi,\nu)$ works in (B7).

**Step 4b, proved.** Restricting to radius $L$ in Brownian coordinates gives an expectation $F_L$. On $[-2L,2L]$ addition of drift $z$ has density $\exp(z[G(2L)-G(-2L)]/D(d)-2Lz^2/D(d))$, by the normal increment densities. The $l$th derivative divided by the density has second norm at most $C_l L^{l/2}$ under this tilt. Apply this density to the difference of the two maxima underlying $F_{2L}-F_L$. The previous truncation estimate and Cauchy–Schwarz bound the differentiated difference by $C_l L^{l/2}e^{-c\sqrt L}$. Sum on dyadic radii starting with the bounded derivatives at radius one. For every finite $T$ the sum stops once all starts are included.

Let $\psi(x)=(-R)\vee(x\wedge R)$ for a fixed $R$ large enough to include both extreme starts $i=j-k$, $k\in I$, in units $A^2$. They are separated by at least a fixed $c>0$ by (B5) for large $T$, and each trial has normalized expected score at least $-M$. Replacing $zx$ by $z\psi(x)$ can only decrease the symmetric second difference of the maximum at zero. Indeed the sum at opposite signs optimizes over an unordered pair with added reward $|z|$ times its separation, and clipping contracts separations.

Write $G(x)=G^\perp(x)+N\psi(x)$ where $N=(G(R)-G(-R))/(2R)$ is centered normal of variance $D(d)/(2R)$ independent of the residual by zero covariance. Before averaging $N$, the expected clipped maximum as a function $u$ of its coefficient is convex and $R$-Lipschitz. Its distributional second derivative is a positive measure $\mu$ of mass at most $2R$. The clipped mean is $u$ convolved with the density $\phi$ of $N$. Its symmetric second difference at some fixed large radius $a$ is at least one by testing the two extreme starts in opposite directions and using $F(0)\le C$. Thus
$$
\int \big(\phi*(a-|\cdot|)_+\big)(w)\,\mu(dw)\ge1 .
$$
The integrand is bounded by $a$ and tends uniformly to zero at infinity as the variance ranges in a compact positive interval. Hence $\mu$ gives a fixed positive mass to a fixed compact interval. The clipped second derivative at zero is $\int\phi\,d\mu\ge c$. The contraction proves the last bound in (B7).

**Step 4c, proved.** Write $Q_d(x):=[b(d+x)+b(d-x)-2b(d)]/x^2$. For $0<u\le z_0$ equation (B7) gives
$$
\frac{T}{A^3}Q_d(u/A)= F''(0)+O(u+A^{-\epsilon}u^{-2}).
\tag{B8}
$$
For a given small $x>0$ choose the first dyadic $T$ with $A_T\ge x^{-1/(1+\epsilon/4)}$. By (B5) and $A_{2T}\le2A_T$ we have $u=xA\asymp A^{-\epsilon/4}$. Apply (B8) at $u$ and $u/2$ for this same $T$. With $\tau=\epsilon/(4+\epsilon)$ we obtain
$$
Q_d(x)>0,\qquad |Q_d(x/2)/Q_d(x)-1|\le Cx^\tau .
$$
This uses neither differentiability of $b$ nor a bound on variation of contact directions.

On a compact interval of slopes choose one sufficiently small $x_0$ so that $Cx_0^\tau<1/2$. Continuity gives positive upper and lower bounds on $Q_d(x_0)$. Sum logarithmic differences at $x_l=2^{-l}x_0$. The quotients converge uniformly at rate $Cx_l^\tau$ to a continuous positive function bounded away from zero. Moving second differences onto test functions shows this is $b''$ in distributions and hence classically, by integrating twice. Since $b$ is 1-Lipschitz, $|Q_d(x_l)-Q_e(x_l)|\le4|d-e|/x_l^2$. Taking $x_l\asymp |d-e|^{1/(2+\tau)}$ gives Hölder exponent $\tau/(2+\tau)$. Work on a larger interval to include the endpoints. Each contact is now uniquely $v(d)=-b'(d)$ by the supporting inequality. Each interior velocity has a supporting slope by concavity. Inverting $v(d)$ gives $f'(v(d))=d$ and $-f''(v(d))=1/b''(d)$ with the same local Hölder exponent.

Finally take $u=A^{-\epsilon/4}$ in (B8) at every large $T$. Since $Q_d(u/A)\asymp1$, this gives $A_T\asymp T^{1/3}$ and $W_T\asymp T^{2/3}$. Equation (B6) at $\pm z_0$ and the supporting inequality for $b$ give $|c_T-v(d)T|\le CA_T^2$. Thus (B4) holds in the frame of speed $v(d)$ with the same form of constants.

## 5. Point estimates and the directional limits, proved

Write $v=v(d)$ and $r=T^{1/3}$. Uniformly on $|k-vT|\le C_0r^2$ for fixed $C_0$ and feasible $k$, we have
$$
\mathbb P(|K_T(k)|>ur)\le Ce^{-cu}\qquad (u\ge1).
\tag{B9}
$$
The upper tail follows from (B4). For the lower tail take $e=d\pm C_1/r$ and use the preferred displacements $c_T(e)$. The uniform bound on $|c_T(e)-v(e)T|$ and $-v'(e)\ge c$ ensure that they bracket the entire interval if $C_1$ is large and then $T$ sufficiently large. Changing the center from $e$ to $d$ at either trial costs at most $C_{C_1}r$ by Taylor's theorem. Convexity of $a_T$ bounds the mean cost at every intervening station. Use the positive-part bound and (B3). Bounded $T$ require only a change of constants.

By (B4) and (B9) the probability of a geodesic leaving the strip of radius $ur^2$ about its chord is at most $Ce^{-cu}$ for each such pair. With the centering slope chosen at the chord velocity, this holds uniformly for all chord velocities in a compact interior interval, with constants independent of $C_0$. For stationary evolution at slope $d$ to $j$, the argument of §3 using the trial $c_T$ gives, for every maximizing start $I$,
$$
\mathbb P(|I-j+vT|>ur^2)\le Ce^{-c\sqrt u}.
\tag{B10}
$$

**Directional limits, proved.** Reflect the heights and weights through the origin. In original lattice coordinates write $h^d(x):=H^d_{-x_1-x_2}(-x_1)$ and $C^d(x,y):=h^d(x)-h^d(y)$. The recursion shows $C^d(x,y)\ge L(x,y)$ at ordered points with equality along a path taking a maximizing successor at each step. Every such path has direction $(v,1-v)$ almost surely for this fixed $d$ by (B10) with $u$ a small fixed multiple of $T^{1/3}$, summability and countability of starts. Couple fields at $d$ and $d\pm1/n$ for all positive integers $n$ on the same weights by conditioning on those weights.

For $y=x+e_1$ the difference $L(x,z)-L(y,z)$ is nonincreasing in the station of $z$ on each common distant layer by switching at a meeting. On the maximizing path from $x$ for slope $d-1/n$, which lies eventually to the right of a neighborhood of $v$, this difference is at least $C^{d-1/n}(x,y)$. On the path from $y$ for slope $d+1/n$ it is at most $C^{d+1/n}(x,y)$. The bracket therefore holds throughout that neighborhood on all sufficiently late layers and contains $C^d(x,y)$ by testing both corresponding paths at $d$. For $y=x+e_2$ the difference is nondecreasing, so use the left path from $x$ for the lower bound and the right path from $y$ for the upper bound. The lengths of these nonnegative brackets have means given by differences of $d+b(d)$ or $b(d)$ tending to zero. Their infima vanish almost surely. Telescoping over countably many signed edges proves the stated simultaneous limits. The oscillation over all lattice targets within $1/m$ of the direction beyond layer $n$ is measurable, so taking first $n\to\infty$, then $m\to\infty$ transfers this assertion to the weight law alone. The variance of $C^d(0,(k,-k))$ equals $\mathbb E(Z^d_k)^2$ by spatial stationarity. Apply §1.

## 6. Tightness by comparing an extension with two stationary heights, proved

Work with fixed compact bounds on the moving coordinates and on the positive time gaps, so every tested raw duration $T$ is comparable with $N$ and every displacement is within $C_0T^{2/3}$ of $vT$. Constants may now depend on these bounds and on the moment order $p$. Write $P(j)=K^d_{0,T}(i,j)$ for a fixed start. For $a_0\le a\le c_0T^{1/3}$ let $e_\pm=d\pm aT^{-1/3}$, with $c_0$ small. Realize their stationary rows in the same slab, using independent initial rows and evolving both through all future layers. At terminal $j$ the two maximizing starts in the stationary recursions straddle $i$, the plus one on the right, except with probability at most $Ce^{-c\sqrt a}$ by (B10), since $b''$ is bounded below. Enlarge $a_0$ to absorb $C_0$.

On this event, simultaneously for every reachable $z\ge j$,
$$
P(z)-P(j)\le H^{e_+}_T(z)-H^{e_+}_T(j)-d(z-j).
\tag{B11}
$$
Indeed the optimizing start at $j$ for $e_+$ can reach $z$ and increasing differences bound the change for $i$ by the change for that optimizing start. For $z\le j$ the minus row gives the same upper bound. Here and below the notation $H$ for a newly evolved row means its differences, whose law agrees with the stationary field by hypothesis 1.

**Spatial increments, proved.** For $k=|z-j|$ with both points in the compact bounds, use the same event at both points and apply (B11) in both directions. The resulting bound on $|P(z)-P(j)|$ has $2p$-norm at most $C_p(\sqrt k+akT^{-1/3})\le C_p(1+a)\sqrt k$.

**Time increments, proved.** For $1\le h\le C T$ extend to $j'$ with $|j'-j-vh|\le1$ and a feasible displacement, for instance by nearest-integer rounding. The increase $K^d_{0,T+h}(i,j')-P(j)$ is bounded below by $K^d_{T,T+h}(j,j')$. On the event at $j$ it is bounded above by
$$
\max_{\pm}\{H^{e_\pm}_{T+h}(j')-H^{e_\pm}_T(j)-d(j'-j)-b(d)h\}.
\tag{B12}
$$
Indeed split at time $T$, apply (B11) on the two sides, and remove each half-line constraint by stationary evolution. For a slope $e=e_\pm$ the height change with its own plane subtracted has $2p$-norm at most
$$
C_p\left(h^{1/3}+\sqrt{1+a hT^{-1/3}}\right).
$$
To see this, first use §3 for a displacement $c_h(e)$ ending at $j'$. The additional centered spatial increment is over at most $C(1+h^{2/3}+a hT^{-1/3})$ sites. Changing the plane costs at most $C(aT^{-1/3}+a^2hT^{-2/3})$ by Taylor's theorem at $d$. Hence (B9) and (B12) bound the absolute change on this event by a variable of $2p$-norm $C_p(1+a^2)h^{1/3}$.

**Removing the events, proved.** Take dyadic $a$ starting at $a_0$ and use the first successful comparison in each estimate. The term at each later value in the $p$-norm costs at most its $2p$-norm times $(Ce^{-c\sqrt{a/2}})^{1/(2p)}$ by failure of the previous comparison. No independence is needed. On complete failure, probability at most $Ce^{-cT^{1/6}}$, use the deterministic $O(T)$ bound. Thus the spatial and time increases have $p$-norms at most $C_p\sqrt k$ and $C_ph^{1/3}$ respectively. Initial increments have the same bounds by half-turn, absorbing bounded endpoint corrections for nonzero grid changes.

For two nearby grid pairs, change one endpoint at a time by a time change along a rounded characteristic and a spatial correction. Durations remain comparable to $N$ in a fixed enlarged compact set. In normalized coordinates the bounds give $C_p\rho^{1/3}$ for the $p$-norm of a difference at Euclidean distance $\rho\le1$, since the spatial rounding error $O(N^{-2/3})$ contributes $O(N^{-1/3})$ only when the time difference is at least $1/N$. For larger distances use (B9).

**Interpolation, proved.** Each interpolation cell has diameter $O(N^{-2/3})$ after the coordinate change. The maximum normalized oscillation of cell vertices on a fixed compact tends to zero in probability by the grid moment estimate and a union over $O(N^4)$ cells with $p>24$. For clarity about the shear, take nested Euclidean dyadic nets on a compact rectangle inside $\{s<t\}$ down to mesh comparable with $N^{-2/3}$ and select grid points by rounding raw indices. Use the grid estimate on adjacent net images and links to parents. There are $O(2^{4l})$ links at mesh $2^{-l}$, each of $p$-norm $O(2^{-l/3})$. Their maximum has first norm $O(2^{-l(1/3-4/p)})$, summable. Link every grid point to its nearest retained net image with one extra link of length $O(N^{-2/3})$. Their maximum has first norm $O(N^{4/p-2/9})=o(1)$. Summing the bounds from a given mesh downwards proves tightness by chaining, since nearby points have ancestors at that mesh separated by boundedly many adjacent links. Multilinear interpolation takes convex combinations of cell vertices. A finite cover handles arbitrary compact sets.

## 7. Properties of a limit, proved

We check the four conditions in the notation of released Theorem 13.1. This step follows the release with the estimates above in place of the record estimates.

**T1, proved.** Translation of the array, half-turn with endpoint error at most one, and disjointness of counted layers imply space-time translation symmetry, reflected time reversal and independence of restrictions to intervals with disjoint interiors. Approximate each finite list by grid points, rounding shared times identically. Tightness permits the resulting vanishing perturbations. Continuity extends the independence from countable dense sets. For each fixed triple of times and pair of stations in the normalized coordinates, the maximizing intermediate point is tight by the chord bound after (B9). Therefore the discrete composition identities pass to the limit, first with the intermediate point confined to $[-R,R]$ and then as $R\to\infty$, for all rational data simultaneously. More explicitly, equality with the restricted maximum has failure probability tending to zero as $R$ grows, and the unrestricted value bounds every restricted sum from above. The estimate below extends this to all data.

**T2, proved.** Write $k_h(x,y)=h^{-1/3}M(0,h^{2/3}x;h,h^{2/3}y)$ for a limit $M$. At each fixed $h>0$ and pair $x,y$, center the discrete score at the slope of the actual chord. The velocity is $w=v+\beta T^{-1/3}(y-x+o(1))$ for $T=\lfloor Nh\rfloor$. The deterministic correction after division by $\alpha T^{1/3}$ tends to $-(y-x)^2$ since $\lambda\beta^2=2\alpha$. Equation (B9) at $f'(w)$ gives
$$
\mathbb P(|k_h(x,y)+(y-x)^2|>a)\le Ce^{-ca},\qquad a\ge1
$$
with constants independent of the prescribed $h,x,y$. Indeed all late slopes lie in a single compact neighborhood of $d$. Time translation gives the same bound at every deterministic start time.

Here is the simultaneous version, including the detail needed to extend composition. The inequality of composition for every intermediate point extends at once by continuity from rational data. Change time and space units by $h,h^{2/3}$ and height by $h^{1/3}$. A further shear of both space arguments by $bs,bt$ at times $s,t$ and addition of $2b(y-x)+b^2(t-s)$ preserve the inequality and the point estimate with correction $(y-x)^2/(t-s)$. Take $b$ to be the difference of centers of two unit intervals, reducing their product at times zero and one to $I\times I$. On $I$ use the mesh $2^{-l}$ at times $2^{-l-2}$ and $1-2^{-l-2}$, $l\ge0$. Connect each finer mesh point to its nearest parent in forward time. The $O(2^l)$ links to level $l$ all have scores at least $-C[2^{-l}+(a+l)2^{-l/3}]$ except with total probability $Ce^{-ca}$ summed over $l$, by the point bound. Include the four central links at level zero. Concatenating and taking limits gives a lower bound $-Ca$ on the square. Repeat on $[-1,0]$ and $[1,2]$. Concatenating outside the square between fixed central endpoints at $-1,2$ and using the point upper bound gives the matching upper bound. Thus the displayed estimate holds with the supremum of the absolute value over each product of two unit intervals.

For simultaneous composition one also needs uniform localization across times. For each fixed integer $R$ the discrete geodesics of all grid pairs with normalized coordinates bounded by $R$ and time gaps at least $1/R$ fit in a tight spatial interval. Indeed the infimum of normalized scores on this compact is tight by §6. Apply (B4) in the characteristic frame to one slab of length $\lceil(2R+2)N\rceil$ covering these times, with a bounded number of starting cells since $W\asymp N^{2/3}$. Its penalty excludes all paths of bounded-below score exiting a sufficiently large spatial interval. On the event of confinement to $[-L,L]$, composition at every cut equals the restricted maximum there. For every finite list of rational triples and pairs on the compact the corresponding equalities pass with this common probability lower bound by joint convergence and closedness of equality, rounding the cuts and taking maxima over grids in $[-L,L]$. Intersect over countably many lists and extend by continuity of the restricted maximum, then let $L\to\infty$. Enlarging $R$ proves simultaneous composition with attainment.

**T3, proved.** Fix $h>0$ and $m\in\mathbb R$. For $e=d+\alpha m/(\beta N^{1/3})$ use an independent stationary initial row. In the moving spatial units its centered part divided by $\alpha N^{1/3}$ converges to two-sided Brownian motion $B_2$ of variance rate two since $\beta D(d)=2\alpha^2$. Indeed hypothesis 1 gives tightness by fourth moments of increments and linear interpolation. On each finite list, (B1) gives convergence of $\mathbb E\max(u,\max_j(X_j-a_j))$ at each real $u$ for the normalized values $X_j$ at distinct nonzero sites tending to distinct nonzero positions. The right derivative in $u$ is their joint distribution function at $(u+a_j)_j$. Secants bound these derivatives and converge to the Gaussian derivative, continuous by absence of atoms. The slope correction adds $mx$ in the limit.

At finitely many terminals $j$ near $vT+\beta N^{2/3}y$, $T=\lfloor Nh\rfloor$, the stationary maxima have tight starts in normalized coordinates by (B10) at $e$ and $|v(e)-v|=O(N^{-1/3})$. On bounded intervals the maxima pass by joint convergence and independence. In the limit T2, summed on unit boxes with a sufficiently large logarithmic threshold, gives almost surely a parabolic bound with a logarithmic error at fixed $h$. Thus every output
$$
P_h(B_2+m\,\mathrm{id})(y):=\sup_x\{B_2(x)+mx+M(0,x;h,y)\}
$$
is finite and continuous by localization uniformly for $y$ in compacts, since Brownian growth is sublinear almost surely. Taking successively larger intervals proves joint convergence of the tested outputs. Their differences from the output at zero retain the input law by stationarity. At $j$ nearest $vT$ the expectation tends to
$$
\lim_N\frac{(e-d)j+T[b(e)-b(d)]}{\alpha N^{1/3}}=
\frac{h\alpha m^2}{2\beta^2\lambda}=\frac{hm^2}{4}.
$$
The centered part of this discrete output has bounded second norm after normalization by §3 at $e$ and the row bound over the additional distance $|j-c_T(e)|=O(N^{2/3})$. Uniform integrability proves the expectation assertion. Reflection in T1 gives the zero-drift assertion for the transposed kernel.

**T4, proved.** At duration $T=\lfloor Nh\rfloor$, for each $y$ in a finite set use the original weights inside $|(i-vt)/(\beta T^{2/3})-y|\le r$ and a fresh independent array outside. Use different fresh arrays for different $y$. Sections with terminal $y$ and starts in $y+[-r/2,r/2]$ so obtained have the original marginal laws and independent groups for disjoint unions of strips. In each array the two geodesics at the extreme ordered pairs of grid endpoints used by spatial interpolation bound all intervening ones, by planarity and uniqueness between lattice endpoints. Their chords lie within $r/2+o(1)$ of $y$. The chord bound after (B9) at each chord slope gives failure probability $Ce^{-cr}$ per $y$ in the limit for agreement on the whole section, testing both arrays. The constants are uniform for every fixed $r\ge1,h>0$ and finite set since their slopes eventually lie in a common neighborhood of $d$. Take a further joint limit of these finitely many sections and the field by tightness. Independence of groups passes to the limit and equality of continuous sections is closed.

## 8. Inputs, savings and scope

**Conditional application to the released theorem.** At da25e8f the stationary row and moment input is [§4, Proposition 4.1, (4.3) and §4.2](../../../../../KPZ-universality/lpp/sections/sec04.tex), using the half-turn from departure to arrival. The argument in §1 obtains the slope comparison without a prior directional limit. The variance lower bound (B2) follows by summing (4.7) with [§5, (5.1)](../../../../../KPZ-universality/lpp/sections/sec05.tex). The power comparison (B1) is [§11, Proposition 11.2, (11.4)](../../../../../KPZ-universality/lpp/sections/sec11.tex). With its stated coefficient the strict inequality also follows already from §11.2. These uses of the released proof remain conditional.

**Conditional identification.** The final invocation is §14, Theorem 14.1. The reference assumptions are recorded in [Lean/LPP/Paper.lean](../../../../Lean/LPP/Paper.lean) as DOV22 for the normalized reference and its bounds, DV26 for exponential LPP on windows and the GUE law, and DZ25 for the rational operator characterization. Evaluation at $(0,0;1,0)$ with $N=2n$ gives the diagonal conclusion since symmetry gives $d=0$. No verification of those source inputs is asserted here.

**Proved reduction.** If the row hypotheses are available independently, §§2–7 here require no pre-existing intrinsic scales, contacts or path estimates. In particular the conversion does not use the frequency of record scales, comparisons of widths across slopes, the lower bound by doubling a contact measure, or a quantitative coupling of an entire profile with Brownian motion. The stopping argument in Step 2c uses independence of time layers alone. For the shorter insertion into the released proof, retain the release through §11.3 and take its $W_T$ and $A_T\asymp\sqrt{W_T}$ from (11.3). [Equation (7.3)](../../../../../KPZ-universality/lpp/sections/sec07.tex) supplies (B4) at the characteristic speed, and Proposition 7.1 supplies lower trials at two separated starts since every height satisfies (6.8) by (11.3) and the bounded dyadic ratios (5.4). In that version (6.22) gives $W_T=o(T)$. Choose displacements nearest $vT$ and $vT+W_T$, and use the trial at the first to truncate both maxima in Step 4a. Their negative scores in height units have bounded moments of all orders by Proposition 7.1, sufficient in Step 4a with a stretched exponential in $L$ of possibly smaller exponent. Increase the logarithmic power in $L$ if needed. The required uniform divergence follows from (4.1). Then §4 here works with $j$ nearest $vT$ and with these trials in place of $I$. This replaces §§11.4–12. The released spatial estimates may then be used directly, or §6 here gives a moment argument for space and time jointly.

**Scope.** The family hypothesis in (B6) requires only separate row tests at neighboring slopes with common constants. The Hölder modulus of the variance coefficient follows from §1. It does not require a joint Brownian approximation. For a single slope, (B6) at nonzero $z$ is unavailable. The one-slope covariance argument in the unified draft, lines 1248–1576, assumes more information on the kernels and gives a different implication. The released proof of (B1) itself uses the earlier geometric work. This proposal removes those dependencies only downstream of independently established row estimates. A proof of (B1) directly from the weight law without the earlier geometry would shorten the full proof further and is not supplied here.

