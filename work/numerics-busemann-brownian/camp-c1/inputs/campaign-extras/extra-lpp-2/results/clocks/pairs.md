# Two successive increases and the stationary order

The following is a shorter proof and extension of [Theorem 1](contact.md). It applies to all integer-valued increasing functions $F$ of the lifted height vector with
$$
 F(h+\mathbf1)=F(h)+1.
$$
In this note call such functions cuts. A cut can be a maximum, a minimum, or a more general monotone choice. Use the clock dynamics (C1) with rates $a_j$ and stationary speed $r$. All scalar expressions below are evaluated modulo translations, using any fixed lift. Set $X_F(h)=h-F(h)\mathbf1$. Denote the signed unit change at an opportunity by $\Delta_j F(h)=F(T_jh)-F(h)$. It is zero or one by monotonicity and translation. The mean of $c_F(h)=\sum_j a_j\Delta_j F(h)$ equals $r$ by stationarity of $F(h)-h_l$.

**Theorem 5.** The order (C2) holds with $X_s$ replaced by $X_F$, and $\mathbf1_{\{C_s(H)=\{i\}\}}$ by $\Delta_i F(H)$. Consequently [Theorem 2 and Corollary 3](counts.md) hold for the point process of increases of any such cut. In fact there are explicit expressions for both differences of measures.

Sample $H$ from the stationary law. Write $j\to i$ at $H$ if $i\ne j$, $j$ can increase at $H$, and $i$ cannot increase at $H$ but can increase at $H+e_j$. For each such pair define
$$
 h^0=H,\qquad h^1=H+e_j,\qquad h^2=H+e_j+e_i .
$$
Use a common deterministic or random sequence of opportunities $T$ for all three and write $Y^k=Th^k$. For the random $T$ below use fresh clocks through time $u$, independent of $H$. Put
$$
 A_F=F(Y^1)-F(Y^0),\qquad B_F=F(Y^2)-F(Y^1).
$$
Both are nonnegative and $A_F+B_F\le1$. Let $g$ be any bounded function invariant under adding $\mathbf1$. Abbreviate $g^k=g(Y^k)$. Then
$$
\begin{aligned}
 \mathbb E[c_F(H)g(H)]-r\mathbb E g(H)
  &=\int_0^\infty\mathbb E\sum_{j\to i}a_j a_i\,B_F(g^1-g^0)\,du,\\
 r\mathbb E g(H)-\mathbb E\sum_j a_j\Delta_j F(H)\,g(T_jH)
  &=\int_0^\infty\mathbb E\sum_{j\to i}a_j a_i\,A_F(g^2-g^1)\,du .
\end{aligned}
\tag{P1}
$$
No monotonicity of $g$ is needed for the identity. In particular one may average tests involving independent additional opportunities after the displayed segment.

**Proof.** For $l\in\{0,1\}$ introduce
$$
 J_l(u)=\mathbb E\sum_{j:\,T_jH\ne H} a_j
      [F(TT_jH)-F(TH)]\,g(TT_j^l H).
$$
At $u=0$ these are the pre- and post-event terms in (P1), respectively. Differentiate in $u$ by inserting one opportunity at the **start** of the interval, so that it acts just after the tested increase. Subtract the expression where the same opportunity is placed just before the tested increase. Its expectation subtracted in the generator is valid by stationarity of $H$ and independence of the later clocks. More explicitly, for fixed $T$ write
$$
 D_l(h,h')=[F(Th')-F(Th)]\,g(Th^{[l]}),\qquad h^{[0]}=h,\quad h^{[1]}=h'.
$$
The derivative is
$$
 J_l'(u)=\mathbb E\sum_{j,k}a_j a_k
   [D_l(T_kH,T_kT_jH)-D_l(T_kH,T_jT_kH)] .
 \tag{P2}
$$
Including blocked tests gives zero in the corresponding summand of the relevant term. The expression is justified directly by the independent Poisson probabilities of zero, one, or multiple opportunities on an additional interval. The total rate is finite and all differences are bounded.

For $j=k$ the bracket vanishes. Distinct sites both enabled continue to be enabled after increasing the other, hence commute. Two blocked sites commute as well. When just $j$ is enabled the only noncommuting case is $j\to k$. For an unordered pair of that kind set $i=k$. The contribution of both orders in (P2), after removing the factor $a_j a_i$, is
$$
 D_l(h^0,h^2)-D_l(h^0,h^1)-D_l(h^1,h^2).
$$
This equals $-B_F(g^1-g^0)$ for $l=0$ and $A_F(g^2-g^1)$ for $l=1$.

It remains to take $u\to\infty$. A fixed finite word of opportunities sends all feasible states to a common state modulo translations. To see it, freeze one site $b$ and sweep all the others repeatedly. Each coordinate $i$ is bounded above by $h_b+d(i,b)$, using the shortest costs from (C1). At a terminal profile, following tight outgoing constraints must reach $b$, so every coordinate equals that upper bound. Finiteness modulo translations gives a uniform number of sweeps. The probability that the clock segment contains no such word decreases exponentially in $u$, by independent trials in consecutive unit intervals.

On the event of a common image modulo translations, $g(Th)$ is constant in $h$ for fixed $T$. Also $F\circ T$ is itself a cut, so the conditional expectation over $H$ of the rate-weighted sum of the bracketed differences in $J_l$ is $r$, for **every** $T$. It follows that $J_l(u)-r\mathbb E g(TH)$ tends to zero exponentially. The last expectation is $\mathbb E g(H)$ by stationarity. The same word shows absolute integrability of both right sides of (P1). Integrating the derivatives proves (P1).

For the order use $g(h)=f(X_F(h))$. In the first integrand $B_F=1$ implies $A_F=0$, so the normalization of $Y^0,Y^1$ is identical. Their difference is coordinatewise nonnegative. In the second integrand $A_F=1$ implies $B_F=0$ and the same argument applies to $Y^1,Y^2$. Both integrands are therefore nonnegative for increasing $f$, proving the order. The count and waiting time arguments use only the order, feasibility of the single increase, monotonicity and translation covariance. $\square$

## A mass identity at finite time

For a second cut $G$ set
$$
 e_u(F,G)=\mathbb E\sum_j a_j
   [F(TT_jH)-F(TH)][G(TT_jH)-G(TH)] .
$$
Then $0\le e_u\le r$ and
$$
 e_u'(F,G)=\mathbb E\sum_{j\to i}a_j a_i
            (A_FB_G+B_FA_G),\qquad e_\infty(F,G)=r .
 \tag{P3}
$$
Apply the calculation of (P2) with $D(h,h')$ equal to the product of the two cut differences. The two consecutive differences add, leaving the two cross terms. At coalescence all cut differences for the same initial test agree and are zero or one. The conditional rate expectation is $r$, proving the limit. In particular the integral of the nonnegative derivative after $u$ is exactly $r-e_u$. One may use an independently chosen random $G$ by conditioning. For example, take $G$ equal to $F$ evaluated after an independent further interval of length $t$.

With this latter $G$ and $g=G-F$, (P1) gives the identity
$$
 r\big(rt-\mathbb E N^\circ(t)\big)
 =\int_0^\infty\mathbb E\sum_{j\to i}a_j a_i A_F B_G\,du .
 \tag{P4}
$$
Here $G-F$ is a function on finitely many states for each fixed additional clock segment, bounded by the number of opportunities in that segment. Its expectation can be taken by conditioning or truncating the number of opportunities. In (P4) the factor $A_F$ makes $B_F$ vanish.

## Author check

In (P2) the opportunity added at site $k$ is the first opportunity of the fresh segment, not its last. When both sites are enabled, each upper constraint at the other site is relaxed or unchanged. When $j$ enables $i$, the order with $i$ tested first supplies the negative short segment from $h^1$ to $h^2$, which is essential for the signs. The coalescing word in this proof increases heights, so it uses outgoing rather than incoming constraints. The mean speed identity for $F\circ T$ is conditional on a fixed word but averaged over an independent stationary state. This avoids any assumption that the state sampled from an event is stationary. Finally (P3) uses the integer zero-one differences, as does the reduction of (P1) to the order. No assertion about all real-valued equivariant functions is needed.
