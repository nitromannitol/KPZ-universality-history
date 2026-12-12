# Predicting the perpendicular ray at the same scale

In the uniform model of [the implication note](implication.md), write $\mu_i=\mathbb E B(0,e_i)$, $\lambda=(1-t_*)/t_*$, $I_i=B(ie_1,(i+1)e_1)$ and $\mathcal H=\sigma(I_i:i\geq0)$. Use the centered sums and predictions
$$
 A_n=B(-ne_1,0)-\mu_1 n,\qquad V_k=B(0,ke_2)-\mu_2 k,\qquad
 h_n=\mathbb E[A_n\mid\mathcal H],\qquad j_k=\mathbb E[V_k\mid\mathcal H]\,.
$$
Put $b_n=\|h_n\|_2$, $d_k=\|j_k\|_2$. In particular $b_n$ is the reversed natural predictor $b_n^-$ of [the projective note](../main/notes/projective/REPORT.md). All these quantities are zero at length zero. A sum over dyadic lengths uses $1,2,4,\ldots$.

## Theorem 1. Comparison of summability and powers

At the scope of [01, Theorem 1 and Corollary 2](../main/results/01-moments/proof.md) and [the corner note, Theorem 3, (DC12)](../main/notes/corner/REPORT.md), the following statements hold.

1. The Maxwell–Woodroofe condition $\sum_{n\geq1} n^{-3/2} b_n<\infty$ is equivalent to $\sum_{k\geq1}k^{-3/2}d_k<\infty$. Either sum may equivalently be replaced by its dyadic sum with weight $n^{-1/2}$.
2. For every $3/8<a<1/2$, the bound $b_n=O(n^a)$ is equivalent to $d_n=O(n^a)$, including when each bound is required only at dyadic lengths.

The assertion is a comparison. It does not assert finiteness of either series. Existence at the chosen direction relies on 01 and its version 1 preprint input. We use (DC12) for each fixed angular aperture with an arbitrary polynomial error, without assuming a rate in shrinking apertures. The strip representation comes from [the corner note, (DC2)](../main/notes/corner/REPORT.md). The proof combines this representation with a dyadic martingale decomposition in the spirit of [Peligrad and Utev, Section 2.2](https://arxiv.org/pdf/math/0406606v2). All estimates on dyadic sums used below are proved here.

The main comparison uses the actual entry into column zero and the entry that optimizes the same ordinary passage reward with a linear penalty. Within distance $n^{3/4}\log(2n)$ of the characteristic location we use a maximal estimate for the boundary. Farther away, moving the optimum requires a fluctuation of size at least a constant times the squared distance divided by $n$. We estimate it with fourth moments for small blocks and second moments for large blocks. After division by $\sqrt n$, the error is bounded by a summable weighted average of normalized predictions at shorter lengths, plus a summable remainder.

## Auxiliary estimates

**Lemma 2. Fixed cones and maximal sums, proved using the stated inputs.** Define $M^h_l=\max_{0\leq i\leq l}|B(0,ie_1)-i\mu_1|$ and $M^v_l=\max_{0\leq i\leq l}|V_i|$. Constants $C,c>0$ may depend on the law and chosen direction. For every $D>0$ a constant $C_D$ is also allowed to depend on $D$.

(a) There is $C_0$ such that $\mathbb P(|A_l|>C_0 l)\leq C_D l^{-D}$ for every integer $l\geq1$.

(b) For every integer $l\geq1$ one can bound $M^v_l$ outside a set of probability $C_D l^{-D}$ by
$$
 C_D\sqrt l\log(2l)+2\widetilde M^h_{\lceil C_1l\rceil}\,,
 \tag{PC1}
$$
where $\widetilde M^h$ is the horizontal maximum based at $(0,l)$ and $C_1$ is fixed independently of $D,l$. A maximum over an interval of length $l$ ending at a prescribed point is bounded by twice the maximum from the left endpoint, by subtraction of two prefixes.

**Proof, proved.** By (DC12) at a level $\lceil C_2l\rceil$ with $C_2$ large enough, a recovering path starting at zero has passed both coordinates $l$ except on a set of probability $C_D l^{-D}$. The cocycle to its position is the ordinary path weight, at most $\lceil C_2l\rceil$. Since increments are nonnegative, this bounds the cocycle to $le_1$. Translation gives (a).

For (b) use starting points $(0,s)$ for $0\leq s<l$. With probability at least $1-C_D l^{-D}$, simultaneously for all these starts, the first entrance to row $l$ is at a column at most $C_1 l$. Indeed apply the same cone estimate after $\lceil C_2l\rceil$ steps from each start, with exponent $D+2$. Increase $C_1$ to allow the characteristic choice $i=\lfloor (l-s)/\lambda\rfloor$. Write $q=l-s$ and let $G_s(i)$ be the maximum path sum from $(0,s)$ to $(i,l-1)$ with both endpoint weights counted once. By domination and a recovering path,
$$
 B((0,s),(0,l))-q\mu_2
 = \max_{0\leq i\leq C_1l}\{G_s(i)-\mu_1 i-\mu_2 q-[B((0,l),(i,l))-\mu_1 i]\}
$$
on this event. By [01, (M3)](../main/results/01-moments/proof.md) the ordinary values $G_s(i)$ differ from $g(i,q-1)$ by at most $C_D\sqrt l\log(2l)$ simultaneously except on a set of probability $C_D l^{-D}$. This uses a union bound over $O(l^2)$ choices and absorbs the last weight, including the single-site case. The shape is at most $\mu_1 i+\mu_2 q$ by its supporting plane and nonnegativity. At the characteristic choice the difference from that quantity is bounded in absolute value by a constant, by homogeneity and local Lipschitz continuity of a finite concave function in the interior, enlarging the constant for bounded $q$. Thus the absolute value on the left is at most $C_D\sqrt l\log(2l)+\widetilde M^h_{\lceil C_1l\rceil}$. Subtract it from the analogous centered full sum with $s=0$ to obtain (PC1). $\square$

**Lemma 3. Two moment bounds in one decomposition, proved using Lemma 2(a) and 01.** Put $a_r=b_r+r^{-1}$ for dyadic $r\geq1$. For every $m\geq1$ there are nonnegative variables $Y_r$ indexed by dyadic $r\leq 2m$ such that $M^h_m\leq\sum_r Y_r$ and
$$
 \|Y_r\|_2\leq C\sqrt{m/r}\,a_r,\qquad
 \|Y_r\|_4\leq C\sqrt m\,\sqrt{a_r}\,.
 \tag{PC2}
$$
The same holds for translated maxima.

**Proof. Step 1, proved.** In reverse order put $Z_i=I_{m-i}-\mu_1$, $\mathcal F_i=\sigma(Z_j:j\leq i)$ and round $m$ up to a power of two $N$. Every original prefix is the difference of two reverse prefixes of lengths at most $m$. Thus its absolute value is at most twice the maximum absolute reverse prefix sum up to $N$. For each $r\mid N$ dyadic and $0\leq j<N/r$ put
$$
 B_{j,r}=\mathbb E\left[\sum_{i=jr+1}^{(j+1)r} Z_i\,\middle|\,\mathcal F_{jr}\right].
$$
The norms are $\|B_{j,r}\|_2=b_r$ and $\|B_{j,r}\|_4\leq C\sqrt{r a_r}$. Indeed, by conditional Jensen the fourth moment of $(|B_{j,r}|-C_0r)^+$ is at most the fourth moment of $(|A_r|-C_0r)^+$. This is bounded by a constant by Lemma 2(a), Cauchy–Schwarz and $\|A_r\|_8\leq C r$ from 01. The fourth moment of the clipped variable is at most $(C_0r)^2 b_r^2$. Since $ra_r\geq1$, the fourth-norm assertion follows.

**Step 2, proved.** The differences $Z_i-B_{i-1,1}$ are martingale differences. At each $r<N$ the sequence
$$
 D_{j,r}=B_{2j,r}+B_{2j+1,r}-B_{j,2r}\qquad(0\leq j<N/(2r))
$$
is a martingale difference sequence for the consecutive pairs of blocks. Each term is measurable by the end of its pair and has conditional mean zero given its start. In fact $D_{j,r}=B_{2j+1,r}-\mathbb E[B_{2j+1,r}\mid\mathcal F_{2jr}]$. Its $p$-norm is at most $2\|B_{0,r}\|_p$ for $p=2,4$.

For either $p=2,4$, the maximum of the absolute prefix sums of $s$ martingale differences with $p$-norms at most $L$ has norm at most $C_p\sqrt s L$. For $p=2$ this follows from orthogonality and Doob's inequality. For $p=4$, if $U$ is a partial sum and $D$ is the next difference, expansion and Hölder give
$$
 \mathbb E(U+D)^4\leq \|U\|_4^4+6\|U\|_4^2 L^2+4\|U\|_4 L^3+L^4\leq (\|U\|_4^2+4L^2)^2\,.
$$
Iterate and use Doob's inequality.

In each prefix sum, remove the first martingale differences, then pair the $B_{j,1}$ terms, leaving at most one unpaired term. Continue pairing at each scale after removing the $D_{j,r}$ terms. The resulting maximal bound is the sum over $r$ of the maximum absolute partial sum of the $D_{j,r}$, taken as zero for $r=N$, and $\max_{j<N/r}|B_{j,r}|$, plus the initial martingale maximum. Include the latter at $r=1$ and multiply by two for reversal. For $p=2,4$ the norm of the maximum of the individual $B_{j,r}$ is at most $(N/r)^{1/p}\|B_{0,r}\|_p$. The bounds of Step 1 and the martingale bounds give (PC2). $\square$

## Proof of Theorem 1

**Step 1. A strip with a deterministic truncation, proved using (DC12).** Put $k=\lfloor\lambda n\rfloor$, $L=\lceil n^{3/4}\log(2n)\rceil$. We prove that there are constants $C,C_3<\infty$ independent of $0<\delta<\min(1,\lambda/4)$ such that, for all sufficiently large $n$ depending on $\delta$,
$$
 \begin{aligned}
 \|h_n+j_k\|_2
 &\leq C + C\sqrt L\left(\log(2L)+\sum_{r\leq C_3L}\frac{a_r}{\sqrt r}\right)
       +C\sum_{r\leq C_3\delta n}(n/r)^{1/3}a_r\,.
 \end{aligned}
 \tag{PC3}
$$
Here and below the $r$ sums are dyadic, with $a_r$ as in Lemma 3.

Let $G(j)$ be the maximum weight including both endpoints from $(-n,0)$ to $(-1,j)$. Write $R(j)=G(j)-\mu_1 n-\mu_2 j$ and use
$$
 U=\max_{j\geq0,\ |j-k|\leq\delta n} R(j),\qquad
 Q=\max_{j\geq0,\ |j-k|\leq\delta n} \{R(j)-(V_j-V_k)\}\,.
$$
The ordinary maximum $U$ is independent of $\mathcal H$ by the independent columns and the point-to-point limit for the observed ray. Domination gives $Q\leq A_n+V_k$. Equality holds if a recovering path from $(-n,0)$ first enters column zero within the truncation window. The probability of failure is $O_{\delta,D}(n^{-D})$ for every $D>0$. Indeed (DC12) at a sufficiently large fixed multiple of $n$ ensures entrance by that level. At an entrance at height $j$ the horizontal fraction from the start is $n/(n+j)$. For $|j-k|>\delta n$ this differs from $t_*$ by a fixed amount depending on $\delta$ for large $n$. Take a union bound in (DC12) over the possible entrance levels from $n$ to the chosen multiple. The $L^4$ norms of $A_n,V_k,Q,U$ are at most $C n$ by 01, the triangle inequality over the nonnegative vertical increments and the bounded rewards in the window. By Cauchy–Schwarz on the squared error, $\|A_n+V_k-Q\|_2\leq1$ for large $n$ depending on $\delta$. Since $A_n+V_k$ is centered, subtracting $U$ and projecting yields
$$
 \|h_n+j_k\|_2\leq 1+\|Q-U\|_2\,.
$$

**Step 2. The ordinary penalty, proved.** On the truncation window the tangent deficit at $(n,j)$ is at least $(1-t_*)^2(n-j/\lambda)^2/(n+j)$ by the contact of coefficient one in 01. At $j=k$ the deficit is bounded by a constant by local Lipschitz continuity. Replacing $(n,j)$ by $(n-1,j)$ in the shape costs a bounded amount throughout the window, since the directions stay in a compact interior interval. Thus (M3) and a union bound show, except on a set of probability $O(n^{-20})$, that
$$
 R(j)-R(k)\leq -c (j-k)^2/n\qquad(L<|j-k|\leq\delta n)\,.
 \tag{PC4}
$$
Indeed the error $C\sqrt n\log(2n)$ is absorbed by $L^2/n$ for large $n$. The constants in this step do not depend on $\delta$.

Put $M_l=\max_{j\geq0,\ |j-k|\leq l}|V_j-V_k|$. On (PC4) every maximizer of $U$ is within $L$ of $k$, giving $Q\geq U-M_L$. For $Q>U$ an optimizing $j$ with $l<|j-k|\leq2l$, $l\geq L$, requires $M_{2l}\geq c l^2/n$ by (PC4). Its excess is bounded by $M_{2l}$. Thus, allowing a bounded cost for the exceptional set by the fourth moments,
$$
 \|Q-U\|_2\leq C+\|M_L\|_2+
 \sum_{l=L,2L,4L,\ldots,\ l<\delta n}
 \left\|M_{2l}\mathbf1_{\{M_{2l}\geq c l^2/n\}}\right\|_2\,.
 \tag{PC5}
$$

**Step 3. Bound on each annulus, proved.** For $l\geq L$ in (PC5), Lemma 2(b) and Lemma 3 bound $M_{2l}$ by
$$
 C\sqrt l\log(2l)+\sum_{r\leq C_3 l} Y_{l,r}
$$
except on a set of probability at most $C l^{-20}$, with $\|Y_{l,r}\|_2\leq C\sqrt{l/r}\,a_r$ and $\|Y_{l,r}\|_4\leq C\sqrt l\sqrt{a_r}$. Use a translated vertical interval of length $4l$ and subtract prefixes. Enlarge $C_3$ once to cover rounding. Since $\|M_{2l}\|_4\leq C l$, the exceptional set contributes at most $C l^{-4}$ in $L^2$. The same argument without truncation gives the first two terms of (PC3) for $\|M_L\|_2$.

For the annulus let $u=c l^2/n$ and $r_*=l^3/n^2$. The deterministic term $C\sqrt l\log(2l)$ is at most $u/2$ for sufficiently large $n$. Write $Y^{\rm s}$ and $Y^{\rm b}$ for the sums of the $Y_{l,r}$ with $r\leq r_*$ and $r>r_*$, respectively. On the good set, if $M_{2l}\geq u$, then $M_{2l}\leq 2(Y^{\rm s}+Y^{\rm b})$. Whenever $Y^{\rm s}<u/4$ there, $Y^{\rm s}\leq Y^{\rm b}$. Hence the annulus norm is bounded by
$$
 C l^{-4}+4\|Y^{\rm b}\|_2+8 u^{-1}\|Y^{\rm s}\|_4^2\,.
$$
Fix $0<\eta<1/3$. Cauchy–Schwarz with the summable dyadic weights $(r/r_*)^\eta$ gives an upper bound
$$
 C l^{-4} +C\sum_{r_*<r\leq C_3l} \sqrt{l/r}\,a_r
     +C\frac n l\sum_{r\leq r_*}(r_*/r)^\eta a_r\,.
 \tag{PC6}
$$
Here $r_*<l$ since $l<\delta n$. For fixed $r$, summing the middle coefficients over $l<(n^2r)^{1/3}$ costs at most $C(n/r)^{1/3}$. Summing the last coefficients over $l\geq(n^2r)^{1/3}$ costs at most the same since $3\eta-1<0$. Every $r$ used is at most $C_3\delta n$. This proves (PC3).

**Step 4. Dyadic summation, proved.** The sequence $b$ is subadditive by [the implication note, Step 1](implication.md). So is $d$. To see this, let $\mathcal H_s$ be the horizontal ray at row $s$ starting at column zero. Given $\mathcal H_s$, the bottom ray is generated by the independent slab below that row. Indeed the first-entrance formula of Lemma 2(b), with all columns allowed and translated to each bottom start, gives each bottom increment by subtracting the two maxima with a common reference on the upper row. A first entrance is finite almost surely by the run estimate of 01. Consequently
$$
 \mathbb E[V_{s+m}-V_s\mid\mathcal H]
 =\mathbb E[\mathbb E[V_{s+m}-V_s\mid\mathcal H_s]\mid\mathcal H]
$$
and the norm is at most $d_m$ by stationarity. This proves the assertion. The two dyadic equivalences now follow by the subadditive calculation of the implication note. Also, for any subadditive $q_n\geq0$ with $q_0=0$ and each fixed $0<A<\infty$,
$$
 \sum_{n\ {\rm dyadic}} n^{-1/2}\max_{0\leq i\leq A n} q_i
 \leq C_A\sum_{r\ {\rm dyadic}}r^{-1/2}q_r\,.
 \tag{PC7}
$$
This follows by expanding $i$ in binary and summing first over $n\geq r/A$.

Let $u_r=b_r/\sqrt r$ at dyadic lengths. For dyadic $n$ sufficiently large, (PC3) divided by $\sqrt n$ gives
$$
 \frac{\|h_n+j_{\lfloor\lambda n\rfloor}\|_2}{\sqrt n}
 \leq C n^{-1/8}\log^2(2n)\left(1+\sum_{r\leq C_3 L}u_r\right)
 + C\sum_{r\leq C_3\delta n}(r/n)^{1/6}u_r\,.
 \tag{PC8}
$$
The $r^{-1}$ summands of $a_r$ cost $O(n^{-1/6})$ after normalization in the last term of (PC3) and are absorbed here. The estimate also holds at general integer $n$.

If the $u_r$ sum is finite, take $n=\lfloor k/\lambda\rfloor$ for large dyadic $k$. The error from replacing $\lfloor\lambda n\rfloor$ by $k$ in $j$ has norm at most $C$, by contraction and bounded length. The series in (PC8) over these $n$ converges by geometric summation, since $n$ is comparable to $k$. By (PC7) the series of $b_n/\sqrt k$ converges as well. This proves summability for $d$.

Conversely suppose the dyadic sum for $d$ is finite. Choose $\delta$ so small that $C_3\delta<1$ and, for every $r$, the sum of $C(r/n)^{1/6}$ over dyadic $n\geq r/(C_3\delta)$ is at most $1/4$. This is possible since $C$ in (PC8) is independent of $\delta$. Choose $N_0$ large enough for (PC8), for $C_3 L<n$ and for the sum of $C n^{-1/8}\log^2(2n)$ over dyadic $n\geq N_0$ to be at most $1/4$. Use $b_n\leq d_{\lfloor\lambda n\rfloor}+\|h_n+j_{\lfloor\lambda n\rfloor}\|_2$ and sum through an arbitrary dyadic length $N$. By (PC7) the contribution from $d$ is bounded independently of $N$. The two error sums involving the $u_r$ cost at most half of $\sum_{r\leq N}u_r$. Absorbing them proves summability for $b$.

**Step 5. Powers, proved.** For $3/8<a<1/2$, the first two terms of (PC3) are $O(n^{3/8}\log^2(2n))$ whenever $\sum u_r$ is finite. By Step 4 this holds if either desired power bound holds. If $b_r\leq K r^a$ on dyadic lengths, the last term is at most $C_a(1+K)n^a$ by geometric summation since $a>1/3$. Thus $d_k=O(k^a)$ using $n=\lfloor k/\lambda\rfloor$ as above. Conversely suppose $d_k=O(k^a)$ at dyadic lengths, hence at all lengths by binary decomposition. Choose $\delta$ with $C_3\delta<1$ sufficiently small that $C(C_3\delta)^{a-1/3}/(1-2^{1/3-a})\leq1/2$ for the last constant in (PC3). On dividing by $n^a$ this term is at most a constant plus half of $\sup_{r\leq n} b_r/r^a$ over dyadic $r$. Taking a finite dyadic supremum and absorbing proves the converse. $\square$

## Remaining estimate

The estimate $\sum_{k\ {\rm dyadic}}d_k/\sqrt k<\infty$ for this corner, or the corresponding bound for $b_n$, remains open. Unlike a projection on all weights in the quadrant, the corner projection uses exactly the observed horizontal ray. Theorem 1 and [the implication note](implication.md) alone give a possibly degenerate Brownian limit under this summability hypothesis.
