# Power convergence of variance first differences and a two-sided adjacent-block estimate

Use [Theorem 1.1 and its proof](../60-brownian/brownian.pdf) and [Theorem A](../61-fixed/fixed.md), including the notation for the order on the sites of the stationary system. Equations with section numbers refer to the paper and those numbered (A1)–(A10) refer to the fixed-lag proof. All assertions below apply with a fixed deterministic interior direction and rates $0<a<b/2$, with weight at each vertex the sum of independent exponentials of those rates, independently between vertices. Write
$$
 S_j(m)=B(0,m e_j)-m\mu_j,\qquad V_j(m)=\mathbb E S_j(m)^2 .
$$
The variance rate $\sigma_j^2$ is as in (1.3). Constants can depend on the rates and direction.

**Theorem B.** There exist $C<\infty$ and $\eta_*>0$, with $\eta_*<1$, such that for each $j=1,2$ and $m\ge0$,
$$
 |V_j(m+1)-V_j(m)-\sigma_j^2|
     \le C(1+m)^{-\eta_*} .\tag{B1}
$$
In particular $|V_j(n)-n\sigma_j^2|\le C' n^{1-\eta_*}$, and for all $m,n\ge1$
$$
 \left|\operatorname{Cov}\big(S_j(m),S_j(m+n)-S_j(m)\big)\right|
     \le C' \min(m,n)^{1-\eta_*} .\tag{B2}
$$
The bound in (B2) also holds for separated disjoint intervals of these lengths.

We work on the horizontal axis, with $p=\mu_1$, $r=1/p$, $\lambda=q(p)/p$ and speed $v$ as in (3.1). Denote by $\delta=\lim_{k\to\infty}q_k$ the limit of the spatial marks from Section 9 in the rate order $a,b$. Thus $\sigma_1^2=p^2(1-2\delta)$. The ordinary count at station zero is $N(t)=D_0(t)-D_0(0)$, and $N^+(t)$ is the count after a typical departure in the coupling (2.4).

## 1. Two observations at one station

Take an integer $n$ large and a real $n\le t\le2n$. Use the following terminals in the history comparison,
$$
 F=D_0\text{ at time }t,\qquad G=D_0\text{ at time }0.
$$
This choice of letters is in the order of Section 18. The two terminal names in the computation of (4.2) occur in the opposite order. Write $L_t$ for the ancestor of $F$ at zero and define
$$
 \chi_t=\mathbf1_{\{G\prec L_t\}},\qquad
 Z_t^\#=H_F-H_G-\chi_t=N(t)-\chi_t=N^+(t) .\tag{B3}
$$
The last equality is pathwise by (2.4), including when $G=L_t$. The law of $Z_t^\#$ is that of the post-departure count, even though $\chi_t$ is evaluated in the ordinary stationary experiment. Denote by $\tau$ the time back from zero to the first backward meeting of $G,L_t$. When $L_t=G$ put $\tau=0$ and give the observation the exceptional flag.

### 1.1. Meeting range and initial path bounds

The range (18.5) holds for this $\tau$ and meeting station, with error $O(n^{-2})$, uniformly in $t$. Indeed the two stations of the ancestral paths at time $-\sqrt n$ are centered at $-v(t+\sqrt n)$ and $-v\sqrt n$. With error smaller than any power of $n^{-1}$ each is within $vt/3$ of its center, by (11.7) at these two durations, since (8.2) gives $w(t+\sqrt n;p)\le C n^{1-\zeta}$ and the same upper bound at $\sqrt n$. On this event the ancestors are different, excluding $\tau\le\sqrt n$.

At time zero, $L_t$ is at a station between $-\lceil C n\rceil$ and $0$ with the same type of error, since every ancestor is at the same station or upstream, and (11.7) at duration $t$ controls the other end. It is therefore between $D_{-\lceil C n\rceil-1}$ and $D_0$ in physical order. If the ancestors of these two **fixed** departures have met by backward age $n^8$, so have those of $L_t$ and $G$ by monotonicity of the ancestor map. The probability of failure is at most $C n/w(n^8;p)=O(n^{-3})$ by (12.7) and (7.8), in addition to the preceding error. No independence of $L_t$ from the time-zero state was assumed. Use (3.6) on the path from $G$ through age $n^8$ to give the station bound $n^{10}$, allowing one adjacent station for the meeting opportunity.

Use both actual paths forward from the meeting and their common path traced backwards another time $\tau$. For (19.3) apply (11.7) at dyadic durations ending at the two respective deterministic observation times. At the ends of the three pieces the displacements $X$ relative to the meeting line, defined as in Section 19, then obey
$$
 |X(H)|\le C(\log n)^{P_0}w(H;p)
$$
except with probability $O(n^{-2})$, with $H=\tau+t$ for the piece to $F$ and $H=\tau$ for the other two. For the common earlier piece subtract the estimates from $G$ at ages $\tau,2\tau$. The bounds at these random durations follow from the simultaneous dyadic estimates, including both sides of updates, as in Section 19. All durations are at most $2n^8$ and the station ranges are polynomial. Apply the simultaneous secant bound in the proof of (19.3) with the upper duration enlarged to $2n^8$. Its cover is still polynomial, and the same choices of logarithmic parameters work. Start the iteration there at each of the stated values of $H$ separately. The proof uses only the bounds at the starting duration and $H\ge\sqrt n$ for the iteration to pass through $[2h_s,2M h_s]$ for the small scales $h_s$ used there. This proves (19.3) for all three pieces, uniformly in $t$.

All cuts used for (19.6)–(19.11) and the witnesses of Section 20 are before time zero on the ordinary flag. The secant calculation now gives (19.4)–(19.5) with the same probability errors. Indeed only (19.3), the two-sided meeting location and the word tests around prescribed cells enter that argument. All the latter use intervals of size $O(n^{1/8})$ at the meeting, far shorter than $\sqrt n$. Events defined in the proof by testing whole deterministic sequences still have the product clock laws. The estimates in Proposition 20.1, its translated form in the fixed-lag proof, and (19.1)–(19.2) therefore apply unchanged.

### 1.2. Geometry of the unequal terminal times

For an earlier cut take $C(l,Y)$ to be the extended cost from site $l$ at that cut to $Y$ at its own observation time. At time zero every path ending at $F$ has a site at or to the left of $G$ in physical order, since its station is at most zero and $P_0$ precedes $D_0$ physically. For $l<l'$ at the earlier cut a path from $l$ to $G$ and one from $l'$ to $F$ must therefore meet at or before zero. This holds also for extended paths by choosing a cut in any voluntary walk and using the nearest-neighbor rule. Exchanging continuations gives
$$
 C(l,F)+C(l',G)\le C(l,G)+C(l',F).
$$
In particular $\Delta(l)=C(l,F)-C(l,G)$ is nondecreasing on sites with finite costs. For raw selected paths, if the ancestors at the earlier cut are distinct, they have to be in order $F$ on the left and $G$ on the right, since at zero $L_t$ is at or to the left of $G$. When distinct, their order in the sweep is transmitted to $L_t,G$ at zero. Thus the last-minimizer rule and (B3) give precisely (18.3)–(18.4), with the event at different terminals read at the earlier time. When the two ancestors agree at a cut later than the meeting cell in forward time, the meeting test in that cell fails. This also covers $G=L_t$.

For a witness use $H_Y^{\rm old}$ at its respective observation time in all the formulas including (20.9). In (20.8)–(20.13) only the portion up to the common top of the local box is charged. The continuation is the *uncharged* cost to the terminal, so no additional time term is introduced. Indeed for consecutive points $p_1,p_2$ before zero, with original times $u_1,u_2$ and stations $j_1,j_2$, the added term in the middle is $\lambda(j_2-j_1)-r(u_2-u_1)$. It cancels against the endpoint terms in $P(p_1)$ and $R_Y(p_2)$ regardless of the final time of $Y$. The analogous cancellation gives (24.9) separately for each terminal. The witness difference remains in $\{z,z+1\}$. The exits beyond the two old sites satisfy (20.11) by the preceding Monge comparison. Thus the half-open side constraints, (24.6) and the exact integer adjustment (24.8)–(24.12) all hold in this experiment.


### 1.3. The observations and the comparison

Use the observed state at $-n^{20}$ and clocks through $t$ with the same exterior masks as in (18.8), and the adjusted integer (B3). In particular all the clocks from zero through $t$ are observed. Define the ordinary flag using the admissible coarsest cell of the first meeting in the common past, and use the exceptional flag if there is no such meeting, including when $L_t=G$. All admissible cells lie strictly before zero. A completion that meets in an admissible descendant already has $G\ne L_t$. Consequently (18.9)–(18.11) hold by the very same independence and disjoint partition, with the success test in this experiment. Although the word after zero is observed, the ancestor $L_t$ itself is not additional data.

The estimates in [the fixed-lag proof](../61-fixed/fixed.md) apply as follows.

* In Sections 1 and 2 of that proof the requirements on original paths follow from the estimates of Section 1.1 here. In particular (A5) follows by continuing on the two old paths after the cuts at distance $4t_j$ from the larger cell center, both cuts before zero. For (A6) the comparison from the last exit to each terminal uses just the identity in Section 1.2. The two paths on (19.13) are disjoint and calibrated for every successful completion with the observed finer cell, exactly as required in (A7). In the last application of (15.9) all costs from the tubes up to either terminal again use the known exterior, including the later word.
* In the prefix and suffix comparisons the regular words and tested rectangles end before zero. With the respective old terminal values and the order rule of Section 1.2, (A8)–(A9) and the arguments of Sections 3–4 of the fixed-lag proof apply. The conditions on $H^-$, its visible exterior and the two lists use no later data beyond what is allowed at the observations. The comparison of a temporal experiment with a spatial one requires the same grids and parameters only for the translated local construction. Their initial states, duration to the two terminals, terminal heights, observed integers and later exteriors can differ.
* In particular the estimates before (19.16) for (A7) and the other history tests before the final union in Section 4.3 of that proof have failure probability at most $C n^{-1}$ with any of the prescribed small fixed loss fractions. The constants are uniform for $t\in[n,2n]$. The bounded list comparison and the lower and upper masses of the suffix measures are also uniform. All parameters can be fixed for both experiment types by the order of choices in Theorem A, taking the required smaller loss fractions and larger fixed thresholds for the two types.

## 2. Conditioning on a prescribed integer

**Lemma.** There exist $C,\alpha_1>0$ such that for all sufficiently large $n$, $t\in[n,2n]$,
$$
 |\mathbb E\chi_t-\delta|\le C n^{-\alpha_1},\qquad
 |\mathbb E[\chi_t\mid Z_t^\#=m]-\delta|\le C n^{-\alpha_1}
 \quad\text{if }\mathbb P(Z_t^\#=m)\ge n^{-3/4} . \tag{B4t}
$$
The constants are uniform over the indicated $n,t$ and integers $m$. The probability restriction applies only to the second estimate.

**Proof.** In the temporal experiment take either the whole probability space or the conditioning event $E=\{Z_t^\#=m\}$ of the stated probability. This event belongs to $\mathcal H_0$, including on the exceptional flag. Take the other experiment independent, spatial with distance $k=n$ and no conditioning. Under $\mathbb P(\cdot\mid E)$ in the first experiment all the individual conditional laws at histories remain unchanged almost surely. The tests and the positive conditional probability requirements are the same. In particular $p_i$ is still the probability of the complete event (18.9) under a *fresh* product word. There is no division by the probability of $E$ in that definition.

The error estimate $C n^{-1}$ for (A7) now costs at most $C n^{-1/4}$. The same bound applies to the other history tests using (19.1), Proposition 20.1 and its translation, Proposition 20.2, and (19.2) for the short intervals. This includes the charge and location tests of Section 1.3. For each observation the implication to a listed pair and
$$
 p_i\,\mathbb P(\mathcal D_i\mid\mathcal H_i)\le C/\sqrt{w_i}
$$
remain almost sure. Now apply the martingale-difference estimate (19.16) with fixed lag $l_0$ **under the conditioned probability law**. This gives the conditional version of (A4) except with probability $C n^{-1/4}+2l_0\exp(-cK/l_0)$, since the martingale differences under that law are still centered and bounded. It is important to condition before this last concentration estimate. Dividing the final power bound of (A4) by $\mathbb P(E)$ might lose the entire exponent.

The passing-history events therefore satisfy (18.12) with an error $C n^{-c_0}$ for a fixed $c_0>0$ in the two-experiment law. The upper probabilities, comparison measures and exact agreement at those histories have not changed. The argument (A10) still applies with the product of the two laws. Hence for some $c_1>0$,
$$
 \big|\mathbb E[\chi_t\mid E]-q_n\big|^2\le C n^{-c_1}.
$$
Indeed the two initial conditional expectations have exactly these respective means. Theorem A for the spatial experiment gives the power estimate for $|q_n-\delta|$. Combining proves (B4t). $\square$

The unconditioned estimate also gives a power error in the time derivative of the ordinary count variance. By (2.4)–(2.5) and the argument in Section 9 for (9.6),
$$
 \frac{\mathrm d}{\mathrm dt}\operatorname{Var}N(t)
   = r(1-2\mathbb E\chi_t)=r(1-2\delta)+O(t^{-\alpha_1})
 \quad\text{for almost every }t\ge1.
$$
The next argument uses the conditioned estimate and gives a direct result for **each** label.

## 3. Integrating the conditioned estimate

Let $T_m$ be the time from a typical departure to its $m$th successor there. For $m\ge0$ and $t\ge0$ set
$$
 P_m(t)=\mathbb P(Z_t^\#=m),\qquad
 Q_m(t)=\mathbb P(Z_t^\#=m,\ \chi_t=1).
$$
By (B3), $Q_m(t)$ equals $R_m(t)$ in (4.2). In fact $N^+(t)\le N(t)$ and the only crossing of the threshold $m$ has $N^+(t)=m$ and $N(t)=m+1$. We have $0\le Q_m\le P_m$. The count representation gives
$$
 \int_0^\infty P_m(t)\,\mathrm dt
    =\mathbb E(T_{m+1}-T_m)=p. \tag{B5}
$$
The second-moment computation after (4.6), or subtracting (2.8) at $m$ from that at $m+1$ and integrating, gives exactly
$$
 V_1(m+1)-V_1(m)=p^2-2p\int_0^\infty Q_m(t)\,\mathrm dt. \tag{B6}
$$
Indeed the integral of $\mathbb P(N(t)\le m)$ equals $\mathbb E T_{m+1}-\int Q_m$, and also equals $(r/2)\mathbb E(T_{m+1}^2-T_m^2)$. Subtract $(2m+1)p^2$ after multiplying by $2p$. Use the identification (3.2) with Proposition 8.3 and stationarity for the variances of the label times.

For large integer $m$, put
$$
 I_m=[pm-m^{5/8},pm+m^{5/8}],\qquad n=\lfloor 2pm/3\rfloor .
$$
Then $I_m\subset[n,2n]$ and $n\asymp m$. The integral of $P_m$ outside $I_m$ is at most $C\exp(-c m^{1/4})$. To see this, the count equals $m$ in the post-departure process on the time interval $[T_m,T_{m+1})$. The event this interval extends outside $I_m$ has probability at most $C\exp(-c m^{1/4})$ by (2.7), allowing the fixed difference $p$ of the centers. Its length has bounded second moment by stationarity under a label shift and (3.3) at length one. Now use Cauchy–Schwarz, changing the constants.

On the part of $I_m$ where $P_m(t)<n^{-3/4}$, the integral of $P_m$ is at most $2 m^{5/8} n^{-3/4}=O(m^{-1/8})$. On the rest, the conditioned estimate (B4t) gives
$$
 |Q_m(t)-\delta P_m(t)|\le C n^{-\alpha_1} P_m(t).
$$
These functions of $t$ are measurable, for instance by the two count distribution functions for $Q_m$ and the post-departure count for $P_m$. Integrating with (B5) gives
$$
 \left|\int_0^\infty Q_m(t)\,\mathrm dt-p\delta\right|
       \le C m^{-\min(1/8,\alpha_1)} .\tag{B7}
$$
Substitute into (B6) to get (B1) for $j=1$. The finitely many smaller $m$ are covered by increasing the constant. Reflection into the other axis gives the second assertion of (B1), taking the smaller of the exponents available in the two directions.

## 4. Adjacent and disjoint blocks

Sum (B1) for the estimate on $V_j(n)$. For any two disjoint blocks, use stationarity to put the earlier one on $[0,m]$ and the later one on $[m+g,m+g+n]$ with integer $g\ge0$. The covariance of their increments equals
$$
 \tfrac12\big(V_j(g+m+n)-V_j(g+m)-V_j(g+n)+V_j(g)\big)
$$
by polarization and stationarity of the increments. Put $k=\min(m,n)$, $l=\max(m,n)$. Subtract the two sums of $k$ first differences beginning at $g+l$ and $g$. The constant limits cancel. Therefore the absolute covariance is bounded by
$$
 C\sum_{u=0}^{k-1}(1+g+u)^{-\eta_*}
 \le C'\min\big(k^{1-\eta_*},\, k(1+g)^{-\eta_*}\big).
$$
This proves (B2), including the stated extension to disjoint intervals. $\square$

In particular this gives the two-sided estimate (AD1) with the larger right side $C(m+n)^{1-\eta_*}$ for the explicit two-rate law. Its proof uses no unreviewed implication from R37 or R38. The argument does not supply an exponent below $1/4$ on the right side of the one-sided test for the uniform law.

