# Localization of the near-maximum set on a reference boundary

Use independent pairs $(X_i,Y_i)$, $0\leq i\leq h$, with common density $p_\theta$ of [the mark formula](marks.md) at any fixed $a>0$ and $0\leq\theta\leq1$. In particular $\theta=1$ permits the updated pairs with minimum equal to a uniform. Put
$$
 Z_i=Y_i-X_i,\qquad a_i=\sum_{v<i} Z_v,\qquad Q_i=M_i+a_i+Y_i,
 \qquad Q^*=\max_{0\leq i\leq h}Q_i.
$$
The sum starts at $0$. The scores $M_i$ are arbitrary fixed numbers, with $-\infty$ allowed at any set of indices except the whole interval. Write $A_s=\{i:Q_i\geq Q^*-s\}$ for $s\geq0$.

**Theorem 6. Author proof, pending review.** There is $C(a)<\infty$ such that uniformly over $h$, the scores, $\theta$, $s\geq0$ and integers $L\geq1$,
$$
 \mathbb P(\operatorname{diam} A_s\geq L)\leq C(a)\frac{s}{\sqrt L}\,.
 \tag{LL1}
$$
Consequently for $0<\alpha<1/2$,
$$
 \mathbb E (\operatorname{diam} A_s)^\alpha
 \leq C_{a,\alpha}
 \begin{cases}
 s,& 0\leq s\leq1,\\
 s^{2\alpha},&s>1.
 \end{cases}
 \tag{LL2}
$$
For two score arrays $M_i,M_i'$ on the same allowed set with
$\max_i(M_i'-M_i)-\min_i(M_i'-M_i)\leq s$ on that set, the two maximizing indices using the same pairs belong to $A_s$, so their distance satisfies the same bounds. All statements hold conditionally for random scores independent of the pairs.

The first step extends the replacement argument of [the near-maximum lemma (LN1)](../ladder/near.md) to whole cells of consecutive indices. This lets us estimate the probability of two distant near-maxima by changing the increments in a strip between them. The change is made in one Gaussian coordinate. A conditional density estimate in that coordinate gains the inverse square root of the strip length. The cell estimate pays for the number of possible strips and for unusually small derivatives of the changes. The proof includes the details.

## Proof

**Step 1. Deviations on a strip.** Extend the pairs to the whole integer line by independent copies of the same law. They have a uniform exponential moment of $X_i+Y_i$ by [Theorem 1](ladder.md). The increments $Z_i$ have a fixed nonconstant law for every $\theta$ by conservation of the difference, with mean $d$ and unbounded support in both directions. For a strip $I$ of $n\geq1$ consecutive indices with first index $i$ put
$$
 D(I)=\frac{1}{\sqrt n}\left(\max_{0\leq v\leq n}
 \left|\sum_{j=i}^{i+v-1}(Z_j-d)\right|
 +\max_{j\in I}(X_j+Y_j)\right).
$$
Uniformly for $u\geq1$,
$$
 \mathbb P(D(I)>u)\leq C e^{-cu}.
 \tag{LL3}
$$
Indeed for $\lambda$ of either sign and sufficiently small absolute value, $\mathbb E e^{\lambda(Z_j-d)}\leq e^{C\lambda^2}$ by the exponential moment bound. The exponential of $\lambda$ times the centered sum through $v$ minus $C\lambda^2v$ is a nonnegative supermartingale. Stop at the first crossing of $u\sqrt n/2$ in the chosen sign or at $n$ and use $|\lambda|=c_0/\sqrt n$ for small fixed $c_0>0$. This gives an upper bound $C e^{-cu}$ for the centered maximum. For the other maximum use $Cn e^{-cu\sqrt n}$ and decrease $c$.

**Step 2. Counting cells.** For an integer $q\geq1$ let $I_b=[bq,(b+1)q)\cap\mathbb Z$ and $B_s=\#\{b:A_s\cap I_b\ne\varnothing\}$. Then
$$
 \mathbb E B_s\leq C(1+s/\sqrt q)^2.
 \tag{LL4}
$$
Fix $q$, write $k=\lceil(1+s/\sqrt q)^2\rceil$ and $R=\sqrt{kq}$. For each $b$ form two strips of $kq$ indices immediately before and after $I_b$, and call $D_b$ the larger of their two deviations (LL3). We replace the pairs in these two strips by independent copies, leaving $I_b$ unchanged. Primes indicate the new field. Every comparison of finite scores in $I_b$ and elsewhere changes by at most
$$
 4(D_b+D'_b)R.
 \tag{LL5}
$$
Indeed the comparison uses at most one strip, with the centered sums over a prefix or suffix and at most one endpoint term $Y_i$. Padding by extra indices does not change comparisons in the original interval.

Fix a large integer $U$. When $D_b\leq U$ and $A_s$ meets $I_b$, require that the two new centered sums over the strips before and after $I_b$ are respectively at least $(U+2)R$ and at most $-(U+2)R$. This event has probability at least $c_U>0$. For large $kq$ this follows by the central limit theorem, and for the finitely many smaller sizes by the two unbounded tails of the increments. On this event the near-maximizing score in $I_b$ gains at least $2R>s$ against every index outside the two strips and $I_b$. Thus the new maximizer lies in one of the $2k+1$ cells centered at $b$. Summing shows that the contribution of $D_b\leq U$ to $\mathbb E B_s$ is at most $(2k+1)/c_U$, because each new maximizer has the original law.

For $r\geq U$ an integer, on $r<D_b\leq r+1$ require only $D'_b\leq U$, which has probability at least $1/2$ for large fixed $U$. By (LL5), a near-maximizer in $I_b$ remains one within $s_r=s+8(r+1)R$. The old deviation event is independent of the entire new field. The contribution summed over $b$ is therefore at most $C e^{-cr}\mathbb E B_{s_r}$. The finite number
$$
 K_h=\sup_{s\geq0}\frac{\mathbb E B_s}{(1+s/\sqrt q)^2}\leq h+1
$$
bounds this last contribution by $C e^{-cr}(1+r)^2 K_h (1+s/\sqrt q)^2$, since $R\leq\sqrt2(\sqrt q+s)$. Taking $U$ sufficiently large makes the sum of the coefficients of $K_h$ after division at most $1/2$. Taking the supremum and absorbing proves (LL4).

**Step 3. One monotone Gaussian change per pair.** For each pair introduce a standard normal $G_i$, with these variables independent between indices. The choice of mixture component, independent of this normal, is made first. With probability $1-\theta$ generate $X_i$ independently and use $Y_i=F_Y^{-1}(\Phi(G_i))$, where $\Phi$ is the standard normal distribution function. With probability $\theta$ generate $Z_i=F_Z^{-1}(\Phi(G_i))$ and set
$$
 Y_i=W_i+Z_i^+,\qquad X_i=W_i+(-Z_i)^+
$$
with an independent uniform $W_i$. This gives exactly the required laws by (LD1).

In either case the functions of $G_i$ are locally Lipschitz, $Z_i,Y_i$ are nondecreasing and
$$
 \frac{dZ_i}{dG_i}\geq c e^{-(G_i^-)^2/2}\quad\text{almost everywhere},
 \qquad x^-=\max(0,-x).
 \tag{LL6}
$$
For the two inverse distribution functions, the densities are bounded above and bounded away from zero on compact subintervals of the interiors of their supports. They satisfy $p(v)\leq C\mathbb P(V>v)$ for $V=Y$ or $V=Z$ on the respective supports. For $Y$ this follows from (LM10) for $B$ in [the mark proof](marks.md), since $Y\geq B$. For $Z$ boundedness and the compact lower bounds follow from its convolution density in Step 1 of that proof. The tail bound for $Z$ at $v\geq0$ uses $p_Z(v)\leq C\mathbb P(B>v)$ and
$$
 \mathbb P(Z>v)\geq\mathbb P(X<1)\mathbb P(B>v+1)
 \geq c\mathbb P(B>v)
$$
in the independent representation, by (LM9). At $v<0$ use the bounded density and $\mathbb P(Z>0)>0$. The ordinary inverse derivative is therefore at least $c\Phi'(G_i)/(1-\Phi(G_i))$, proving (LL6). For $G_i\geq0$ one can bound the denominator by a constant times the numerator by writing the Gaussian tail integral from $G_i$ in the variable $t-G_i$.

**Step 4. A strip between two near-maxima.** Suppose $q\geq8$ and $s\leq\sqrt q$. For each $b$ let $E_b$ be the event that $A_s$ meets $I_b$. Take the strip $I=I_{b+1}$ and the far set $[ (b+2)q,h]\cap\mathbb Z$. Consider only cells and far sets with finite options. Define
$$
 G=\frac1{\sqrt q}\sum_{i\in I}G_i,\qquad
 T=\frac1q\sum_{i\in I}(G_i^-)^2,\qquad
 R_b=(1+|G|) e^{T/2}.
$$
We claim
$$
 \mathbb P(E_b,\ A_s\text{ meets the far set})
 \leq \frac{C s}{\sqrt q}\mathbb E[\mathbf1_{E_b}R_b] .
 \tag{LL7}
$$

Condition on all other data and on the Gaussian coordinates orthogonal to the common direction on $I$. Then $G$ is standard normal, and its value $g$ gives $G_i=c_i+g/\sqrt q$ on $I$ for fixed $c_i$. The maximum over $I_b$ is constant in $g$. All the other scores are nondecreasing in $g$, so $E_b$ is a lower interval, allowing empty or full intervals. Write $V_b(g)$ for the far maximum minus the maximum over $I_b$. This difference is constant plus $\sum_{i\in I}Z_i$. By (LL6) and Jensen's inequality it is strictly increasing with
$$
 V_b'(g)\geq c\sqrt q e^{-T(g)/2}\quad\text{almost everywhere}.
$$
Both near-maximum events together require $E_b$ and $|V_b(g)|\leq s$. Denote the normal density by $\varphi$. For any $g\in E_b$,
$$
 \varphi(g)e^{T(g)/2}\leq
 C\int_{E_b}(1+|w|)e^{T(w)/2}\varphi(w)\,dw .
$$
Indeed the interval $[g-1/(1+|g|),g]$ is included in $E_b$. On it $T(w)\geq T(g)$, $1+|w|\geq (1+|g|)/2$ and $\varphi(w)\geq c\varphi(g)$. Integrating $\varphi(g)$ over $E_b$ with $|V_b(g)|\leq s$, use the derivative lower bound and that the integral of $V_b'$ over this set is at most $2s$. This proves (LL7) conditionally and hence unconditionally.

**Step 5. Paying the Gaussian factor.** Uniformly for $q\geq8$, $\mathbb E R_b^2\leq C$. By Cauchy–Schwarz this follows from the standard normal fourth moment and
$$
 \mathbb E e^{2T}\leq\mathbb E\exp\Big(\tfrac2q\sum_{i\in I}G_i^2\Big)
 =(1-4/q)^{-q/2}\leq C.
$$
For integers $r\geq0$, $\mathbb E[R_b\mathbf1_{\{r\leq D(I)<r+1\}}]\leq C e^{-cr}$ by (LL3) and Cauchy–Schwarz. Replace $I$ alone by an independent strip requiring $D'(I)\leq U$, with probability at least $1/2$. On this event $E_b$ and $D(I)<r+1$ imply that the new near-maximum set at tolerance $s+4(r+1+U)\sqrt q$ meets $I_b$, by the comparison in (LL5). The factor $R_b$ and the old deviation event involve only the old strip. Summing over $b$ and $r$ and using independence from the new field and then (LL4), we obtain
$$
 \sum_b\mathbb E[\mathbf1_{E_b}R_b]
 \leq C\sum_{r\geq0}e^{-cr}\mathbb E B_{s+4(r+1+U)\sqrt q}
 \leq C'
$$
when $s\leq\sqrt q$. If the diameter is at least $2q$, the cell containing its leftmost index meets the event on the left of (LL7). Summing (LL7) yields (LL1) for $L\geq16$ by $q=\lfloor L/2\rfloor$, with the larger $s$ range immediate by increasing the constant.

**Step 6. Small distances.** Suppose $0\leq s\leq1$. For each $j$ with a finite score and a finite option strictly to the right, the maximum over that right portion minus $Q_j$ equals $T_j-X_j$ with $T_j$ independent of the pair at $j$ when all other pairs are fixed. This follows by cancellation of $Y_j$ in the height difference. If $j$ and any index to the right are both in $A_s$, then $|T_j-X_j|\leq s$. By Step 1 of [the mark proof](marks.md), $p_\theta(x,y)\leq C e^{-c(x+y)}$ on the positive quadrant. Hence conditional on all other pairs,
$$
 \mathbb P(|T_j-X_j|\leq s,\ X_j+Y_j\geq r)\leq C s e^{-cr}.
$$
For $X_j+Y_j\in[r,r+1)$ replace this pair by an independent copy and require that its sum is at most a fixed $U$, which has probability at least $1/2$ for sufficiently large $U$. Then $j\in A_s$ implies $j\in A'_{s+2(r+1+U)}$. In the replacement estimate integrate out the original pair first using the last conditional bound. Sum over indices and $r\geq0$ to get
$$
 \mathbb P(\operatorname{diam} A_s\geq1)
 \leq C s\sum_{r\geq0} e^{-cr}\mathbb E\# A_{s+2(r+1+U)}
 \leq C' s
$$
by (LL4) with $q=1$. This proves (LL1) for the remaining $L$ after increasing $C$. The case $s>1$ for these bounded $L$ is automatic.

Finally, the integral of the diameter tail against $\alpha x^{\alpha-1}dx$ gives (LL2), using that the diameter is an integer on $0<x<1$ and splitting at $s^2$ when $s>1$. For the comparison of two arrays, testing the original maximizer in the changed array shows that the new maximizer has original score at least $Q^*-s$.

## Scope

The bound applies to an independent reference boundary over arbitrary scores. It does not hold by this argument for a Busemann profile at the top of the conditional-mean formula in 05. Neither (LL1) nor (LL2) bounds the covariance of a selected mark with the centered score difference in (LM7).
