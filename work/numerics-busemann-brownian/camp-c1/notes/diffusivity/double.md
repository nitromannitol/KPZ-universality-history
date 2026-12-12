# A second cancellation in the characteristic predictor

Use the notation and single-mean hypothesis (AC1) of [the current proof](current.md). The additional width estimate $w_T\le C T^{2/3}$ used there follows at the selected direction from (AC1) by quadratic exposure. Write $W=w_T$ and $U_T=\mathbb E[\cdot\mid\mathcal F_T]$ for the field at and above row $T$. Recall $Y_i=J_{i,0}+\rho X_{i,0}$, the centered characteristic current. For moment exponents in this proof the implicit constants may depend on the fixed label, on the constants in (AC1) and on the stated fixed parameters.

**Theorem 1. Conditional author claim pending review.** For every $q\ge1$, $\epsilon>0$, fixed $K\ge1$ and any interval $I$ of at most $K W$ columns,
$$
 \left\|\sum_{i\in I}|U_T Y_i|\right\|_q\le C_{q,\epsilon,K} W^\epsilon .
 \tag{DCu1}
$$
Consequently, for all $D\ge1$,
$$
 \sum_{|j|\ge D}|\mathbb E[Y_0 X_j]|\le C_\epsilon D^{-1/2+\epsilon},
 \qquad
 \sum_{|j|\ge D}|\mathbb E[Y_0 Y_j]|\le C_\epsilon D^{-1+\epsilon}.
 \tag{DCu2}
$$
This strengthens (AC5) and the first two inequalities of (AC2). The estimates save a power for the characteristic current, while the corresponding sum of absolute horizontal covariances is still only bounded on each spatial annulus by (ASp2).

The idea is to compare **two successive averages** on the characteristic. In the coupling, two different upper boundaries differ in height by order $\sqrt{w_h}$ at one site. When testing a characteristic increment of duration $h$, summing over the lower starting columns only charges order $w_h$ sites for each level between the two boundaries. Thus the comparison costs order $w_h^{3/2}$, bounded by a constant times $h$. The level argument uses the maximum of the two boundaries, so all chosen paths already occur in one of the stationary fields. Bounds for optimizers with an arbitrary interpolated boundary would require a separate justification.

## Proof

**Step 1. Averaged displacements and the coupled slabs.** For $x\in[0,1)$ put $d_h(x)=\lfloor\rho h+x\rfloor$ and let
$$
 A_h(i,x)=B((i,0),(i+d_h(x),h))-a d_h(x)-b h,\qquad
 M_h(i)=\int_0^1 U_T A_h(i,x)\,dx.
$$
Here $A_h(i,x)$ is a random variable, distinct from the deterministic cost $A_h$ in 19. We prove for $1\le h\le T/4$
$$
 \left\|\sum_{i\in I}|2 M_h(i)-M_{2h}(i)|\right\|_q
 \le C_{q,\epsilon,K} h W^\epsilon .
 \tag{DCu3}
$$
By additivity $A_{2h}$ is the sum of the first $h$-increment and the one from $(i+d_h(x),h)$ with displacement $d_h(\{\rho h+x\})$, where the braces denote fractional part. Since $x\mapsto\{\rho h+x\}$ preserves Lebesgue measure, the difference $2M_h-M_{2h}$ is the integral of the predictors of two $h$-increments with the **same** displacement $d=d_h(\{\rho h+x\})$ and with starting points $(i,0)$ and $(i+d',h)$, where $d'=d_h(x)$.

Put $L=T-h$. Conditional on $\mathcal F_T$, construct two boundaries on row $L$. For the first, fill rows $L,\ldots,T-1$ with fresh independent uniforms from the original upper field at $T$. For the second take the original row-$T$ profile translated by $d'$ columns. In both cases use centered heights increasing with the value of the maximizing score. Concretely take
$$
 P_0(j)= B((j,L),(0,T))+a j-bh,\qquad
 P_1(j)= B((j+d',T),(0,T))+a(j+d').
$$
The first cocycle here is evaluated using the extra fresh rows. Both profiles have the correct stationary increments. Their difference at a fixed $j$ is exactly $B((j,L),(j+d',T))-a d'-bh$, whose $r$th norm is $\le C_r\sqrt{w_h}$ for every $r\ge1$ by (PF16), (WC2) and a bounded possible change in displacement. Use the same independent fresh slab of $L$ rows below both boundaries. The conditional expectation of the characteristic increment from $(i,0)$ to $(i+d,h)$ in the first field is the first tested predictor, and the conditional expectation of that same increment in the second field is the second tested predictor by translation of the fresh slab.

For a start $z$ in the slab let $F_l(z)$ be the maximum of the centered path reward from $z$ to first entrance on row $L$ plus $P_l$ on that row, $l=0,1$. Thus the difference of the coupled characteristic increments is
$$
 Z(i,0)-Z(i+d,h),\qquad Z(z)=F_0(z)-F_1(z).
 \tag{DCu4}
$$
Also for each of the tested starts with entrance column $k_l(z)$ in field $l$,
$$
 (P_0-P_1)(k_1(z))\le Z(z)\le (P_0-P_1)(k_0(z)).
 \tag{DCu5}
$$
These inequalities follow by testing the same terminal in the other maximum.

**Step 2. The deterministic count.** Let $\mathcal K$ be the union of the terminal sets on row $L$ for all starts $(i,0),(i+d,h)$, $i\in I$, in both fields. Let $N=\#\mathcal K$ and
$$
 B_*=\max_{k\in\mathcal K}|P_0(k)-P_1(k)|,\qquad
 R_* = 1+\max_{l=0,1,\ i\in I}|K_h^l(i)-(i+d)|,
$$
where $K_h^l(i)$ denotes the first entrance column on row $h$ from $(i,0)$ in field $l$. We claim
$$
 \sum_{i\in I}|Z(i,0)-Z(i+d,h)|\le 4 B_* N R_* .
 \tag{DCu6}
$$
For a real $\theta$ consider the boundary $\max(P_0,P_1+\theta)$. At every lower start its optimum is $\max(F_0,F_1+\theta)$. Except at countably many $\theta$ all maximizing paths from the starts on rows zero and $h$ are unique, and are the original optimizer from the winning field. Indeed uniqueness holds almost surely in the two fields for all these starts, and we may exclude ties $Z(z)=\theta$ for any start and $P_0(k)-P_1(k)=\theta$ at any terminal. Denote the resulting row-$h$ to row-$L$ entrance map by $K^\theta$. It is nondecreasing by planarity. Let $r_i$ be the entrance on row $h$ of the selected path from $(i,0)$, and put $s_i=i+d$. Both $K^\theta(r_i)$ and $K^\theta(s_i)$ are in $\mathcal K$ because the selected paths have consistent continuation and are among those already counted.

When $\theta$ is strictly between $Z(i,0)$ and $Z(i+d,h)$ the two winners have different colors, so their terminal columns differ. At the same terminal the larger of $P_0,P_1+\theta$ must be the selected color for all starts, excluding a tie. Hence $K^\theta(r_i)\ne K^\theta(s_i)$. For every nonmaximal terminal $k$ in the ordered set $\mathcal K$ for which two tested values straddle the cut at $k$, the positions $\{j:K^\theta(j)\le k\}$ have a last element $b_k$. There are at most $N-1$ such cuts. Any pair with different terminals straddles at least one cut, so $b_k$ lies between $r_i$ and $s_i$ for one of them. Since $|r_i-s_i|<R_*$, each cut charges at most $2R_*$ sites $i$ by the unit spacing of $s_i$. The count of indices with different winning colors is therefore at most $2 N R_*$. By (DCu5) the whole interval of thresholds contributing is contained in $[-B_*,B_*]$. Integrating the count proves (DCu6).

**Step 3. Moments and summation.** By (WC2), $w_L,w_{L-h}$ are comparable with $W$. Thus (WC7) gives $\|N\|_r\le C_{r,K}$ at every fixed order. For $R_*$ use (PF16) through row $h$ at each of the $O(W)$ starts, the bounded rounding error in $d$, and a union bound. Taking a sufficiently high initial moment before any specified smaller moment gives, for all $r\ge1,\epsilon>0$,
$$
 \|R_*\|_r\le C_{r,K,\epsilon} W^\epsilon w_h.
$$
The same reasoning gives $\|B_*\|_r\le C_{r,K,\epsilon} W^\epsilon\sqrt{w_h}$. In detail the union $\mathcal K$ lies in an interval about the leftmost start plus $\lfloor\rho L\rfloor$ of radius $Q W$, where $Q\ge1$ has all moments uniformly bounded by (PF16) at the extreme starts in each of the four sets and by path order. At an integer radius multiplier $l$ the maximum of $|P_0-P_1|$ in the deterministic interval has $r'$th norm $\le C_{r'}(1+lW)^{1/r'}\sqrt{w_h}$ by Step 1. For $r'>2r$ and $1/r'<\epsilon$ sum over dyadic ranges of $Q$ by Hölder using a sufficiently high moment of $Q$. This proves the estimate without independence between $\mathcal K$ and the boundary difference.

Apply Hölder in (DCu6) with an arbitrarily small initial loss in each bound, then conditional Jensen and integrate over $x$. The result costs $C W^\epsilon w_h^{3/2}\le C' W^\epsilon h$ by (AC4). This proves (DCu3). Let $h_*$ be the largest power of two at most $T/2$ for $T\ge4$. Then the $q$th norm of $\sum_{i\in I}|M_{h_*}(i)|/h_*$ is at most $C W\sqrt{w_{h_*}}/h_*\le C'$ by (PF16), (WC2) and (AC4). Summing the estimates for $M_h/h-M_{2h}/(2h)$ over dyadic $h<h_*$ gives
$$
 \left\|\sum_{i\in I}|M_1(i)|\right\|_q
 \le C_{q,K,\epsilon} W^\epsilon .
$$
Here use a smaller initial exponent in (DCu3) and absorb $1+\log T$ into an arbitrarily small power of $W$. This is possible since $T\le C W^2$ by (TU1) and (WC2). Bounded $T$ are harmless.

At $h=1$, $M_1(i)$ averages the predictors of $J_{i,0}$ plus $d_1(x)$ shifted horizontal increments on row one. The average number of those increments is $\rho$. Replacing each shifted horizontal predictor by $U_T X_{i,0}$ costs at most $C_{q,K,\epsilon} W^\epsilon$ in the sum over $i$ by (AC8) at $t=1$ with bounded offsets. This proves (DCu1).

**Step 4. Covariances.** In Step 4 of [the current proof](current.md), (DCu1) and conditional contraction now give $C W^\epsilon$ for the first estimate of (AC10). Interpolation with the crude localized error bound $C W^{1/2+\epsilon} R^{-s}$ for arbitrary $s$ gives $C W^\epsilon R^{-s}$ in (AC11) by starting with a smaller power loss and a sufficiently high spatial exponent. Repeat the averaging in (AC12) with $W^\epsilon$ for the total current predictors and $C\sqrt W$ for the horizontal predictors. This gives exponents $-1/2+\epsilon$ and $-1+\epsilon$ after using suitably small losses. Summing over the dyadic ranges as there proves (DCu2).


## Remaining mixed term

Under the same hypothesis put
$$
 e_j=\mathbb E[Y_0 X_j],\qquad b_j=\mathbb E[Y_0Y_j],\qquad
 c(j)=\mathbb E[X_0X_j],\qquad
 P_j=\sum_{l>j}(e_{l-1}-e_{-l})\quad(j\ge1).
$$
The series is absolutely convergent by (DCu2). There is an exact identity
$$
 \rho(1+\rho)c(j)=P_j-b_j+\rho(e_j+e_{-j}).
 \tag{DCu7}
$$
Indeed write $\Delta g_j=g_{j-1}+g_{j+1}-2g_j$ and $J_i=Y_i-\rho X_i$. By stationarity $X_i-J_i+J_{i+1}$ has the same covariance sequence as $X_i$. Expanding gives, with $H_j=\rho(1+\rho)c(j)+b_j-\rho(e_j+e_{-j})$,
$$
 \Delta H_j=e_{j-1}-e_j+e_{-j-1}-e_{-j}.
$$
The right side is $(e_{j-1}-e_{-j})-(e_j-e_{-j-1})$. All the correlations tend to zero by mixing. Summing once gives $H_{j-1}-H_j=e_{j-1}-e_{-j}$, and again gives (DCu7).

By [the annulus criterion (ASp5)](shell.md), under (AC1) the two-sided adjacent bound (AD1) is equivalent to
$$
 \sum_{D\le j<2D}|P_j|\le C D^{-\zeta}
 \quad(D\ge1)
 \tag{DCu8}
$$
for some $\zeta>0$. Indeed the other terms of (DCu7) already have absolute summable tails with powers, and dyadic summation converts the annulus estimate to a tail. The sum on the left of (DCu8) is bounded by (ASp2), (DCu7) and (DCu2). Applying the triangle inequality inside $P_j$ would instead require a first spatial moment estimate for the mixed covariances. The exponent $1/2-\epsilon$ in (DCu2) does not suffice for this. No decay in (DCu8) has been shown.

