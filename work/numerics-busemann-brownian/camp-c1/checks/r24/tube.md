# Independent copies in disjoint regions around the characteristic lines

Use the setting of [the covariance estimates](variation.md). For $D\geq1$ an integer let $h_D:=m(D,a)$ be the height in [20, (PF1)](../../results/20-profile/proof.md). For $i\in\mathbb Z$ set
$$
 \mathcal R_D(i):=\{(x,j)\in\mathbb Z^2:0\leq j<h_D,\ |x-i-\rho j|\leq D\}.
$$
All claims have author status pending check.

**Theorem 1.** Proved. For every integer $D\geq1$, if $I_i'$ is computed after replacing the weights in a deterministic subset of the complement of $\mathcal R_D(i)$ by an independent copy, then
$$
 \mathbb E|I_i-I_i'|\leq C\Lambda(D)/D .
 \tag{VX1}
$$
For finitely or countably many deterministic integer intervals $J_l$ at pairwise distance greater than $2D$, one can couple the original horizontal process to independent copies $I^{(l)}$ of it with
$$
 \mathbb E \sum_{i\in J_l}|I_i-I_i^{(l)}|
 \leq C |J_l|\Lambda(D)/D
 \tag{VX2}
$$
for every finite $J_l$. In particular for two intervals of size at most $n\leq D$ this couples their paths of centered partial sums to independent paths with expected maximum difference at most
$$
 C\Lambda(n)(n/D)^{1-\beta}.
 \tag{VX3}
$$
Here $\beta<1$ is the exponent in [20, (PF2)](../../results/20-profile/proof.md). All constants can be chosen uniformly on compact intervals of horizontal means.

This gives the type of separation in [21, (WC8)](../../results/21-counts/counts.md) at the ordinary scales without its power hypothesis. We use the same geometric restriction as in [the proof of (VC8)](variation.md). Monotonicity of the expected absolute change under resampling allows us to average over the location of the starting point in a region of comparable width.

## Proof

**Step 1. Monotonicity, proved.** For a set $A$ of sites write $\Delta_A(i)$ for the expected absolute difference at $i$ when the weights in $A$ are independently replaced. Let $\mathcal G$ be the sigma field of the weights outside $A$. The two values are independent copies conditional on $\mathcal G$, so
$$
 \Delta_A(i)=2\int_{\mathbb R}\mathbb E[q_u(1-q_u)]\,du,
 \qquad q_u:=\mathbb P(I_i\leq u\mid\mathcal G).
$$
This follows by writing the absolute difference as the length between the two values. Concavity of $q(1-q)$ and conditional Jensen show $\Delta_A(i)\leq\Delta_B(i)$ for $A\subseteq B$. For a finite disjoint union $A=\bigcup_j A_j$, the triangle inequality on successive replacements gives $\Delta_A(i)\leq\sum_j\Delta_{A_j}(i)$ since at every step the pair has the single-replacement law for that step.

**Step 2. One pair of heights, proved.** Translate the start to zero. For a dyadic $W\leq D/16$ use $s,t$ from [the proof of (VC8)](variation.md), namely $t=h_W$, $s=h_{W/2}$ for $W>1$ and $s=0$ for $W=1$. Put
$$
 A:=\{(x,j):s\leq j<t,\ |x-\rho j|>D\},\qquad
 B:=\{(x,j):s\leq j<t,\ |x-\rho j|>D/2\}.
$$
For every $0\leq i<W$ the translate $B-i e_1$ contains $A$. Thus
$$
 W\Delta_A(0)\leq \sum_{i=0}^{W-1}\Delta_B(i)
 \leq C\Lambda(W)e^{-c (D/W)^\eta}
 \tag{VX4}
$$
for some $c,\eta>0$. Indeed after replacing $B$, the two environments agree in the lower $s$ rows. With probability at least $1-C e^{-c(D/W)^\eta}$ the paths from $0,W$ in both environments remain within $|x-\rho j|\leq D/2$ in the changed rows, by [20, (PF16)](../../results/20-profile/exits.md), the width bound $w_t\leq C W$ and $W\leq D/16$. As in the proof of (VC8), ordering gives the restriction for all intermediate starts and on this event their increments agree. For $s\geq1$ use (VC3) in second norm on the sum of absolute changes on the left and apply Cauchy–Schwarz to the event of failure. The cost is $C A_s\leq C A_t=C\Lambda(W)$ by [19, (TU1)](../../results/19-tilts/basic.md), since $w_s\geq W/2$. For $s=0$ use the unit second moments.

**Step 3. All heights, proved.** For $D\geq16$ take the largest dyadic $W_*\leq D/16$. The full complement of $\mathcal R_D(0)$, ignoring rows below zero, is contained in the union of the sets $A$ in Step 2 up to $W_*$ and all rows at least $h_{W_*}$. For the latter replacement use (VC3) with $h=h_{W_*}$ in first norm. Translation invariance of this replacement gives cost at most $C A_h/w_h\leq C\Lambda(D)/D$ at site zero by averaging over $w_h$ sites and using (PF2). Sum the other contributions by (VX4),
$$
 \sum_{W\leq W_*,\ W\ {\rm dyadic}}\frac{\Lambda(W)}{W}e^{-c(D/W)^\eta}
 \leq C\frac{\Lambda(D)}{D}
$$
by the same estimate (PF2). The bounded remaining $D$ use the unit moments. The fields depend only on weights in rows at least zero by the point-to-point description, so this proves (VX1).

**Step 4. Independent copies, proved.** For each interval keep the original weights only in $\bigcup_{i\in J_l}\mathcal R_D(i)$ and fill all other sites with an independent fresh field, using a separate independent field for each $l$. These retained regions are disjoint, so the resulting fields are independent and each has the original product law. Apply (VX1) at each site and sum to prove (VX2). The same sum bounds the maximum error on all partial sums of that interval. Apply $\Lambda(D)/\Lambda(n)\leq C(D/n)^\beta$ from (PF2) to get (VX3).

## Scope

The estimate controls the approximation in the first absolute moment. In particular, for real one-Lipschitz functions $f,g$ of centered sums on intervals of length at most $n$ at distance greater than $2D$, $n\leq D$, it gives
$$
 \big|\operatorname{Cov}(f(S_1),g(S_2))\big|
 \leq C_\epsilon \Lambda(n)^2(n/D)^{1-\beta-\epsilon}
 \qquad(0<\epsilon<1-\beta).
 \tag{VX5}
$$
Indeed center the functions by subtracting their values at zero. Replace their arguments by the independent copies to make the covariance zero. Each function changes in first norm by the bound in (VX3) and has every finite norm at most $C_q\Lambda(n)$ by (PF2). Interpolating with a sufficiently high moment and applying Hölder gives (VX5). No gain for adjacent intervals is proved here. The upper rows alone are treated by the direct replacement bound of Step 3. No assertion is made about conditioning on an entire past of the increment process.
