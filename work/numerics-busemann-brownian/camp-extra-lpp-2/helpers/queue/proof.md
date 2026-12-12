# Predicting the work in a tandem of queues

Take i.i.d. uniform $[0,1]$ weights on $\mathbb Z^2$. Let $B$ be the point-to-point Busemann limit in direction $(t_*,1-t_*)$, where $t_*$ is the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. Write $I_i^r=B((i,r),(i+1,r))$, $J_i^r=B((i,r),(i,r+1))$, $\mu_1=\mathbb E I_0^0$ and $\mu_2=\mathbb E J_0^0$. Let $Z^r=(I_i^r)_{i\geq0}$ and $Z=Z^0$. For $n,k\geq1$ define the centered sums and predictors
$$
 X_n^r=\sum_{i=-n}^{-1}(I_i^r-\mu_1),\qquad V_k(x)=\sum_{r=0}^{k-1}(J_x^r-\mu_2),\qquad
 h_n(Z)=\mathbb E[X_n^0\mid Z],\qquad j_k(Z)=\mathbb E[V_k(0)\mid Z]\,.
$$
Write $b_n=\|h_n\|_2$ and $d_k=\|j_k\|_2$. Thus $b_n$ equals the reversed predictor $b_n^-$ in [the projective estimate](../../main/notes/projective/REPORT.md). The variable $V_k(0)$ is the centered total time spent by a customer at $k$ queues. Only the departing interarrival times of the last queue through that customer are observed.

## A commuting pair of predictions

**Theorem 1.** Proved at author level using [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). For $f$ in the centered real Hilbert space $\mathcal H=L^2_0(\operatorname{law}(Z))$, define
$$
 (P f)(Z)=\mathbb E[f((I_{i-1}^0)_{i\geq0})\mid Z],\qquad
 (T f)(Z)=\mathbb E[f(Z^1)\mid Z]\,.
$$
The two operators are commuting contractions and $P^n f,T^n f\to0$ in norm for every $f\in\mathcal H$. For all $n,k\geq1$ we have
$$
 (1-T^k)h_n=(P^n-1)j_k,\qquad
 h_{2n}=(1+P^n)h_n,\qquad j_{2k}=(1+T^k)j_k\,. \tag{Q1}
$$
Each of $\liminf_n b_n<\infty$ and $\liminf_k d_k<\infty$ is equivalent to the existence of $h\in\mathcal H$ with
$$
 h_n=(1-P^n)h,\qquad j_k=(T^k-1)h\qquad(n,k\geq1)\,. \tag{Q2}
$$
In particular these conditions are equivalent to the strong convergence of either predictor sequence. If they hold, the two limits are opposites and $b_n,d_n\to\|h\|_2$.

The horizontal implication from a bounded subsequence to convergence is [Proposition 2 of the projective estimate](../../main/notes/projective/REPORT.md). The argument here adds the corner predictor by applying the cocycle identity on a rectangle to the same conditioning.

**Step 1, proved.** Let $S$ be pullback by dropping the first coordinate of $Z$. By stationarity $P=S^*$, and $P^n$ has the defining formula for $P$ with $i-n$ replacing $i-1$. The norm $\|P^n f\|_2$ equals the norm of $\mathbb E[f(Z)\mid(I_i^0)_{i\geq n}]$. The conditioning is contained in the field of weights on columns at least $n$ by the point-to-point representation. The latter fields decrease to the trivial tail of independent columns. This proves convergence to zero by reverse martingale convergence and centering.

Let $W_i^r=\omega_{(i,r)}$. Additivity, domination, recovery and the finite initial run of [01, (M1)](../../main/results/01-moments/proof.md) give
$$
 J_i^r=\max_{l\geq i}\left(\sum_{a=i}^{l} W_a^r-\sum_{a=i}^{l-1} I_a^{r+1}\right),\qquad
 I_i^r=I_i^{r+1}+J_i^r-J_{i+1}^r\,. \tag{Q3}
$$
Indeed every such horizontal segment followed by a vertical step gives a lower bound for $J_i^r$. Following recovering steps to the first vertical step attains it. This construction works simultaneously at all vertices almost surely. The output ray starting at $i$ thus depends only on the upper horizontal ray starting at $i$ and the fresh row at columns at least $i$. That row is independent of all weights on strictly higher rows. The process of rays from high to low is therefore stationary Markov with transition $M=T^*$, where $(M f)(Z^1)=\mathbb E[f(Z)\mid Z^1]$. This transition commutes with $S$ by the restriction property just proved and translation invariance of the fresh row. Taking adjoints gives $PT=TP$. In particular
$$
 (T^k f)(Z)=\mathbb E[f(Z^k)\mid Z],\qquad
 (M^k f)(Z^k)=\mathbb E[f(Z)\mid Z^k]\,.
$$

The convergence of $T^k f$ needs a separate argument. Every centered $f(Z)$ is measurable in the weights on columns at least zero and rows at least zero. Write $U$ for the pullback by increasing row index by one. Then $(T^k f)(Z)=\mathbb E[U^k f(Z)\mid Z]$. The upper rows form a decreasing independent tail, which gives $\|M^k f\|_2\to0$ directly. To obtain $\|T^k f\|_2\to0$, first consider a bounded function $f$ of the first $l$ horizontal increments of the top ray. The lower ray can be reconstructed except on a vanishing event from the slab weights below row $k$ and top increments at indices $\geq r_k$, where $r_k\to\infty$. The argument for this reconstruction is given in Lemma 2 below. Since the slab is independent of the top, that lemma bounds the norm by a constant times $\|\mathbb E[f(Z^k)\mid (I_i^k)_{i\geq r_k}]\|_2+o(1)$. This tends to zero by the column-tail argument of this step. Density of bounded centered cylinder functions and contractivity complete the proof.

**Step 2, proved.** The variable $X_n^k$ uses only weights on rows at least $k$. The lower ray $Z$ is a function of $Z^k$ and the independent fresh slab below row $k$. Thus $\mathbb E[X_n^k\mid Z]=(T^k h_n)(Z)$. Also $\mathbb E[V_k(-n)\mid Z]=(P^n j_k)(Z)$ by first conditioning on the longer horizontal ray starting at $-n$. Additivity gives $X_n^0-X_n^k=V_k(-n)-V_k(0)$, proving the first identity in (Q1). The second follows by splitting the horizontal sum in half and using the tower property. For the third, split the vertical sum and use conditional independence of the upper rows and $Z$ given $Z^k$, exactly as for $X_n^k$.

**Step 3, proved.** Suppose first $\liminf_n b_n<\infty$. Extract a weakly convergent subsequence $h_{n_i}\rightharpoonup h$ in $\mathcal H$ with $n_i\to\infty$. For fixed $k$ take the weak limit in (Q1), using $P^{n_i} j_k\to0$, to get $j_k=(T^k-1)h$. Substituting into (Q1) and passing to $k\to\infty$ gives $h_n=(1-P^n)h$ for every $n$. Starting with $j_{k_i}\rightharpoonup -h$ instead gives these formulas in the other order. Conversely, (Q2) implies both asserted strong limits by Step 1.

## Restriction of the observed ray

**Lemma 2.** Proved using [01, (M1)](../../main/results/01-moments/proof.md). For every $0<\epsilon<1$ put $r_k=\lfloor k^{1-\epsilon}\rfloor$. For every $k\geq1$ there is a ray $Z'$ measurable in the weights on rows $0,\ldots,k-1$ and the top increments $(I_i^k)_{i\geq r_k}$ with
$$
 \mathbb P(Z'\ne Z)\leq C_\epsilon\exp(-c_\epsilon k^{\epsilon/6})\,.
$$
For every real $Y$ measurable in the weights on rows at least $k$ with $\|Y\|_4<\infty$ this gives
$$
 \|\mathbb E[Y\mid Z]\|_2
 \leq \|\mathbb E[Y\mid(I_i^k)_{i\geq r_k}]\|_2
      +C_\epsilon\|Y\|_4\exp(-c_\epsilon k^{\epsilon/6})\,.
 \tag{Q4}
$$

**Step 1, proved.** Use $G(x,j)$ equal to the maximum weight including both endpoints from $(x,0)$ to $(j,k-1)$ for $j\geq x$. The bottom horizontal increment at $x$ is $U_x-U_{x+1}$, where
$$
 U_x=\max_{j\geq x}\{G(x,j)+B((j,k),(r_k,k))\}\,.
$$
As in (Q3) the maximizing exit is attained at the first entrance to row $k$ of a recovering path from $(x,0)$. Additivity and domination show that $U_x=B((x,0),(r_k,k))$. For $Z'$ restrict every maximum to $j\geq\max(x,r_k)$. These suprema are finite since bounded above by $U_x$ and below by a finite candidate. They involve only top increments at indices at least $r_k$ along with fresh weights. If $Z'$ differs from $Z$, then there is a start $0\leq x<r_k$ having a recovering path that enters row $k$ at a column less than $r_k$. The $k$ vertical steps occurred in at most $r_k$ columns, and thus include a vertical run of at least $k/r_k$ steps. Its start lies in $[0,r_k-1]\times[0,k-1]$. Apply (M1) with exponent $1/6$ and a union bound over at most $k^2$ sites. Absorbing this factor proves the probability estimate.

**Step 2, proved.** Let $p=\mathbb P(Z'\ne Z)$ and $\|g(Z)\|_2\leq1$. For $p>0$ let $g_*$ be $g$ clipped at absolute value $p^{-1/4}$, using a bounded measurable version on all rays. Then $\|g_*(Z')\|_2\leq1+p^{1/2}$ since its squared value on the discrepancy event is at most $p^{-1/2}$. Also
$$
 |\mathbb E[Yg(Z)]-\mathbb E[Yg_*(Z')]|\leq 3\|Y\|_4 p^{1/8}\,.
$$
Indeed $\mathbb P(|g(Z)|>p^{-1/4})\leq p^{1/2}$, so the clipping error costs at most $\|Y\|_4p^{1/8}$ by Hölder with exponents $4,2,4$. The change of ray after clipping costs at most $2p^{-1/4}\|Y\|_4p^{3/4}$. The fresh slab is independent of $Y$ and the top ray together. Therefore the last expectation with $g_*(Z')$ is at most $(1+p^{1/2})$ times the conditional norm on the right of (Q4). The extra term costs at most $p^{1/2}\|Y\|_4$. Taking the supremum over $g$ proves the claim. If $p=0$, use the original ray directly.

## Quantitative comparison of the two predictors

**Theorem 3.** Proved at the scope of [07, Theorem 1, (O1) and (O2)](../../main/results/07-variation/proof.md), with the R31 estimate at the scope recorded there. For every $0<q<1/8$ there is $C_q<\infty$ such that for every $n,k\geq1$,
$$
 b_n\leq\tfrac12 b_{2n}+2d_k+C_q n^{3/2}k^{-q},\qquad
 d_k\leq\tfrac12 d_{2k}+2b_n+C_q k^{3/2}n^{-q}\,.
 \tag{Q5}
$$
If $d_k=O(k^\gamma)$ with $0\leq\gamma<1/28$, then (J1) holds for the reversed predictor. For $0\leq\gamma<1/16$ the same premise implies $\sum_{n\geq1}n^{-3/2}b_n<\infty$. Each premise can be restricted to dyadic $k$. The quantitative norm comparisons hold with the two predictor families exchanged.

**Step 1, proved.** By (Q1) and commutation,
$$
 2b_n\leq b_{2n}+4d_k+\|T^k(h_n-P^n h_n)\|_2\,.
$$
The last conditional expectation is that of $Y=2X_n^k-X_{2n}^k$ given $Z$. Its fourth norm is at most $2n\|I_0^0-\mu_1\|_4$. Choose $0<\epsilon<1$ with $q<(1-\epsilon)/8$. By (Q4) it suffices to estimate the norm of the prediction of $Y$ from the top increments at indices at least $r_k$. Split $Y$ into $n$ differences of increments at distance $n$. When $n\leq r_k/2$, apply (O2) at $p=2$ to each difference, translating the earlier index to zero. The distance to the conditioning is between $r_k$ and $2r_k$. The resulting bound is $C n^{3/2}r_k^{-1/8}\log^{21/4}(2r_k)$. The logarithm and (Q4) error are absorbed by the slack in $q$. For $n>r_k/2$, the norm of $Y$ itself is at most $C n$, bounded by $C_q n^{3/2}k^{-q}$ because $(1-\epsilon)/2>q$. This proves the first estimate in (Q5).

For the second estimate, exchange $P^n,h_n$ with $T^k,j_k$ in the first display of this step. The remaining norm $\|P^n(j_k-T^k j_k)\|_2$ equals the norm of the prediction of $2V_k(0)-V_{2k}(0)$ given $(I_i^0)_{i\geq n}$. Enlarge this conditioning to all weights on columns at least $n$. Apply (O1) with the two axes exchanged to each of $k$ vertical differences at distance $k$ and $p=2$. This gives $C k^{3/2} n^{-1/8}\log^{9/2}(2n)$, sufficient for every $q<1/8$. This use of (O1) is valid by the same proof after exchanging axes. In particular the coalescence estimate at a fixed differentiability direction there applies also to the reflected direction.

**Step 2, proved.** Assume $d_k=O(k^\gamma)$ at dyadic $k$. Let $k$ be the least power of two at least $n^{3/(2(q+\gamma))}$. Then the first bound in (Q5) gives
$$
 b_n\leq\tfrac12 b_{2n}+C n^a,\qquad a=\frac{3\gamma}{2(q+\gamma)}\,.
$$
For $a<1$, divide by $n$ and sum on the successive doublings of $n$, using $b_m/m\to0$ by the $L^2$ ergodic theorem and contraction of conditional expectation. The resulting bound is $b_n\leq C n^a/(1-2^{a-1})$. Taking $q$ close enough to $1/8$ gives $a<1/3$ if $\gamma<1/28$, or $a<1/2$ if $\gamma<1/16$. For the opposite comparison use the second inequality and the vertical ergodic theorem, valid since the cocycle is a factor of the product shift in that direction as well.

## What remains open

No rate for $d_k$ sufficient for these criteria has been established. The conditioning includes the complete observed horizontal ray and excludes all additional quadrant information. The equality (Q1) uses exactly this regime. The exponent $\gamma<1/16$ only gives the Maxwell–Woodroofe summability and the corresponding limit with a possibly zero coefficient. The stronger condition $\gamma<1/28$ gives (J1), hence also positive diffusivity by [the projective estimate, Proposition 1](../../main/notes/projective/REPORT.md) with the scope of [04, (P2)](../../main/results/04-spread/proof.md).
