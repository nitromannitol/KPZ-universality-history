# Typical full words and conditional typicality at most scales

Keep [50](../50-conditional/history.md), [52](../52-annuli/regular.md) and [53](../53-history/upper.md), with $A=2$ and $D$ any sufficiently large fixed spatial radius. Use the moving coordinates and units $T=t_i,w=w_i,x,e,d$ of [54](../54-routes/lower.md) centered on the level-$i$ cell center. We allow separate dyadic cell lengths $\epsilon_t t_i$ and $\epsilon_x d_i$ with $0<\epsilon_t\le\epsilon_x\le1/64$. Here $d_i$ is the dyadic width of 50, distinct from the diameter $d(\pi)$.

This change preserves the estimates through 53. In (CT5) and its construction take $v_n$ using $\epsilon_t$ in the denominator, so the station of every center is integral for large $n$ and the translations still respect all descendants. Boxes nest exactly as there and $\max_i |v_n-v|t_i/w_i=o(1)$. The ancestor and age estimates of 52 are unchanged. All temporal errors in (AN3) and (AN8) are at most the former bounds with $\epsilon_x$ in place of $\epsilon$. Spatial errors use $\epsilon_x$ and the same velocity comparison. Counts of possible sequences of cells on the polynomial region still cost at most $n^{C_0}$ for some fixed $C_0$ for large $n$. Thus the disjoint time tests and their moment bounds still apply, and (HP1) continues to have the asserted containment and lengths. No step in (CT6)–(CT13) or (HP3)–(HP5) needs equality of the two small parameters.

## 1. Cost events

Fix $A_0\ge 8$, $B\ge 1$, $0<\rho<1$, $\omega>0$ and $C>0$. On an interval contained in the time range $|u-u_c|\le A_0T$ about a cell $c$, consider the following two conditions, jointly denoted $\mathcal K(C)$.

* For every extended path on any subinterval,
$$
 e(\pi)\ge c_* d(\pi)-C-\omega |x_0(\pi)|.
 \tag{CX1}
$$
* On every subinterval of duration at least $\rho T$, and every pair of endpoints with $|x|\le B$ at their respective times, the extended cost is finite and its charge in units $\sqrt w$ is at most $C$.

Here $c_*>0$ depends just on the model and $A_0$ and can be decreased at any use. Bounds apply up to either side of an update as in [51](../51-moduli/kernels.md). The charge of an extended cost means the least charged cost for the fixed endpoints.

**Theorem 1.** For every $\delta,\delta_0>0$, there is a finite $C$ such that with failure probability $O(n^{-1})$ all but at most $\delta K$ levels of the observed sequence have both of the following properties.

1. The original clocks satisfy $\mathcal K(C)$ on the full range $|u-u_c|\le A_0 T$.
2. Keeping the exterior of the box at this level fixed, the probability of $\mathcal K(C)$ under fresh product clocks inside the box is at least $1-\delta_0$. Here one does **not** condition the new clocks on realizing the recorded merger or integer.

The second condition is measurable in $\mathcal H_i$. One may take any fixed number of these assertions by changing constants. The theorem is uniform in $n\le k\le n^2$. For given test parameters the constant $C$ need not depend on the fixed box radius $D$.

## 2. Decomposing time for a fixed cell sequence

First fix a deterministic sequence of nested cells through the last level. Let $u^\dagger$ be the center time of its last cell. Use the notation $a,b,h_m,r_i$ of 52, so $T=h_{r_i}$. Around $u^\dagger$ take a central interval $[-h_a,h_a]$ in relative time, then the intervals $[h_m,2h_m]$ and their reflections for $m\ge a$. We include enough indices for the largest time range and its immediate neighbors, through $b+C_1$ for a fixed integer $C_1$. For level $i$ use only $m\le r_i+C_1$. The time difference $|u^\dagger-u_c|$ is at most $\epsilon_t T$.

Group the central interval at $m=a$. For the tests at $m$ use enlarged windows of times $[h_m/8,8h_m]$ and their reflections, using $[-16h_m,16h_m]$ if $m=a$ or $m=a+1$. Independence holds within each residue class modulo ten between the tests of different indices on this deterministic sequence. The windows then have disjoint interiors and there are no ties at deterministic times almost surely.

Use the following tests for each pair $i,m$ in this range. Put $j=|r_i-m|$ and $R_j=R\,2^{\kappa j}$, with a small fixed $\kappa>0$ and large $R$. Constants in the tests are uniform. For (CX1) use (RT2) on the enlarged intervals (for the two central indices take the indicated whole enlarged interval), with $A=R_j$ and position coefficient $\omega_m=\omega'/(1+j)^2$ for a small fixed $\omega'>0$. Write $D_m=w_i/W(h_m)$. The resulting bounds may be used in the form
$$
 e(\pi)\ge c_1\sqrt{D_m}\,d(\pi)
 - C_2 D_m^{-1/2}(R_j+1+j+|\log\omega'|)^H
 -\omega_m |x_0(\pi)| .
 \tag{CX2}
$$
This follows since the enlarged lengths are fixed multiples of $h_m$, the width ratios at comparable times are bounded by (SG1), and $\log(2+D_m)\le C(1+j)$. Take $C_1$ fixed as a function of $A_0$ and allow the duration constant of (RT2) to depend on it.

For the upper estimates, on each enlarged interval require (MO5) on a grid of spatial translates along parallel lines covering $|x|\le B+1$, with centers separated by at most $W(h_m)$ in station units and at most $C_B(1+D_m)$ translates. Round at the start of each enlarged interval. Use parameter $C_3 R_j$, where $C_3$ is a large constant depending on $A_0,B,\rho$. Thus for any piece in that interval of length at least $c_2 h_m$ the charge of a connection between the nearest stations to a common moving coordinate $x$ in this range is at most
$$
 C_4 D_m^{-1/2} R_j^H
 \tag{CX3}
$$
in the macro units. Either endpoint may use either phase. This includes a one-station rounding at both ends of an arbitrary common line. When $h_m\ge c_3 T$, the same bound holds between **any** two endpoints in $|x|\le B+1$ since $D_m$ is then bounded. Here $c_2,c_3$ can be any fixed small positive constants chosen below, by increasing $C_3$.

The power exponents can be chosen first, independent of $\kappa$. Take $\kappa$ so small that $\kappa H<\eta/4$, where $\eta$ is from (SG1), also making this choice for the duration exponent in (MO5). We may increase a common $H$ before choosing $\kappa$. The duration requirements hold uniformly for $n$ sufficiently large since $h_m\ge n^{3/32}$ and $2^j\le C n^{1/32}$ (up to fixed factors). The number of translates is at most $C_B 2^j$ by (SG1). From 51 and 54, for the fixed sequence the probability of a failure for this pair $i,m$ is therefore at most
$$
 C_5 \exp(-c_5 R^\beta 2^{\beta' j})
 \tag{CX4}
$$
for some $\beta,\beta'>0$. The same bound applies to clocks obtained by replacing those inside the level-$i$ box with independent fresh clocks, averaging over the exterior for this fixed cell.


## 3. Concatenation

Assume that the tests succeed at level $i$ for all indicated $m$. For the lower bound divide any subpath at the original interval boundaries. Each index is used at most three times. In (CX2) the sum of the constant losses is bounded by a fixed constant depending on $R,\omega'$ by (SG1), since $D_m\ge c 2^{\eta j}$ for $m\le r_i$ and there are just $C_1$ larger indices. Likewise $c_1\sqrt{D_m}$ is bounded below by a positive constant. Choose $\omega'$ so the sum of the position coefficients is at most $\omega$ and less than half this lower bound. Apply (RT3) with the initial position for $D_0$. This proves (CX1).

For an interval of length at least $\rho T$, divide at the same boundaries but join any partial first or last piece to the adjacent whole one. When there is only one whole piece join both partial pieces, and with no whole pieces take the interval itself. Every resulting piece lies in one enlarged interval and has length at least $c_2 h_m$ of its corresponding index. Indeed a whole piece is at scale $h_m$ and the adjacent pieces have lengths within a factor two, allowing for the central piece of length $2h_a$. Enlargement as specified includes both neighbors. In the case without a whole piece use $h_m\le2^{C_1} T$ and take $c_2\le\rho 2^{-C_1}$. The largest assigned scale is at least $c_3 T$ for some $c_3=c_3(\rho)>0$, since the sum of lengths at scales below $u$ is at most a fixed constant times $u$, by geometric growth and bounded multiplicity including the joined pieces. Before a piece of this large scale follow the moving coordinate of the initial endpoint at successive cuts using nearest departures, and after it use the moving coordinate of the final endpoint. Use the prescribed endpoints themselves at the first and last cuts. Connect across the large piece using the arbitrary endpoints version of (CX3). The sum of (CX3) is bounded by the same geometric comparison. This proves the upper bound with a constant uniform over the original endpoints. In particular no upper estimate at a pair requiring a displacement over an arbitrarily short duration was used.

## 4. Conditional tests and counts

At each pair $i,m$ require success of the tests just described for the original clocks. In addition require the conditional **failure** probability of these same tests with fresh clocks in the box, given the exterior of that fixed box, to be at most
$$
 c_4\delta_0(1+j)^{-2}
$$
with $c_4>0$ small enough that the sum over $m$ is at most $\delta_0$. Both requirements involve only original clocks in the enlarged time windows at $m$, by independence of the fresh clocks. By (CX4) and Markov, with changed constants the failure probability for the combined requirement is still bounded by (CX4). If all these requirements hold for a level, the two conditions of the theorem follow by concatenation and the conditional union bound.

For each $m$ let $B_m$ be zero if there is no failed pair there, and otherwise $1+\max j$ over its failures. It excludes at most $2 B_m$ different levels. By the union bound in (CX4), at most two choices of $i$ per $j$, for every fixed $d>0$ we have
$$
 \sup_m E\exp(d B_m)\longrightarrow1\quad(R\to\infty)
$$
uniformly over sequences and sufficiently large $n$. If more than $\delta K$ levels fail, one residue class has $\sum B_m>\delta K/20$. The number of terms is at most $C_6 K$ and there is independence within that class, including for the conditional test. Its probability is at most
$$
 \exp(-d\delta K/20)\big(\sup_m E\exp(dB_m)\big)^{C_6 K}.
$$
Choose $d$ and then $R$ so that summing over the ten classes and all the at most $n^{C_0}$ possible sequences intersecting the polynomial age and spatial range of 52 costs $O(n^{-2})$. Use Lemma 1 of 52 for the remaining exceptional probability. This proves the theorem. The use of $u^\dagger$ on each sequence does not make it an observed quantity at the coarser level. The conditional full-range probability in the conclusion is a function of that level's own cell and exterior, regardless of the decomposition used to prove its bound. $\square$

**Other exterior tests away from the cell.** Suppose a deterministic test for each cell is measurable in the clocks on
$$
 b_1 T\le |u-u_c|\le B_1 T,\qquad b_1>\epsilon_t/2,\quad B_1<\infty .
 \tag{CX5}
$$
Suppose its failure probability on each deterministic cell is at most $\gamma$, which can be chosen as small as needed with $b_1,B_1,\delta$ fixed. Then all but $\delta K$ observed levels pass with failure probability $O(n^{-1})$. Indeed for a fixed sequence these windows lie at distances between $(b_1-\epsilon_t/2)T$ and $(B_1+\epsilon_t/2)T$ from $u^\dagger$. Independence within a fixed sufficiently sparse residue class and the preceding exponential-moment argument with an indicator give the claim. The test may require that a conditional failure probability in fresh clocks on that interval, given the unresampled exterior, be at most a specified constant. For such tests the conditional failure probability is again a function just of the original clocks on that interval.

