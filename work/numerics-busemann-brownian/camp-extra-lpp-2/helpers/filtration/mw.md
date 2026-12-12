# Transfer of natural projective summability through a corner

Use i.i.d. uniform $[0,1]$ weights at the fixed direction $(t,1-t)$, with $t=t_*$ the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. Use the cocycle, moments and slope hypotheses of [01](../../main/results/01-moments/proof.md). Let $H_{n,j}=B((0,j),(n,j))-n\mu_1$ and $T_i(k)=B((i,0),(i,k))-k\mu_2$, with $\mu_i=\mathbb E B(0,e_i)$. Let $V^i$ be the upward vertical ray of increments in column $i$ from height zero, and define
$$
 F_n(V^0)=\mathbb E[H_{n,0}\mid V^0],\qquad
 h_m(V^0)=-\mathbb E[T_0(-m)\mid V^0]\,.
$$
Thus $h_m$ is the natural reversed vertical predictor, while $\|F_n\|_2$ dominates the norm $b_n^+$ of prediction from the strict horizontal past by [the forward comparison, (FB1)](forward.md). Write $\rho=(1-t)/t$.

**Theorem 1.** Proved under the inputs of 01 and the fixed-cone bound [the corner note, Theorem 3, (DC12)](../../main/notes/corner/REPORT.md). The following two conditions are equivalent.
$$
 \sum_{m\geq1}\frac{\|h_m\|_2}{m^{3/2}}<\infty,\qquad
 \sum_{n\geq1}\frac{\|F_n\|_2}{n^{3/2}}<\infty\,.
 \tag{FM1}
$$
Either condition implies $\sum_{n\geq1}n^{-3/2}b_n^+<\infty$. Under either condition the two limiting variances per step exist, are finite, and satisfy $\sigma_H^2=\rho\sigma_V^2$. They are allowed to be zero here.

The argument uses an ordinary maximum over a strip with a deterministic linear penalty for its exit. This maximum is independent of the incoming boundary ray. The difference from a centered characteristic cocycle has a summable $L^2$ cost after division by $\sqrt n$ on dyadic lengths, conditional only on summability of the incoming axis predictors in either time direction. A block martingale decomposition keeps the estimate linear in the input series.

## Proof

**Step 1. Scales and large linear deviations, proved.** For $Z_m$ a natural conditional predictor of a partial sum in a stationary sequence, the norm $b_m=\|Z_m\|_2$ is subadditive by the tower property. The norms $\|F_n\|_2$ are also subadditive because $F_{n+l}=F_n+(P^*)^n F_l$ by [the forward comparison, Step 1](forward.md), using independence of the west strip given $V^n$. For any nonnegative subadditive sequence $b_n$ set $b_0=0$. Then
$$
 \sum_{n\geq1} n^{-3/2}b_n<\infty
 \quad\Longleftrightarrow\quad
 \sum_{j\geq0} 2^{-j/2} b_{2^j}<\infty\,.
$$
Indeed $b_N\leq (2/(N-1))\sum_{k=1}^{N-1}b_k$ for $N\geq2$ by adding the bounds $b_N\leq b_k+b_{N-k}$. Sum the dyadic bounds and reverse the sums for one implication. For the other direction use binary decomposition, which also gives
$$
 \sum_{j\geq0}2^{-j/2}\max_{0\leq l\leq C 2^j} b_l<\infty
 \tag{FM2}
$$
for each fixed $C\geq1$ when the dyadic series converges.

For both axes the centered block sums $Z$ of length $l$ satisfy, for some fixed $C_0$ and every $A>0$,
$$
 \mathbb P(|Z|>C_0l)\leq C_A l^{-A}\,.
 \tag{FM3}
$$
Indeed by (DC12) at level $\lceil C_1l\rceil$ a recovering path has both coordinates at least $l$ except on an event of the indicated probability for sufficiently large fixed $C_1$. By nonnegativity and recovery the uncentered sums from the same start are each at most $\lceil C_1l\rceil$ there. The argument uses only a fixed aperture strictly less than $\min(t,1-t)$, with the same constant $C_1$ for all $A$. By 01 and Minkowski $\|Z\|_q\leq C_q l$ for each finite $q\geq1$.

**Step 2. A summable tail bound for block maxima, proved under a natural predictor series.** Suppose a centered stationary sequence of the axis increments in either orientation has natural predictor norms $b_l$ with finite dyadic series. Let $M_N$ be the maximum absolute value of its first $N$ partial sums. Fix $0<\theta<1/2$ and set $p=2+2\theta$. For $j\geq0$ write
$$
 B_j=2^{-j/2}b_{2^j}+2^{-j},\qquad
 D_k=\sum_{j=0}^k 2^{-\theta(k-j)/p} B_j\,.
$$
Then $\sum_k D_k<\infty$ and
$$
 \|M_{2^k}\|_2\leq C\sqrt{2^k},\qquad
 \|M_{2^k}\|_p^{p/2}\leq C(2^k)^{1/2+\theta}D_k\,.
 \tag{FM4}
$$
The first inequality allows a constant depending on the input series. Both bounds also apply up to a factor depending on $p$ to maxima on a two-sided interval about any deterministic anchor by stationarity and expressing terminal intervals by differences of prefix sums.

Here are the details. For the variables $Y_i$ in the chosen orientation let $A_{j,l}$ be the prediction from $\sigma(Y_i:i\leq(l-1)2^j)$ of the block from index $(l-1)2^j+1$ to $l2^j$. Write $u=2^j$. By (FM3), conditional Jensen applied to $(|x|-C_0 u)_+^p$ and Cauchy–Schwarz give
$$
 \|A_{j,l}\|_p^p\leq C u^{p-2} b_u^2+C u^{-4}\,.
$$
Indeed on $|A_{j,l}|\leq2C_0u$ use the second moment, and elsewhere the $p$th power is at most $2^p(|A_{j,l}|-C_0u)_+^p$. For the input block its $L^{2p}$ norm is at most $C u$, so one can take an arbitrarily large $A$ in (FM3). Thus $\|A_{j,l}\|_p\leq C u^{1/2+\theta/p} B_j^{2/p}$.

For $N=2^k$ and a prefix length $m\leq N$, telescoping conditional blocks gives
$$
 \begin{aligned}
 \sum_{i=1}^m Y_i
 &=\sum_{i=1}^m(Y_i-A_{0,i})\\
 &\quad+\sum_{j=0}^{k-1}\sum_{l=1}^{\lfloor m/2^{j+1}\rfloor}
       (A_{j,2l-1}+A_{j,2l}-A_{j+1,l})
 +\sum_{j=0}^k \mathbf1_{\{\lfloor m/2^j\rfloor\ \mathrm{odd}\}}
 A_{j,\lfloor m/2^j\rfloor}\,,
 \end{aligned}
$$
where a term with index zero means zero. The first sum and the sums at each level are partial sums of martingale differences. For $q=2,p$ the maximum of the first $m$ sums of differences of $L^q$ norm at most $K$ has norm at most $C_q\sqrt m K$. For the terminal sum use orthogonality at $q=2$ and the Taylor estimate of [the power transfer, Step 1](transfer.md) at $q=p$. Doob's maximal inequality gives the assertion for the maximum. The final leftovers have maximal norm at level $j$ at most $(N/2^j)^{1/q}\|A_{j,1}\|_q$. Hence
$$
 \|M_N\|_q\leq C_q\sqrt N\left(\|Y_0\|_q+
   \sum_{j=0}^k 2^{-j/2}\|A_{j,1}\|_q\right)\,.
$$
At $q=2$ the asserted bound follows by summability. For $q=p$ the right side is at most $C\sqrt N N^{\theta/p}\sum_{j=0}^k2^{-\theta(k-j)/p} B_j^{2/p}$. Raise to $p/2$ and use Jensen with the summable geometric weights, noting $p/4+\theta/2=1/2+\theta$. This proves (FM4).

**Step 3. Cost of replacing the boundary by a line, proved under a vertical natural predictor series.** Set $k_0=\lfloor\rho n\rfloor$, $M=H_{n,0}+T_n(k_0)$, $D(k)=T_n(k)-T_n(k_0)$ and let $R(k)$ equal the weight of the best path from $(0,0)$ to $(n-1,k)$ including both endpoints, minus $n\mu_1+k\mu_2$. Then
$$
 M=\max_{k\geq0}\{R(k)-D(k)\},\qquad U=\max_{k\geq0}R(k)\,.
$$
This is [the power transfer, Step 2, (FT4)](transfer.md), which does not need (FT1). Let $J,K$ maximize the ordinary and stationary expressions, respectively. For a sufficiently large fixed $C_1$, the probability that $K\geq C_1 n$ is at most $C_A n^{-A}$ for every $A>0$ by (DC12) at a fixed level proportional to $n$. In fact on the good event of that estimate the recovering path hits column $n$ before that level. The same conclusion for $J$ holds with exponential tails above a sufficiently large multiple of $n$ by [the power transfer, Step 2](transfer.md). Both $\|U\|_4$ and $\|M\|_4$ are at most $Cn$, the former by the tail for $J$ and bounded weights, the latter by 01. The contribution to $\|M-U\|_2$ from these exceptional events is bounded.

Now let $L$ be the least power of two at least $n^{7/8}$. For all sufficiently large $n$ and all $0\leq k\leq C_1n$ with $|k-k_0|>L$ we have, outside an event of probability at most $C_A n^{-A}$ for every $A>0$,
$$
 R(k)-U\leq-c (k-k_0)^2/n\,.
 \tag{FM5}
$$
Indeed $U\geq R(k_0)$, and by [01, (M3)](../../main/results/01-moments/proof.md) all unconstrained passages used for the upper bounds, and the one used for the lower bound, differ from their respective shapes by at most $C n^{5/8}$ with the indicated probability. For the upper bound use the unconstrained last-passage value to $(n,k)$ omitting the last weight. For the lower bound at the benchmark use the value to $(n-1,k_0)$ omitting the last weight. Its shape differs from the supporting value at $(n,k_0)$ by at most a constant because the shape is locally Lipschitz at the characteristic direction and homogeneous. The coefficient-one contact gives $n\mu_1+k\mu_2-g(n,k)\geq t^2(k-\rho n)^2/(n+k)$. Its lower bound at distances at least $L$ absorbs the errors since $L^2/n\geq n^{3/4}$. This proves (FM5). In particular $|J-k_0|\leq L$ on the combined good event.

Put $Z_l=\max_{|k-k_0|\leq 2l}|T_n(k)-T_n(k_0)|$. The lower bound $M-U\geq-D(J)$ and the annular upper bound from (FM5) give
$$
 |M-U|\leq Z_L+\sum_{l=2^j,\ L\leq l\leq C_2n}(Z_l-c l^2/n)^+
$$
on that event, for fixed $C_2>C_1+\rho$. By (FM4), $\|Z_L\|_2/\sqrt n\leq Cn^{-1/16}$. For each summand, the inequality $(x-y)^+\leq x^{p/2}y^{-\theta}$ for $x\geq0,y>0$ gives
$$
 \frac{\|(Z_l-cl^2/n)^+\|_2}{\sqrt n}
 \leq C\left(\frac ln\right)^{1/2-\theta}D_{j+1}\,.
$$
The factors are summable over dyadic $n\geq l/C_2$ uniformly in $l$, since $\theta<1/2$. Together with (FM4) and the bounded error from the exceptional events this proves
$$
 \sum_{q\geq0}2^{-q/2}\|M-(U-\mathbb E U)\|_2\big|_{n=2^q}<\infty\,.
 \tag{FM6}
$$
Here centering the difference only decreases its norm since $\mathbb E M=0$. The same result holds with the axes exchanged whenever a horizontal natural predictor series is finite. All the estimates in this step are uniform if the characteristic endpoint $k_0$ is replaced by an integer within any fixed distance of $\rho n$.

**Step 4. From $h$ to $F$, proved under the first series of (FM1).** Take $n=2^q$, $r=\lceil C_1 n\rceil$ with $C_1$ large enough for Step 3 and $r>k_0$. Replace $H_{n,0}$ by the strip maximum restricted to exits below $r$. The difference has bounded second norm by (DC12) and the fourth-moment bound, as the unrestricted uncentered sum dominates the restricted one and the restricted one is nonnegative. Given $V^n$, this restriction only uses strip weights below $r$. The vertical ray $V^0_{\geq r}$ is determined by the shifted ray $V^n_{\geq r}$ and strip weights at heights at least $r$. Thus, as in [the power transfer, Step 5](transfer.md),
$$
 \begin{aligned}
 \|\mathbb E[H_{n,0}\mid V^0_{\geq r}]\|_2
 &\leq\|\mathbb E[H_{n,0}\mid V^n_{\geq r}]\|_2+O(1)\\
 &\leq\|M-(U-\mathbb E U)\|_2 +\|h_r\|_2+\|h_{r-k_0}\|_2+O(1)\,.
 \end{aligned}
$$
The ordinary maximum is independent of $V^n$, and the conditional expectation of $T_n(k_0)$ at the shifted eastern ray is $h_r-h_{r-k_0}$ evaluated there. By [the rectangle identity (FB1)](forward.md),
$$
 \|F_n\|_2\leq \|\mathbb E[H_{n,0}\mid V^0_{\geq r}]\|_2+2\|h_r\|_2\,.
$$
Summing using (FM6) and (FM2) proves the second series of (FM1).

**Step 5. From $F$ to $h$, proved under the second series of (FM1).** By (FB1) the forward horizontal series is finite. Set $m=2^q$, $n=\lfloor m/\rho\rfloor$, and consider the centered cocycle
$$
 M'=B((0,-m),(n,0))-m\mu_2-n\mu_1=H_{n,0}-T_0(-m)\,.
$$
The transpose of Step 3 applied to the strip of $m$ rows immediately below zero gives an ordinary maximum $U'$ in this strip, independent of $V^0$, with $\sum_q 2^{-q/2}\|M'-(U'-\mathbb E U')\|_2<\infty$. By conditioning the identity for $M'$ on $V^0$ we get
$$
 \|h_m\|_2\leq\|F_n\|_2+\|M'-(U'-\mathbb E U')\|_2\,.
$$
Use (FM2), setting $F_0=0$, to prove the first series in (FM1).

**Step 6. Variances, proved under either series.** By [Peligrad and Utev, Theorem 1.1](https://arxiv.org/pdf/math/0406606v2) for the forward horizontal variables and the reversed vertical variables, the variances per step converge to finite constants $\sigma_H^2$ and $\sigma_V^2$. Indeed the variables are centered, in $L^2$, and stationary ergodic by the product shift, with the exact natural predictor series in either case. The comparison (FM6) implies $\|\mathbb E[M\mid V^n]\|_2=o(\sqrt n)$ along the dyadic lengths. Thus
$$
 \|H_{n,0}\|_2\geq\|\mathbb E[H_{n,0}\mid V^n]\|_2\geq\|T_n(k_0)\|_2-o(\sqrt n)
$$
and $\sigma_H\geq\sqrt\rho\,\sigma_V$. For $M'$ from Step 5, condition on the outward horizontal ray at the origin. The ordinary maximum $U'$ is independent of this ray, whereas $H_{n,0}$ is measurable there. This gives $\|T_0(-m)\|_2\geq\|H_{n,0}\|_2-o(\sqrt m)$ and proves the reverse inequality.

**Open.** This establishes neither series unconditionally. The second series compares the reversed vertical predictor with the enlarged forward horizontal predictor. Summability of the smaller $b_n^+$ alone has not been shown to imply either series in (FM1).
