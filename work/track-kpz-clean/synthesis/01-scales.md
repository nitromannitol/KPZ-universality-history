# Fluctuations at every height

Fix a compact interval of row labels $p>\mathbb E\omega$. Allow a slightly larger compact interval when varying the label. Use the convention of the released LPP paper, §3. From $(i,0)$ to first entrance at $(y,m)$ let $R_i^m(y)$ be the maximum departure score less $p(y-i)+mq(p)$, where $q(p)=\sup_{x\geq0}(G(x)-px)$ and $G(x)=g(x,1)$. Write $U_i^m=\max_y R_i^m(y)$, $a_m(y)=-\mathbb E R_0^m(y)$, $e_m=\min_y a_m(y)$, $d_m=\mathbb E|U_0^m|$, $A_m=e_m+d_m$ and $w_m=\#\{y:a_m(y)\leq 2A_m\}$. Let $\psi_p(x)=px+q(p)-G(x)$ and $\ell_p(s)=|\{\psi_p\leq s\}|$.

**Conditional theorem.** Assume Condition B, the estimates of the released LPP paper through Proposition 4.1 and the insertion inequality in the history manuscript, §C24, source label eq:insertion-variance. Then there exist $c,C>0$ and $\kappa\in(0,1/4)$ depending only on the law and the compact interval such that for integers $T\geq h\geq1$,
$$
 A_h^2\asymp w_h,\qquad
 c(T/h)^{\kappa}\leq w_T/w_h\leq C(T/h)^{1-\kappa}.
 \tag{S1}
$$
For fixed $D\geq1$ and large $H$, the inequality $H\psi_p(x)\leq DA_H$ gives $|G'(x)-p|\leq C_D A_H/w_H$. For integer $y=Hx$ it also gives $a_H(y)\leq C_D A_H$.

The first comparison follows the last paragraph of the proof of (5.2) in the released paper. We use the low scores of Lemma 6.4 twice. A projection onto independent events excludes a bounded ratio of widths across an arbitrarily large ratio of heights. The second use controls the slope of every small shape sublevel.

## From insertion to the cost scale

**Proved under the stated inputs.** Let $\rho$ be a contact, $v=\rho/(1+\rho)$ and $q=q(p)$. The directional event and the locally uniform mean shape limit give the hypotheses of insertion. Choose $t>0$ with $2\mathbb E e^{-t(1-\omega)}<1$ using the absence of an atom at one, and then $a>0$ with $2e^{2ta}\mathbb E e^{-t(1-\omega)}<1$. A union bound over $2^n$ paths gives $vp+(1-v)q\leq1-2a$. Thus the lower bound on the variance increment is at least $\mathbb E(\omega-1+2a)_+^2>0$. For the centered increment $Z_k$ from $(0,k)$ to $(k,0)$ this gives $\|Z_k\|_2^2\geq c(k-1)$. By (4.3) its fourth norm is at most $C\sqrt{k}$, hence $\mathbb E|Z_k|\geq c\sqrt k$ for $k\geq2$.

Take $k=\lfloor c_0 w_m\rfloor$ so that $k\leq m$ and $k+j_k<w_m$, with $j_k$ the least minimizing displacement at height $k$. This is possible for large widths by $w_m\leq Cm$ and $j_k\leq Ck$. Split at $(k+j_k,k)$. The horizontal term has first norm at most $12A_m$ by (3.9). The other term is centered and dominates a translate of $R_0^k(j_k)$, so its first norm is at most $2A_k$. By (3.7) and (4.1) we obtain $A_m\asymp\sqrt{w_m}$, with bounded widths covered by $A_m\geq c$.

For $T\geq h$ put $X=w_T/w_h$ and $r=T/h$. Then $X\geq c$ by (3.7). By convexity of the loss $\ell_p(bs)\leq\max(1,b)\ell_p(s)$ for $s,b>0$. Consequently (3.15) gives
$$
 X\leq C r\max(1,A_T/(rA_h))\leq C(r+\sqrt X),\qquad X\leq C' r\,.
 \tag{S2}
$$
In particular (5.4) holds with height exponent $1/2$ and width exponent $1/2$, or every fixed width exponent between $1/2$ and $1$. The scale at first dyadic width at least $u\geq1$ is comparable to $\sqrt u$ by (S2) and (4.1). Thus every height meets (6.8) with a common constant. The maximal estimate (6.5) follows from (4.3).

## A low score on a whole interval

**Proved under the stated inputs.** For fixed $R,F>0$ there is $p_{R,F}>0$ such that for every large $H$ and interval $I$ of at most $Rw_H$ starts,
$$
 \mathbb P\{\max_{i\in I}U_i^H\leq-F A_H\}\geq p_{R,F}.
 \tag{S3}
$$
The threshold for large heights may depend on $R,F$. We give the argument of released Lemma 6.4 with the new scales. Put $W=w_H$ and $A=A_H$. For small $\epsilon>0$ take the first dyadic $s$ with $A_s\geq\epsilon A$. By (S2) this is at most $H/2$ and $A_s\asymp\epsilon A$, $w_s\asymp\epsilon^2 W$, with comparison constants independent of $\epsilon$ for large $H$. An interval of $w_s$ starts can be reached from one fixed point $s$ rows earlier with expected negative part of the score at most $3A_s$ for each start, since the allowed displacements form an interval. Select the start maximizing $U_i^H$ before revealing these $s$ rows. Markov's inequality gives
$$
 \mathbb P\{\max_{i\in J} U_i^H>6A_s+t\}\leq2\mathbb P\{U_0^{H+s}>t\}
 \quad (|J|\leq w_s)\,.
$$
Cover the $O(W)$ starts of (3.13) by $O(\epsilon^{-2})$ such intervals and take $t=C_\epsilon d_{H+s}$ so the failure probability is at most $1/32$. The intersection with (3.13) has probability at least $1/32$. The median displacement there has score at least $-16d_H-6A_s-C_\epsilon d_{H+s}$. Applying (3.6) and $d_{H+s}\leq2(d_H+d_s)$ gives $A\leq C A_s+C'_\epsilon(d_H+d_s)$. Fix $\epsilon$ small enough to absorb the first term. For one $l\in\{s,H\}$ we have $d_l\geq cA$, hence by (3.5) $\mathbb P(U_0^l\leq-2\gamma A)\geq 2\tau$ for fixed $\gamma,\tau>0$. Repeat the choice with a smaller $\epsilon'$ to find $u\leq l/2$ with $w_u\asymp W$ and $3A_u\leq\gamma\tau A$. Prepending $u$ rows to the best of $w_u$ starts for $l-u$ rows loses more than $\gamma A$ with probability at most $\tau$. Thus for $b=l-u$ the maximum over these starts is at most $-\gamma A$ with probability at least $\tau$. Positive association covers every interval of $RW$ starts with probability bounded below in terms of $R$. The constants $b,\gamma$ do not depend on $R$.

For a large fixed $K$ take the first dyadic $m$ of width at least $W/K$. Then $w_m\asymp W/K$, $m\leq CH/K$ by (S2) applied up to $H$ and the width at the last dyadic height below $H$, and $A_m\asymp A/\sqrt K$. Use the preceding bound at height $m$ on $\lfloor c_1K\rfloor$ successive intervals of $b(m)$ rows, taking $c_1$ small enough that at most $H/2$ rows are used. Require the bound for all starts within $R'W$ of the characteristic line from the leftmost start of $I$. By (3.17) take $R'$ large depending only on $R,F$ so that every path leaving this region on a counted row has score at most $-FA$ with probability at least $1/2$. A bounded cover and (3.17) bound the remaining score from the region by $C_{R'}A$ with probability at least $1/2$. All events are decreasing. Their intersection has probability bounded below for fixed $K$, and confined paths score at most $(C_{R'}-c\sqrt K)A$. Choose $K$ last.

## A projection onto independent events

**Proved under the stated inputs.** Fix $M\geq2$ and assume $w_T\leq M w_h$. We claim $T/h\leq C_M$. For bounded $h$ this follows from $w_T\geq c\sqrt T$. For large $h$ set $Y=U_0^T/A_T$. The bounds (3.5) and (3.17) give $\mathbb E Y\geq-1$ and $\mathbb E Y^2\leq C$. Divide the first $\lfloor T/h\rfloor h$ rows into intervals of $h$ rows. On interval $i$ let $E_i$ be the event of (S3) at height $h$ for starts within $R w_T$ of the line $x=\rho r$ at its lower row. Here $R,F$ are fixed below. The $E_i$ are independent and $\mathbb P(E_i)\geq p_{(2R+2)M,F}$.

Let $Z$ be the positive part of the penalized supremum in (3.17) at height $T$ and center zero. Let $Z_R$ be the maximum of zero and of the unpenalized scores in $A_T$ units of pieces starting within $R w_T$ of this line. Cover by $O(1+R)$ translates in (3.17). Thus $\mathbb E Z\leq C$ and $\mathbb E Z_R\leq C\log(2+R)$. Both variables are increasing functions of the weights. On $E_i$, a path leaving the region on a counted row has total normalized score at most $Z-cR$. Otherwise its middle score is at most $-FA_h/A_T$ and each of the prefix and suffix has score at most $Z_R$. An empty piece has score zero. Therefore
$$
 Y\leq \max\{Z-cR,\,2 Z_R-F A_h/A_T\}
 \leq Z+2Z_R-\min(cR,c'F/\sqrt M)\quad\text{on }E_i\,.
$$
By the countable product form of association used for (3.8), followed by truncation, conditioning on the decreasing event $E_i$ can only decrease the means of $Z,Z_R$. First fix $R$ with $cR\geq C+2C\log(2+R)+2$ and then $F$ with $c'F/\sqrt M\geq cR$. Thus $\mathbb E[Y\mid E_i]\leq-2$. The centered indicators are mutually orthogonal. Bessel's inequality gives
$$
 C\geq\operatorname{Var}Y\geq
 \sum_i\frac{\operatorname{Cov}(Y,\mathbf1_{E_i})^2}{\operatorname{Var}(\mathbf1_{E_i})}
 \geq\sum_i\mathbb P(E_i)\,.
 \tag{S4}
$$
The strict difference of the conditioned and unconditioned means excludes probability one. This proves the claim. Choose $M=2$ and an integer $B>C_2$. Then $w_{Bh}>2w_h$ at every height. Iteration and $w_T/w_h\geq c$ from (3.7) and $A^2\asymp w$ on the last incomplete factor give $w_T/w_h\geq c(T/h)^{\log_B 2}$.
## The two slopes and growth of sublevels

**Proved under the stated inputs.** Put $W=w_H$ and $A=A_H$. For $H\psi_p(x)\leq DA$, let $b=(p+G'(x))/2$, $\delta=|p-b|$, $L=\delta W/A$ and $V=A_H(b)$. All these labels belong to the enlarged compact interval for large $H$ by (4.1), compactness of the contacts and continuity of $G'$. Assume $L\geq1$. A contact $z_b$ of $b$ lies between a contact of $p$ and $x$. The tangents for the convex loss at $z_b$ and $x$ give
$$
 \psi_p(z_b)+\delta|x-z_b|\leq DA/H,\qquad
 \psi_b(z)\geq\delta |z-z_b|-3DA/H\,.
$$
Indeed use $\psi_p\geq0$ on the side of $z_b$ opposite $x$ and the tangent of slope $2\psi_p'(z_b)$ on the other side. Apply (3.15) at $b$ and $w_H(b)\asymp V^2$ to get
$$
 (V/A)^2\leq C(V/A+D)/L\,.
 \tag{S5}
$$
If $L$ diverges for some fixed $D$, then $V=o(A)$. At the minimizing displacement $j_H(b)$ the score at $b$ has first norm at most $V$ since $2\mathbb E(U^H_0)^+\leq d_H$ by (3.4) at that label. There $H\psi_b\leq V$, so changing back to $p$ costs at most $V+4DA$ by the two tangents. This contradicts (S3) for one start and $F=4D+2$. Thus $|G'(x)-p|\leq C_D A/W$.

For integer $y=Hx$ in that sublevel the bound at $D+1$ gives $H\psi_p(x\pm\epsilon_D W/H)\leq(D+1)A$ for some $\epsilon_D>0$. Suppose $a_H(y)>NA$ for a large $N$, write $j=j_H(p)$ and take $\sigma=\operatorname{sgn}(y-j)$. Change label to $b=p-\sigma LA/W$ for a large fixed $L$. The affine difference of the two losses evaluated at $x+\sigma\epsilon_D W/H$ gives, for $\sigma(z-y)\leq0$,
$$
 a_H(z;b)\geq (L\epsilon_D-D-1)A+LA|z-y|/W\,.
$$
Since $|y-j|\leq C_DW$ by (3.16), the secant from $j$ to $y$ of the tilted mean cost has slope in direction $\sigma$ at least $((N-1)/C_D-L)A/W$. Take $N>1+2C_D L$. Convexity extends the lower bound to the other side as well. Thus $V=A_H(b)\geq c_DLA$ while $V^2\asymp w_H(b)\leq1+4VW/(LA)$, a contradiction for sufficiently large fixed $L$ and then $H$.

Finally write $s_h=A_h/h$. The derivative bound at $D=2$ and (3.15) give $\ell_p(2s_h)\geq(1+c)\ell_p(s_h)$ at all sufficiently large heights. Indeed each endpoint must move by at least $c w_h/h$. By (S2), $s_{Bh}/s_h\leq C/\sqrt B$. Choose a fixed integer $B$ making this ratio at most $1/2$. Multiplying the sublevel gains along the powers of $B$ and using (3.15) only at the two ends gives $w_T/w_h\leq C(T/h)^{1-\log_B(1+c)}$ for large $h$. For a last incomplete factor use (S2). Finite small heights are absorbed in the constant. Decreasing the two positive exponents to a common $\kappa<1/4$ gives (S1).

## Scope

**Conditional.** The projection proves a positive lower power for the ratio of widths. The larger explicit exponent and the first inequality of released (6.15) are unnecessary for the present application. For the density lower estimate in §7 the one-pair upper-support conclusion (6.14) is still needed. Insertion gives positivity of the variance rate. Strict excess above $d^2$ requires a separate estimate.

## Consequences for the later estimates

**Proved under (S1) and the earlier inputs.** In the preceding proof (S1) gives $w_h/h\leq Ch^{-\kappa}$ by taking the lower height equal to one. Therefore $\ell_p(s_h)\to0$. Each label has just one contact. For small $s>0$ use the first dyadic $h$ with $s_h\leq s$. Then $s_h\asymp s$ by (S2) and $h\geq c/s$, so $\ell_p(s)\leq C s^\kappa$. Nearby contacts $\rho(p)$ and $\rho(b)$ both lie in the sublevel of $\psi_p$ at $C|b-p|$ by the two supporting inequalities. This proves the Hölder bound used in (6.23).

For (6.20) take the common exponent $\kappa_0=\kappa/3$ since the ratio of costs is comparable to the square root of the ratio of widths. For compatibility with (6.17), set $W_j=w_{2^j}$, $\overline W_j=\max_{i\leq j} W_i$ and $F_j=A_{2^j}$. For $0<\lambda<1/3$, the sequence $F_j/\overline W_j^\lambda$ is comparable to $W_j^{1/2-\lambda}$. By (S1), increasing $j$ by a sufficiently large fixed integer makes this value larger than every value through $j$. Thus the gaps between successive running maxima are uniformly bounded, implying (6.18) with a possibly smaller positive exponent, (6.19) and (6.21). Alternatively in the uses in §9 take all dyadic indices as admissible, since (6.8) holds at every height and the two estimates in (6.18) hold with gap zero.

## Prescribing the nearby velocities

**Proved under (S1), (3.15) and (3.16).** Fix $H$ and let $A=A_H$, $W=w_H$, $R=W/H$ and $\Delta=A/W$. For $s=A/H$ and $|b-p|\leq\varepsilon\Delta$, contacts of $b$ lie within $CR$ of the contact $\rho$ of $p$. Indeed $\psi_p(\rho_b)\leq |p-b|\,|\rho_b-\rho|$, so the distance bound (3.16) absorbs this term for a small fixed $\varepsilon$. The affine difference $\psi_b-\psi_p$ has a zero between the contacts. Thus $|\psi_b-\psi_p|\leq C\varepsilon(s+\psi_p)$, which gives $\ell_b(s)\asymp\ell_p(s)$ by convexity. Write $Y=A_H(b)/A$. The two width comparisons give
$$
 Y^2\asymp\frac{\ell_b(Ys)}{\ell_b(s)},\qquad
 \min(1,Y)\leq\frac{\ell_b(Ys)}{\ell_b(s)}\leq\max(1,Y).
$$
It follows that $Y\asymp1$. This proves (6.4). The same conclusion holds for $|p-b|\leq L\Delta$ for each fixed $L$ and all sufficiently large $H$. Apply the small comparison first at $h=\lfloor H/K\rfloor$ using $\Delta/(A_h/w_h)\leq C K^{-\kappa/2}$ from (S1) and a large fixed $K=K(L)$. Apply (S1) at both labels from $h$ to $H$.

For $\sigma=\pm1$ prescribe the velocity
$$
 v_l=v_p+\sigma a R(1+2^{-\epsilon l}),\qquad
 x_l=v_l/(1-v_l),\qquad b_l=G'(x_l)\qquad(l\geq1),
$$
where $0<4\epsilon<\kappa$. The derivative bound at $D=1$ gives a radius $cR$ about $\rho$ inside the unit sublevel, by integration up to either boundary. Choose $a>0$ small so that all $x_l$ belong to this interval. Then $|b_l-p|\leq C\Delta$ and $w_H(b_l)\asymp W$. The velocity differences in (6.27) are explicit. Finally
$$
 \frac{w_{2^lH}(b_l)}{2^l H}\leq C2^{-\kappa l}R\leq C2^{-4\epsilon l}R\,,
$$
which gives (6.28) without selecting labels by a measure.
