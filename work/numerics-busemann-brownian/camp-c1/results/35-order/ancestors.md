# Mergers of ordered ancestors

Use the ordinary process and parameters in [34](../34-ages/ancestry.md), including $0<a/b<1/2$. The relevant explicit example has $a=1,b=4$. In the line process write $Z_i=D_{-i}$ as in [30](../30-stations/transport.md). The order of **physical coordinates** from left to right (downstream) is
$$
 \ldots,P_l,D_l,P_{l+1},D_{l+1},\ldots
$$
and differs from the random order $\prec$ of [Theorem 1](sweeps.md). In phrases such as $Z_i\prec Z_j$ these letters stand for the coordinates themselves.

**Theorem 2.** The process of Theorem 1 has a space-time stationary line version with an ordinary profile $H$, a total order on all coordinates and fresh independent future opportunities. An opportunity at a site replaces that site in the order just after the selected neighbor, as in Theorem 1. At time zero define
$$
 I_{ij}=\mathbf1_{\{Z_i\prec Z_j\}}\qquad(i<j).
$$
Then for the actual backward frequency of [30](../30-stations/pairs.md),
$$
 E I_{ij}=q(j-i),\qquad
 Q_{ij}^{(n)}(f)= E[I_{ij} f(\mathbf Y_n(H))]+O(n^{-1/2})
 \tag{OR4}
$$
uniformly in $i,j$, for every fixed list of the smooth observations of 30 and bounded Lipschitz $f$. There is a single common law for all comparisons in (OR4).

Look backwards from any finite list of coordinates. At an opportunity encountered at the current site go to the selected neighbor, evaluated using the forward input. Otherwise stay put. Paths coincide from their first meeting backwards. They preserve physical order until meeting. Write $L_s(i)$ for the coordinate at backward age $s$ from $Z_i$. For every positive integer $k$, the two paths from $Z_i,Z_{i+k}$ meet at a finite age $\tau$ almost surely. Its distribution together with $I_{i,i+k}$ is exactly the age and backward indicator under $P_k^*$ of [34](../34-ages/size.md). In particular
$$
 \begin{split}
 P(\tau\le s)&\le C_p(W(s)/k)^p,\qquad
 P(\tau>s)\le C k/W(s),\\
 \|\operatorname{station}(L_s(i))-(-i-vs)\|_p&\le C_p W(s)
 \end{split}
 \tag{OR5}
$$
for every fixed $1\le p<\infty$. Until meeting, the comparison at time zero equals the comparison of their two ancestors. At their meeting it is decided by which neighbor copied which. These conclusions concern a process of coupled orders. No assertion of a Markov property of an individual path in backward time is required.

## 1. Stationary line limit

Use the same ring subsequence for the ordinary local limit as in [29](../29-clock/check-input.md) and extract further for all comparisons on finite sets. For orders on a ring we only test finitely many sites at fixed integer positions, distinct modulo the period for all large rings. The countable family of comparisons is compact, and the height differences are tight as in 29. Order axioms and feasibility of all finite restrictions of the comparisons needed by tight edges pass to the limit. Concretely,
$$
 H^{[l]}_k=H_k+\mathbf1_{\{k\prec l\}}
$$
is feasible, with $l$ enabled there, and has the law (OR1) on local events, now with the line rate $r$ and the ordinary line law replacing $r_N,\pi$. This follows by testing differences on finite sets, since the enabling rule is local. There is no need for a first element of the infinite order.

The forward dynamics also passes on every fixed bounded time interval. To recover comparisons on a finite set, an opportunity at a tested site can require the old comparisons of its two neighbors with each other and the other retained sites, and local heights. An opportunity at an untested site does not change the relative order on a retained set. Thus the dependence region has the finite propagation bound of [intervals, Step 1](../../checks/c2-0411/intervals.md), by enlarging the set by the two neighbors at each tested opportunity when exploring backwards. A chain reaching distance $m$ has length at least $m$, with at most three choices at each step and ordered tuple expectation at most $(bT)^k/k!$ per chain of length $k$ in a window of duration $T$. This also gives an unambiguous construction with independent future clocks. Time stationarity passes from the rings and yields the two-sided version by consistency using the stationary initial law at the left endpoint of each window. Station-shift invariance holds by construction.

At an update each site has as its parent itself except for the updated site, whose parent is the selected neighbor. The coarse order of distinct parents is retained. The two children of the same parent are placed with the updated site second. This proves inheritance of comparisons, coalescence of paths after meeting and preservation of physical order by nearest-neighbor copying. Backward paths of a finite list for bounded time have the same finite propagation estimate, without any conditional independence in the reverse filtration.

## 2. Images through a time interval

On the ring, label every edge of the sweep at time $-s$ by its coordinate. Through successive opportunities carry its label to every step of its image as in [Section 1](sweeps.md). Each set with the same label is consecutive in the new random order, by concatenation. The label of $Z_i$ at time zero is exactly its backward ancestor. Given the word $T$ in that interval, the event that label $l$ reaches $Z_i$ says exactly that $Z_i(T(H^{[l]}+e_l))-Z_i(TH^{[l]})=1$, using the input profile at time $-s$. Thus
$$
 P(L_s(i)=l)=
 \frac{a_l}r E[ Z_i(TT_l H)-Z_i(TH) ] ,
 \tag{OR6}
$$
in the line law, with $H$ ordinary independent of the future word. Indeed the ring version uses (OR1), and fixed sites pass by finite propagation. For two targets reached by the same $l$ one replaces the last difference by the product of the two differences. Sum over the line coordinates. The ancestor is always at a finite coordinate for fixed $s$. This gives
$$
 P(\tau\le s)=e_s(k)/r
$$
with $e_s(k)$ in (AG9), hence finiteness and the first bounds of (OR5). For (OR6) there is at most one influencing coordinate for $Z_i$ in the single-update experiment at the unaltered $H$. Its position has the bound (AG2), where the default on no influence gives zero error. Thus summing (OR6) with the $p$th powers of the position errors bounds their expectation by $b/r$ times that from (AG2). This proves the last bound.

## 3. The law at a split

On the ring consider a meeting of two distinct terminal coordinates at an opportunity $i'$ at time $-u$. In the forward description the edge at some $l$ at time $-u-$ splits into steps at $l,i'$ in that order. Write $h=H^{[l]}$ just before the opportunity. This split is exactly $l\to i'$ at $h$ by the path-image rule. The consecutive new edges start from the profiles
$$
 h,\qquad h+e_l,\qquad h+e_l+e_{i'}
$$
where the last profile is the endpoint. Evolve these three profiles with the same future word from $-u$ to zero, with outputs $Y^0,Y^1,Y^2$. Fix distinct target coordinates $F,G$ and let $A_F=F(Y^1)-F(Y^0), B_G=G(Y^2)-G(Y^1)$. At this opportunity the two terminal paths first meet going back, with $F\prec G$ at zero, exactly for $A_F B_G=1$. Indeed the two descendants come from distinct children and cannot have met at a more recent time.

For a nonnegative bounded test $g$ invariant by height shifts and a bounded age window $J\subset[0,\infty)$, the expected sum of $g(Y^0)$ over such meetings is
$$
 \frac1{r_N}\int_J E_{\pi,T}
       \sum_{l\to i'} a_l a_{i'} A_F B_G g(Y^0)\,du .
 \tag{OR7}
$$
Use insertion of an opportunity at $i'$ with intensity $a_{i'}du$ in the stationary forward process. The past state has the ordinary stationary sweep law and the later word is independent. The tested edge has distribution (OR1), giving (OR7). The insertion formula follows on any bounded clock interval by integrating the joint densities of ordered opportunity times, summing over the choice of a distinguished point. Alternatively the identity follows from the instantaneous forward split rates and an independent continuation. There is at most one such meeting. In the integrand the three outputs lie between the actual terminal bottom $H$ and $H+\mathbf1$, by monotonicity, since the three inputs are on the transformed sweep.

For $F=Z_i,G=Z_j$, $i<j$, pass to the line. For fixed age the sum uses at most one first influencing site for $F$ and two choices of its neighbor. The finite propagation bound applies to these contributions and to any finite-coordinate $g$ by truncating the backward cone. This proves convergence of (OR7) on bounded age windows. On the sweep side one may equivalently use the ancestor rule to find the meeting and compute the edge input $H^{[l]}$ at the required finitely many sites, again with the finite propagation bound. Taking all ages now uses almost sure meeting on the line and the mass (ST11) with the two orders. For $g=1$ this is precisely the backward mass in (OR4), with its age, by physical order of the coordinates. The other order gives the forward mass with its age.

For a smooth observation $g=f(\mathbf Y_n)$, the difference between $g(Y^0)$ and the test on the terminal bottom is bounded by
$$
 n^{-1/2}\operatorname{Lip}(f)\sum_d\|\psi_d'\|_1
$$
using (ST7) since each departure height differs by at most one. Apply the bound only at the one meeting and use linearity for signed tests. This proves (OR4). $\square$


## 4. Small changes of the sites

For any finite list of distinct departures, their random order can be obtained by recursively splitting the list (in physical order) into two nonempty consecutive parts and putting the entire first part before or after the second. Indeed each adjacent pair meets in finite backward time, giving a finite time by which all the paths have merged. Each first meeting of two remaining groups is binary, since only one site updates at a time, and joins neighboring groups. Descendants of each parent are consecutive in both orders on the list. Alternatively both assertions follow by tracing back to two distinct ancestors and using the two order rules until then.

For $i<j$, $n=j-i$, $d=\max(|i-i'|,|j-j'|)\le n/4$ and any $0<\beta<1$ we have
$$
 P(I_{ij}\ne I_{i'j'})\le C_\beta (d/n)^\beta .
 \tag{OR8}
$$
For $d>0$ choose $s$ with $W(s)\asymp n(d/n)^{1/(p+1)}$ using (SG1). By (OR5) the two pairs of corresponding sites have merged by age $s$ except with probability at most $C d/W(s)$. The original pair is still distinct at $s$ except with probability at most $C_p(W(s)/n)^p$. On the intersection the orders coincide. Take $p$ sufficiently large. This yields (OR8), and $d=0$ is immediate.

