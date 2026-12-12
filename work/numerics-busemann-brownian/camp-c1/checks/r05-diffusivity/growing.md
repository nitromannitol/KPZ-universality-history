# Growing spacing in the triple estimate

Use the model, notation and author claims of [basin.md](basin.md). The idea of using contiguous windows after scored visits was obtained independently by the authors of [moments](../moments/) and this note.

**Proposition. Proved at author level.** There is a constant $C$ independent of $k,T$ such that for all positive integers $k$ and $T\ge4$,
$$
q_T(k)\le \frac{C k^3 (k+\log(2T))\log^{12}(2T)}T\,p_{\lfloor T/4\rfloor}. \tag{G1}
$$
For any $\gamma,\eta>0$, if $k\ge T^\gamma$ and $T$ is sufficiently large depending on $\gamma,\eta$, the right side can be replaced by
$$
\frac{C\eta^2 k^4\log^4(2T)}T\,p_{\lfloor T/4\rfloor}. \tag{G2}
$$
In particular at $k\ge T^\gamma$ the ratio to $k^4\log^4(2T)p_{\lfloor T/4\rfloor}/T$ tends uniformly to zero.

**Proof.** Assume first $T=2s$ a power of two and $k\le T$. Put $K=2k-1$, $L=\lceil C_1\log(2T)\rceil$ for a sufficiently large numerical constant $C_1$. We work at $T$ large enough that $L<T/2$.

Use the tests and dyadic intervals from the proof of (B2). For (G1), take $R=C_2 K\log^4(2T)$ with a constant independent of $K,T$ large enough that (B8) holds for these choices. Indeed the $O(T^2K)$ unit increments in that bound each satisfy (M1) of [01](../../results/01-moments/proof.md) with $\beta=1/4$. For (G2) use $R=\eta K$ and apply (L1) of [09](../../results/09-labels/proof.md) at tolerance $\eta/4$ and exponent $30/\gamma$ to each pair of axis sums. This gives (B8) for $T$ sufficiently large. We may use $\eta\le1$.

A separate good event is that every up-right path segment of $L$ consecutive sites with indices $v_{r,i}$ for $1\le r\le T$, $-T\le i\le0$, contains at least $L/2$ weights in $[\epsilon,1-\epsilon]$ for $\epsilon=1/128$. Its failure probability is at most
$$
T(T+1)\,2^L 2^L (2\epsilon)^{L/2}\le T^{-25}
$$
for $C_1$ sufficiently large, by choosing the first site, counting paths and bounding a binomial tail.

For $24L\le m\le |J|$ use $G$ from the proof of (B2). Change the predictable coefficients in (B7) as follows. Let $l=\lceil m/8\rceil$, $d=\lfloor m/4\rfloor$ and $d'=d-l+1$. On reaching a visit of rank between $l$ and $d$ within $J$, score that layer and the next $L-1$ layers of $J$, provided the layer has not already been selected and fewer than $d'$ layers have been scored so far. These windows are disjoint. At the end of $J$ truncate a window if necessary. Set $\lambda_r$ to the indicator of scoring layer $r$. This decision is made before drawing $w_{r,i}$ because every new window is triggered by a predictable visit.

During each window $N_r\le K+L$. Indeed each site of $A_{r+1}$ has one of its two immediate successors in $A_r$, so $N_{r+1}\le N_r+1$. There are at most $d'+L\le m$ scored layers. Thus (B10) holds with $K$ replaced by $K+L$ and the deterministic upper bound replaced by $m(K+L)$. As before, the score vanishes unless $M_J\ge l$.

On $E_J\cap\{M_J\ge m\}$, every scored window lies within $J$ since at least $m-d>L$ visits remain after any triggering rank. There are at least $d'$ scored layers. Otherwise every one of the $d'$ visits of ranks $l,\ldots,d$ was scored, a contradiction. At most $d+L$ visits occur by the end of the last window. On the two good events at least $m-d-L\ge m/2$ of the terms in the selected average are visits strictly after all scored layers. Each maximizing path in (B5) for such a term stays in $[-T,0]$ up to the origin, so on every window it collects a fixed positive proportion of weights in $[\epsilon,1-\epsilon]$. Its contribution to the weighted derivative over the scored layers is at least $c m/R$ with a numerical $c>0$ independent of $K$. This replaces the lower bound after (B10) by
$$
\mathbb E[G Z]\ge \frac{cm}{R}\big(\mathbb P(E_J,M_J\ge m)-2T^{-25}\big).
$$
The same subtraction as in the proof of (B11) gives
$$
\mathbb P(E_J,M_J\ge m)
\le C R\sqrt{\frac{(K+L)\log(2T)}m}\,
\mathbb P(D_J,M_J\ge\lceil m/8\rceil)+O(T^{-20}).
$$
The error is uniform for $K\le2T$, since $R=O(T\log^4(2T))$. Take
$$
m_0=\left\lceil C_3 R^2 (K+L)\log^3(2T)\right\rceil.
$$
Here $C_3$ is sufficiently large and $m_0\ge24L$ for all sufficiently large $T$ under either choice of $R$. Exactly the sum and absorption in (B9)–(B12) yield
$$
\mathbb E M\le C R^2(K+L)\log^4(2T)\,p_s.
$$
Use $s q_{2s}(k)\le k\mathbb E M$ as before. Since $K\ge T^\gamma$ implies $L\le K$ at large $T$, the two choices of $R$ give (G1) and (G2). For $k>T$ the bounds follow from $p_s\ge1/(s+1)$ and $q_{2s}(k)\le1$, at large $T$ for (G2). For (G1) increase the constant to cover bounded $T$. Finally round $T$ down to a power of two as in the proof of (B2), which preserves the lower requirement on $k$. $\square$

This is only a bound for triples in one field. In particular no estimate of the intersection of geodesics in partially resampled fields in the covariance formula of [09](../../results/09-labels/proof.md) has yet been obtained from it.
