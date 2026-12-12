# How many boundary columns are close to the maximum?

Let $(X_j,Y_j)$ for $0\leq j\leq h$ be independent pairs of nonnegative variables with common law $P$. Assume that $Z_j=Y_j-X_j$ has a fixed nonconstant law with support unbounded in both directions. Assume also that $\mathbb E\exp(c_0(X_j+Y_j))\leq C_0$ for some $c_0,C_0>0$. No independence within each pair is assumed. Put
$$
 a_i=\sum_{j=0}^{i-1}Z_j,\qquad b_i=a_i+Y_i=a_{i+1}+X_i
 \qquad(0\leq i\leq h)\,.
$$
Given deterministic finite scores $M_i$, let $Q_i=M_i+b_i$, let $J$ be the first index attaining $\max Q_i$ and set
$$
 N_s=\#\{0\leq i\leq h: Q_i\geq Q_J-s\}\qquad(s\geq0)\,.
$$
The results below are uniform in $P$ subject to the given law of $Z_j$ and the common constants $c_0,C_0$. They apply to the mixture of the two pair laws in [the ladder calculation, (LD1)–(LD2)](../densities/ladder.md) at fixed parameter $a>0$. In that case $Z_j$ has the same law for every mixture parameter because the difference is conserved. The scores may be the ordinary passage values in the independent part of a slab.

**Lemma 1. Proved at author level under the recorded inputs.** For every integer $q\geq1$ there is a finite $C_q$ such that, for all $h\geq0$, all score arrays and all $s\geq0$,
$$
 \mathbb E N_s^q\leq C_q(1+s)^{2q}.
 \tag{LN1}
$$
There are $c,C>0$ such that for every fixed integer $w$ and $u,s\geq0$,
$$
 \mathbb E\!\sum_{\substack{0\leq i\leq h\\0\leq i+w\leq h}}
 \mathbf1_{\{Q_i\geq Q_J-s,\ X_{i+w}+Y_{i+w}>u\}}
 \leq C(1+s)^2 e^{-cu}\,.
 \tag{LN2}
$$
In particular the pair at the maximizing column and each neighbor at a given distance have exponential tails uniformly in $h$ and the scores. All assertions persist after conditioning on random scores independent of the pairs.

The comparison is local in the boundary. If column $i$ is close to the best score, then changing the boundary in a window of radius of order $(1+s)^2$ can make a maximum occur in this window with probability bounded below. For a typical original window, two independent random walk displacements suffice to do this. An atypical window may require a much larger gain. We replace it by a typical one and charge the error to the count at a larger tolerance. This avoids any assumption that a window around an optimizer has the unconditioned law.

## Proof

**Step 1. Deviations in one window. Proved.** Put $B=1+s$, $k=\lceil B^2\rceil$ and $d=\mathbb E Z_0$. Extend the sequence to both sides with independent pairs, using the same summation rule for differences of the $a_i$. For each candidate $i$ let $W_i=[i-k,i+k]\cap\mathbb Z$. Put
$$
 D_i=\max_{i-k\leq j\leq i+k+1}
   \left|\sum_{v=i-k}^{j-1}(Z_v-d)\right|
       +\max_{v\in W_i}(X_v+Y_v).
$$
Then, uniformly in the choices above,
$$
 \mathbb P(D_i>uB)\leq C e^{-c u}\qquad(u\geq1).
 \tag{LN3}
$$
Indeed $\mathbb E\exp(\pm t(Z_0-d))\leq\exp(Ct^2)$ for sufficiently small $t>0$, by Taylor expansion with the exponential moment bound. For centered partial sums starting at $i-k$, exponentiate in either sign and divide by $\exp(Ct^2)$ per step. The resulting nonnegative supermartingale bounds the probability of a maximum above $uB/2$ in that sign by $\exp(-tuB/2+C(2k+1)t^2)$, by stopping at the first exceeding time or at $2k+1$. Take $t=c_1/B$ with $c_1$ small and fixed. The second maximum has tail at most $(2k+1) C_0 e^{-c_0 uB/2}$ at $uB/2$. This proves (LN3).

Replace all pairs in $W_i$ by an independent sample. Use primes for the new quantities and write $E_i$ for the event $Q_i\geq Q_J-s$. All events involving only the new window are independent of the entire original field. For every $j$ with $0\leq j\leq h$, centered sums between $j$ and $i$ use a subinterval of the window where any changes occur. Thus
$$
 |(Q'_j-Q'_i)-(Q_j-Q_i)|\leq 4(D_i+D'_i).
 \tag{LN4}
$$
In particular if $D_i,D'_i\leq uB$, then every index within $s$ of the original maximum is within $s+16uB$ of the new one.

**Step 2. A comparison event for a typical window. Proved.** Fix a number $U\geq1$, to be made sufficiently large depending on $q$. With probability at least $c_U>0$ the following requirements on the new window hold for some $V=V(U)\geq U$,
$$
 \sum_{v=i-k}^{i-1}(Z'_v-d)\geq (4U+4)B,\qquad
 \sum_{v=i+1}^{i+k}(Z'_v-d)\leq -(4U+4)B,\qquad
 X'_i+Y'_i\leq C_1,\quad D'_i\leq VB .
 \tag{LN5}
$$
Here $C_1$ is a fixed constant large enough that the bound on the central pair has probability at least $1/2$. The two displayed sums involve disjoint sets of $k$ increments and have respective probabilities bounded away from zero by the central limit theorem as $k\to\infty$, since $B\leq\sqrt k$ and the variance is positive. For bounded $k$ use the unbounded support on each side. The central pair is independent of both sums. Impose the last bound on $D'_i$ by (LN3), increasing $V$ after fixing $U$.

For $D_i\leq UB$ and $E_i$, event (LN5) implies $|J'-i|\leq k$. For a column $j<i-k$, the advantage of $i$ over $j$ increases by the change of the sum on $[i-k,i)$ and of $Y_i$. The first gain is at least $(4U+4)B-UB$, and the second is at least $-UB$. For $j>i+k$, the old advantage is computed using $X_i-\sum_{v=i+1}^{j-1}Z_v-Y_j$ in addition to the fixed scores. The new advantage thus increases by at least $(4U+4)B-2UB-UB$. Both gains exceed $s$. Padded coordinates cause no issue since an exterior column on a given side requires the full interval on that side to be present. On this event $N_s\leq N'_{s+16VB}$ by (LN4).

**Step 3. Absorbing large deviations. Proved.** Proceed by induction on $q$, with $N_s^0=1$. Define the finite quantity
$$
 L_h=\sup_{s\geq0}\frac{\mathbb E N_s^q}{(1+s)^{2q}}\leq(h+1)^q
$$
for the particular array and law. Use $N_s^q=\sum_i\mathbf1_{E_i}N_s^{q-1}$. The contribution from $D_i\leq UB$ is bounded by
$$
 c_U^{-1}\sum_i\mathbb E\!\left[\mathbf1_{\{|J-i|\leq k\}}N_{s+16VB}^{q-1}\right]
 \leq c_U^{-1}(2k+1)\mathbb E N_{s+16VB}^{q-1}
 \leq C_{U,q} B^{2q}.
$$
In the first step use Step 2 and then integrate out the original window. For each $i$ the entire new array has the original law. The last inequality uses the induction hypothesis.

For an integer $r\geq U$, take the original event $rB<D_i\leq(r+1)B$ and require only $D'_i\leq UB$, which has probability at least $1/2$ for all sufficiently large integer $U$ by (LN3). By (LN4), after this change $E_i$ implies $Q'_i\geq Q'_{J'}-s_r$ and $N_s\leq N'_{s_r}$, where $s_r=s+16(r+1)B$. The old event concerning $D_i$ alone is independent of the entire new field. Consequently the contribution summed over $i$ is at most
$$
 2 C e^{-cr}\mathbb E N_{s_r}^q
 \leq 2 C e^{-cr} (1+16(r+1))^{2q}B^{2q} L_h\,.
$$
Choose $U$ so large that the sum of the coefficients of $B^{2q}L_h$ is at most $1/2$. Divide by $B^{2q}$ and take the supremum in $s$. Absorbing $L_h/2$ proves (LN1).

**Step 4. A selected neighboring pair. Proved.** For a fixed $i$ replace just the pair at $i+w$ by an independent copy, requiring the new sum of the two coordinates to be at most $C_1$. If the old sum belongs to $[r,r+1)$ and $E_i$ holds, then $Q'_i$ is within $s+2(r+1+C_1)$ of its maximum. In fact the effect of the changed pair on each $b_j$ is at most $r+1+C_1$. The event on the old sum alone is independent of the new field. Sum the resulting bounds over $i$ and use (LN1) at $q=1$ to bound the total by
$$
 2 C_0 e^{-c_0r}\mathbb E N_{s+2(r+1+C_1)}\leq C e^{-c_0 r}(1+s+r)^2\,.
$$
Summing over integers $r\geq\lfloor u\rfloor$ and decreasing $c$ proves (LN2).

## Scope

[The antidiagonal interpolation](interpolation.md) uses (LN1)–(LN2) to bound the contribution of a single changed pair even after conditioning on a whole slab. The estimate concerns columns near a maximum at one boundary. It gives no sign for the centered product of the two adjacent sums.
