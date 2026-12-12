# Two ordinary competitors at the selected direction

Use independent uniform $[0,1]$ vertex weights and the direction $t_*$ in [01, (M2)](../../results/01-moments/proof.md). Write $\mu=(a,b)$ for the mean vector, $\rho=t_* /(1-t_*)$, $R_j=2^j$ and
$$
 \Lambda(n)=\Lambda_a(n),\quad M(n)=m(n,a),\quad V_i=\Lambda(R_i)
$$
in the notation of [the sector estimate](sectors.md). Use ordinary centered scores $R_{r,m}(x,y)$ as in [the two-side comparison](sides.md). Throughout use the uniform bounds of [19](../../results/19-tilts/STATUS.md) and [20](../../results/20-profile/STATUS.md), and choose $0<\beta<1$ from (PF2). In this note there is no hypothesis (DT1).

Fix $0<\alpha<1/3$. Call $i\ge0$ a record if
$$
 V_j\le 2^{-\alpha(i-j)}V_i\qquad(0\le j\le i).
 \tag{CS10}
$$
Let $c_1,C_1>0$ be fixed. Use integers $d_i^\pm$ with $c_1 R_i\le d_i^\pm\le C_1 R_i$ and put $z_i^\pm=(\pm d_i^\pm,\mp d_i^\pm)$ and $Y(z)=B_a(z,0)+\mu\cdot z$.

**Theorem 6. Author proof pending check.** There exists $\lambda>0$ such that for all sufficiently large $N$, the set $\mathcal R_N$ of records in $[\lambda N,N]$ has cardinality at least $\lambda N$. For every fixed $A_0>0$ there are $c,C>0$ such that for any deterministic $\mathcal I\subseteq\mathcal R_N$ of cardinality at least $\lambda N/2$ and any such choice of side points,
$$
 \mathbb P\{\max_\pm Y(z_i^\pm)\le A_0 V_i
                  \text{ for all }i\in\mathcal I\}
 \le C e^{-cN}.
 \tag{CS11}
$$
The constants may depend on $c_1,C_1,\alpha,A_0$ and the model.

This version of [(CT4)](sides.md) uses a record of the expected stationary maximum as in [the proof of (NL6)](../nondegeneracy/tails.md). There is no upper quadratic contact bound available. We place a common terminal in the *middle of an affordable interval* of the last slab, so we never need a cost estimate at every displacement in a prescribed neighborhood of $\rho m$.

## Obtaining a negative event

**Step 1. Records, author proof.** By the supporting parabola at $t_*$ and (TU3),
$$
 w_m\le C\sqrt{m A_m},\qquad w_m\le C m^{1-\delta},\qquad
 \Lambda(n)\ge c n^{1/3}
 \tag{CS12}
$$
for some $\delta>0$. Indeed the shape deficit at horizontal displacement $j$ is at least $c (j-\rho m)^2/(j+m)$. Thus the first inequality follows from $A_m\le C m$ in (TU1) and $A_m\ge1/4$. The upper estimate $A_m\le C\sqrt{m\log(2m)}$ gives the second. Combining the first with $A_m^2 w_m\ge c m$ in (TU1) gives $A_m^3\ge c w_m$ and the last bound at $m=M(n)$. By (PF2) the successive increases of $\log_2 V_i-\alpha i$ are bounded above by a fixed constant, and its value at $N$ is at least $(1/3-\alpha)N-C$. Each increase of its running maximum gives a record. This proves the asserted count for sufficiently small fixed $\lambda>0$.

We repeatedly use
$$
 w_{M(n)}\asymp n,\qquad
 M(v)\ge c(v/n) M(n)\quad(v\ge n\ge1).
 \tag{CS13}
$$
Indeed the first statement is bounded doubling and the second follows from the first and $w_j/w_k\le C j/k$ for $j\ge k$ in (TU15). We use also $w_j\le C w_k$ if $j\le k$, by $A_j\le C A_k$ and $w_j/A_j\le C w_k/A_k$ from (TU1),(TU15). In particular widths at heights of comparable size are comparable.

**Step 2. A short negative slab at a record, author proof.** There are $\zeta_0,p_0,\lambda_0>0$ such that for every sufficiently large record $i$ there is $1\le l\le M(R_i)$ with
$$
 w_l\asymp R_i,\quad A_l\asymp V_i,\qquad
 \mathbb P\{\max_{x\in J} U_x^l\le-\zeta_0 V_i\}\ge p_0
 \quad\text{whenever } |J|\le\lambda_0 R_i.
 \tag{CS14}
$$
Here $U$ is the centered free maximum of 19, and $J$ an interval of consecutive starts. This is [the proof of (NL6)](../nondegeneracy/tails.md) applied using (PF11) and (CS10). We include the estimates for clarity.

Put $m=M(R_i)$, $V=V_i=A_m$. For any fixed small $\theta>0$ the first dyadic $s\le m$ with $A_s\ge\theta V$ has $A_s\le4\theta V$ by (TU6) for large records. Its width is at least $c(\theta)R_i$, since $A_s\asymp\Lambda(w_s)$ by (PF4), and (CS10) with (PF2) gives $\Lambda(w_s)\le C (w_s/R_i)^\alpha V$ if $w_s\le R_i$. The same argument works at any height $\le m$ with $A_s\ge\theta V$.

Take an integer median $y$ of the free optimizing displacement at $m$. By (TU5) and Markov, on each side of $y$ including equality the probability of finding an optimizer within $C_0 w_m$ of $j_m$ with score at least $-16 D_m$ is at least $1/4$ for $C_0$ fixed sufficiently large. Take merely the existence of a path of that score in each such half-interval. These are increasing events. Reverse the smaller displacement event by a half turn about the midpoint of the origin and $(y,m-1)$, then apply Harris's inequality and exchange path portions at intersection as in [19, (TU10)](../../results/19-tilts/basic.md). This gives
$$
 \mathbb P\{R_{0,m}(0,y)+\max_{0\le x\le 2C_0 w_m}U_x^m\ge-32D_m\}
 \ge1/16.
$$
The interval of starts in the maximum is covered by $C_\theta$ intervals of at most $w_s$ starts. In each, prepend $s$ fresh rows from a single column that can connect to all its starts with mean cost at most $2A_s$. These displacements exist by convexity of the ordinary mean cost. Given the maximizing start, the expected negative part of its connection is at most $2A_s+D_s\le3A_s$. Thus the probability the maximum in one interval exceeds $6A_s+H$ is at most $2D_{s+m}/H$. Take $H=C'_\theta D_{s+m}$ to make the total error at most $1/32$. By (TU4) at the remaining probability $1/32$ and $D_{s+m}\le2(D_s+D_m)$ from concatenating free maximizers and (TU3), we get
$$
 V\le C(D_m+A_s)+C''_\theta (D_s+D_m).
$$
The first $C$ is independent of $\theta$. Fix $\theta$ sufficiently small for absorption. Then at some $j\in\{m,s\}$ one has $D_j\ge c V$. By the negative probability bound following (TU4), $\mathbb P(U_0^j\le-2\zeta_0 V)\ge2p_0$ with fixed $\zeta_0,p_0>0$.

Choose the first dyadic $u$ with $A_u\ge\theta' V$ for $\theta'>0$ sufficiently small that $u<j$ and $3 A_u/(\zeta_0 V)\le p_0$. This is possible because $j$ is dyadic and $A_j\ge c V$. For an interval of $w_u$ or fewer starts in the last $l=j-u$ rows, prepend $u$ rows as before. The maximizing start in this interval has a connection of score at least $-\zeta_0 V$ except on probability $p_0$. Thus the entire interval has maximum at most $-\zeta_0 V$ with probability at least $p_0$ by the estimate for $U_0^j$. Since $w_u\ge c(\theta') R_i$ this gives the probability in (CS14). At a single start it implies $A_l\ge p_0\zeta_0 V$, supplying both remaining comparisons as above.

## Comparing three ordinary scores

**Step 3. A central penalty in a trial slab, author proof.** Fix constants $c_2,C_2$ so that for all sufficiently large $i$, the two numbers $\pm(1+\rho)d_i^\pm$ have magnitudes in $[2c_2 R_i,C_2 R_i/2]$. Put $t=R_i$, $V=V_i$ at a record $i$. For any integers $D^\pm$ with
$$
 c_2 t\le\pm D^\pm\le C_2 t
$$
we will use a trial entirely in a deterministic slab of height $m_i\le C M(C' t)$ with terminal column $v_i$. For a fixed $B$ and any fixed $F>0$, require the three estimates
$$
 \sup_{|x|\le c_2 t/8}R_{0,m_i}(x,v_i)\le-F V,\qquad
 \sup_x R_{0,m_i}(x,v_i)\le B V,\qquad
 \min_\pm R_{0,m_i}(D^\pm,v_i)\ge-B V .
 \tag{CS15}
$$
We claim that the probability is at least $p>0$ for records $i$ with an earlier record $i'$ satisfying
$$
 G\le i-i'\le G'.
 \tag{CS16}
$$
Here $B$ is chosen before $F$, and $G$ sufficiently large after $F$. The upper gap $G'\ge G$ can be any fixed number. The constant $p$ may depend also on $G,G'$. Heights, columns and events may be translated. They are deterministic functions of the specified starts, scales and constants.

Take $m'=M(\lceil C_3 t\rceil)$ for sufficiently large fixed $C_3>4C_2+8$. Let $v'$ be an integer midpoint of the interval of $w_{m'}$ consecutive cheap displacements at this height. Thus $v'-D^\pm$ are both cheap. Let $t'=R_{i'}$, $V'=V_{i'}$ and $l$ be the height in (CS14) at $i'$. With $B_0\ge1$ to be fixed, put
$$
 q=\left\lceil\frac{(F+2B_0+1)V}{\zeta_0 V'}\right\rceil,\qquad
 s=q l,\qquad m_i=s+m',\qquad v_i=j_s+v'.
$$
Our split is at first entrance to row $s$. The fact that $q$ depends on $B_0$ causes no circular choice. By (PF2), (CS13), (TU15),
$$
 \frac{s}{M(t)}\le C_{F,B_0}(t'/t)^{1-\beta},\qquad
 \frac{w_s}{t}\le C_{F,B_0}(t'/t)^{1-\beta}.
 \tag{CS17}
$$
Consequently by taking $G$ sufficiently large after $F,B_0$ we have $s\le M(t)$ and $w_s/t$ arbitrarily small. Then $A_s\le C V$, $A_{m_i}\le C V$ and $A_{m'}\le C V$ with constants independent of $F,B_0$ by (TU1), (TU6), (PF2), (PF4), since $M(t)\le m'$. Fix $B_0$ so that each of the four failures listed in Step 1 of [the two-side argument](sides.md) has probability at most $1/16$ with scale $V$ and side intermediate columns $D^\pm+j_s$. The two upper estimates follow from reversal and (TU2). For the lower estimates the first side displacements $j_s$ and the last ones $v'-D^\pm$ are cheap by construction, so (TU4) applies. Set $B=2B_0$.

Use the center tube $|x-\rho r|\le c_2 t/3$ and side tubes $|x-\rho r-D^\pm|\le c_2 t/4$ in the first $s$ rows. Impose that every path from any center start confined in its tube through these rows scores at most $-(F+B_0)V$. This decreasing event has probability at least $p_1>0$. Indeed it suffices for every one of the $q$ slabs of height $l$ to satisfy (CS14) on all the center tube's starts there. Each such set of starts can be covered by $C_{G'}$ intervals in (CS14), and $q\le C_{F,B_0,G'}$. Use Harris's inequality and addition of scores at first entrances. Only the weaker confined event is imposed, so its weights are disjoint from the first part of the side tubes.

For $L=t/w_s$ the chance of any path from those center or side starts through $s$ rows that leaves its own tube and scores above $-(F+2B_0+1)V$ is at most
$$
 C(1+L)\exp\{-c(c' L-C'(F+2B_0+1)L^\beta)\}
$$
by (TU2) applied to starting intervals of size $w_s$. Here $V/A_s\le C L^\beta$ by (PF2),(PF4). Take $G$ large enough for the last probability to be at most $1/16$, using (CS17). The two upper estimates and the bound on escaping scores are decreasing, so they retain their probability bounds conditional on the imposed confined event. The final side connections are independent of this event, as are the first side connections when required to be confined to the side tubes. The latter requirement costs at most $1/16$ extra by the escaping bound. Thus (CS15) has probability at least $p_1/2$ by the same conditional union bound as for (CT5).

## Placing the trials

**Step 4. Prefix costs, author proof.** Choose a fixed large power of two $K=2^{b_0}$ such that $r_j=M(K^j)$ satisfy $r_{j+1}\ge2r_j$ by (CS13). Use slabs between $r_j$ and $r_{j+1}$, $j\ge0$, preceded by rows $[0,r_0)$ at $j=-1$. Write $m_j'$ for their heights, $v_j'=w_{m_j'}$ and $a_j'=A_{m_j'}$. Then
$$
 v_j'\asymp K^{j+1},\qquad a_j'\asymp\Lambda(K^{j+1})
$$
by the width comparisons after (CS13) and by (PF4), including $j=-1$ since $r_0=1$. We have
$$
 \sum_{j>k} a_j'/v_j'\le C a_k'/v_k'
$$
by (PF2) and $\beta<1$. The argument for (CT6) now gives independent nonnegative $Z_j$ with $\mathbb P(Z_j>z)\le C e^{-c z}$, such that almost surely for all $k\ge1$,
$$
 \sup_x\left\{R_{0,r_k}(0,x)+c_4\frac{A_{r_k}}{w_{r_k}}|x-\rho r_k|\right\}
 \le C\sum_{j=-1}^{k-1} a_j'(1+Z_j).
 \tag{CS18}
$$
In detail, within slab $j$ starting in row $y$, partition the starts $x$ by the integer part of $(x-\rho y)/v_j'$. Apply (TU2) with an extra logarithmic threshold in this integer, as in (CT7). For a path segment from $x$ with absolute centered displacement $D_j$, its score is at most
$$
 a_j'\{Z_j+C\log(2+|x-\rho y|/v_j')-c_5 D_j/v_j'\}.
$$
The independent $Z_j$ are positive parts of suprema using only the respective slabs. Starting from zero, replace the logarithmic term by $C_\epsilon+\epsilon\sum_{l<j}D_l/v_j'$ and absorb after summation by the preceding geometric estimate. The remaining negative terms dominate the displacement in (CS18) by (TU15). This proves (CS18).

**Step 5. Prefix connections and the side comparison, author proof.** Take a large power of two $H$ and $k_i=\lfloor(i-\log_2 H)/b_0\rfloor$, so the prefix ends at $l_i=r_{k_i}$, with $w_{l_i}\asymp t/H$. We may take all $i$ sufficiently large depending on $H$. By (CS12), $l_i/t\to\infty$ for fixed $H$. Set
$$
 b_i=\lfloor\rho l_i\rfloor,\qquad
 D_i^\pm=\pm d_i^\pm+j_{l_i\pm d_i^\pm}-b_i.
$$
Then $D_i^\pm=\pm(1+\rho)d_i^\pm+O(t/H)$ by (TU1) and comparability of widths at comparable heights, so these offsets satisfy Step 3 for $H$ sufficiently large. Use the trial (CS15) in rows $[l_i,l_i+m_i)$ translated by $b_i$.

The desired prefix conditions at this $i$ are a left side in (CS18) at most $V$, and two connections from $z_i^\pm$ to column $b_i+D_i^\pm$ at first entrance on row $l_i$, each scoring at least $-V$ in its own tube $|x-\rho r-D_i^\pm|\le c_2 t/4$. These displacements were chosen to be the respective minimizing columns. By (PF2), (PF4), (CS10) and $w_{l_i\pm d_i^\pm}\asymp t/H$ we have
$$
 c H^{-\beta}V\le A_{l_i\pm d_i^\pm}\le C H^{-\alpha}V .
$$
The same bounds hold at $l_i$. Therefore the probability of failure of either confined connection is at most $C\exp(-c H^\alpha)$ by (TU4), (TU2). Indeed the unconstrained loss threshold divided by the cost is at least $c H^\alpha$, while escaping with score above $-V$ requires a displacement of order $H$ widths with scaled loss at most $C H^\beta$. The starting points have transverse offsets differing from $D_i^\pm$ by $O(t/H)$.

On (CS15) and the desired prefix conditions the best score from zero to the common terminal $(b_i+v_i,l_i+m_i)$ is at most $(1-F)V$. If its entrance on row $l_i$ is a center start this follows by addition. Otherwise the prefix displacement penalty is at least $c H^{1-\beta}V$ by (CS18). Take $H$ large enough for this to dominate $(F+B)V$ and use the all-start upper bound in (CS15). Both side points reach the terminal at score at least $-(1+B)V$. The crossing argument in [Step 3 of the two-side proof](sides.md) applies verbatim. In detail the central recovering ray up to first entrance on the terminal row must meet one side path. If it reaches the row to the right of the terminal it meets the right starting path, and if to the left it meets the left starting path, since both start comparisons use level zero. Replace the side prefix to that meeting by the recovering prefix. Comparing the two scores by recovery and domination gives
$$
 \max_\pm Y(z_i^\pm)\ge (F-B-2)V>A_0 V
$$
when $F>A_0+B+2$.

**Step 6. Counting, author proof.** Choose $B,F,G$ in the stated order and then $G'$ sufficiently large depending on $G,\lambda$. At most $\lambda N/4$ of the indices in $\mathcal I$ can fail to have an earlier record as in (CS16), for $N$ sufficiently large. Indeed partition $[0,N]$ into intervals of $G'$ consecutive integers. After the first $G$ integer positions beginning at the first record of each interval, any later record in that interval can use its first record. Thus at most $G(1+N/G')$ need to be discarded. The remaining indices have trials with probabilities at least $p>0$ fixed before taking $H$ large.

Retain a subset of at least $c_H N$ of these indices spaced by a sufficiently large fixed integer depending on $H$, for instance a largest residue class. We require the trial slabs to be disjoint, the $k_i$ distinct, and the two side tubes at each scale to be disjoint from both side tubes at each other scale. These hold by (CS13), the bound $m_i\le C M(\lceil C_3 t\rceil)$, the formula for $l_i$ and the bounds $3c_2 t/4\le|x-\rho r|\le (C_2+c_2/4)t$ in either side tube. Thus the trials are mutually independent. The events of failure of the side connections are mutually independent also. No independence between the two collections is used.

For the other prefix condition the normalized sum on the right of (CS18) divided by $V$ is at most
$$
 C H^{-\alpha}\sum_{j<k_i}2^{-\alpha b_0(k_i-j-1)}(1+Z_j)
$$
by (CS10). If it fails, this weighted sum without its prefactor exceeds $c H^\alpha$. Since $k_i$ are distinct the total coefficients over all retained indices are uniformly bounded for each $j$, and their sum is at most a fixed constant times the number $n$ of such indices. The uniform exponential moments of the independent $Z_j$ thus give an upper bound $\exp(C n)$ on the exponential moment of the total weighted sum at a sufficiently small fixed parameter. Fix $H$ large enough that a fraction at least $p/5$ of prefix failures costs probability at most $e^{-c n}$. At the same time take $H$ large enough for a fraction at least $p/5$ of side failures to have the same bound by the exponential bound for sums of independent indicators. Having fewer than $pn/2$ trial successes costs at most $e^{-c' n}$ by the same bound. As in Step 4 of the two-side proof, on the complement of these three exceptions some index gives the excess. This proves (CS11).

