# Two surviving changes at a given age

Use the notation of [34](../34-ages/size.md) and the stationary line process of 35. At station zero take each possible first coordinate $l$ there and each second coordinate $i$ with $l\to i$ at the ordinary input $H$. Use the finite measure $\nu$ with weights $a_l a_i/r$ over these choices and inputs, together with independent future clocks. The three coupled profiles start at $H,H+e_l,H+e_l+e_i$. For $u\ge0$ let $x_u,y_u$ be the lengths in **departure sites** of the two ordered discrepancy intervals at age $u$. Let $G_u$ be the event that both differences still occur at some coordinates, allowing first phases, and $G_u^D=\{x_u y_u>0\}$. Define
$$
 b(u)=\nu(G_u),\qquad b_D(u)=\nu(G_u^D).
$$
Here $b(u)$ denotes a mass, distinct from the constant clock rate $b$. The first function is nonincreasing, since copies which agree cannot acquire a difference again.

**Theorem 6.** For all sufficiently large $t$, with $n=W(t)$,
$$
 b(t)\asymp\frac1{tn},\qquad
 \int_t^\infty b_D(u)\,du\asymp \frac1n,\qquad
 \int_t^\infty (b(u)-b_D(u))\,du\le C b(t).
 \tag{CE11}
$$
Furthermore
$$
 \lim_{d\downarrow0}\limsup_{t\to\infty}
 n\int_t^\infty \nu\big(G_u,\ \min(x_u,y_u)\le d n\big)\,du=0.
 \tag{CE12}
$$
For each fixed $B\ge2$ and $A\ge4$ we also have
$$
 n\int_t^{Bt}\nu\big(G_u^D,\ \max(x_u,y_u)\ge A n\big)\,du
 \le C_{B,p} A^{-p}
 \qquad(1\le p<\infty).
 \tag{CE13}
$$
These are estimates for the two surviving discrepancies from a common source. The sampling in (CE12) has no factor $K_n(x,y)$.

## 1. Survival bounds

By (AG10) with separation one and (AG7),
$$
 \int_t^\infty b_D(u)\,du=P_1^*(u>t)\le C/n .
$$
For the lower bound choose $k=\lceil C_0 n\rceil$ with $C_0$ fixed large, so $P_k^*(u\le t)\le1/4$ by (AG7). Then $P_k^*(u>B_0t)\le1/4$ for some large fixed $B_0$, by (SG1). Using $K_k\le k$ on $G_u^D$ and zero off it gives
$$
 \int_t^{B_0t} b_D(u)\,du\ge (2k)^{-1}.
$$
Monotonicity of $b(u)$ now gives its lower bound in (CE11).

If $G_u$ holds but $G_u^D$ fails, some nonempty discrepancy consists of a single first-phase site $P_j$. The two corresponding copies agree at every departure site. With fixed positive probability there is an opportunity at $P_j$ within the next unit of time and none at $D_j$ during this unit. The difference cannot reach another site before this opportunity since only $D_j$ uses $P_j$. It then disappears by the common upper bound. Thus
$$
 c (b(u)-b_D(u))\le b(u)-b(u+1).
$$
Integrate this inequality from $t$ to infinity to get the third bound. In particular $b(t)\le(2/t)(C/W(t/2)+C b(t/2))$. First use $b(t/2)\le\nu(1)$ to get $b(t)\le C/t$, then use this estimate and $W(t)\le C t$ to obtain the upper bound of (CE11).

## 2. Sampling a boundary

In the stationary sweep at terminal time zero, each adjacent pair of terminal departures has a unique backward merger. At the opportunity of this merger there are two children in forward time. Their descendant sets of terminal departures are disjoint consecutive intervals, both containing one of the two tested departures. The unique boundary between those sets is exactly that adjacent pair. For a fixed merger its two child intervals, when both are visible, therefore determine a single adjacent boundary. They are finite at finite ages by finite propagation.

For any nonnegative translation-invariant test $f$ of the merger age and of the two ordered descendant lengths, the expectation at the boundary between terminal stations 0 and 1 is
$$
 \int_0^\infty \nu\big[\mathbf1_{G_u^D}\, f(u,x_u,y_u)\big]\,du .
 \tag{CE14}
$$
This is the insertion calculation (OR7) of [35](../35-order/ancestors.md) with both orientations and the descendant lengths retained. In detail, at a splitting opportunity a path edge at $l$ splits into two, of coordinates $l,i$ in that order, with input law given by (OR1) and opportunity rate $a_i$. Their descendant sets are exactly the two discrepancy intervals on the three inputs. This last assertion follows by concatenation of the three-state path as in 35, testing each of the countably many terminal sites. The insertion identity first holds on bounded time intervals and over any finite set of source coordinates, directly on the stationary line with the individual clock insertion formula. Sum by Tonelli. Translating the source to station zero sums over target locations and exactly one target boundary occurs when both lengths are positive. This proves (CE14).

## 3. Small and large lengths

If the merger age exceeds $t$, its boundary is present in the age-$t$ partition. Each of the two descendant intervals is a union of cells of the age-$t$ partition, since the two children are born earlier in forward time. If the smaller has length at most $dn$, there is another distinct age-$t$ boundary within $dn$ of this one. Indeed the outer end of that finite interval is a boundary as well. Use (CE14), average over $n$ consecutive target boundaries by translation, and use the expectation assertion of [Theorem 5](simplicity.md). This gives (CE12) restricted to $G_u^D$. The extra part times $n$ is $O(1/t)$ by (CE11).

If $u\le Bt$ and one child interval has length at least $An$, all its sites have coalesced by age $Bt$. At a specified boundary, one of the two adjacent departures must therefore have the same ancestor as a departure $\lfloor An/2\rfloor$ stations farther out on its side. When averaging over $n$ consecutive boundaries, this implies that one of two **deterministic** intervals of length at least $An/2-n-2$ has coalesced by age $Bt$, using physical order. For example for boundaries between $j,j+1$ with $0\le j<n$, a long right child ensures common ancestry for $n,\ldots,1+\lfloor An/2\rfloor$ and a long left child for $n-1-\lfloor An/2\rfloor,\ldots,0$. The probability is at most $C_{B,q}A^{-q}$ for each $q$ by (OR5) and (SG1). The number of tested boundaries of age greater than $t$ is bounded in second norm by (CE4). Thus Cauchy–Schwarz, (CE14) and $q=2p$ prove (CE13). Ages at the deterministic endpoints have probability zero by (CE14). $\square$


## 4. The profile sampled at a surviving boundary

Under $\nu$, on $G_u^D$ translate the terminal configuration so that the departure boundary between the two children is between stations zero and one. Use downstream indices. For the bottom terminal profile $Y^0$ write, at mesh points and then by linear interpolation,
$$
 X_{t,u}(j/n)=\frac{D_j(Y^0)-D_0(Y^0)+\lambda j}{\sqrt n}.
$$
One may equally use the middle or top terminal profile. Use the probability law on ages $u\in[t,\infty)$ and experiments obtained by restricting $du\,d\nu$ to $G_u^D$ and normalizing by $\int_t^\infty b_D$. This is the law at a surviving boundary.

**Corollary 7.** Under this probability the family
$$
 (u/t,\ x_u/n,\ y_u/n,\ X_{t,u})
$$
is tight as $t\to\infty$ in $[1,\infty)\times(0,\infty)^2\times C(\mathbb R)$, with locally uniform topology for profiles. For every fixed $R>0$ the sup norm of $X_{t,u}$ on $[-R,R]$ has bounded moments of each fixed order. Also for $0<\theta<1/2$,
$$
 E \left(\sup_{z\in\mathbb R}
       \frac{|X_{t,u}(z)|}{(1+|z|)^{1/2+\theta}}\right)^q
       \le C_{\theta,q},\qquad 1\le q<\infty .
 \tag{CE15}
$$

**Proof.** Use (CE11) and (SG1) for the age tail, (CE12) for the lower length tail and (CE13) after truncating age for the upper length tail. Formula (CE14) also holds with the profiles from the three images retained, evaluated relative to the boundary. In the sweep construction each of those profiles lies between the ordinary terminal profile and that profile plus one everywhere, by monotonicity and translation covariance. Thus after centering at the boundary and scaling, the discrepancy from the corresponding spatial translate of the ordinary profile is at most $1/\sqrt n$ in sup norm. This comparison uses the fact that each profile differs coordinatewise by a number in $[0,1]$.

Average over $n$ consecutive boundaries as in Section 3. Any nonnegative test bounded above at those boundaries by a common random bound $Z$ has expectation under the normalized law at most $C\|Z\|_2$, by (CE4), Cauchy–Schwarz and (CE11). Here the count of eligible boundaries is exactly the number of changes at age $t$ on that window, up to the null event of an exact meeting time. For the sup norm on $[-R,R]$ use twice the supremum of the ordinary centered profile relative to station zero on $[-R-2,R+2]$ plus $1/\sqrt n$ as the common bound. Its moments of any fixed order $q$ are at most $C_q(1+R)^{q/2}$ by (ST1) and dyadic summation. Use powers of this bound as $Z$ to get the assertion for all moments. Summing over dyadic ranges proves (CE15). For local tightness apply the same comparison to the event of excessive modulus of continuity on the interval, using the ordinary modulus on the enlarged interval with tolerance decreased by $2/\sqrt n$. Tightness of the ordinary moduli follows from (ST1). This proves the corollary. $\square$

