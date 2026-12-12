# An upper bound uniform over all offsets and all integer heights

Use [47, Theorem 2](../47-lattice/mass.md), writing
$$
 V=\min_{l,k}(a_l+C_t(l,k)+b_k),\qquad
 m_*=rt+\min_l(a_l+\lambda j(l))+\min_k(b_k-\lambda j(k)).
$$
The possibly translated input and output windows have radii $Bw$, $w=W(t)$, with the output center advanced downstream by $vt$. The two lists are nonempty and the offsets are integers.

**Theorem 2.** For some $C,H_0<\infty$, for $B\ge1$, $t\ge1$, all independent choices of lists and offsets and every integer $m$,
$$
 P\{V=m\}\le C(1+B)^{H_0}/\sqrt w .
 \tag{UN2}
$$
Use the conditional probability over the independent word when the data are random.

**Proof.** Let $H$ be the exponent of [Lemma 1](tails.md), enlarged to at least two. Choose a sufficiently small $\nu>0$, for example $\nu<\min(\zeta/4,1/(100 H^2))$ with $\zeta$ from (SG7). If $B>t^\nu$, the trivial bound suffices with large $H_0$ since $w\le Ct$. Also take $t$ sufficiently large. Suppose $B\le t^\nu$ and put $z=(m-m_*)/\sqrt w$. The following consequence of Lemma 1 will be useful. There is a fixed $H_1$ (one may use $4H$) such that when
$$
 (1+B)^{H_1} C_0\le z\le t^{3H\nu},
 \tag{UN3}
$$
we have for any $q\ge1$
$$
 P\{V(u)\ge m\}\le C_q z^{-q}
       \qquad(t\le u\le t+z\sqrt w/(2r)).
 \tag{UN4}
$$
Here $V(u)$ uses the same two lists and offsets. Indeed the pair attaining the two centering minima must have charged cost at least $z\sqrt w/2$ at $u$. The width $W(u)$ is comparable to $w$ by (SG1), and the shift of the center divided by $w$ is at most $C z/\sqrt w=o(1)$ by $w\ge c\sqrt t$. Apply Lemma 1 with parameter $R_1=c_1 z^{1/H}$, taking $c_1$ small for the level comparison, then $C_0$ large for the windows, and a sufficiently high moment exponent. The duration requirement holds by the choice of $\nu$. The same proof gives, whenever $z>t^{3H\nu}$, the bound $P\{V(t)\ge m\}\le C_q t^{-q}$ by testing the smaller level $t^{3H\nu}\sqrt w$ above the center, using $R_1=c_1 t^{3\nu}$. This last application only uses $B\le t^\nu$, including when the lower threshold of (UN3) exceeds $t^{3H\nu}$. Thus we can restrict to $z\le t^{3H\nu}$.

As in §1 of 47, the lower range $m<m_*-\kappa t$ costs $C_q t^{-q}$ and one can discard the offsets beyond $\kappa t$ there with the same error. More precisely, keep only the terms whose adjusted offsets are within $\kappa t$ of the respective minima, in the remaining level range. All these errors follow from (KE3) on $O(1+B)$ intervals, with arbitrarily high moments. We have $Bw=o(t)$ by (SG7) and $z^+\sqrt w=o(t)$. Thus the interior label range (LM9) and the full service comparison (LM10) apply with constants **independent** of $B,m,t$, since all graph side lengths are bounded by $Ct$ and the horizontal crossing has length at least $ct$. In particular in that proof the exceptional loss in (LM1) is $O(t^{-2})$ with a uniform constant. Estimate (UN4) applies unchanged to the truncated lists.

For $F(u)=P\{S_{m+1}\le u\}=P\{V(u)\ge m+1\}$ with those lists, put $R_2=1+B+z^+$. Then
$$
 -\log F(t-\sqrt w)\le C R_2^H .
$$
Indeed apply part 2 of Lemma 1 with parameter $C' R_2$ at $t-\sqrt w$. The width is comparable to $w$, the spatial center change is $O(\sqrt w)$, and the central level there is $m_*-r\sqrt w$. For sufficiently large fixed $C'$ the simultaneous high charges give the required event. The duration requirement follows from $R_2\le C t^{3H\nu}$. Thus the logarithmic secant estimate, retaining the final cdf factor, gives
$$
 F(u_2)-F(u_1)\le
 F(u_2)\, C R_2^H (u_2-u_1)/\sqrt w
 \qquad(t\le u_1\le u_2).
 \tag{UN5}
$$
This uses $\log F(u_1)\le0$ and concavity, followed by $1-e^{-x}\le x$.

When $z<C_0(1+B)^{H_1}$, (UN5) with $F(u_2)\le1$ is a polynomial-in-$B$ version of (LM7). Sum over the unit intervals of $S_{m+1}-t>0$ as in §3 of 47 to obtain (UN2). When (UN3) holds, sum instead over that part of the positive excess at most $z\sqrt w/(2r)$, shortening the last unit interval if necessary. There $F(u_2)\le C_q z^{-q}$ by (UN4). Taking $q>H$ makes the product $F(u_2) R_2^H$ bounded. For larger excess use the bound $C/(z^2 w)$ on the conditional probability of successful column deletion from (LM10) and (LM1), allowing the $O(t^{-2})$ exceptional probability. This also gives (UN2) and proves the theorem. $\square$

