# A place where two disjoint paths separate

Use the record $T$ and coordinates, scores and paths of [67](../67-kernels/regularity.md) and [68](../68-counts/proof.md). All limits in $T$ below are through records with fixed parameters for the uniform law at $t_*$. The origin of transverse coordinates can vary deterministically. Two paths are $\delta$-close if at every layer their $x$ positions differ by at most $\delta$.

**Theorem 1.** Let $\mathcal F_T(B,\delta)$ be the event that there are two disjoint $\delta$-close paths on $[0,T]$ with all four endpoints in $|x|\le B$, each scoring at least $-B A$. Then for each fixed $B\ge1$,
$$
 \lim_{\delta\downarrow0}\limsup_{T\to\infty}
            \mathbb P(\mathcal F_T(B,\delta))=0 .
 \tag{D1}
$$
The same holds for paths in two independent arrays, one path per array, dropping disjointness. All constants and limits are uniform in the specified sense. In particular there is a deterministic finite list of pairs of separated tubes for disjoint geodesics, as made precise at the end of the proof.

The comparison in [68, Section 1](../68-counts/proof.md) bounds the probability in the first version by that in the independent one, using the finite list of ordered pairs of eligible vertex sequences. The score conditions are increasing and the remaining requirements on the sequences are deterministic. We prove the independent version. The proof uses the method of [60, Sections 16–17](../60-brownian/tex/limit.tex) with a selection of earlier records. We give the details to address the lack of scaling assumptions away from the records.

## 1. Limiting kernels on a countable set of times

Let $\mathbb D$ be the dyadic times in $[0,1]$. A dyadic interval will mean any interval of positive length with both endpoints in $\mathbb D$. Along any sequence of records tending to infinity one can pass to a subsequence on which the functions
$$
 \mathcal K^T_{s,t}(x,y)
  = K_{\lfloor Ts\rfloor,\lfloor Tt\rfloor}(i,j)/A ,
 \quad x=x(i,\lfloor Ts\rfloor),\quad y=x(j,\lfloor Tt\rfloor),
 \qquad s,t\in\mathbb D,\quad s<t
$$
converge jointly in law, locally uniformly in space, to continuous kernels $\mathcal K_{s,t}$. Use zero for unattainable entries in defining the functions and interpolate linearly in each coordinate on the two spatial meshes. Each compact contains only attainable pairs for large $T$, for each fixed $s<t$. Indeed $W/T\to0$. By (K2) the interpolated kernels and their spatial Hölder constants for some common exponent $\theta>0$ are tight on each compact, simultaneously for all $t-s$ bounded below by any fixed positive number. For distances less than one mesh spacing the linear interpolation bound follows by using the fraction of a step traversed, splitting if necessary at a mesh point. For larger distances the extra spacing is absorbed into the distance bound. Uniform boundedness and equicontinuity imply precompactness on compacts. Taking summable losses gives tightness on the countable product, a complete separable metric space in the locally uniform topologies. Use weak subsequence compactness. The simultaneous estimates pass by closedness on finite collections, then countability. In particular the spatial Hölder constants are almost surely finite on each compact for any fixed positive minimum duration. Kernels on intervals with disjoint interiors are independent, since each counted layer belongs to at most one such interval.

One may include the prefactor $X$ in (K1) in the convergent subsequence, and use a Skorokhod representation with almost sure convergence. Then for some $c,\theta>0$ there is almost surely a finite $L_B$ for each integer $B$ with
$$
 \mathcal K_{s,t}(x,y)
   \le L_B(t-s)^\theta-c (t-s)^{-\theta}|x-y|
       \quad\text{if }|x|\le B\ \text{or } |y|\le B .
 \tag{D2}
$$
Indeed take limits at each pair of times from (K1) by approximating endpoints in arbitrary compact sets. The same prefactor works on all the time pairs. Almost surely for every $s<u<t$ in $\mathbb D$ and every $x,y$ we have
$$
 \mathcal K_{s,t}(x,y)=\max_{z\in\mathbb R}
     \{\mathcal K_{s,u}(x,z)+\mathcal K_{u,t}(z,y)\}.
 \tag{D3}
$$
For this use the discrete maximum with mesh endpoints converging to $x,y$. A maximizing middle station stays bounded in transverse units, since both pieces have the bounds from (K1) at the outer endpoints and the full score converges. All statements about the mesh refer to feasible middle stations, which are deterministic given the endpoints and the times. Thus only the kernels and the prefactor are used in this coupling. Passing to converging subsequences of the maximizing positions proves attainment with the desired value. Each prescribed $z$ also has feasible approximations, giving the other inequality. Local uniform convergence and the bounds work simultaneously on all compact sets.

On a dyadic interval $[a_0,b_0]$, give a continuous real path $f$ score
$$
 \mathcal S(f)=\inf_{\substack{a_0=u_0<\cdots<u_m=b_0\\u_i\in\mathbb D}}
        \sum_{i=1}^m \mathcal K_{u_{i-1},u_i}\big(f(u_{i-1}),f(u_i)\big).
 \tag{D4}
$$
By (D3) refinement decreases the sum, so this score is additive at dyadic cuts with $-\infty$ allowed. A maximizing path is one for which the sum always equals the one-step value. It is maximizing on every dyadic subinterval. A list on all dyadic times with all its sums bounded below extends uniquely to a continuous path. Indeed if the endpoint positions and the negative of the lower bound are at most $B$ in absolute value, any intermediate position is bounded by (D2) applied to the two pieces. Any two dyadic positions then have kernel score at least $-B-2L_B$ between them by bounding the two outside pieces above. By (D2) in the enlarged window they differ by at most a finite random multiple of $|t-s|^\theta$. The same bounds work on any finite mesh with the given lower bound on the sum. Thus maximizing paths exist for each pair of endpoints by taking successively finer meshes, using (D3) for the maxima and subsequence compactness of their linear interpolants. Each fixed partition sum in the limit attains the full value.

For measurability of existence events we may bound the uniform norm and Hölder constant by a positive integer, then increase this integer. The resulting deterministic path spaces are compact. A score lower bound or maximization is a countable intersection of closed conditions on kernels and paths. Projection along the compact parameter preserves closedness, also with any further closed conditions. Positive minimum distances on a compact interval can use a countable union of lower bounds. This applies also to a path tested with two kernel samples.

## 2. Two local properties

For any dyadic $[s,t]$, nondegenerate compact intervals $I,J$ and continuous deterministic functions $p,q$ on them, the variable
$$
 \max_{x\in I,y\in J}\{p(x)+\mathcal K_{s,t}(x,y)+q(y)\}
 \tag{D5}
$$
has density bounded by a constant depending only on $s,t,I,J$ and the fixed parameters. Approximate by mesh maxima, using offsets $A p(x),A q(y)$ and (K9) of [67](../67-kernels/density.md) in a fixed enlarged window. Local uniform convergence makes the mesh maxima in $A$ units converge to (D5). Testing open intervals gives the assertion by weak convergence. The functions may be fixed by independent data.

Second, take two intervals $I,J$ of radius $\zeta>0$ and center distance at least $10\zeta$. The restrictions of $\mathcal K_{s,s+h}$ to $I^2,J^2$ can be coupled to independent versions, with mismatch probability at most
$$
 C\exp[-c(\zeta h^{-\kappa})^\theta]
 \tag{D6}
$$
when $\zeta h^{-\kappa}$ is sufficiently large and $h>0$ is dyadic with $s+h\le1$. Indeed, writing $m=\lfloor T(s+h)\rfloor-\lfloor Ts\rfloor$, we have $w_m/W\le C h^\kappa$ by (E5) for fixed $h$ and large $T$. In the discrete approximation use disjoint tubes of radii $3\zeta W$ stations around the two moving centers. For each tube replace all weights outside it by a fresh independent array, different for each tube. This makes the two new restrictions independent. In each comparison to the tube restriction, all kernels on the corresponding square agree except with the indicated probability. Launch two stationary rays back from the last layer at transverse offsets $\pm2\zeta$ from its center. By (PF16) through row $m$ their deviations in station units are at most $\zeta W/2$ with the stated error, allowing rounding. They enclose the endpoints, including the one mesh step for interpolation. A maximizing path cannot cross either ray and return by uniqueness on every subinterval. As in (K16), this assertion about equality of kernels uses the given interval only, though independent extensions can be used to bound its probability. Apply it to both original and new arrays on each tube. Take a further joint subsequential limit using tight marginals. The event of equality of functions on each closed square is closed, so its lower probability bound passes to the limit. This proves (D6). We may take independent such couplings on disjoint time interiors with independent kernels on the gaps.


## 3. Meetings and disjointness in a limit

Choose an integer $p$ with $p\theta>2$, using the common spatial Hölder exponent of the limit kernels on intervals bounded below in duration. Almost surely on all dyadic intervals, any two maximizing paths that agree on no interval of positive length meet at most $p$ times.

Here are the details. Suppose two maximizing paths $f,g$ meet at two real times $u<v$ and a dyadic partition has exactly two cuts $c,d$ strictly between those times. In the maximizing sum for $f$ replace the positions at $c,d$ by those of $g$. This preserves the value. To see it, add temporary dyadic cuts $s\downarrow u$ and $t\uparrow v$ with $u<s<c<d<t<v$, taking the positions of $f$ there. The sum between $s,t$ through $g(c),g(d)$ is
$$
 \mathcal K_{s,t}(g(s),g(t))+o(1)
$$
by maximization and the common spatial modulus on the outer links of lengths bounded away from zero. Reversing the roles of $f,g$ and using (D3) shows that this is at least $\mathcal K_{s,t}(f(s),f(t))+o(1)$. Extending by $f$ and dropping the temporary cuts can only increase the sum. Since the modified sum is at most the endpoint maximum and no longer depends on the temporary cuts, equality follows.

Fix dyadic times $s_1<\cdots<s_p$ strictly inside the domain $[a_0,b_0]$ and put $t_i=s_i+h$ for $h=2^{-j}$ small enough for strict separation and interiority. Use rational intervals $I_i,J_i$ of common rational radius $\zeta>0$ with centers at distance at least $10\zeta$ for each pair. For endpoints $x,y$ let $V_0(x,y)$ be the maximum partition sum through the cuts
$$
 a_0,s_1,t_1,\ldots,s_p,t_p,b_0
$$
with positions at $s_i,t_i$ in $I_i$. Let $V_i$ denote the same value with only the $i$th pair of constraints replaced by $J_i$. These functions are continuous by compactness. The probability of
$$
 V_0(x,y)=V_1(x,y)=\cdots=V_p(x,y)
              \quad\text{for some } |x|,|y|\le B
 \tag{D7}
$$
tends to zero as $h\downarrow0$ for fixed $B$.

Indeed use (D6) independently at each of the $p$ intervals, at total error tending to zero. In the independent experiment condition on all gaps and all restrictions to $I_i^2$. Now $V_0$ is fixed. For fixed $x,y$ the $p$ alternatives are conditionally independent, each of form (D5) on $J_i^2$ with offsets obtained by maximizing over the other constrained positions on the two sides of $[s_i,t_i]$. They are continuous, fixed by the conditioning and do not depend on the other alternative squares. Bound the Hölder constants of the first and last gap kernels on the relevant compact sets by $R$. This is a test on the conditioning data and it bounds the endpoint moduli of all these maxima by holding the intermediate positions fixed. For a grid of mesh $e$ on $[-B,B]^2$ of size at most $C_B e^{-2}$, the event (D7) would force all $p$ differences from $V_0$ to have magnitude at most $4R e^\theta$ at a common grid point. By (D5) its conditional probability under the modulus test is at most
$$
 C_B e^{-2}(C_h R e^\theta)^p ,
$$
where the constant can depend on the fixed intervals and times. Let $e$ decrease to zero first, then $R$ increase to infinity, at fixed $h$. This gives probability zero in the independent experiment, proving the desired limit in the original one.

If there are $p+1$ meetings with no common interval, between successive meetings there is a component of $\{f\ne g\}$ with meetings at its two ends. Take $s_i$ strictly inside these $p$ components and $I_i,J_i$ containing the respective positions strictly inside. We can use a common small radius. For all sufficiently small $h$ these constraints work also at $t_i$. The two-cut switch on each component shows (D7) at the endpoints of $f$. For each countable choice of the data this eventual event has probability zero, proving the meeting assertion.

There is also almost surely a finite bound on the size of a family of mutually disjoint continuous paths on a fixed dyadic interval, staying in $[-B,B]$ and each scoring at least $-B$. We justify this transfer carefully because the limiting paths need not have discrete maximizing approximations with their original endpoints.

First, the count in Proposition 1 of 68 is still bounded in probability if one counts **any** mutually disjoint paths of score at least $-B A$ with endpoints in the designated window on $[0,T]$. In its proof, (K1) gives a stretched exponential bound on the radius of all such paths from their starting positions and score threshold. It then bounds every partial score above with that type of tail in $A$ units. These were the only further properties used before (C2), so the same stretched exponential count bound holds. On a fixed dyadic subinterval $[s,t]$ in the scaling limit the corresponding discrete duration is within fixed factors of $T$. The bound thus applies there with threshold $-(B+1)A$ and window $[-B-1,B+1]$ in the original units by record comparability, with constants allowed to depend on $s,t,B$.

On the indicated limit interval require $k$ such paths, pairwise distances at least $\epsilon>0$ throughout. Impose also that for time differences at most $d=2^{-j}$ their oscillations are at most $\epsilon/1000$. Use $j$ large so $d$ divides both endpoint times. At each step of length $d$ take a fixed finite grid of centers covering $[-B-1,B+1]$ to distance $\epsilon/1000$. In the discrete approximation test for every such center and step that all kernels across the step between positions within $\epsilon/100$ of the center agree with their restrictions to the tube of radius $\epsilon/10$. By the two enclosing rays argument of (D6), the upper limit of the failure probability as $T\to\infty$ is at most
$$
 C_{B,\epsilon}d^{-1}\exp[-c(\epsilon d^{-\kappa})^\theta] .
 \tag{D8}
$$
For each fixed $d$ the rounded cut positions of any witnessing limit paths give, in the coupled kernels for all sufficiently large $T$, $k$ lists with sums at least $-B-1$ in the original $A$ units. Indeed each limiting partition sum is at least $-B$, and there is local uniform convergence at these finitely many times. Take for each step a grid center near the starting position of its path. Within each step the chosen tubes are pairwise disjoint, and their inner windows include both rounded positions for large $T$. The existence of these lists with the score, window and separation bounds only uses the mesh kernels, so no coupling of underlying maximizing paths is required. In the original discrete experiment outside the failure event, optimizing between successive listed positions gives $k$ disjoint paths of the required full scores, also disjoint at the cuts. Taking probabilities, the limit witness event with the restrictions has probability bounded by the count tail for $k$ plus (D8), by the eventual implication. Send $d$ to zero, then $\epsilon$ to zero. Continuity and the strictly positive pairwise distances for any finite disjoint family on a compact interval justify these limits. Sending $k$ to infinity proves the assertion. We may intersect over integer bounds and dyadic intervals.

## 4. Two independent limits

For any fixed deterministic continuous path on a dyadic interval $[s,t]$ the score (D4) is $-\infty$ almost surely. To prove this, use (E13) at $T$ for arbitrarily large fixed $L$. There is a record $H\in[c T L^{-P_0},T/L]$ with uniform parameters. Take a power of two $M$ so that $(t-s)T/M\in[H,2H)$, assuming $L>2/(t-s)$. At fixed $L$ we can pass to a further subsequence with $M$ constant, since $c_{s,t} L\le M\le C L^{P_0}$. Use the $M$ equal dyadic steps of this interval. After rounding times the durations are between $H/2$ and $3H$ for large $T$, hence are records with fixed parameters **independent** of $M,L$. Write $F=A_H$.

Round the prescribed positions to the nearest stations. For each step use (C6) at its own duration and scale. Clip the score there from below as in that lemma and divide by $F$. The resulting variables are independent between the steps, have means at most $-c<0$ and second moments at most $C$ uniformly, since all step scales are comparable to $F$. By Chebyshev's inequality their sum is at most $-c M/2$ except with probability $C/M$. The same upper bound holds for the original sum in $F$ units. By (E1),
$$
 M F/A\ge c_{s,t} M^\eta.
$$
Passing to the limiting partition sum gives probability at most $C/M$ of exceeding $-c'_{s,t}M^\eta$ by the open-set inequality for convergence in law. The original subsequence already determined the law of the limit kernels. Thus for arbitrarily large $L$ we have such a partition estimate in this same law. The infimum (D4) is almost surely $-\infty$.

Two independent copies of the limiting kernels almost surely have no common maximizing continuous path on any positive-length dyadic interval. To see this, fix a first sample on the full-measure event of Section 3. On any such interval its maximizing paths staying within $[-B,B]$ have a finite subcollection such that every path agrees on a positive-length interval with some member of the subcollection. Otherwise select an infinite sequence with no pair sharing any interval. Each pair meets at most $p$ times. Take $p+1$ strictly separated closed dyadic subintervals of positive length. For each pair of paths record the first subinterval on which they are disjoint. There is an infinite subsequence with a common choice for all pairs. Indeed select one element and an infinite set of later elements with the same choice against it, then repeat within the remaining set. Of the selected elements retain those with one choice repeated infinitely often. Their restrictions to that subinterval are disjoint and maximizing. They have a common lower bound on scores by continuity of the corresponding kernel on $[-B,B]^2$, contradicting the disjointness bound.

In the second sample a common maximizing path would give finite score to a fixed member of that finite list on a positive-length dyadic subinterval. This has probability zero by the deterministic-path argument. The common-path event is measurable as described in Section 1, so one may integrate the zero probabilities of its sections without selecting the finite list measurably. Use countably many integer bounds $B$ and dyadic intervals.


## 5. Transfer back to finite records

For independent arrays first consider the event $\mathcal E^*_T(B,\delta)$ of two $\delta$-close paths with endpoints in $|x|\le B$, each scoring within $\delta A$ of its own endpoint maximum. Then
$$
 \lim_{\delta\downarrow0}\limsup_{T\to\infty}
             \mathbb P(\mathcal E^*_T(B,\delta))=0 .
 \tag{D9}
$$
Otherwise take a sequence $T\to\infty,\delta\downarrow0$ along which the probabilities stay bounded below. Include the event indicator and, on the event, a selected pair of lists of transverse positions at $\lfloor Ts\rfloor$ for each dyadic $s$ (use zeros on the complement). The selection can be made by a fixed ordering of the finitely many possible path pairs. These positions are bounded in probability by (K1) and (K2). Pass to a further joint limit with the kernels in Section 1 for both arrays. The limiting kernels are independent copies. In an almost sure representation where the limiting indicator is one, an event of positive probability, the two lists agree at all dyadic times. For each fixed dyadic partition the sum of the maxima through these positions in either limiting array is at least the endpoint maximum. Indeed the discrete sum is at least the qualifying score and the error vanishes, with the convergence locally uniform in space. Thus equality holds by (D3) for every partition. This common list extends to a common maximizing path by Section 1. This contradicts Section 4, proving (D9).

Now take the score condition of (D1) in the two independent arrays. Use a smaller record $H$ from (E13) with $L\ge2$ large but fixed and $T\to\infty$. Use the $M=\lfloor T/H\rfloor$ full steps of size $H$ and the bins in (C8). Put $F=A_H,u=w_H$. Outside an event of probability at most $C_B e^{-c M}$ the bin lists of the first path are among at most $\exp(C'_B M)$ deterministic lists, and on each of these at most $M/8$ steps have a jump larger than a fixed $D$. On each remaining step the first path's endpoints are in windows of radius $(D+2)u$ stations about the line of velocity $v$ through the center of its initial bin. If $\delta W\le u$, the second path's endpoints are in those of radius $(D+3)u$.

Choose $\epsilon>0$ with $2e^{C'_B}\sqrt\epsilon<1/2$. Use (D9) for the fixed parameters of the earlier records and these windows to choose $\delta_0>0$ so that the probability of the local event $\mathcal E^*_H(D+3,\delta_0)$ is at most $\epsilon$ for all sufficiently large $H$ and each translated window. For a fixed bin list tests on the steps use disjoint counted layers. Thus the probability that some list has at least $M/2$ such successes is bounded by
$$
 e^{C'_B M}2^M \epsilon^{M/2}\le 2^{-M}.
 \tag{D10}
$$
For each path, the sum of deficits from its own step maxima is at most the full endpoint maximum minus its score. Indeed concatenating the maximizing steps and the unchanged remainder gives a full path. By (K1) and the given score threshold this sum is at most $C_2 A$ outside an event of arbitrarily small probability, uniformly in all qualifying paths in both arrays. Thus at most
$$
 2 C_2 A/(\delta_0 F)\le C C_2 M^{1-\eta}/\delta_0
$$
steps can have a deficit above $\delta_0 F$ for either path. Take $L$ sufficiently large after $C_2,\delta_0$ to make this at most $M/8$. Since $W/u\le C T/H\le C L^{P_0}$, for all sufficiently small fixed $\delta$ we have $\delta W\le\delta_0 u$ (reduce $\delta_0$ to at most one). Then the close paths force at least $M/2$ local successes except for the stated errors. Use (D10), and let $L$ grow arbitrarily large and the loss for $C_2$ be arbitrarily small. This proves (D1).

## 6. A deterministic list of tubes

**Corollary 2.** Given $B\ge1$ and $\epsilon>0$, there is a fixed integer $m\ge1$ with the following property for all sufficiently large records $T$. On the $m$ time intervals between layers $\lfloor iT/m\rfloor$, make a deterministic finite list of pairs of disjoint tubes of the form $|x-z|\le r$, of fixed radius $r>0$ and contained in $|x|\le B+2$, with number bounded independently of $T$. Except with probability at most $\epsilon$, every two disjoint paths staying in $|x|\le B$ and maximizing for their respective endpoints on $[0,T]$ use one listed pair on its specified interval, both paths in the half-radius interiors throughout. The property is testable on the weights of the interval $[0,T]$ alone.

Indeed by (K2) for these endpoints all such scores are at least $-B_1 A$ with $B_1\ge B$ fixed outside probability $\epsilon/3$. By (D1) fix $\delta\in(0,1)$ so that except for a further $\epsilon/3$, every such pair differs by more than $\delta$ somewhere. Require (K1) with prefactor large and fixed at remaining cost $\epsilon/3$. Each subpiece has score bounded below in $A$ units by a fixed negative constant, by subtraction of the other two pieces. Thus (K1) at durations at most $2T/m$ ensures each piece has diameter at most $\delta/100$ once $m$ is sufficiently large. At the separation layer use an interval containing this layer and take centers from a fixed grid covering $[-B,B]$ to distance $\delta/100$. The chosen centers are separated by at least $0.9\delta$. Take $r=\delta/8$ and list all such pairs at each time interval. The asserted property follows and can be tested by finite search. Each listed interval has duration comparable to $T$ with fixed constants, a record with adjusted parameters, so its own scales are comparable to $W,A$.

