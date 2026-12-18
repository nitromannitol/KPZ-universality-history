# Time layers from the first stationary estimate

Write $[i,t]=(i,t-i)$, and use steps zero and one in the station $i$. Assume Condition B of the [release at da25e8f](../../../../../KPZ-universality/lpp/sections/sec01.tex), with i.i.d. weights of support $[0,1]$, log-concave distribution function $F$ and density in $L^{1+\eta}$ for some $\eta>0$. Let $L_{s,t}(i,j)$ maximize the sum on arrival, counting layers $(s,t]$. Write $f(v)=g(v,1-v)$ for the homogeneous mean shape, $b(d)=\max_{[0,1]}(f(v)-dv)$, $p=d+b(d)$ and $\psi_d(v)=b(d)+dv-f(v)$. A **contact** is a zero of $\psi_d$. At fixed $d$ use
$$
 K_{s,t}(i,j)=L_{s,t}(i,j)-d(j-i)-b(d)(t-s),\qquad K_h(y)=K_{0,h}(0,y).
$$
The empty score is zero and an impossible score is $-\infty$. The centered score of an individual path is $R(\pi)$. Set $a_h(y)=-\mathbb E K_h(y)$ and choose $c_h$ leftmost minimizing $\mathbb E K_h(y)^-$ over $0\le y\le h$. For integers $T\ge1$ use
$$
 A_T=1+\max_{0\le h\le T}\mathbb E K_h(c_h)^-,\qquad
 I_T=\{0\le y\le T:a_T(y)\le MA_T\},\qquad W_T=\# I_T
$$
with integer displacements and one sufficiently large fixed $M$.

## Theorem, conditional on two preliminary inputs

Assume the finite affine launch moment estimate in the proof of released [Lemma 3.1, line 191](../../../../../KPZ-universality/lpp/sections/sec03.tex#L191) and the insertion inequality [C24, eq:insertion-variance](../../../../unified/kpz-unified-short.tex#L3874-L4129) under its stated hypotheses. Uniformly for $d$ in each compact interval there exist $c,C>0$ and $0<\kappa<1/4$ such that for all integers $1\le h\le T$,
$$
 A_T^2\asymp W_T,\qquad W_T\ge c\sqrt T,\qquad
 c(T/h)^\kappa\le W_T/W_h\le C(T/h)^{1-\kappa}.
 \tag{LC1}
$$
The function $f$ is locally $C^{1,1/2}$ in $(0,1)$. Every $d$ has a unique contact $v(d)$, locally Hölder with exponent $\kappa$. At each fixed $d$, almost surely the departure Busemann limits exist simultaneously for every lattice pair and every sequence tending in direction to this contact. The fields have the means, recovery and moment bounds of released Proposition 4.1. The layer kernels satisfy Proposition 7.1, (7.8) and (11.9)–(11.10) with these scales.

All constants may depend on the law and on a fixed larger compact interval. We use standard probability results including Prékopa's marginalization theorem. The conditional conclusions involve no stationary Brownian estimate, translation identity for the stationary limit, or log-loss variance estimate. The two source inputs are from working manuscripts. The remaining uses of the release below refer to applications or to arguments supplied here.

The proof takes the stopping argument of [round 1, §2](../../round-01/b/proposal.md) and the fixed-endpoint low event from the [common polymer proof](../../../../unified/kpz-unified-short.tex#L11429-L11455). One low event suffices both before and after insertion. Before insertion we apply it only at a maximum of $A_T^2/W_T$ over shorter times. After insertion it holds at every time, and the [projection and two tangents](../../synthesis/01-scales.md) give both exponents. Comparing stationary paths to one preferred geodesic removes the preliminary bound on the mean cost of displaced endpoints.

## 1. Stationary differences before shape regularity

**Shape, proved.** Superadditivity along multiples gives the homogeneous concave rational shape and bounds every point mean by its shape. On the simplex it lies between $m_0=\mathbb E\omega$ and one. It is continuous in the interior by concavity, and at the endpoints by the upper bound $m_0+\sqrt{[-v\log v-(1-v)\log(1-v)]/2}$ from the binomial count and Hoeffding's exponential estimate. The two boundary paths to $(n,1)$ give independent sums of $n$ weights after the common endpoint is removed. Their expected absolute difference is at least $c\sqrt n$ for large $n$ by the central limit theorem. Thus $g(n,1)\ge(n+1)m_0+c\sqrt n$ and likewise at $(1,n)$. Both $p,b(d)$ exceed $m_0$ by a uniform margin on compact label intervals and all contacts stay in a compact interior interval. Also $b(d)=\sup_{z\ge0}(g(z,1)-pz)$ by homogeneity. Resampling one counted layer changes a passage value by at most one. Bounded differences and summability give almost sure shape convergence on all rational rays from every site. Rounding the two nonnegative displacement coordinates up and down to multiples of $\lfloor n/K\rfloor$ for length $n$ sandwiches values by monotonicity between finitely many rays at fixed $K$. Letting $K$ increase proves uniform convergence on the simplex, also in mean by boundedness.

**From one spatial estimate to every displacement, proved given the launch estimate.** The only use of a horizontal cut is the following construction. In the same coordinates start with $H_i(i)=p i$ and iterate
$$
 H_i(t)=\omega_{[i,t]}+\max\{H_i(t-1),H_{i-1}(t-1)\}\qquad(t-i>0).
$$
Equivalently take the maximum over starts $[j,j]$ below the target with first step vertical. At each fixed depth $r=t-i$ the maximum exists, since for horizontal displacement $l$ the polynomial path count at fixed $r$ and the gap $p-m_0>0$ give summable probabilities of beating the vertical trial as $l\to\infty$. This is the unshifted affine launch of Lemma 3.1. Its imported estimate for
$B_l=H_{i-l}(t-l)-H_i(t)+pl$ is
$$
 \mathbb E e^{\theta B_l/(p+1)}\le e^{2l\theta^2}\qquad (l\ge1,\ |\theta|\le1/2)
 \tag{LC2}
$$
at every depth. The subtraction of the deterministic shift in the release leaves this centered difference unchanged.

Fix a vertical displacement $k\ge1$, and by horizontal translation take the starting station zero. At depth $r\ge1$ we have
$$
 H_0(r+k)-H_0(r)=
 \max_{l\ge0}\{B_l+L_{r-l,r+k}(-l,0)-pl\}.
$$
Here both cuts have depth at least one, so horizontal steps at the lower depth may be allowed by the recursion. Take $B_l$ here at $(i,t)=(0,r)$, with $B_0=0$. For $l>Dk$ with $D$ sufficiently large, the path count $\binom{k+l}k\le \exp(\epsilon l)$ with $\epsilon$ arbitrarily small as $D$ increases. For $a=(p-m_0)/4$, Hoeffding and this count give $\mathbb P(L_{r-l,r+k}(-l,0)-pl>-al)\le Ce^{-cl}$. The same bound holds for $\mathbb P(B_l>al)$ by (LC2). Each full summand is at most $k+l$ since heights increase along horizontal steps. The trial $l=0$ is nonnegative. The truncation to $l\le Dk$ therefore costs at most $Cu$ in $L^u$, $u\ge1$, by summing the resulting exponential tail.

Replace the input on this truncated interval by its affine mean difference. By (LC2) a horizontal centered difference of length $l$ has norm at most $Cu\sqrt l$. The same holds for the maximum up to $l$, by embedding in a dyadic interval of length below $2l$ and summing the norms of the largest increments at subdivision depth $j$, at most $Cu\sqrt l\,2^{-j(1/2-1/u)}$ for $u\ge4$. Use order four below four. Thus the replacement costs $Cu\sqrt k$. The new maximum has centered norm at most $C\sqrt{uk}$ by bounded differences in at most $(D+1)k+1$ independent time layers. Its mean $m_k$ is independent of $r$, and $m_k/k\to b(d)$ by uniform shape convergence and the support formula above, taking $D$ large enough to contain all maximizing ratios. Consequently
$$
 \|H_0(r+k)-H_0(r)-m_k\|_u\le Cu\sqrt k .
$$

Translate the depth origin to an independent uniform depth among $1,\ldots,N$, extend by the affine launch at negative depths, pin at the new origin and take a joint subsequential weak limit with the array. Tightness follows by the bounds for unit increments in the countable product. Horizontal stationarity and telescoping of depth averages give joint translation invariance of differences. The recursion passes by continuity. For each fixed pair the moment bounds pass by truncation. When a site would be at depth less than one before shifting, omit those finitely many translates, of total mass tending to zero. The horizontal mean is $p$ by uniform integrability. If the vertical mean is $b_*$, then $|kb_*-m_k|\le C\sqrt k$ for every $k$, hence $b_*=b(d)$. Each layer of differences is independent of strictly later weights by the finite construction and passage to the limit on finite sets. Splitting a same-layer displacement into one horizontal and one reversed vertical displacement, and repeating the dyadic estimate, gives
$$
 \left\|\max_{|i|\le l}|H_i(t)-H_0(t)-di|\right\|_u\le Cu\sqrt l .
 \tag{LC3}
$$
These estimates also give sublinear error about the plane simultaneously over every backward cone at every lattice site by a union bound and summability. Reversing both axes gives an additive departure field $C(x,y)=H(-x)-H(-y)$ in the reversed weights, where $H([i,t])=H_i(t)$. Its increments dominate departure sums, with equality along paths taking recovering edges. Shape convergence forces every accumulation direction of every such path to be a contact.

## 2. A bound uniform over all time intervals

**Elementary bounds, proved.** Let $U_h(i)$ and $V_h(j)$ denote the maxima of $K$ from a fixed start and to a fixed terminal respectively, with the opposite end free. Both means are nonpositive. Indeed concatenate independent slabs moving to the maximizing endpoint of the last slab, forward for $U$ and backward for $V$. The mean free maximum is superadditive and has rate zero by uniform shape convergence, using a half-turn for $V$ with endpoint error at most one. Hence for every $h\le T$ the positive parts have means at most $A=A_T$ by testing $c_h$. Concatenation of prescribed displacements gives $A_{T+S}\le A_T+A_S$. Switching paths whose endpoint orders are reversed proves increasing differences of the kernel. With starts $0,1$ and ends $y,y+1$, expectation proves convexity of $a_h$. Write **preferred displacement** for $c_h$ and **preferred path** for a maximizing path at that displacement. Hence $I_T$ is an interval.

Each feasible $K_h(y)$ for $h>0$ has a continuous log-concave distribution function. Indeed write each weight as $F^{-1}(e^z)$ in independent variables of density $e^z$ on the negative half-line. The inverse is increasing convex. The epigraph of the maximum is convex, so Prékopa applies, and the common terminal weight excludes atoms. For $X=K_h(y)$ with $\mathbb EX^+\le A$, $u\ge0$ and $\mathbb P(X\ge-u)\ge r>0$, the log distribution function has secant slope from $-u$ to $2A/r$ at least $r/(2u+4A/r)$ if finite. Integrating towards the left gives
$$
 \mathbb EX^-\le C(u/r+A/r^2).
 \tag{LC4}
$$
In particular if $\mathbb E|X|\le B$ then $\mathbb P(X<-zB)\le Ce^{-cz}$ by taking $u=2B$, $A=B$, $r=1/2$.

Write $W=W_T$ and $q=c_T/T$. Sums of at most three preferred displacements of combined duration $T$ belong to $I_T$, since their negative costs add to at most $3A$. Comparing two sums with a common remainder gives $|c_{r+s}-c_r-c_s|\le W$ for $r+s\le T$. On residues modulo $T$, $c_r-qr$ is additive to error $2W$ since a wrap splits at $T$. Averaging over the second residue gives $|c_r-qr|\le2W$.

**Path bound, proved.** In a deterministic interval of $T$ steps and a deterministic interval of width $W$ in $i-qt$, with $\operatorname{diam}_q$ denoting diameter in this coordinate,
$$
 \mathbb P\left(\sup_\pi\{R(\pi)/A+c\,\operatorname{diam}_q(\pi)/W\}>z\right)
 \le Ce^{-cz}\quad(z\ge1),
 \tag{LC5}
$$
where the supremum runs over all segments in the time interval having either endpoint in the spatial interval.

For $W$ consecutive starts on the first cut the probability of some $U_T(i)>zA$ is at most $8/z$ for $z\ge8(M+1)$. Prepend a slab of length $T$ from a fixed start whose translate of $I_T$ covers these starts. Conditional on the best start the incoming score has negative part of mean at most $(M+1)A$. Markov's inequality gives probability at least $1/2$ to lose at most $2(M+1)A$, and $\mathbb EU_{2T}^+\le2A$.

Fix a cell of width $DW$ in $i-qt$ and write $H=\epsilon DM$, with $D$ a large integer. Test for a segment starting in this cell at some time with either score at least $HA$, or absolute moving displacement at least $DW$ and score at least $-HA$. We claim that its probability can be made at most $10^{-12}$ by fixing $\epsilon$ small, then $D$ large, then $M$ large.

Stop at the earliest end of such a segment and append the preferred displacement for the remaining duration. This loses at most $2A$ with conditional probability at least $1/2$ and changes the moving displacement by at most $2W$. For this relaxed test ending at the last cut, stop backward at the latest possible start and prepend the preferred displacement for the missing duration. The layers up to and including the selected start are fresh by the arrival convention. Thus at a factor four in probability it suffices to test full paths, enlarging the starting cell by $2W$ on either side and relaxing both thresholds by $4A$ and $4W$.

The probability of some free score exceeding $HA/2$ there is at most $CD/H$ once $\epsilon D$ is large. In the right displacement test round the start $i$ up to a grid point $i'$ of mesh $\lfloor DW/8\rfloor$. All the boundedly many preferred grid scores are at least $-HA$ except with probability $C/H$. A terminal $j$ in this test satisfies $j\ge i'+c_T+DW/2$. Switch with the preferred path from $i'$ and subtract the free bound from $i$. This gives $K_{0,T}(i',j)\ge-4HA$.

For each grid start put $y=c_T+\lfloor DW/2\rfloor$, discarding $y>T$. Let $r$ be the probability of a score at least $-4HA$ from $i'$ to some end at or beyond $i'+y$. The preferred path ending at $i'+y$ scores at least $-2A$ with probability at least $1/2$. Association of increasing events gives intersection probability at least $r/2$. For $r>0$ exclude a free score above $4A/r$ from this second start, costing probability at most $r/4$. Switching now gives $\mathbb P(K_T(y)\ge-(4H+2+4/r)A)\ge r/4$. By (LC4), $a_T(y)\le C(H/r+1/r^2)A$. Convexity from $c_T$ through the first index outside $I_T$ gives $a_T(y)\ge cDMA$. Hence $r\le C(\epsilon+(DM)^{-1/2})$. The same estimate holds for left displacement by rounding down and using $c_T-\lfloor DW/2\rfloor$. This proves the claim with absolute comparison constants. Require also that $H$ exceed the absolute centered step bound.

Cut a path whenever its score since the last cut first reaches $HA$ or its absolute moving displacement first reaches $DW$. A completed piece scores at most $2HA$, and scores below $-HA$ unless it realizes the preceding test. The final incomplete piece scores at most $HA$. For $l$ completed pieces there are at most $2\cdot5^l$ lists of their starting cells, using a partition into cells of width $DW$. For a fixed list the probability of $m$ specified tests in order with disjoint counted layers is at most $10^{-12m}$. Stop at the earliest end of the first possible test in its specified cell. Subsequent tests must still be possible afterwards, and each uses fresh layers in a subinterval of the original interval. Iteration gives the bound.

Thus the event that at least $l/4$ tests succeed for some path costs at most $2\cdot10^l10^{-3l}$. Otherwise its score is at most $(1-l/4)HA$. Its diameter is at most $2(l+1)(DW+1)$. Taking $c\le H/[16(D+1)]$ makes the expression in (LC5) at most $2H$ off this event and at most $4H(l+1)$ on it. Summing proves the estimate from a starting window. A half-turn exchanges the two ends, changing the score by at most one, and proves the terminal estimate.

**Change to the true velocity, proved.** Write $\ell_d(s)=|\{x\in[0,1]:\psi_d(x)\le s\}|$. Then
$$
 |Tx-c_T|\le CW(1+T\psi_d(x)/A),\qquad W\asymp T\ell_d(A/T).
 \tag{LC6}
$$
At times $rT$ partition stations into cells of width $W$ translated by $rc_T$. For the maximum score $Y_{ij}$ between cells $i,j$ of consecutive cuts, (LC5) gives $\mathbb E e^{\theta Y_{ij}/A}\le C e^{-2\delta|i-j|}$ for small fixed $\theta,\delta>0$. Over $m$ independent slabs sum the products over cell sequences starting in the cell of zero and ending in the cell of $y$. Keeping half the decay for the net displacement and summing the rest gives
$\mathbb E e^{\theta K_{mT}(y)/A}\le C^m e^{-\delta|y-mc_T|/W}$ after adjusting $C$. Jensen with $y=\lfloor mTx\rfloor$ and the mean shape limit prove the displacement bound. This gives $T\ell_d(A/T)\le CW$. Conversely $a_T(y)\ge T\psi_d(y/T)$ and convexity gives $\ell_d(Ms)\le M\ell_d(s)$ by dilation towards a contact. The extra lattice unit is absorbed by $T\ell_d(A/T)\ge c$ from $A\ge1$ and local Lipschitz continuity near contacts. Since $|vT-c_T|\le CW$ for every contact $v$, (LC5) holds also in $i-vt$ by a bounded cover and a bounded change of normalized diameter.

## 3. The low event and both scale inequalities

**Low connections, proved.** Fix $a>0$. Suppose $A=A_T$ is large and
$$
 W_h/W_T\ge a(A_h/A_T)^2\qquad(1\le h\le T).
 \tag{LC7}
$$
There is a deterministic $b_T\in[1,T]$ such that on every time interval of $b_T$ steps and for each prescribed pair of station intervals of lengths at most $RW_T$, $R\ge1$, all connections between them score at most $-A/8$ with probability at least $\exp(-C_a(1+R)^2)$.

Let $t$ attain the maximum defining $A_T$. Every feasible $K_t(y)$ has negative part of mean at least $A-1$, positive part of mean at most $A$, and probability at least $1/16$ of being below $-A/4$ for $A\ge2$. Indeed zero probability already contradicts the mean bound. If the last probability were positive and smaller, the secant to $2A$ of its log distribution function would have slope at least $\log(8)/(9A/4)$. Integration gives mean negative part at most $A/4+9A/(64\log 8)<A/2$.

Choose the first integer $u$ with $A_u\ge\epsilon A$. By subadditivity $A_u\le2\epsilon A$ for large $A$ and $t>4u$ for $\epsilon<1/8$, since otherwise $A\le4A_u$. On the middle $b_T=t-2u$ steps select the best connection between two intervals of $W_u$ sites. Fix the outer endpoints so that displacements to and from these intervals belong to $I_u$. The conditional mean loss attaching both ends is at most $2(M+1)A_u$. Choose $\epsilon$ with $32(M+1)\epsilon<1/32$. For a feasible middle connection the outer endpoints communicate. If the best score exceeds $-A/8$ then the full score exceeds $-A/4$ unless the loss exceeds $A/8$, which has probability below $1/32$ by Markov. This gives probability at least $1/32$ for the asserted upper bound on the middle scores, including the case of no connection. Cover the two windows using $W_u\ge a\epsilon^2 W_T$ and intersect the decreasing events by positive association.

~~~
       fixed terminal                  translated terminal
              *                               *
             / \                             / \
            [---]   upper interval           /   \
            |   |   middle layers           |   |
            [---]   lower interval          |   |
             \ /
              *
          fixed start
~~~

The first diagram shows the two attachments used to test the best middle connection. The second indicates a disjoint tube for a translate of the terminal in the argument below.

**Upper bound on $A$, proved given (LC2).** Suppose $A_T^2/W_T$ is unbounded. At each selected slope replace $T$ by a maximizing index up to $T$ for this ratio. Then (LC7) holds with $a=1$ and along the sequence $\sqrt W=o(A)$. On an interval of $h=b_T$ layers let $V=V_h(j)$ for a fixed terminal $j$. Let $J$ be the stationary value pinned at $i_0=j-c_h$,
$$
 J=H_j(h)-H_{i_0}(0)-dc_h-hb(d)
 =\max_i\{K_{0,h}(i,j)+Z_i-Z_{i_0}\},\qquad
 Z_i=H_i(0)-H_0(0)-di .
$$
Use $h$ layers of the $T$-interval and the line of speed $q=c_T/T$ through $j$. The preferred trial has exponential lower tail in units $A$ by (LC4). By (LC3), for each fixed $\delta>0$,
$$
 \mathbb P\left(\sup_i\left\{|Z_i-Z_{i_0}|/A-\delta |i-i_0|/W\right\}>z\right)
 \le C_\delta e^{-c_\delta\sqrt z},\qquad z\ge1 .
$$
Indeed on doubled shells of radii $lW$ the tail is bounded by $C e^{-c(z+\delta l)/\sqrt l}$ for $l=1,2,4,\ldots$, with $C e^{-cz}$ in the center, since $\sqrt W\le A$. Taking $\delta$ smaller than half the diameter coefficient of (LC5) and using $|qh-c_h|\le2W$ gives $\|J\|_2+\|V\|_2\le CA$. All maximizing paths stay in the tube of radius $LW$ about the line except with probability $Ce^{-c\sqrt L}$, and $Ce^{-cL}$ for $V$ alone.

By the low connection estimate at a sufficiently large fixed $R$ all paths to $j$ starting within $RW/2$ of this line score at most $-A/8$ with probability bounded below. Paths starting farther away obey this bound with probability at least $1/2$ by (LC5). Both events decrease, so $\mathbb P(V\le-A/8)\ge c_0>0$.

On the localization event the two maxima differ by at most the profile oscillation over radius $(L+2)W$, of mean $O_L(\sqrt W)$. Cauchy–Schwarz on its complement, then taking the sequence limit before $L\to\infty$, gives $\mathbb E|V-J|=o(A)$. Since $\mathbb EJ=0$ and $\mathbb EV^-\ge c_0 A/8$, the second moment bound gives $\mathbb P(V>0)\ge c_1>0$ eventually. Translate the terminal by $\lceil 3LW\rceil+1$. The two values restricted to their tubes are independent copies and each agrees with the corresponding free value except with probability $Ce^{-cL}$. Choose $L$ large enough so the unrestricted values differ by at least $A/8$ with probability at least $c_0 c_1/4$. But the two stationary values differ in first norm by $O_L(\sqrt W)$ by (LC3) on the two cuts. This contradicts the approximation to $V$.

**Width and shape, proved given (LC2).** In fact $T\le CA^2W$. For $V=V_T(0)$ the preferred trial and (LC5) give $\|V\|_2\le CA$ and confine its maximizing path to a deterministic tube of radius $CW$ with probability at least $3/4$. Let $S$ sum the centered weights in the tube. Choose $\delta>0$ so $4\mathbb P(\omega>1-2\delta)^{1/2}<1$. With exponentially small failure every path to the terminal has at least $T/2$ counted sites of weight at most $1-2\delta$, by the union bound over $2^T$ paths and $2^T$ subsets. In the two-copy formula for covariance with a site weight, the product of differences is nonnegative and at least $\delta^2$ if this low site is visited by the actual optimum and the fresh draw exceeds $1-\delta$. Summing gives $cT\le\operatorname{Cov}(V,S)\le CA\sqrt{TW}$ for large $T$.

Hence $W\ge c\sqrt T$ and $W^3\ge cTA^2$ by the upper bound on $A$. With $s_T=A_T/T$ we have $\ell_d(s_T)\ge c s_T^{2/3}$ by (LC6). The first dyadic $T$ with $s_T\le s$ exists since $A_T\le C\sqrt T$ and gives $s_T>s/2$ at small $s$ by monotonicity of $A_T$. Thus $\ell_d(s)\ge c s^{2/3}$. For supports at $x\le y$ in a compact interior interval with slope difference $u>0$, their middle slope has $\ell(s)\le y-x+4s/u$ by the two tangents. The slopes stay bounded by compactness. At $x=y$ this excludes distinct slopes. At nearby distinct points choose $c s^{2/3}=2(y-x)$ to get $u\le C\sqrt{y-x}$.

**Directional limits and the reverse scale bound, proved given the two inputs.** For fixed $d$ realize the stationary fields also at $d\pm1/n$, $n\ge1$, on the same weights by conditional sampling. Contact intervals at distinct slopes are strictly ordered in reverse order, since concavity orders them and differentiability excludes equality. For $y=x+e_1$ the departure difference $L(x,z)-L(y,z)$ decreases in terminal station on a common distant layer by switching. At a target reached by a recovering path from $x$ it dominates the field difference, and at one from $y$ it is bounded above by the field difference. Thus the paths from $x$ at $d-1/n$ and from $y$ at $d+1/n$ give a bracket on a neighborhood of the entire middle contact interval on all sufficiently late layers. The same bracket contains the middle field difference by testing its two recovering paths. For $y=x+e_2$ the monotonicity reverses and the two slopes exchange roles. The nonnegative bracket widths have means tending to zero by continuity of $p,b$. Their infimum is zero almost surely, simultaneously over countably many edges. Telescoping gives the asserted limits even before uniqueness of the contact. The event of vanishing oscillation as the target layer tends to infinity and distance to the interval tends to zero uses countably many targets. A fixed sequence gives the weight-measurable version.

Differentiability of the homogeneous shape follows from that of $f$, with gradient $(p,b(d))$ at each contact. These are the hypotheses of C24. The preceding low-site count also gives $vp+(1-v)b=f(v)\le1-\delta$ at every contact. Thus C24 gives $\mathbb EZ_l^2\ge c(l-1)$ with $c\ge\mathbb E(\omega-1+\delta)_+^2>0$. By (LC3) and fourth-moment interpolation, $\mathbb E(Z_l)^+\ge c'\sqrt l$ for $l\ge2$. Take two trials to a common terminal with the extreme displacements in $I_T$ and pin the initial row at one trial. Their stationary maximum has mean at most zero. Subtracting the two negative parts bounds this mean below by $\mathbb E(Z_{W-1})^+-2(M+1)A$. This proves $W\le CA^2$. In particular (LC7) now holds at every height with one $a>0$, and $A_T\ge cT^{1/4}$.

## 4. The two exponents

**Quantitative low scores, proved given the preceding estimates.** For $T\ge h$ write $X=W_T/W_h$ and $r=T/h$. Monotonicity of $A$ gives $X\ge c$. By (LC6) and dilation,
$$
 X\le Cr\max(1,A_T/(rA_h))\le C(r+\sqrt X),\qquad X\le C'r.
 \tag{LC8}
$$
For $R\ge2$, $T\ge CR^4$, a deterministic start interval of length at most $RW_T$ and duration $t\in[T/R,T]$, the probability that all paths from that interval score at most $-RA_T$ is at least
$$
 \exp(-CR^{13}).
 \tag{LC9}
$$
Use (LC5) in the contact frame. With probability at least $1/2$ every path from the interval leaving a wider moving window of radius $C_1 RW_T$ scores at most $-RA_T$, by a cover of $O(R)$ cells. With probability at least $1/2$ every segment starting in this wider window scores at most $C_2RA_T$ by the same bound. Both constants are fixed before the next choice.

Take $m=\lfloor T/(K R^4)\rfloor$ with $K$ a large fixed integer and increase the height threshold so the low connection estimate at $m$ applies. Require it across $B=\lfloor T/(Rm)\rfloor$ successive blocks of duration $b_m\le m$ between the wider windows. These fit since $Bb_m\le T/R\le t$, and $cKR^3\le B\le CKR^3$. The joint probability, including the first two conditions, is at least $\tfrac14\exp(-CB(1+RW_T/W_m)^2)$ by association. By (LC8) the width ratio is at most $CKR^4$, and $A_m/A_T\ge c/(\sqrt K R^2)$. Confined paths score at most $C_2RA_T-BA_m/8$ after adding the remainder. Choosing $K$ large proves (LC9), which includes released (7.8) after doubling $R$.

**Lower exponent, proved.** Suppose $W_T\le2W_h$. Put $Y=U_T(0)/A_T$, so $\mathbb EY\ge-1$ and $\mathbb EY^2\le C$ by (LC4) and (LC5). Partition the first $\lfloor T/h\rfloor h$ steps into slabs of length $h$. On slab $i$ let $E_i$ require all paths starting within $R W_T$ of the line of contact velocity through zero to score at most $-FA_h$. For fixed $R,F$ their probabilities have a common positive lower bound for large $h$ by (LC9) at radius $\max(4R+2,F,2)$. These events are independent.

Let $Z$ be the positive part of the penalized supremum in (LC5) at time scale $T$ from the central cell and $Z_R$ the maximum of zero and the scores in units $A_T$ of segments starting in the wider window. These increasing variables have means at most $C$ and $C\log(2+R)$ by covering. Paths exiting the window pay the diameter penalty. The remaining paths pay the loss on the $h$-slab, with $A_h/A_T\ge c$ by $W_T\le2W_h$. Thus on $E_i$,
$$
 Y\le Z+2Z_R-\min(cR,c'F).
$$
Conditioning on $E_i$ can only decrease the two means by association. Choose $R$ large and then $F$ large so $\mathbb E[Y\mid E_i]\le-2$. Projecting onto the orthogonal centered indicators gives
$$
 C\ge\operatorname{Var}Y\ge
 \sum_i\frac{\operatorname{Cov}(Y,\mathbf1_{E_i})^2}{\operatorname{Var}(\mathbf1_{E_i})}
 \ge\sum_i\mathbb P(E_i).
$$
Consequently $T/h$ is bounded, also for bounded $h$ since $W_T\ge c\sqrt T$. For an integer $B$ larger than this bound, $W_{Bh}>2W_h$. Iteration with (LC8) on the last factor gives lower exponent $\log_B 2$.

**Upper exponent, proved.** Write $A=A_T$, $W=W_T$, $s=A/T$. We show
$$
 \psi_d(x)\le 2s\quad\Longrightarrow\quad |f'(x)-d|\le C A/W
 \tag{LC10}
$$
for large $T$. These sublevels stay in a compact interior interval and the derivatives approach $d$ uniformly on them by compactness and differentiability. Let $e=(d+f'(x))/2$, $\delta=|e-d|$ and $z$ a contact of $e$. For $\delta>0$ this contact lies between a contact of $d$ and $x$. The tangents at $z$ and $x$ give
$$
 \psi_d(z)+\delta|x-z|\le2s,\qquad
 \psi_e(y)\ge\delta|y-z|-6s.
$$
For the second bound use $\psi_d\ge0$ opposite $x$ and the tangent of slope $2(d-e)$ at $x$ on its side, subtracting the tangent at $z$. Put $V=A_T(e)$. By (LC6), $V^2\le C(V+6A)/\delta$. If $\delta W/A$ diverges then $V=o(A)$. At $y=c_T(e)/T$ we have $T\psi_e(y)\le V$ and the score at label $e$ has first norm at most $2V$. Changing back to $d$ loses at most $T(\psi_d(z)+\delta |y-z|)\le V+8A$. This contradicts (LC9) at $R=10$ for one start.

Both ends of $\{\psi_d\le s\}$ must travel at least $cW/T$ as the level doubles by (LC10). Hence $\ell_d(2s)\ge(1+c_0)\ell_d(s)$ by (LC6). Choose a fixed integer $B'$ such that $s_{B'h}\le s_h/2$ by (LC8) and $A^2\asymp W$. Multiply the gains for lengths $\ell_d$ along powers of $B'$, using (LC6) only at the two ends. With (LC8) on the remaining factor this gives upper exponent $1-\log_{B'}(1+c_0)$ for widths. Small heights change only the constants. Take $\kappa$ to be half the minimum of $1/4,\log_B 2,\log_{B'}(1+c_0)$.

In particular $\ell_d(s_T)\le CT^{-\kappa}$, so each contact is unique. At the first dyadic height with $s_T\le s$, we have $s_T>s/2$ and $T\ge1/s$. Thus $\ell_d(s)\le C s^\kappa$. The two support inequalities give $\psi_d(v(e))\le |e-d|\,|v(e)-v(d)|$, proving the stated Hölder estimate. They also squeeze $b'(d)$ to $-v(d)$.

**Changing the slope, proved.** Put $\Delta=A/W$ and $R_T=W/T$. For $|e-d|\le\epsilon\Delta$ the same support inequality and (LC6) give $|v(e)-v(d)|\le C R_T$, absorbing the distance term for small fixed $\epsilon$. The affine difference of the two losses vanishes between the contacts, so $|\psi_e-\psi_d|\le C\epsilon(s+\psi_d)$ by (LC6). Thus $\ell_e(s)\asymp\ell_d(s)$ by dilation. For $Y=A_T(e)/A$, (LC6) gives
$$
 Y^2\asymp\ell_e(Ys)/\ell_e(s)\in[\min(1,Y),\max(1,Y)],
$$
so $Y\asymp1$. This extends to $|e-d|\le L\Delta$ for each fixed $L$, applying the small comparison at $\lfloor T/K\rfloor$ where $\Delta/\Delta_{\lfloor T/K\rfloor}\le CK^{-\kappa/2}$ by (LC1), and returning via (LC1). Constants may depend on $L$.

By (LC10) the velocity interval of radius $2aR_T$ about $v(d)$ lies in the sublevel $\{\psi_d\le A/T\}$ for small fixed $a>0$. For the two signs prescribe
$$
 v_l=v(d)+\sigma a R_T(1+2^{-\epsilon l}),\qquad
 e_l=f'(v_l),\qquad \epsilon=\kappa/8,\quad l\ge1 .
$$
Then $|e_l-d|\le C\Delta$ and $W_T(e_l)\asymp W$. The signed speed gaps decrease by $a(1-2^{-\epsilon})2^{-\epsilon l}R_T$, and $W_{2^lT}(e_l)/(2^lT)\le C2^{-\kappa l}R_T$. These are (6.27)–(6.28). Also $v(d-u/\sqrt W)-v(d+u/\sqrt W)\asymp W/T$ uniformly on compact $u$-intervals in $(0,\infty)$. The upper bound just follows from slope comparison. For the lower bound prescribe both signs at height $KT$ with $K$ large, so $C\Delta_{KT}\le u/\sqrt W$ by (LC1), and use monotonicity. This gives the velocity comparison in (11.7) and all of (11.8). The equivalent row expression in (11.7) follows since $p'(d)=1-v(d)$ and the derivative of $v/(1-v)$ are bounded above and away from zero on the compact intervals.

## 5. Uniform spatial estimates without a mean-cost lemma

**Changing time, proved given the preceding estimates.** In an interval of $T$ steps put $x=(i-vt-c_*)/W$ for a fixed intercept, and $a=\operatorname{diam}_v(\pi)/W$. For each dyadic $u\le T$ cover segments of duration $h\in[u,2u)$ by $O(T/u)$ intervals of length $3u$. Divide each strip $l\le x<l+1$ into $O(T/u)$ cells of width at most $W_{3u}$ by (LC8). Apply (LC5) at threshold $Cz\log((2+|l|)^2 T/u)$, $z\ge1$. For $C$ large the sum of failure probabilities over the cells, $l$ and dyadic $u$ is at most $C'e^{-c'z}$, since the exponent may be taken $5z$ against the counting factor $(T/u)^2$. By (LC1), $A_{3u}/A\le C(u/T)^{\kappa/2}$ and $(A_{3u}/A)(W/W_{3u})\ge c(T/u)^{\kappa/2}$. Absorb $\log(T/u)$ in the first power to obtain, for either endpoint and simultaneously for all segments,
$$
 R(\pi)/A\le X(h/T)^{\kappa/4}\log(2+|x|)-c(T/h)^{\kappa/4}a,
 \qquad \mathbb P(X>z)\le Ce^{-cz}.
 \tag{LC11}
$$
The comparison for $J$ in §3 now holds for $h=T$ at all slopes with $\sqrt W\le CA$. Thus every stationary path from a prescribed terminal traced back $T$ steps remains within $zW$ of its characteristic except with probability $Ce^{-c\sqrt z}$. The centered height difference to the nearest characteristic start has the same tail in units $A$, since moving the pin from $c_T$ to the nearest contact displacement costs a spatial increment of length at most $CW$ by (LC6). These give (6.6) and (11.10) in layers.

**A path on either side, proved.** Fix $R\ge2$, $P=\lceil 10/\kappa\rceil$ and $T\ge CR^P$. All pairs at distance at least $T/R$ in time and in $|x|\le R$ communicate since $R^2W/T\le CR^2 T^{-\kappa}$ and contacts stay away from the endpoints. Choose $U=\lfloor T/(C_0R)^{3/\kappa}\rfloor$, $N=T/U$, and prescribe velocities $v'=v\pm q$ with $q=a_0 W_U/U$ at $U$ for the small fixed $a_0$ allowed in §4. For either label $e=f'(v')$,
$$
 qT\ge cN^\kappa\max(W,W_{2T}(e)),\qquad
 qT/W+|e-d|W/A+A_T(e)/A\le CN .
$$
Indeed $W_U(e)\asymp W_U$, $|e-d|\le C A_U/W_U$ and (LC1) applies at both slopes. Choose $C_0$ so $qT\ge 100R^2\max(W,W_{2T}(e))$, then the threshold constant in $T$ sufficiently large.

Write $Z'(i,t)=(H_i^e(t)-ei-b(e)t)/A$ and $\Delta=|t-s|/T+|x(i,s)-x(j,t)|$. For a prescribed pair in this window, split the difference at the station nearest the $v'$ characteristic through the later site on the earlier layer. The time part in units $A$ has scale $CN(|t-s|/T)^{\kappa/2}$ by (LC1) and the preceding path estimate. The spatial part has scale $C\sqrt{N\Delta+\sqrt\Delta}$ by (LC3), since for distinct times $1/W\le C\sqrt\Delta$. Both tails at $z$ times their scales are at most $Ce^{-c\sqrt z}$ for $z\ge1$. Thus the difference has scale $CN R^{1/2}\Delta^{\kappa/2}$ for $\Delta\le1+2R$.

In the $(t/T,x)$ plane take deterministic representatives of occupied dyadic squares of side $2^{-j}$, $j\ge0$. Compare neighboring representatives including corners, each to its parent, and all pairs at level zero. There are at most $CR^24^j$ such links. Use threshold $CzR(1+j)^4$ times each scale. Their total failure probability is at most $Ce^{-c\sqrt z}$. Summing from the first mesh just larger than the separation down to singletons, the factor $(1+j)^4$ is absorbed by reducing the exponent to $\kappa/4$. This proves
$$
 |Z'(i,s)-Z'(j,t)|\le C z N R^2 \Delta^{\kappa/4}
$$
simultaneously, including the level-zero links of length $O(R)$.

For the sign $\sigma$ of $v'-v$, use mesh times spaced $\lfloor T/(16R)\rfloor$ apart including a time beyond the interval. Trace backward from each station nearest $\sigma Wx=qT/(4R)$ for $2T$ steps. Except with probability $C R e^{-c\sqrt R}$ each path is within $qT/(32R)$ of its own line by the stationary path estimate. For each ending cut $t$ take the next mesh time $m\ge t$. The signed moving station at cut $u$ differs from $qT/(4R)-q(m-u)$ by at most $1+qT/(32R)$. This lies strictly beyond the window on side $\sigma$ at $u=t$ and on the opposite side at $u=s\le t-T/R$, including the error. The stationary predecessor is unique almost surely since the heights at neighboring stations include independent continuous arrival noises conditional on earlier differences. Thus stationary paths preserve order, and all stationary paths of this label from the terminal window reach the opposite side of the starting window.

For $j_1<j_2$ in the terminal window the positive-sign path from $j_2$ crosses the geodesic from $i$ to $j_1$. Switch there and use domination by stationary height differences and equality along the stationary path. This yields
$$
 K_{s,t}(i,j_2)-K_{s,t}(i,j_1)
 \ge H^e_{j_2}(t)-H^e_{j_1}(t)-d(j_2-j_1).
$$
The negative-sign path from $j_1$ gives the upper bound with the other label. Apply the simultaneous estimate at $z=R$ and the bound on $|e-d|$. A half-turn gives the starting comparison since for a nonzero change $A W^{-\kappa/4}\ge c$ absorbs the bounded endpoint error. Together these bounds give the second estimate of (7.2) with exponent $\kappa/4$ and power $P$.

**Uniform lower estimate, proved.** Choose the full-interval geodesic starting nearest $x=0$ and having displacement $c_T$. Its endpoints have bounded $x$ by (LC6). Its score is at least $-RA$ except with probability $Ce^{-cR}$ by (LC4). By (LC5) from its start and to its terminal, its whole diameter is at most $CRW$ in stations and all prefixes and suffixes score at most $CRA$ with the same error. Consequently every segment scores at least $-C'RA$. Apply the spatial comparison in an enlarged window $|x|\le C''R$ at the same two cuts and use (LC11) for the upper bound. This proves both estimates of (7.2) with power $P$ and failure at most $Ce^{-c\sqrt R}$ after increasing the threshold constant. The diameter bound for all paths with prescribed lower score follows from (LC11).

At fixed $R$, replace $R$ by $R+z$ for the simultaneous estimate when $T\ge C(R+z)^P$. Otherwise the deterministic score bound $CT$ and the minimum positive spatial distance $1/W$ bound both required multipliers by $C_R z^{2P}$ for $z\ge1$. This gives a common tail exponent $1/(4P)$ and confinement for geodesics by (LC11). For each prescribed feasible pair already the probability of a lower bound $-CR^PA$ is at least $1/2$ by increasing the fixed radius by a constant factor and adjusting the time threshold. For smaller $T$ use $CT$. Since the expected positive part is at most $A$, (LC4) upgrades the negative tail to exponential in units $CR^PA$. Together with (LC5) this gives (11.9) and the prescribed-pair bound in Proposition 7.1. One may use the common exponent $1/(8P)$ in (7.1)–(7.2). No estimate of a mean at a displaced endpoint entered the proof.

## 6. High scores by a finite Gaussian calculation

**Entropy lemma, proved.** Let $\gamma$ denote standard Gaussian measure on $\mathbb R^n$, $D(\cdot\|\cdot)$ relative entropy. For each Borel set $E$ of $\gamma$-probability $p>0$ and each $\epsilon>0$, one can couple $X,Y$ so that $(X+Y)/2$ is standard Gaussian,
$$
 \mathbb P(X\in E)\ge1-\epsilon,\qquad
 D(\mathcal L(Y)\|\gamma)+\tfrac18\mathbb E|X-Y|^2\le 2\log(2/p)+1 .
 \tag{LC12}
$$

Approximate $\mathbf1_E/p$ in $L^1(\gamma)$ by a smooth density $f$ relative to $\gamma$ with bounded derivatives of every order, bounded away from zero and bounded above by $2/p$. Use smooth functions between zero and one approximating the indicator, add a small positive constant and normalize. Take $\int_E f\,d\gamma\ge1-\epsilon/2$. Write $u(t,x)=\log\int f(x+\sqrt{1-t}\,z)\,\gamma(dz)$ on $0\le t\le1$ and $v=\nabla u$. Then $u(0,0)=0$, $u(1,x)=\log f(x)$ and
$$
 \partial_tu+\tfrac12\Delta u=-\tfrac12|v|^2.
$$
All derivatives needed below are bounded for this fixed dimension and $f$, by differentiating the heat semigroup.

For $h=1/m$ take independent standard vectors $g_i$. Start $X_0=Y_0=0$ and set for $0\le i<m$
$$
 X_{i+1}=X_i+\sqrt h\,g_i+h v(ih,X_i),\qquad
 Y_{i+1}=Y_i+\sqrt h\,g_i-h v(ih,X_i).
$$
Either past determines all previous noises by recursion. Relative to a Gaussian walk with step covariance $hI$, either path law has entropy
$D_m=\tfrac12\mathbb E\sum_{i<m}h |v(ih,X_i)|^2$
by the conditional Gaussian density ratios. The terminal midpoint is standard and $\mathbb E|X_m-Y_m|^2\le8D_m$ by Cauchy–Schwarz. Taylor expansion of $u$ at $(ih,X_i)$ gives expected increment
$\tfrac12 h\mathbb E |v(ih,X_i)|^2+O_{n,f}(h^{3/2})$
by the differential equation and the third absolute moment of the step. Thus $\mathbb E\log f(X_m)=D_m+O_{n,f}(\sqrt h)$. Projection to the endpoint decreases entropy by conditional Jensen, so
$$
 0\le D(\mathcal L(X_m)\|f\gamma)
 \le D_m-\mathbb E\log f(X_m)=o(1).
$$
This gives $\mathbb P(X_m\in E)\ge1-\epsilon$ for large $m$ by projecting again to the two outcomes. Also $D_m\le\log(2/p)+o(1)$. Choose $m$ separately in each dimension. This proves (LC12) without a dimension-dependent constraint on the size of the score coefficients.

**Upper support, proved.** This gives the reflection argument of [the synthesis](../../synthesis/01-assembly.md) with no continuous-time entropy input. Consider a maximum $Q$ of finitely many affine functions of $n$ independent weights with coefficients in $[0,\lambda]$. In a sequence assume $\lambda\log(2+n)\to0$, with $\lambda>0$. Write each weight $J(g(x))$ in a standard Gaussian variable, with $g=\log\Phi$ and $J(y)=F^{-1}(e^y)$. By convexity $0\le J'_+(y)\le1/|y|$. On $x\le R$, $R\ge1$, one has $0\le-g''(x)\le C(1+R^2)|g(x)|$. Indeed $-g''=g'(x)(x+g'(x))$ lies between zero and one by the mean and variance of the normal truncated above at $x$, and for $x\ge0$ use $1-\Phi(x)\ge c\Phi'(x)/(1+x)$ from integrating over an interval of length $1/(1+x)$. The chain rule by smooth convex approximation of $J$ on compact intervals shows that $Q(x)+C\lambda(1+R^2)|x|^2$ is convex on this coordinate box.

Suppose a nonconstant weak limit has finite upper endpoint $q$. Choose a continuity point $r<q$ with positive limiting mass below $r$. Apply (LC12) with $E=\{Q\le r\}$ and $\epsilon\to0$. The entropies of $Y$ are bounded. The two-outcome entropy bound implies $\mathbb P(Y\in B)\le(C+\log2)/\log(1/\gamma(B))$ when $\gamma(B)\in(0,1)$. Thus $Q(Y)\le q+o_{\mathbb P}(1)$. For $R^2=6\log(2+n)+\lambda^{-1/2}$ both vectors lie in the box with probability tending to one. For $X$ use $X=(X+Y)/2+(X-Y)/2$ and the norm estimate in (LC12). The Gaussian union bound applies at $R-\lambda^{-1/8}$ since $(R-\lambda^{-1/8})^2\ge R^2/2-\lambda^{-1/4}$. Midpoint convexity now gives
$$
 2Q((X+Y)/2)\le r+q+o_{\mathbb P}(1),
$$
since $\lambda(1+R^2)\mathbb E|X-Y|^2\to0$. This contradicts the upper endpoint.

At each fixed $R$ the prescribed-pair scores of §5, normalized by $A$, are tight and every subsequential limit has support unbounded below by (LC9) with arbitrarily large fixed thresholds. Here $n\le C T^2$ and $\lambda=1/A\le CT^{-1/4}$, so every such limit has unbounded upper support. Portmanteau on open half-lines gives the uniform lower bound for exceeding each fixed level, by contradiction. This replaces the use of (6.14) in released Lemma 7.2.

## 7. Dependencies and handoff

**Proved changes to the inputs.** Use (LC2) from the finite horizontal launch only. Keep its comparison of translated curves in [§3.2](../../../../../KPZ-universality/lpp/sections/sec03.tex#L93-L193) if writing out the proof. No subsequent horizontal slabs, first-entrance times or changes of units occur. The only additional manuscript hypothesis in §§1–6 here is the variance increment in C24, invoked after differentiability and directional identification. The selection of one maximizing ratio in §3 is a contradiction argument for boundedness. It creates no exceptional time scales downstream. In particular no input from (4.7)–(4.9), (5.1), (11.1) or (11.4) is used to establish (LC1). The finite Gaussian calculation replaces [Lemma 5.1](../../../../../KPZ-universality/lpp/sections/sec05.tex#L132-L220).

**Conditional uses in the rest of the release.** The following downstream results are retained as manuscript inputs where invoked. The estimates here replace their preliminary hypotheses.

* **Translation and strict excess.** Keep [§4.2, Proposition 4.2](../../../../../KPZ-universality/lpp/sections/sec04.tex#L158-L419) for (4.5)–(4.9) and the mass from ages at least $m$ bounded by $Ckm^{-\gamma_*}$. Its hypotheses are the recovery, independence, ordering and axis estimates of §§1 and 3 here, and the local $1/2$ exponent for $f'$. The proof there uses perturbations $m^{-1/12}$, gradient error exponent $1/36$, and an averaging window of length $\lfloor m^{\varepsilon/2}\rfloor$. Taking $\varepsilon=1/48$ gives $\gamma_*=1/256$ for the linear test by its telescoping estimate $Ck/\sqrt{\lfloor m^{\varepsilon/2}\rfloor}$ times $O(\log m)$. Keep [§5.1 through (5.1)](../../../../../KPZ-universality/lpp/sections/sec05.tex#L11-L120) only for $D(d)>d^2$. Its logarithmic exponent is $18$. The reflected label argument is valid because the directional event has already been identified.
* **Every smaller scale.** Use $\Lambda(u)=\sqrt u$ and exponent $1/2$ in the width comparison of (5.4). In (6.8) take exponent $1/4$. Use (LC1) with $\omega=\kappa$ for (6.22), and $\kappa_0=\kappa/3$ in (6.20) and (8.2). For (6.24) take a dyadic $H$ between $T/(2C_1 L^{P_0})$ and $T/(C_1 L^{P_0})$ with $P_0=\lceil2/\kappa\rceil$ and $C_1$ large. Then $W_H/H\ge c(T/H)^\kappa W_T/T\ge L W_T/T$. This works for $T\ge C L^{P_0}$. At the first dyadic width at least $u\ge1$ the width is at most $Cu$ by (LC8), so the actual first-height cost in (6.1) is comparable to $\sqrt u$. All heights, including comparable heights, are admissible.
* **Density, counting and separation.** In [§7](../../../../../KPZ-universality/lpp/sections/sec07.tex) take (LC5), (LC9), §5 here and the last paragraph of §6 here. In (7.5) at the original slope one takes $U=T$, $N=1$. The rest of Lemma 7.2 retains the convolution estimate with $k=\lceil1+1/\eta\rceil$ and the logarithmic secant argument. One may take $\gamma=1/(4P)$ for the threshold $T^\gamma$ in the upper density proof with $P$ from §5 here. Retain Corollary 7.3 and Lemmas 7.4–7.5. The disjoint occurrence result [Lemma 3.4](../../../../../KPZ-universality/lpp/sections/sec03.tex#L466-L487) remains needed by the original Lemma 7.4 and the two-array transfer. In Lemma 7.4 take $\delta=1/(20P_0)$ and $\gamma=\delta\kappa_0/4$. In (7.11) $K\ge 2(D+3)$ suffices by $W_{\lfloor n^K\rfloor}\ge cn^{K/2}$. In the remaining separation argument retain either the released proof with the same replacements or [the exact-path argument](../../synthesis/01-separation.md).
* **Tubes and reports.** In [§8](../../../../../KPZ-universality/lpp/sections/sec08.tex) the above choice for (6.24) gives (8.4) with the same $P_0$. Equation (8.2) gives $\tau/T\le C F_0 M^{-\kappa_0}$ since $s/T\le1/M$. In [§9](../../../../../KPZ-universality/lpp/sections/sec09.tex) take $\gamma=\kappa/16$. By (LC3), (LC5) and the characteristic estimate in §5 here, the two bounds on the entire segment in Lemma 9.1 hold with $\beta=1/2$. Use the sequences in §4 here for the geodesic tests of length at most $4h$. Their tolerance in units of the tilted width is at least $c2^{3\epsilon l}$ and localization has exponent $1/2$, so the union over $C2^{C(J)l}$ lines gives $\mathbb P(U_m>L)\le C\exp(-c2^{\epsilon L})$. The tests themselves concern finite geodesics only.
* **Annuli.** Retain the random exclusion $U_p\le M+\xi|p-r|$ for $\xi=\kappa_0/20$ in [§9.1](../../../../../KPZ-universality/lpp/sections/sec09.tex#L87-L128). Discard the deterministic exclusion. Take $J>4/\xi$, keep $z$ there and set $j=(\min(m,r)-z)_+$. With dyadic notation from (9.2), (LC1) gives $T_mR_j\le CW_r 2^{m-j-\kappa_0(r-j)}\le C'W_r B^{1/J} 2^{(m-r)_+-(\kappa_0-2\xi)(r-m)_+}$. Thus the same geometric summation closes $B\le CB^{1/J}$. For ages use $K_0>\max(26,12/\gamma_*)$ by (7.11) and the translation tail for $k\le n^2$. In each band of (9.3) take every $L$th dyadic index backwards with $L$ large enough that $c2^{\kappa L}\ge8$ in (LC1). This retains a positive fraction. In [§10](../../../../../KPZ-universality/lpp/sections/sec10.tex) the one modified step costs $O(T^{-1/4})$ in score and $O(T^{-1/2})$ in diameter, both absorbed at the exponent of §5 here. The old-option error $O(\log n)$ is negligible compared with $A_T\ge cT^{1/4}$ in both bands. The connection and rectangle choices use the same (6.24).
* **Stationary comparison.** Retain [§11.1–11.3](../../../../../KPZ-universality/lpp/sections/sec11.tex#L1-L273) except for the proof of (11.3), now contained in (LC1). The ordering used for the Hölder estimate in §11.2 follows by taking paired directional limits in the edge comparisons of §3 here. With $0<\rho<1/4$ in (11.1), use exponent $\rho/3$ for $D$ and $s=n^{\rho/24}$ in §11.3. Its final four errors give $\gamma'=\rho/64$ in (11.4), uniformly on each compact slope interval and for arbitrary offsets. Sections 4 and 5 here give the conclusions of §§11.4–11.5, including doubling of the contact difference by taking $T$ at first dyadic width at least $r^{-2}$.

**Common argument, proved as an implication.** The projection in §4 applies to every independent collection of slab events $E_i$ with probabilities at least $a>0$ and every normalized observable of variance at most $C$ whose conditional means on $E_i$ are smaller than its mean by at least $b>0$. There are at most $C/(ab^2)$ events by the same computation. The two-tangent argument for the upper exponent uses (LC6), $W\asymp A^2$, (LC8), differentiability, a preferred trial of first norm $O(A)$, (LC9) at one start and the affine change of centering. For a log partition the proof of (LC6) given here works with sums of exponentials over cell pairs and power $\theta/A\le1$, since $(\sum x_i)^{\theta/A}\le\sum x_i^{\theta/A}$ for nonnegative terms. Its required estimate is the cell-pair exponential moment with displacement decay, as in [the unified proof of pc:width](../../../../unified/kpz-unified-short.tex#L11332-L11362). This does not establish the separate stationary, low-score or confinement inputs in other models.
