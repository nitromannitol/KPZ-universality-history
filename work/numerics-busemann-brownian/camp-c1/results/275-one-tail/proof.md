# A single one-sided spatial tail test

Use the law of [117](../117-limits/proof.md) with an absolute moment $r>5$ and top mass below $p_c$. Let $Z_k^d=H_k^d(0)-H_0^d(0)-dk$ in its arriving convention. In particular $\mathbb E Z_k^d=0$. The shape is strictly concave by [149](../149-strict/proof.md).

**Theorem.** Locally on an open set of slopes, (UM1) is equivalent to the following condition. On each compact slope interval, for some $B<\infty$ and all $d$ in the interval and $k\ge1$,
$$
                 \min_{\pm}\mathbb P(\pm Z_k^d>B\sqrt k)
                                                    \le\eta . \tag{OT1}
$$
Here $\eta>0$ is a sufficiently small **fixed** error depending only on the law and the compact range, specified by the proof below. In particular one can choose the sign separately at every length and label. Under this condition the joint Brownian theorem with positive finite diffusivity holds at all the corresponding interior directions by [253](../253-one-condition/proof.md). No hypothesis on upper spatial maxima is required in (OT1).

More generally, fix $r/(2(r-2))<\beta<1$ and a compact range for all intervals below. Allow any $A$ satisfying (VQ1) of [273](../273-variable-quantile/proof.md), so $A\ge\sqrt{\cdot}$ with growth ratios between powers $1/2$ and $\beta$. Write $I^+$ for an enlargement by $10\sigma$ on both sides of $I$, $0<\sigma\le1$, inside this range. There are constants $\eta,\delta>0$, $C,P<\infty$, $p>2$ uniform in $A,I,\sigma$ such that
$$
                      \|Z_k^d\|_p\le C A(k)+C\sigma^{-P}\sqrt k
                                         \quad(d\in I,\ k\ge1) \tag{OT2}
$$
under the following hypothesis on $I^+$. For each $a\in I^+$ and $k\ge1$ there exist a positive integer $l$, a label $e$ and a sign with
$$
        |l-k|\le\delta k,\qquad |e-a|k\le A(k),\qquad
               \mathbb P(\pm Z_l^e>A(l))\le\eta.              \tag{OT3}
$$
One may alternatively use in (OT3) the two-sided probability $\mathbb P(|Z_l^e-c|>A(l))\le\eta$ about an arbitrary deterministic center $c$, allowing this choice separately at each test. This more general assertion fixes the meaning of sufficiently small in (OT1), by taking $\beta=5/6$.

## 1. Recovering an upper maximum quantile

Use the constants $\epsilon,p,C_0,P$ of [274](../274-quantile-moments/proof.md) at this $\beta$ and compact range. Take $p$ small enough for [158](../158-stationary-power/proof.md) at power $\beta$, as allowed there. For $R\ge1$ let
$$
            F_R(k)=\max\{A(k),k^\beta/R\},\qquad
            D_R(J)=\sup_{a\in J,\ k\ge1}\|Z_k^a\|_p/F_R(k).
$$
For any subinterval $J$ of $I^+$ the quantity is finite by 158, with a common finite bound for fixed $R$. The scale $F_R$ satisfies (VQ1). Set $D=D_R(J)$. We show that for each small fixed $\zeta>0$ one can choose $\eta,\delta$ sufficiently small, uniformly in $J$, to obtain
$$
       \mathbb P\{M_k^a>(C_\zeta+\zeta D)F_R(k)\}\le\epsilon
                                     \quad(a\in J,\ k\ge1),
                         \qquad M_k^a=\max_{|i|\le k} Z_i^a .  \tag{OT4}
$$

At $a,k$ use the test in (OT3), with $\delta\le1/2$, and couple the two labels by 117. By order and the exact difference of the means,
$$
                        \|Z_l^a-Z_l^e\|_1\le2 l|a-e|\le3A(k).
$$
Write $X=Z_l^a$, $Y=Z_l^e$. When the test uses one sign, $\mathbb E|X|=2\mathbb E(\pm X)^+$. Off the exceptional event, $(\pm X)^+\le A(l)+|X-Y|$. On the exceptional event the expectation is bounded by $\eta^{1-1/p}\|X\|_p$. For the centered alternative use independent copies $(X',Y')$ and $\mathbb E|X|\le\mathbb E|X-X'|$. Off the two exceptional events the latter absolute difference is at most $2A(l)+|X-Y|+|X'-Y'|$. On their union use Hölder and the triangle inequality. These estimates use no bound on a $p$th moment at the neighboring label.

By stationarity the difference $Z_k^a-Z_l^a$ is a signed increment at length $|k-l|$, zero if $k=l$. Its first norm is at most $\sqrt\delta D F_R(k)$ by (VQ1). Together the bounds imply
$$
             \|Z_k^a\|_1\le
            [C_1+C_1(\eta^{1-1/p}+\sqrt\delta)D]F_R(k).
                                                               \tag{OT5}
$$
Fix $2<p'<p$ and $0<\theta<1$ with $1/p'=(1-\theta)+\theta/p$. Interpolation bounds $\|Z_k^a\|_{p'}$ by
$$
       [C_2 D^\theta+C_2(\eta^{1-1/p}+\sqrt\delta)^{1-\theta}D]F_R(k).
$$
The dyadic maximum inequality applies with the same expression up to a factor depending only on $p',\beta$. Indeed at level $j$ there are at most $2^j$ intervals in either orientation and each scale costs at most $2^{-j/2}$ of that of the rounded dyadic length. The norm sum converges because $p'>2$. The estimates for negative displacements use stationarity. Applying Markov's inequality and $D^\theta\le c_\zeta+c\zeta D$ with sufficiently small $c>0$, we obtain (OT4) by fixing $\eta,\delta$ small enough. Increase $C_\zeta$ to be at least one.

## 2. Absorbing the enlargement

Take any interval $J$ and its enlargement $J'$ by $10s$ on both sides inside $I^+$, $0<s\le1$. Apply 274 on $J$ with (OT4) on $J'$ and with the scale $(C_\zeta+\zeta D_R(J'))F_R$. This gives
$$
           D_R(J)\le C_0 C_\zeta+C_0\zeta D_R(J')+C_0 s^{-P}.
$$
Choose $\zeta$ so that $\lambda=C_0\zeta<2^{-P-1}$, then choose $\eta,\delta$ as in §1. Starting with $J=I$, enlarge successively with $s_j=2^{-j-1}\sigma$, $j\ge0$. The intervals stay in $I^+$. The last term at step $j$ costs at most $C_0 \lambda^j 2^{(j+1)P}\sigma^{-P}$ in the iteration, summable. The terminal error tends to zero by the common finite bound at each fixed $R$. This gives $D_R(I)\le C(1+\sigma^{-P})$.

For the sharper additive form (OT2) run the same proof with the scale $\max(A(k),\sigma^{-P}\sqrt k)$ replacing $A$ from the start. The tests in (OT3) remain valid with the same choices. In the last display for $D_R(J)$ the term $C_0 s^{-P}$ can now be replaced by $C_0 (s/\sigma)^{-P}$, because $\sqrt k/F_R(k)\le\sigma^P$. The identical iteration therefore gives a constant independent of $\sigma$. Letting $R\to\infty$ gives (OT2).

To apply the result under (OT1) take a compact interval with a small enlargement inside the open set and $A(k)=\max(1,B)\sqrt k$ on that enlargement. The constants $\eta$ can be set for the full compact range in which this is done. Thus (OT2) proves (UM1). Conversely (UM1) implies both signs of (OT1) by Markov at every positive error. The equivalence and the Brownian implication follow. $\square$
