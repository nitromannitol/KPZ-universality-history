# A bound on approach to the edge of the reachable cone

## Proved in the notes. Domain of slopes and rough rates

Continue with the notation and conventions of [the hitting note](hitting.md). For $0\le a\le1$ let
$$
 \mathcal D=\{d:-\partial b(d)\subset(-1,1)\}.
$$
It is an open interval containing zero. Every compact set of velocities in $(-1,1)$ has all its supporting slopes in a compact subset of $\mathcal D$. At $d\in\mathcal D\setminus\{0\}$ the contact is unique. Indeed, if a contact interval has positive length at $d\ne0$, [the rectangle upper bound](strips.md) contradicts [the lower bound](sweep.md) using small fixed rectangles with all displacements in the interior of that interval. The cap $-n^2$ versus $-C_0n$ makes only an exponentially small difference because a missing route has exponentially small probability on these rectangles. For $d=0$, contact with a boundary speed forces contact on $[-1,1]$ by symmetry. In that case the power improvement in the upper bound beats the logarithmic loss in the lower bound. This excludes every contact interval containing an edge speed and an interior velocity. The stated properties now follow from monotonicity and closedness of the subgradient graph, using $|d|\le C/(1-|v|)$ for any support at $v$ by boundedness of $f$ and $b(d)\ge |d|$.

Here is a preliminary estimate valid also if there is a central flat interval. On any compact set of interior velocities, uniformly for $n\ge2$ and $z/n$ there,
$$
 \left|E\max(K_n(0,z),-n^2)-nf(z/n)\right|\le C\sqrt{n\log n}.
 \tag{1}
$$
For each prescribed $p$ the absolute difference from $nf(z/n)$ is at most $C_p\sqrt{n\log n}$ with probability at least $1-n^{-p}$. In fact the error probability at $C r$ is at most $C\exp(-c r^2/n)$ when $C\sqrt{n\log n}\le r\le n$. The same bounds hold for the free score $U^d_n$ with mean target $n b(d)$ on compact subsets of $\mathcal D$.

**Proof.** Choose a compact interval $P$ of slopes interior to $\mathcal D$, containing all supports for a slightly larger compact velocity interval in its interior. All contacts for these slopes are in a fixed compact subset of $(-1,1)$. By testing with two further slopes in $\mathcal D$, one on either side of $P$, there is a single compact interval $I_0\subset(-1,1)$ such that displacements $z/n$ outside $I_0$ cannot give centered score $\ge-c n$ for any $d\in P$ except with probability $C e^{-cn}$. Indeed the two secants of $b$ at the ends of $P$ and the further slopes give, after reversing sign, velocities between the corresponding extreme velocities. Apply (5) of the hitting note to those two slopes. Enlarge $I_0$ slightly, still inside $(-1,1)$.

Fix $d\in P$. In slabs of time $m$ define $B_k$ as the maximum centered score at this slope over all starts in $[km,(k+1)m)$ and all endpoints. Then $P(B_k\ge-C\sqrt{m\log m})\ge q$ for some $k$ and all large $m$ with $q>0$ and $C$ uniform. We supply the probability argument since a bound on the positive tail by itself does not give this assertion. For $p$ slabs the possible start indices $k_j$ of a path from zero have at most $e^{C_0p}$ lists except on an event of vanishing probability, as in the word count in part 1 of the strip note. Choose $q$ small so $2e^{C_0}\sqrt q<1$. If for every $k$ the indicated event has probability at most $q$, with probability tending to one at most half the blocks of every list can meet the threshold. At the same time the sum of positive parts over every list is at most $C_1p\sqrt{m\log m}$ by (2) of the strip note and exponential Markov. For $C>2C_1$ this contradicts convergence in probability of the free score per time to $b(d)$ on the full slab. This proves the claimed positive probability.

By a union bound over starts and displacements, ignoring $O(e^{-cm})$ for extreme displacements, there is a displacement $z$, $z/m\in I_0$, with
$$
 P\{K_m(0,z)\ge mb(d)+dz-C\sqrt{m\log m}\}\ge c/m^2.
$$
At this level the hitting time has mean at most $m+C'\sqrt{m\log m}$ by (3) of the hitting note. The crude mean bound $C m$ follows by a prescribed route. Therefore increasing the duration to $m+C''\sqrt{m\log m}$ makes the displayed event have probability at least $1-m^{-10}$. Take $m=n-C_3\sqrt{n\log n}$ for a fixed sufficiently large $C_3$ and use waiting. We have proved uniformly on $P$
$$
 \left|\max_{z/n\in I_0}\{E\max(K_n(0,z),-n^2)-dz\}-nb(d)\right|
 \le C\sqrt{n\log n}.
 \tag{2}
$$
The upper bound uses $E U_n^d\le nb(d)$ and $U_n^d\ge0$.

The expected capped scores on $I_0$ are discretely concave up to a uniform $O(e^{-cn})$ error in each second difference. Apply crossing and exchange to starts $0,1$ and ends $z,z+1$, using translation and the bound on missing routes. Subtract $C e^{-c'n} z^2$ to obtain a concave sequence, then interpolate it linearly. At each velocity under consideration the minimum over $P$ of the support expression in (2) plus $dz$ occurs in the interior of $P$ for large $n$, since the true minimizers stay a fixed positive distance from either side and the error is sublinear. For a piecewise linear concave function an interior minimizer of its dual test means that the desired station lies between the extreme maximizing stations, and so equality holds on that chord. This proves (1).

For any support $d$ at the velocity $z/n$ write $m_*=nf(z/n)$. Equation (1) and (5) of the hitting note bound $E(m_*-\max(K_n,-n^2))^+$ by $C\sqrt{n\log n}$. Hence a hit at level $m_*-C'\sqrt{n\log n}$ by time $n$ has probability at least $1/2$. By hitting concentration the mean time to this level is at most $n+C''\sqrt n$. Append stays and use independent clocks to reach $m_*$, obtaining a mean upper bound $n+C\sqrt{n\log n}$. Conversely, to bound a negative height deviation $Cr$ at time $n$, use this last mean bound with time parameter $n-c_1r$ and unchanged displacement $z$ in the slightly enlarged compact interval. Local Lipschitz continuity of $f$ gives the target level at least $m_*-Cr$, and (3) of the hitting note bounds failure. The positive tail follows from (5) there. For a free score take a nearest integer to a contact times $n$ for the lower bound. This proves the rough rates.

## Proved in the notes. A logarithmic bound away from zero slope

For each compact $P\subset\mathcal D\setminus\{0\}$ and all large $l$, uniformly over $d\in P$, let
$$
 [\alpha,\beta]=
 [\min(-\partial b(d+e^{-l})),\ \max(-\partial b(d-e^{-l}))],
 \qquad u=U_d(l)=\beta-\alpha .
$$
Then
$$
 U_d(l)\le C_P\, l^{-1/2000}.
 \tag{3}
$$
A logarithmic bound suffices for the application below because successive durations there are related by a fixed power. There is no assumption on a modulus of differentiability.

**Proof.** We detail the uniformity in the strip argument as the width of the velocity interval decreases. Set
$$
 e=l^{-1/100},\quad
 \rho=\exp(-l+\sqrt l),\quad
 N=\exp(2l-\sqrt l),\quad N_0=\exp(2l-3\sqrt l/2),
 \quad N_1=\exp(2l-5\sqrt l/4).
$$
Suppose along a sequence $l\to\infty$ that
$$
 u\ge l^{-1/2000},\qquad U_d(l-\sqrt l)\le(1+e^{20})u.
 \tag{4}
$$
All the intervals of velocities are in one fixed compact set in $(-1,1)$. The height difference between the center plane and $f$ is at most $2\exp(-l)$ on $[\alpha,\beta]$ by evaluating at the two extreme contacts and using concavity. Write $v_0=(\alpha+\beta)/2$.

Repeat part 1 of the strip note at either end with $N_0\le m\le 2N$ in place of $n$. The following are the changes.
1. At the right end the long path may have a centered deficit of $(2\exp(-l)+o(1))pm$ instead of $o(pm)$, with displacement error $o(pm)$ relative to $\beta pm$ as $p\to\infty$. Use the contact at $d-\exp(-l)$. The reflected argument at the other end uses $d+\exp(-l)$.
2. The auxiliary plane now has slope $d-\rho$ at the right end. Its intercept error $b(d-\rho)-b(d)-\rho\beta$ is at most $\rho e^{20}u$ by (4). The same block error estimates hold uniformly by (5) of the hitting note. Thus in (4) of the strip note we may take
$$
 r_m/m\le C\big(e^{20}u+\exp(-l)/\rho+\rho^{-1}\sqrt{\log m/m}\big)
 \le C' e^{20}u .
$$
Indeed the last two extra terms are exponentially small in $\sqrt l$ compared with the displayed powers of $l$.
3. For $w=\lfloor\delta um\rfloor$ with either a fixed small $\delta$ or $\delta=e$, the enumeration therefore has $h\le C e^{19}$. Hence (3) of the strip note holds with error coefficient $C e^9$, absorbing $2\exp(-l)m=o(e^9\sqrt m)$. All constants are uniform for a fixed choice of the small $\delta$, or when $\delta=e$.

For part 2 of the strip note take $I=[\alpha+u/16,\beta-u/16]$, and use $r=D w/u$ in the proof of (5) there, with $D$ an absolute large constant. For the two strips take $r=D'\delta t$, $w_i=\lfloor\delta u n_i\rfloor$, with $D'$ fixed large. Both lengths $n_i$ remain between $ct$ and $t$ with $c>0$ independent of $u$, since the equations for the lengths divide the displacement relative to $v_0$ by $u$. All rounded connections have velocities within $u/8$ of the midpoint. The hitting mean bound $C t$ and concentration are uniform. Thus for $C_0N_0\le t\le 2N$ we have for the time deficit $J$ defined in that note
$$
 J(t)\le C_4(\sqrt t+J(D'\delta t))+C_5\sqrt{N_0\log N_0}.
$$
For this assertion take $\delta$ fixed sufficiently small. The last term bounds the supremum up to $C_0N_0$ by (1) and the subsequent mean hitting bound at the true shape, appending at most $2\exp(-l)C_0N_0+1$ vertical rewards in expectation. The inequality follows from the same probability argument in part 2 because $e^9\to0$. The constants $C_4,C_5$ can be chosen independently of the small fixed $\delta$ when $l$ is sufficiently large depending on it. Choose $C_4\sqrt{D'\delta}<1/2$. Iteration gives $J(t)\le C\sqrt t$ for $N_1\le t\le2N$. Indeed before falling below $C_0N_0$ the normalized inequality contracts by $1/2$, and there are at least $c\sqrt l$ iterations from $t\ge N_1$. The extra term at the $j$th step after normalization is at most $C2^{-j}\sqrt{N_0\log N_0/(t(D'\delta)^j)}$. Splitting the sum halfway to the last step shows it tends to zero.

Consequently (6) of the strip note holds with uniform constants for $2N_1\le t\le 3N/2$, on $[\alpha+u/8,\beta-u/8]$ for deficits up to $c u t$. For larger deficits up to a fixed linear cap use the bound at $cu t$ or the rough estimate (1) with its tails. In part 3 use $\delta=e$, $w=\lfloor e u m\rfloor$, $r=D'' w/u$, $M=e^{-1}\sqrt m$ for lengths $m$ between $cN$ and $N$. The same proof gives
$$
 E|\max(L,-M)|\le C\sqrt e\sqrt m,
$$
since the missing connection errors are exponentially small, and the fallback uses a point near velocity $v_0$ in the full slab. Part 4 applied with $\delta=e$ gives a bound $C\sqrt e\sqrt t$ on the first absolute moment of centered capped scores when $N/2\le t\le 5N/4$ and the velocities lie in $[\alpha+u/4,\beta-u/4]$. Indeed each long strip failure probability is $O(e^{3/2})$, and the centered second norm at the point is bounded by $C\sqrt t$ as above. The fourth norm has the same order. The positive part estimate still uses only the center plane at $d$. Interpolation gives $C e^{1/3}t$ for the expected square. The strip length range in part 3 may be extended to $5N/4$ with no change, as all uses of the time deficit and tail bounds are then below $3N/2$.

Take intervals of starts and of two groups of targets of lengths $c_2u N$, with all displacement ratios in $[v_0-u/8,v_0+u/8]$, choosing $c_2>0$ small and fixed. Use part 5 of the strip note on these rectangles with mesh $\eta u N$, $\eta=e^{1/9}$. There are $O(\eta^{-2})$ long pairs and the total duration at each end is at most $C\eta N$. Use time $D_1s/u$ for a tree edge of size $s$ so its velocity is within $u/8$ of $v_0$. Stop the tree at sizes between $C u N_1$ and $2C u N_1$ and connect to every actual station at that size by the same time rule. These last scores have maximum centered deficit of second norm $O(\sqrt{N_1\log N_1})$ by the rough tails and the plane error above. For larger edges the union bound in part 5 gives second norm $C\sqrt{\eta N\log(2/\eta)}$ for the sum of maxima, since the number at size $s$ is $O(uN/s)$. The admissible tail range $c u t$ contains the required deviations with error exponentially small in $u^2N_1$. Thus the rectangle maximum has expected square
$$
 O\big(N(e^{1/3}\eta^{-2}+\eta\log(2/\eta))+N_1\log N_1\big)=o(uN).
$$
In (1) of the sweep note the same proof at $\lambda=0$ bounds it below by $c u N$. Indeed the denominator in the summations by parts is the minimum of the three interval lengths, all comparable to $uN$. The word bounds and missing-route estimates are uniform on the fixed compact set of velocities, and $|d|$ is bounded below. Use $N$ in place of $n$ and absorb the exceptional events for the larger cap. This contradicts (4).

If (3) failed with $U_d(l)>2l^{-1/2000}$ for arbitrarily large $l$, apply the failure of (4) successively at $l$ and then $l-\sqrt l$ and so on down to $l/2$. The interval lengths only grow and exceed the new thresholds. There are at least $c\sqrt l$ steps, each increasing the length by a factor at least $1+l^{-1/5}$. This contradicts the bound two on all lengths. This proves (3).


## Proved. Parts of a long maximizing path

Fix compact sets $P\subset\mathcal D$ and $V\subset(-1,1)$. There are $c,C>0$ and $0<b_*<1$ with the following property for $T\ge L\ge C$. With probability at least
$$
 1-C(1+T)^C\exp(-cL^{1/10})
 \tag{5}
$$
every maximizing path in the space-time window $[-T,T]\times[0,T]$ between endpoints of velocity in $V$ has **every** subpath of duration at least $L$ of absolute velocity $\le b_*$. This also holds for paths from an affine line of slope $d\in P$ and paths to a free endpoint with price $-d$ times the displacement. We may specify just the fixed or prescribed endpoints in the window. The statement is simultaneous in the times, stations and slopes indicated.

**Proof.** Choose $0<b_0<b_1<b_*<1$ so that $[-b_0,b_0]$ contains $V$, all contacts at slopes in $P$ and the contacts at slope zero in its interior. Work on a larger window of constant multiple of $T$. All paths from or to a point in the original window stay in it, except for probability at most $C(1+T)^C e^{-cT}$, by extending through the fixed endpoint by waiting and using the word bound. For the upper estimates only the endpoints need to be in the enlarged window.

For each duration $k\ge L$ the error in the lower bound by $kf(v)$ for the best score of a pair with $|v|\le b_*$ is at most $C k^{3/5}$ except with the probability in (5), simultaneously. Use (1) and the tails after it, rounding time intervals inwards to an integer grid and extending by waiting. Boundedness and the Lipschitz bound on a slightly larger compact absorb the rounding error. For the upper bound on any path use
$$
 S\le k b(q)+q z+C k^{3/5}
 \tag{6}
$$
for displacement $z$ and every $q$ in a fixed sufficiently large compact interval. Apply (5) of the hitting note on outward rounded times with a grid of slopes of mesh $(1+T)^{-2}$ and use Lipschitz continuity of $b$. Both bounds follow by polynomial union bounds. The upper bound with error $C k^{3/5}$ holds also for all path segments of shorter duration, by using the same tail estimate with threshold $k^{3/5}$, simultaneously in $k$ by testing dyadic sizes. A free optimizer of duration $k$ has centered score at least $-Ck^{3/5}$ at its own slope by the lower estimate at a displacement nearest a contact times $k$, using the spatial slope sign as in the hitting note. Testing a larger compact interval of slopes as after (1) shows that the whole free path has velocity in $[-b_0,b_0]$ for large $L$.

Consider a parent segment of duration $k$ with velocity $v\in[-b_*,b_*]$ and any subsegment of duration $k'\ge k^{4/5}$ and velocity $w$. The parent maximizes between its own endpoints. For any supporting slope $p$ at $v$, apply (6) at $p$ on both portions outside the subsegment and at $p\pm h$ on the subsegment with $h=k^{-1/10}$. Comparison to the lower bound at $v$ gives
$$
 \min(-\partial b(p+h))-C k^{-1/10}
 \le w\le \max(-\partial b(p-h))+C k^{-1/10}.
$$
For the upper inequality, for example, divide $k'(h w-b(p-h)+b(p))\le C k^{3/5}$ by $k'h$. All supports in use lie in a fixed compact subset of $\mathcal D$. If $p$ is close enough to zero, all indicated contacts lie in $[-b_1,b_1]$ by closedness of the graph. Otherwise use (3) at $p$ with $l=(\log k)/10$. Hence
$$
 |w|\le \max\{|v|,b_1\}+C(\log k)^{-1/2000}.
 \tag{7}
$$
Pass to nested segments containing the desired segment, reducing each duration to its $4/5$ power until the next reduction would exceed the desired reduction, and then taking the desired segment itself. The total error is at most $C'(\log L)^{-1/2000}$ by summing a geometric series backwards. Choose $L$ large enough to leave the bound below $b_*$. This closes the induction and proves (5).

### Consequences for local heights

On the same event after adjusting the constants, every affine evolution started in the window satisfies, at all later times there,
$$
 |H_{i+1}-H_i|\le CL.
 \tag{8}
$$
For a duration at least $L$, use the last $L$ units of a maximizing path to the higher endpoint. By (5) its start in that segment can also reach the lower endpoint. Indeed all such connections at velocities at most $(1+b_*)/2$ exist simultaneously by the interior lower bound. The original last segment earns at most $CL$ by (6), and the other path earns at least zero over that segment. For a shorter duration use the word count on intervals of length $L+2$, simultaneously by rounding. The same argument at either end applies to point scores of duration $\ge L$ with both velocities in $V$. End velocities in a small fixed enlargement may be used. For changing a start by one, use the first $L$ units of the higher scoring path and reach their final station from the new start. This gives the corresponding comparison for solutions from a free line in reverse time. The comparisons apply also at left limits at marks by approximation.

Consequently for the finite affine profiles in [the spatial shift note](deposition-shift.md),
$$
 V_T(k)\le C k\log^{20}(2+T),\qquad k\ge1,\ T\ge0,
 \tag{9}
$$
uniformly for $d\in P$. For adjacent differences at all cuts on a maximizing path to one target, the maximal absolute size has second moment at most $C\log^{20}(2+T)$. Use (5) and (8) for the window of size $C(1+T)$ centered at the target, integrating the tail from a large multiple of $\log^{10}(2+T)$. For the exceptional event past the end of that range use the word bound and Cauchy--Schwarz. For bounded $T$ the word bound alone suffices. Equation (1) of that note at distance one for the shift, followed by summing in the separation, proves (9).

