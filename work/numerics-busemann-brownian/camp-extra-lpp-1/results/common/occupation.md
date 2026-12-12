# A polynomial bound for opposite signs in a common slab

Let $B$ be the point-to-point Busemann cocycle for i.i.d. uniform vertex weights on $[0,1]$ in the direction $(t,1-t)$, where $t$ is the smallest maximizer of $g(s,1-s)+(s-1/2)^2$ and $g$ is the shape for passage omitting the last vertex. Let two horizontal increment profiles on row zero have any jointly stationary coupling of the stationary marginal with itself. Apply the last-passage recursion to both profiles with the same fresh weights on the negative rows, independent of these profiles. After $h\geq0$ rows let $q_h(i)$ be the difference of the horizontal increments at column $i$. For positive integers $m,n$ put
$$
 N=m+n,\qquad X_h=\sum_{i=0}^{m-1}q_h(i),\qquad
 Y_h=\sum_{i=m}^{N-1}q_h(i),\qquad
 Z_h=(-X_hY_h)^+,\qquad
 \rho_h=\min(|X_h|,|Y_h|)\mathbf1_{\{X_hY_h<0\}}\,.
$$
These are the quantities in [the exact identity (CM4)](proof.md) when the two initial profiles are independent. The target concerns the signed expectation of $X_hY_h$ at $h=\lceil N^\gamma\rceil$ for one fixed $0\leq\gamma<1/4$. The result here concerns a sum over all $h$. Constants may depend on the law and direction and on parameters given by subscripts.

**Theorem 3. Proved at author level under the recorded inputs.** For $0<\eta<1$ and every $\epsilon>0$, uniformly over the above couplings,
$$
 \sum_{h\geq0}(1+h)^{-\eta}
 \left(\mathbb E\rho_h+N^{-1}\mathbb E Z_h\right)
 \leq C_{\eta,\epsilon} N^{4-3\eta+\epsilon}\,.
 \tag{CO1}
$$
Suppose $\mathbb E|q_h(0)|\leq K (1+h)^{-\alpha}\log^p(2+h)$ with $K\geq1$, $0<\alpha<1$ and $p\geq0$. Then for $0\leq a<\alpha$ and every $\epsilon>0$,
$$
 \sum_{h\geq0}(1+h)^a
 \left(\mathbb E\rho_h+N^{-1}\mathbb E Z_h\right)
 \leq C_{a,\alpha,p,\epsilon} K N^{4+3a-3\alpha+\epsilon}\,.
 \tag{CO2}
$$
In particular, if the second initial profile is a translate of the first by $r\geq1$ columns, then for every $0\leq a<1/3$ and every $\epsilon>0$,
$$
 \sum_{h\geq0}(1+h)^a \left(\mathbb E\rho_h+
 \frac{\mathbb E Z_h}{\min(r,N)}\right)
 \leq C_{a,\epsilon}r N^{3+3a+\epsilon}\,.
 \tag{CO3}
$$

The marginal inputs are [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), with differentiability supplied by [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of version 1](https://arxiv.org/pdf/2611.33433v1). We use [05, Step 2 and (B7)](../../main/results/05-slab/proof.md) to stop on a horizontal row and [07, Step 1](../../main/results/07-variation/proof.md) to order exits. For (CO3) we insert the newly derived estimate [TC1, Step 6](../triple/sharp.md) of the probability of distinct row entrances into (O10) of 07. No coalescence rate is used in (CO1), or for the implication in (CO2). The proof adapts the change of variables of [the three-path proof, Theorem 2, Steps 2–5](../triple/occupation.md). We include the argument here because the initial profile in our application is a maximum of two heights with a random relative offset and the marked interval is chosen using these heights.

The difference of the two profiles at level $s$ crosses a given threshold according to which initial profile supplies the maximum with that offset. If an excursion of the difference fits between the two outer starts, a whole interval of one sign on the initial line has a nonempty set of descendants of size at most $N$. We count how often that can happen. Integrating over thresholds charges each initial interval to the single increment where it begins. Averaging over the position of the initial line is what gives a sum over elapsed heights for the original horizontal coupling.

## Proof

**Step 1. Lines and thresholds. Proved.** Anchor each initial profile at the origin, using potentials whose earlier column minus later column equals the corresponding increment sum. Extend both by recovery with the common weights below. For integers $s,j\geq0$ write
$$
 P_{s,j}=(j,-1-s-j)\,,\qquad
 f_s(j),\ g_s(j)\text{ for the two potentials there}\,,\qquad
 w_s(j)=f_s(j)-g_s(j)\,.
$$
We have $f_{s+1}(j)=\omega_{P_{s+1,j}}+\max(f_s(j),f_s(j+1))$ and the same update for $g$. The initial values $f_0,g_0$ depend only on the initial horizontal profiles and weights on levels at least $-1$ by the stopped representation of 05. For $\lambda\in\mathbb R$ set
$$
 H_s(j)=\max(f_s(j),g_s(j)+\lambda)\,.
$$
This satisfies the same update because maxima commute. Give column $j$ sign $+$ if $w_s(j)>\lambda$ and sign $-$ otherwise. Except for a set of thresholds of Lebesgue measure zero, the sign follows the maximizing path for $H$ to its sign at time zero. Ties between initial neighbors within either profile have probability zero by the continuous fresh weight at each site on level $-1$. Mixed ties between the two profiles at the initial level are excluded by omitting countably many thresholds. At later levels, condition on the initial data and use the independent continuous fresh weights. These statements also hold for a random threshold with a conditional density given the initial data.

Choose a dyadic integer $R\geq32N$, and write $S=R/4$. For $R\leq h<2R$ and $R/8\leq s\leq S$ put $b=h-1-N-s$. Then $R/2\leq b$ and $b+N+s<2R$. Place the triple on row $-h$ at columns $b,b+m,b+N$, the last at $P_{s,b+N}$. For every threshold between the middle difference and both exterior differences, the three signs differ at the middle. This set of thresholds has length the translate of $\rho_h$ at $b$. At these thresholds take the three maximizing exits on the line of $P_{s,j}$ for the envelope $H$. Indeed the same maximum formula holds up to that line for $\max(f,g+\lambda)$ on the starts. Each starting sign is inherited from its exit. The columns of the exits are strictly ordered by planarity and the distinction of consecutive signs. They lie in $[b,b+N]$.

A run on the initial line is a maximal interval of sites with the same sign. The three exits have ordered ancestors on that initial line. Thus the run containing the middle ancestor is contained strictly between the two exterior ancestors and lies inside $[R/2,2R]$. All its descendants at time $s$ lie strictly between the exterior exit columns by the same order. The number of its descendants is between one and $N$. Here a descendant of a run means a column whose chosen path ends in that run. A single run can account for at most $N$ possible positions $b$ at fixed $s,\lambda$, since a nonempty descendant interval must be strictly inside $[b,b+N]$.

![Ordered exits and ancestors of a sign excursion](runs.svg)

The initial run containing the middle ancestor is trapped between two opposite signs. Its descendants fit between the two outer exits.

For each $R/2\leq i\leq2R$ put $L_i=|w_0(i)-w_0(i-1)|$. Given the initial data let $\lambda_i$ be uniformly distributed between the two displayed values of $w_0$ when $L_i>0$. Use independent extra randomness, chosen before the fresh levels. If $L_i=0$ use a zero contribution. Mark the run beginning at $i$ for $\lambda_i$ when it is contained in $[R/2,2R]$ and mark the empty set otherwise. Let $N_i$ count times $1\leq s\leq S$ when the number of descendants of this run is between one and $N$. Integrate the preceding count over thresholds, and sum over $s$ and $h$. For each fixed $s$ the distinct $h$ give distinct $b$, while horizontal stationarity makes the expected translated depth $\mathbb E\rho_h$. The set of thresholds for a run to begin at $i$ has length $L_i$. Consequently
$$
 \frac R8\sum_{h=R}^{2R-1}\mathbb E\rho_h
 \leq N\sum_{R/2\leq i\leq2R}\mathbb E[L_i N_i]\,.
 \tag{CO4}
$$
The zero-count convention is harmless since the omitted runs cannot be the middle run. All relevant counts are measurable by the finite updates on these intervals.

**Step 2. A visit bound. Proved.** We claim that for every $A>0$, $\theta>0$, uniformly in $i$ and the coupling,
$$
 \mathbb P\{N_i>C_{A,\theta} N^3 \log^8(2R) R^\theta\}
 \leq C_{A,\theta}R^{-A}\,.
 \tag{CO5}
$$
Fix $i$ and its threshold. Write $J_s$ for the descendant interval and $W_s$ for its size. Since each successor map moves a column by zero or one to the right and is nondecreasing, $W_s\leq W_{s-1}+1$, zero is absorbing, and $J_s\subseteq[R/2-s,2R]$. For every $s\geq1$, $J_s$ is known before revealing the independent weights at time $s$. Throughout the count the half-line boundary at column zero is farther than $N$ from any nonempty $J_s$.

For every $B>0$, except on an event of probability $C_B R^{-B}$, we have
$$
 |H_s(j+1)-H_s(j)|\leq G=C'_B\log^4(2R)
 \qquad(0\leq s\leq S,\ 0\leq j\leq3R)\,.
 \tag{CO6}
$$
Indeed each difference of $H_s$ is bounded in absolute value by the larger absolute difference in $f_s,g_s$. The latter are differences of two unit increments in stationary marginal fields. Use (M1) of 01 and a union bound. No regularity of the law of the marked run is used.

Fix $1\leq t\leq S$, and put $V_t=\sum_{s=1}^t\mathbf1_{\{1\leq W_s\leq N\}}$. Set $M=N\lceil D_B N^2\log^8(2R)\rceil$, $b_0=M/N$, with $D_B$ sufficiently large. For an integer $r\geq0$ ignore the first $rM$ visits counted by $V_t$. At the next visit start selecting $N$ consecutive times, including that visit. At the next visit after this block start a new such block and repeat, selecting at most $b_0$ blocks, all contained in $[1,t]$. If $V_t\geq(r+1)M$, then $b_0$ blocks are selected, since each uses at most $N$ visits. The choices are made just before each first selected time. Throughout the blocks $W_s\leq2N$.

Write $\phi(v)=v(1-v)$. For a selected block beginning at $u$ with $J_u=[j,j+w-1]$, mark it good if every directed path segment of $N$ sites starting on the line of time $u+N-1$ at columns in $[j-N+1,j+w-1]$ and going to time $u$ collects at least $c_0 N$ in $\phi$ of the weights. The conditional probability of goodness given the past at selection is at least $3/4$. The union is over at most $2N\,2^{N-1}$ paths. For a fixed path the probability that at least half the weights are outside $[\delta,1-\delta]$ is at most $2^N(2\delta)^{N/2}$, so $\delta=2^{-16}$ and $c_0=\delta/4$ work. The probability of selecting $b_0$ blocks with fewer than half good is at most $(\sqrt3/2)^{b_0}$. In fact with $D$ the indicator of a bad block, the conditional mean of $3^{D-1/2}$ is at most $\sqrt3/2$. Condition successively at the beginnings of the selected blocks with the indicator that the next selection occurs. The product is at least one on the exceptional event.

**Step 3. Increasing fresh weights. Proved.** At each selected time $s$ increase every original weight in $J_s$ by the transformation
$$
 F(v)=v+\lambda'\phi(v),\qquad \lambda'=1/(2\sqrt{MN})\,.
$$
The threshold $\lambda_i$ and the initial heights are unchanged. The selection rule and affected indices are those of the original field. This change has density with $L^p$ norm bounded by $C_p$ for every fixed $p>1$ relative to the original joint law. Indeed the transformation is invertible successively in order of the times because the choices are determined from earlier original levels. For a modified uniform the $p$th moment of its density is $\int_0^1 F'(v)^{1-p}\,dv\leq 1+C_p(\lambda')^2$ by Taylor expansion, since $1/2\leq F'\leq3/2$ and $\int_0^1(F'-1)=0$. Divide the running product of the $p$th powers of the conditional densities by $(1+C_p(\lambda')^2)$ to the number of changes so far. Its conditional expected value cannot increase. There are at most $2NM$ changes, giving the bound uniformly also conditional on the initial data. It suffices to expose the columns $0,\ldots,3R$ down to time $t$ for these decisions. All candidate paths up to time zero from a possible marked start have columns in $[0,2R+S]$, including those competing with the marked paths.

Denote modified heights, descendant intervals and widths by primes. We have $J_s\subseteq J'_s$ and all heights off $J'_s$ are unchanged. Indeed beginning with the initial field, heights never decrease, and an originally marked site has a successor in the marked set whose height cannot decrease. Any successor outside the new marked set at the preceding time is unchanged and was strictly inferior. This gives inclusion inductively. An unmarked site in the new field has no weight change and its new chosen successor has unchanged height by induction. Its own height can therefore only be the original height. Ties occur on null sets by absolute continuity.

On $\{W_t>0,V_t\geq(r+1)M\}$ assume that (CO6) holds and at least half the selected blocks are good. From the last selected time through $t$ each original marked site has gained at least $c_0\lambda' M/2$ in height. Its original path crosses every selected block in the original marked sets, so this follows by testing that path. This gain forces $W'_s>N$ at all such times. Otherwise the two columns just outside $J'_s$ are within distance $N$ of a given original marked site, and their unchanged heights are at most its original height plus $NG$. The height at that site exceeds the larger exterior height by at most $N$ in the modified profile. To see this, follow a maximizing path for $N$ steps, possible since $s\geq M\geq N$. Its ending column is reachable from one of the two exterior sites in $N$ steps. Rewards are in $[0,1]$ and maxima are taken with the same terminal data. Choosing $D_B$ large gives $c_0\lambda' M/2>N(1+G)$, a contradiction.

Put $E_r=\{W_t>0,V_t\geq rM\}$ and $e_r=\mathbb P(E_r)$. Apart from probability $C_B R^{-B}$ the image of $E_{r+1}$ belongs to $E_r\setminus E_{r+1}$. Indeed the first $rM$ visits are unchanged and inclusion prevents any new visit before the last selected time, since the original widths are positive through $t$. The further original visits up to that time are in the $M$ selected times. The modified process makes no visit at or after the last of those times. By Hölder and the density bound,
$$
 e_{r+1}\leq C_p(e_r-e_{r+1})^{1-1/p}+C_B R^{-B}\,.
$$
While $e_{r+1}>2C_B R^{-B}$, we have $e_r-e_{r+1}\geq c_p e_{r+1}^{1+1/(p-1)}$. Thus $e_{r+1}^{-1/(p-1)}-e_r^{-1/(p-1)}\geq c'_p$, by the mean value theorem if $e_r\leq2e_{r+1}$ and by $e_{r+1}\leq1$ otherwise. It follows that $e_r\leq C_p(1+r)^{-(p-1)}+2C_B R^{-B}$. If $N_i\geq rM$ choose $t$ to be its last visit and use a union bound over $t\leq S$. Taking $r=\lceil R^\theta\rceil$, $B>A+2$ and $(p-1)\theta>A+2$ proves (CO5).

**Step 4. Summation. Proved.** From (CO4), (CO5) and $\|L_i\|_2\leq C$ we obtain, for every $\theta>0$,
$$
 \sum_{h=R}^{2R-1}\mathbb E\rho_h\leq
 C_\theta N^4 R^\theta\log^8(2R)\max_{R/2\leq i\leq2R}\mathbb E L_i+C_\theta R^{-4}\,.
 \tag{CO7}
$$
Use $N_i\leq R$ on the exceptional event. For (CO2), $\mathbb E L_i\leq C_p K R^{-\alpha}\log^{p+6}(2R)$ by [the argument for (CM8)](proof.md). Split the diagonal edge through the vertex one step below its left endpoint. Its horizontal discrepancy is bounded by hypothesis, and its vertical discrepancy by the sum of $O(\log^6 R)$ horizontal discrepancies on the upper row plus a run tail $O(R^{-2})$ using [08, (S4)](../../main/results/08-sign/proof.md) and (M1) of 01. For (CO1) take $K=1$, $\alpha=p=0$ for the bounds in this step, using just a uniform moment bound.

At every dyadic $R$ there is also the direct bound
$$
 \sum_{h=R}^{2R-1}\mathbb E\rho_h\leq C K N R^{1-\alpha}\log^p(2R)
$$
by the sum of absolute horizontal discrepancies. To pass to $Z_h$, use $Z_h\leq\rho_h\max(|X_h|,|Y_h|)$. Each absolute sum is bounded by $C N\log^4(2R+2N)$ outside an event of arbitrarily small inverse power of $R+N$ by (M1). The exceptional expectation of $Z_h$ is at most $C(R+N)^{-6}$ by Cauchy–Schwarz and the marginal fourth moments. For (CO3) take the cutoff in (O10) of 07 to be a sufficiently large multiple of $\log^4(2+h)$. The distinct-entrance probability there is at most $C(1+h)^{-1/3}$ by [TC1 and its row consequence](../triple/sharp.md). Thus we may take $K=C r$, $\alpha=1/3$, $p=4$. When $r<N$, each discrepancy sum is the difference between the two endpoint values of a height change caused by translating the top profile by $r$. Each endpoint value lies between two sums of $r$ horizontal input increments at the two maximizing exits by testing the other maximizer, as in (EX3) of [the translation argument](../exits/proof.md). For $h\in[R,2R)$ the displacements of the six exits are at most $(2R+2N)^2$ outside an event of arbitrarily small inverse power of $R+N$ by (B7) of 05. The same union bound over this deterministic interval now gives $C r\log^4(2R+2N)$ in place of the bound with $N$.

Write $a=-\eta$ for (CO1). For $R\leq32N^3$ use the direct bound and sum with exponent $1+a-\alpha>0$. For $R>32N^3$ use (CO7) with $0<\theta<\min(\alpha-a,\epsilon/6)$. The exponent $a-\alpha+\theta$ is negative. Summing the two geometric series and absorbing the logarithmic powers gives the stated bounds, since $N(32N^3)^{1+a-\alpha}$ is a constant times $N^{4+3a-3\alpha}$. The $h=0$ term uses the same elementary bounds as the first dyadic interval.

## What remains

The estimates are for integrated visits. By [the common slab identity (CM4)](proof.md) the needed statement for independent upper inputs is a bound on $\mathbb E Z_h-\mathbb E(X_hY_h)^+$ at the specified height. The [first-moment obstruction (OC2)](../orthogonal/obstruction.md) forces a larger negative part along a sequence of equal lengths. The volume bound (CO1) does not give the signed cancellation.
