# A spatial locality obstruction at fixed positive atom

Use i.i.d. delays with mass $q$ at zero and rate-one exponential conditional on positivity. Work with right-moving binary contours as in [Theorem 6](ring.md). Each active 10 rings at rate one, initiating a swap. Each newly activated pair swaps instantly with probability $q$, independently, and otherwise starts a fresh rate-one clock. Throughout this note $0<q<1/2$, so each cascade is finite almost surely by the bound of two new activations per swap.

**Theorem 7. Author proof.** There is $q_*>0$ such that the following holds for every fixed $0<q<q_*$. No translation-invariant law $\mu$ on binary configurations on $\mathbb Z$ satisfying the stationary generator equations for all local tests has a bounded continuous version $\phi$ of the log conditional odds
$$
\log\frac{\mu(\eta_0=1\mid\eta_j,\ j\ne0)}
{\mu(\eta_0=0\mid\eta_j,\ j\ne0)}
$$
with
$$
v(r)=\sup_{\eta=\zeta\ \mathrm{on}\ [-r,r]\setminus\{0\}}
|\phi(\eta)-\phi(\zeta)|=o(r^{-3}).
\tag{NL1}
$$
The version depends only on the outside of site zero, and boundedness requires both conditional probabilities uniformly positive. In particular exponentially decaying variation of bounded log conditional odds is impossible. This is a restriction on worst-case spatial conditioning. It does not exclude rapid decay of ordinary correlations or a Brownian limit.

## Step 1. Three customers at fixed positive atom

We first strengthen the three-customer calculation of [Theorem 4](resolvent.md). Use the notation of that theorem for the finite-customer gap generator $L_q$, $V_q=L_q-a_q L_0$, $R=1+|y|$, $M=\sum_{i<N}(1+y_i)^{-2}$. For $N=2,3$ the conclusions of Theorem 4 hold at $\gamma=0$ with the stronger weight
$$
w_1=1+R M.
\tag{NL2}
$$
Here are the changes to the estimates, with the same constants convention as in that proof.

In (NR3) replace the factor after $\sigma^{-|d|}$ by $1+(R+\sigma)B(y,\sigma)$. This follows from (NR4) by summing over terminal gaps as there, since the terminal span plus one is at most $R+2\max_i|X_i-t-x_i|$. For the extra factor after $\sigma^{-3}$ in (NR6) and the corresponding factor in (NR9) use this same replacement. All linear and quadratic coefficient bounds and the cancellation by common translation there are unchanged. At a flat start $B(0,\sigma)\le N/\sigma$, so (NR10) and (NR11) hold at $\gamma=0$ in the new norm. The last integral of (NF9) in the proof of (NR1) costs $O(q)$ since $\int_R^\infty R\sigma^{-3}\,2\sigma\,d\sigma=2$, and the endpoint also costs $O(q)$.

On $1\le\sigma\le R$ the integral in Step 4 of Theorem 4 is bounded by
$$
Cq\int_1^R(\sigma^{-2}+M\sigma^{-1})(1+2R B(y,\sigma))\,d\sigma
\le Cq(1+R M).
$$
Indeed $B\le N/\sigma$, $\int_1^\infty\sigma^{-2}B\,d\sigma\le C M$ as proved there, and $\log R\le R$. For general mass-zero sources the corresponding integral in Step 5 is at most $C\int_1^R(1+2RN/\sigma)\sigma\,d\sigma\le C R^2$. On times at most one the ratio of weights after a displacement of size $k$ is bounded by $C(1+k)^3$, so the short-time proof there applies. This verifies all changes in (NR1), (NR2) and (NR12). The same convergent series yields existence and uniqueness in the indicated space. In particular at three customers, with $S_q=L_q^*\pi_3$ as in [Proposition 3](three.md), there is a unique $u_q$ of finite $\|\cdot\|_{w_1}$ solving
$$
L_q^*u_q=-S_q,\qquad \|u_q\|_{w_1}\le C q^2.
\tag{NL3}
$$

We claim that, uniformly for sufficiently small $q>0$ and all sufficiently large $s$,
$$
\sum_{s\le x+y\le C_1 s}|u_q(x,y)|\ge c q^2/s
\tag{NL4}
$$
with absolute $C_1>1$, $c>0$. Let
$$
\psi=-x^3+x+3xy(y+1)+y(y+1)(y+2),\qquad
d=x(x+1)(x+2)+3xy(y+1)+y(y+1)(y+2).
$$
Both polynomials take equal values at $(-1,y+1),(0,y)$ and at $(x,-1),(x,0)$. Also $L_0\psi=0$ as checked in [Theorem 2](finite.md), Step 5. Use $f_s=\psi h(d/s^3)$ with a smooth $h$ equal to one below $8$ and zero above $64$. On the nonnegative quadrant $d$ has cubic growth away from zero. Consequently for large $s$, $f_s$ equals $\psi$ on $x+y\le s+2$, vanishes past $x+y\ge (C_1-1)s$ for some fixed $C_1$, and has derivatives of orders $j=0,1,2,3$ bounded by $C(1+x+y)^{3-j}$ independently of $s$. Indeed on the transition region $1+x+y$ is comparable to $s$. The same derivative bounds with $1+x^++y^+$ hold in the quadrant enlarged by one in each direction, by the positivity of the cubic part on the nonnegative unit simplex and continuity. The two omitted-step equalities hold exactly for $f_s$. At interior sites the unrestricted three steps sum to zero, so the first Taylor terms cancel. At either face one can add the omitted steps by the equalities. Thus
$$
|L_0 f_s|\le C s\,\mathbf1_{\{s\le x+y\le C_1s\}}.
\tag{NL5}
$$

We also have the uniform bound
$$
|V_q f_s(x,y)|\le C q(1+R M),\qquad R=1+x+y,\qquad M=(1+x)^{-2}+(1+y)^{-2}.
\tag{NL6}
$$
To see this write $f_s$ as a function of the three customer positions through the two gaps. For each possible displacement Taylor expand on the straight line to the ordered final vector. The segment is ordered and the third derivatives are bounded. After subtracting $a_q L_0$, the remainder costs $O(q)$, since displacements of size at least two have third moment in the rates $O(q)$ by (NR5) and the one-transfer rates differ from the scaled ones by $O(q)$.

For an unblocked customer with gap $l>0$ before it, a rate-one jump has displacement $\min(J,l)$, where $\mathbb P(J=k)=(1-q)q^{k-1}$, $k\ge1$. For the leader use $J$. Thus the free first and second moments are $\mu_0=1/(1-q)$ and $a_q$, and the truncation errors are $-\mu_0 q^l$ and $O(q(1+l)^{-2})$, respectively. A blocked customer moves only during a multiple transfer, so its first and second coefficients in $V_q$ are $O(q)$. A mixed second coefficient is zero unless at least one gap vanishes, and is $O(q)$ there. Hence all quadratic terms are $O(q R M)$ by the derivative bound. From the linear coefficients subtract $\mu_0-a_q$ in every customer coordinate, which has no effect by common translation. The remaining coefficients are zero for the leader, $-\mu_0 q^l$ at a positive gap and $O(q)$ at a zero gap. The derivative in a customer's coordinate at a zero gap ahead of it is $O(R)$ by the vanishing forward difference and the second derivative bound. At gap $l>0$ raise the customer to the one ahead and integrate the second derivative, giving $O((1+l)R)$. This proves (NL6).

By (NT1), the degree-two term of $\langle S_q,f_s\rangle$ equals $q^2(\psi(0,1)-\psi(1,0))=6q^2$, and the remainder is $O(q^3)$ uniformly in $s$ by the geometric tails and the polynomial bound on $|f_s|$. Pairing (NL3) with $f_s$ and using (NL6) gives
$$
a_q\langle u_q,L_0 f_s\rangle=-6q^2+O(q^3).
$$
Now (NL5) implies (NL4).

## Step 2. A spatial conditional law forces pointwise balance on periodic strings

Suppose $\mu$ has the asserted conditional odds. Initially use only boundedness and continuity. Write $B=\sup|\phi|$. Every cylinder of a given length has positive probability by successively conditioning each site on all others and using the lower bound $(1+e^B)^{-1}$ for both bit values. For a finite interval $I$ and words $w,u$ on it let $R_I(u,w;\eta)$ be the ratio of conditional probabilities of $u$ and $w$ given the exterior in $\eta$. It has a continuous version given by changing the differing bits one at a time, multiplying the corresponding translated odds or reciprocals. Indeed every finite pattern has conditional probability bounded below by $(1+e^B)^{-|I|}$ almost surely given the exterior, by the same conditioning argument. Consequently the single-site identities give the finite ratios for almost every exterior. Different orders of flips give the same continuous function by full support. These identities and their consistency upon enlarging $I$ hold everywhere by continuity.

Here is a generator description using all intervals of changed bits. For a word $w$ starting with zero and ending with one, let $\widehat w$ be its decreasing rearrangement. Let $A(w)$ be its number of 01 inversions, meaning ordered site pairs with a zero to the left of a one. For $I=[i,i+l-1]$ with $l\ge2$ put
$$
c_I(w;\eta)=\#10(w)+\eta_{i-1}+1-\eta_{i+l},\qquad
r_I(w;\eta)=q^{A(w)-1}(1-q)^{c_I(w;\eta)}.
\tag{NL7}
$$
An update replacing $\widehat w$ by $w$ on $I$ occurs at rate $r_I(w;\eta)$, with the exterior fixed. To verify this, start at a ringing 10 and label the consecutive ones to its left including the ringing one in right-to-left order. Label the consecutive zeros beginning with the ringing zero in left-to-right order. No bit beyond these runs can participate because any earlier active adjacent pair there still has a positive wait. The possible crossings of the labeled ones and zeros are indexed by a rectangle, possibly infinite. A crossing $(a,b)$ can occur when $(a-1,b)$ and $(a,b-1)$ have occurred, ignoring indices zero. This follows directly by preserving the relative order of the ones and that of the zeros. The crossed pairs form an order ideal. Conversely a proposed target word starting in zero and ending in one specifies exactly such an ideal on the indicated interval, consisting of its $A(w)$ inversions. Its first crossing uses the ringing clock and each other crossing needs one independent instant success. The remaining newly exposed 10 pairs are precisely the internal ones and those across the two ends, giving $c_I$ failures. The first and last bits change, so the interval is uniquely determined. This proves (NL7), including events ending in an exterior-adjacent failure.

Define the continuous local balance expression, which may depend on the full exterior,
$$
b_{i,l}(\eta)=\sum_{w}
r_I(w;\eta)
\left[\mathbf1_{\eta_I=w}R_I(\widehat w,w;\eta)-\mathbf1_{\eta_I=\widehat w}\right],
\tag{NL8}
$$
with the sum over the words of length $l$ in (NL7). There exist $C,c>0$, depending on $q,B$, such that
$$
\sup_\eta |b_{i,l}(\eta)|\le C e^{-c l}.
\tag{NL9}
$$
In fact $A(w)\ge l-1$ by the two end bits. The outgoing sum is at most $2^l q^{l-2}$. For the one possible incoming word, if $2k$ bits differ from the sorted word, there are $k$ misplaced zeros before $k$ misplaced ones. Thus $k^2\le A(w)$ and the incoming term is at most $q^{A(w)-1}\exp(2B\sqrt{A(w)})$. Both estimates decay exponentially in $l$. Importantly the assumed magnitude $B$ need not be fixed before choosing $q$.

Let $b_i=\sum_{l\ge2}b_{i,l}$, a continuous translate by uniform convergence. For a cylinder test on an interval $\Lambda$, stationarity and conditioning on the exteriors of the updated intervals give
$$
0=\int f(\eta)\sum_{I\cap\Lambda\ne\varnothing} b_{i,l}(\eta)\,d\mu(\eta).
\tag{NL10}
$$
Indeed before changing variables the rates of updates intersecting $\Lambda$ sum uniformly by the outgoing estimate in (NL9), since at each length there are at most $|\Lambda|+l$ possible intervals. Only intersecting updates affect the test. Integrating each updated term by the conditional ratio gives (NL8).

For any periodic configuration $\zeta$ take $\Lambda=[1,N]$ with $N$ a multiple of its period $d$, and take $f$ to be the indicator of $\eta_\Lambda=\zeta_\Lambda$ divided by its probability. In (NL10) the terms with $i<1$ contribute $O(1)$ by (NL9), leaving the conditional mean of $\sum_{i\in\Lambda} b_i$. For any $\delta>0$, continuity on the compact configuration space gives a fixed radius on which agreement determines $b_i$ up to $\delta$. The indices within that radius of the two ends have bounded contributions. Dividing by $N$, sending $N\to\infty$ and then $\delta\to0$ proves
$$
\sum_{i=1}^d b_i(\zeta)=0 .
\tag{NL11}
$$

## Step 3. Isolated configurations and the contradiction

Let $\eta^P$ have ones at a finite set $P$ of positions and zeros elsewhere. Periodically repeat this pattern with periods tending to infinity and a fundamental interval centered on the origin. For a term $b_{i,l}$ to be nonzero its interval must contain a one. Thus by (NL9) the sum of absolute values at each length over one period is at most $C |P|\,l e^{-c l}$, since each one lies in at most $l$ intervals modulo the period. This bound also holds on the whole line for $\eta^P$. For each fixed length there are only finitely many relevant starts in a common bounded region for large periods, so (NL11) by continuity and dominated convergence gives
$$
\sum_{i\in\mathbb Z} b_i(\eta^P)=0 .
\tag{NL12}
$$

Let $W(P)$ be the ratio of conditional probabilities of the pattern $P$ and the empty pattern in any enclosing interval, given the all-zero exterior. By the flip formulas this is independent of the enclosing interval and translation invariant. Normalize by the single-site activity $z=W(\{0\})$ and put
$$
\Pi_N(P)=W(P)/z^N,\qquad |P|=N.
$$
This is independent of the translation of the $N$ particle positions. Use the gap coordinates $y_j=X_j-X_{j+1}-1$ for $X_1>\cdots>X_N$. Multiplying (NL12) by $\Pi_N$ gives exactly $L_q^*\Pi_N=0$ in those coordinates. Indeed every ratio in (NL8) is the ratio of the two weights for the corresponding configurations, and (NL7) is the finite-customer generator in these coordinates. Each transition into a translation class has exactly one translate ending at a prescribed representative since there are finitely many particles and at least one. All sums converge by the preceding bounds.

Now use (NL1). If $P$ splits across a gap of size $r$ into groups $P_1,P_2$, with $N\le3$, then
$$
|\Pi_N(P)-\Pi_{|P_1|}(P_1)\Pi_{|P_2|}(P_2)|\le C(B) v(r).
\tag{NL13}
$$
This follows by adding the bits of $P_1$ first and then those of $P_2$. When adding a bit of $P_2$, deleting $P_1$ changes the log odds by at most $v(r)$ since the closest possible distance across the gap is $r+1$. All these products and their normalizations are bounded in terms of $B$.

For $N=2$, (NL13) makes $\Pi_2-\pi_2$ summable with weight (NL2) since $\pi_2=1$ off the zero gap. Uniqueness in Step 1 applied to the zero source implies $\Pi_2=\pi_2$. For $N=3$ split at the larger of $x,y$ when it is positive. The product trial $\pi_3$ in Proposition 3 then equals the normalized weight of the pair on one side times one for the isolated customer. Thus (NL13) gives
$$
|\Pi_3(x,y)-\pi_3(x,y)|\le C v(\max(x,y))\qquad(x+y>0).
$$
On $s\le x+y\le C_1s$ the total of $w_1$ is $O(s^2)$, since $\sum_{k\ge0}(1+k)^{-2}<\infty$. Thus the weighted mass of this difference is $o(1/s)$ on each such annulus, which implies finite $\|\cdot\|_{w_1}$ by geometric summation. By (NL3), $\Pi_3-\pi_3=u_q$. The annular upper bound contradicts (NL4) at the chosen fixed $q>0$, completing the proof.
