# A bound for path tests and a Gaussian comparison for all subsequences

Take [Theorem 11](lower.md) at fixed rates $0<a<b$, $\varepsilon=a/b$, $r=1/\mu_1$. The future test identity (B1) in [Theorem 8](test.md) holds with the new rates and with the following change to the law of the pair. Use the coefficient $ab/r^2$ on the restricted joint laws, since the backward pair has weight $ab$ in (P1). This gives a probability by the proof of (A1), with initial intensity bounded by $b(1-e^{-at})$. The interval order and tail argument are checked for these rates in Section 4 of Theorem 11. Thus (B1), (B2) and (B6)–(B7) hold with this convention, and $Q_t(1)=d(t)\in[0,\varepsilon]$ by (L2).

For a bounded test $f$ of $k$ counts at fixed nonnegative times $t_i$, let $L_i$ be a bound on its change upon changing coordinate $i$ by one unit, using the whole nonnegative integer grid. Write $L_f=\sum_i L_i$. The times in the next estimate are arbitrary, including times later than $t$.

**Theorem 12.** For nonnegative $f$,
$$
 0\le Q_t(f)\le \varepsilon[\mathbb E f(N)+3L_f] .
 \tag{W1}
$$
In particular for counts centered and scaled by $1/\sqrt L$ at finitely many times of order $L$, every joint limit of the marked subprobabilities is bounded as a measure by $\varepsilon$ times the corresponding ordinary limit.

**Proof.** On a finite ring, fix the two observations $F$ at time $u$, $G$ at time $u+t$ as in (L7), (L8). For each realization of the independent extra clocks after $u$, let $g$ on the state at $u$ be the test on the specified future count vector. Use the same clocks for $G$ and the test, conditioning on them throughout the derivative calculation. Write $g^h$ for the value in the $h$th sample of a pair after the first clock segment, $h=0,1,2$.

Let $Q_t^N(f)$ and $P_t^N(f)$ be the two nonnegative pair integrals
$$
 \frac1{r_N}\int_0^\infty\mathbb E\sum_{j\to i}a_ja_i A_F B_G g^1\,du ,
 \qquad
 \frac1{r_N}\int_0^\infty\mathbb E\sum_{j\to i}a_ja_i B_F A_G g^0\,du ,
$$
respectively, where $N$ in a superscript denotes the ring size. They have total mass at most one together by (P3). As in Section 4 of Theorem 11, the forward part of $Q_t^N(f)$ vanishes upon passage to the line and the backward part converges to $Q_t(f)$.

Write $T$ for the first clock segment. Consider the quantity $e_u$ of (P3) multiplied **inside the expectation** by $g(TH)$. In this calculation $F$ and $G$ on the state at time $u$ mean the current departure height and the height after the fixed extra interval, so the differences computed from the initial state include $T$. Denote the weighted quantity by $e_u^g$. The derivative calculation in (P2) now gives
$$
 (e_u^g)'=\mathbb E\sum_{j\to i}a_ja_i
   \big[(A_F B_G+B_F A_G)g^0+B_F B_G(g^0-g^1)\big].
 \tag{W2}
$$
Indeed the product of the long differences uses $g^0$, and the subtracted second short product uses $g^1$. The initial value is nonnegative, and the limiting value is $r_N\mathbb E f(N_{\rm ring})$ by the coalescing word and the conditional speed identity, averaging the extra clocks. In (W2) the last term, in integrated absolute value, is at most $r_N L_f$. To see this, when $B_F=1$ the initial counts at time $u$ for samples zero and one have identical normalizations. Thus $|g^0-g^1|\le\sum_i L_i A_{G_i}$, where $G_i$ denotes the height at $u+t_i$. Each product $B_F A_{G_i}$ integrates to at most $r_N$ by (P3). Replacing $g^0$ by $g^1$ in the term with $A_F B_G$ costs at most another $r_N L_f$, since all future counts in the two samples differ by at most one. It follows that
$$
 Q_t^N(f)+P_t^N(f)\le\mathbb E f(N_{\rm ring})+2L_f .
$$

Finally apply the injection of Section 3 of Theorem 11. On its matched contributions the backward middle state $U^2$ and the forward bottom state $U^0$ are within one height unit in the global order, so their future counts in each coordinate differ by at most one. Hence the backward part of $Q_t^N(f)$ is at most
$$
 \frac{\varepsilon}{1-\varepsilon}\big[P_t^N(f)+L_f\big]
$$
by the phase odds and the bound $P_t^N(1)\le1$. Combining the last two inequalities and passing to the line gives (W1). Bounded nonnegative Lipschitz tests on a scaled vector have $L_f=O(L^{-1/2})$ for a fixed number of coordinates. Taking limits gives the asserted measure comparison. Tightness of each marked marginal also follows from (W1) by applying it to Lipschitz functions that vanish on a large compact interval and equal one outside a slightly larger interval. $\square$

## Gaussian bounds

**Corollary 13.** Suppose $\varepsilon<1/2$. Let $X$ be any weak subsequential limit of $(N(Lt)-rLt)/\sqrt L$ on $[0,1]$. For all $\theta_j\ge0$ and times $0\le t_j\le1$ put $A(s)=\sum_{t_j>s}\theta_j$ and $v=r\int_0^1 A(s)^2ds$. Then
$$
 \mathcal N(0,(1-2\varepsilon)v)
     \ \le_{\rm cx}\ \sum_j\theta_j X(t_j)
     \ \le_{\rm cx}\ \mathcal N(0,v).
 \tag{W3}
$$
For Busemann subsequential limits the analogous result holds with $r$ in $v$ replaced by $\mu_1^2$ and with time-reversed increments read from the common right endpoint. In particular each individual Busemann increment on $[s,t]$ lies between the centered Gaussian laws of variances $(1-2\varepsilon)\mu_1^2(t-s)$ and $\mu_1^2(t-s)$ in convex order.

**Proof.** Set
$$
 U_{L,s}(z)=L^{-1/2}\sum_{t_j>s}\theta_j
       [z(L(t_j-s))-rL(t_j-s)].
$$
Take a convex smooth test $h$ with bounded first three derivatives. For $\gamma\in\{1,1-2\varepsilon\}$ put
$$
 h_s(x)=\mathbb E h\left(x+\sqrt{\gamma r\int_0^s A(y)^2dy}\,Z\right)
$$
with $Z$ standard normal. Thus $\partial_s h_s=\gamma r A(s)^2 h_s''/2$ away from the finitely many break points. Its second derivative is nonnegative with the same uniform bounds as those of $h$. As in (B6), differentiating the suffix at its first time gives, with $U=U_{L,s}$,
$$
 \frac d{ds}\mathbb E h_s(U(N))
  =\mathbb E[\partial_s h_s(U(N))]
     +r\sqrt L A(s)\mathbb E h_s'(U(N))
     -rL\mathbb E\left[h_s(U(N^\circ)+A(s)/\sqrt L)-h_s(U(N^\circ))\right] .
$$
This holds in integral form as well. Bounded first derivatives suffice for the jump integrals and the count has finite first moment. Expand the last term to second order. For the first derivative difference use (B1) to first order, with error $O(1/L)$ as in (B7). For the second derivative replace the event law by the ordinary law at cost $O(1/\sqrt L)$ using (B1), the bounded third derivative, and $Q_t(1)\le1$. The result is
$$
 \frac{(\gamma-1)r}{2} A(s)^2\mathbb E h_s''(U(N))
  +rA(s)\sum_{t_j>s}\theta_j Q_{L(t_j-s)}(h_s''\circ U)
  +O(L^{-1/2}).
$$
At $\gamma=1$ this is bounded below by $-C/\sqrt L$. At $\gamma=1-2\varepsilon$ it is bounded above by $C/\sqrt L$ by (W1), since the sum of the coordinate oscillations of $h_s''\circ U$ is $O(1/\sqrt L)$. The signs use nonnegative coefficients. Integrating from zero to one ends with the corresponding Gaussian expectation, proving the claimed comparisons by convergence along the subsequence and uniform integrability from (N4). Smooth approximations to positive parts give convex order. The transfer and reversal use Section 3 of [Theorem 7](inversion.md), whose count and time estimates hold with rates as in Theorem 11. A minus sign preserves the comparisons because the two comparison laws are symmetric. Ordinary counts have stationary increments, so this also covers any one interval. $\square$

## Extreme variance limits

If for one of these laws $v_1(m)/m$ converges to the **upper or lower endpoint** of (L1), the functional limit holds with that variance. For the upper endpoint this is Corollary 9. For the lower endpoint use (A3) and $0\le d\le\varepsilon$, to conclude that the averages of $\varepsilon-d$ tend to zero. For a complex test $f$ of modulus at most one and coordinate oscillation sum $L_f$, (W1) applied to $1-\operatorname{Re}(e^{i\theta}f)$ and a choice of angle gives
$$
 |Q_t(f)-\varepsilon\mathbb E f(N)|\le\varepsilon-d(t)+3\varepsilon L_f.
$$
Thus (B5) holds. The same proof works on any subsequence approaching an endpoint, using the nonnegativity of $d$ and $\varepsilon-d$ to control all shorter averages as in Corollary 9.

**Author check.** In (W2) the extra clocks are independent of the first segment, which permits differentiating with the extra word fixed. Coalescence of $T$ alone makes both height differences identical and either zero or one. The weight $g$ need not be invariant under individual updates. Its change is charged to (P3) separately for every observation. The binomial spatial result of Theorem 10 is unnecessary here. I checked the orientation of interpolation in (W3) by setting $\gamma=1$, when the terminal upper comparison must exceed the initial expectation. The estimate for an arbitrary path test has an oscillation error and does not say that $Q_t$ is dominated on every unscaled event. The result leaves open convergence to an interior variance and the required joint Gaussianity at such a variance.
