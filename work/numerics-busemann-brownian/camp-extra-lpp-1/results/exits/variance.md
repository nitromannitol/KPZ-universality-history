# Two weights at a row crossing

Use the uniform law and the fixed direction of [the mark calculation](mark.md). Thus $Y_h(x,n)$ is the difference between the ordinary maximum from $(x,0)$ to row $h$ and the maximum with the terminal profile shifted horizontally by $n$ columns. Both maxima use the same lower weights. Let $v(k)=\operatorname{Var}S(0,k)$. For each $m\geq0$, $n\geq1$ and $h\geq0$ use the notation $W,F_x^d$ of that calculation and put
$$
 d_m(h,n)=\mathbb E\operatorname{Cov}_W\left(F_0^0(W),F_m^n(W)-F_m^n(\tau^n W)\right)\,.
$$

**Proposition 1. Proved at author level.** There are $c,\epsilon>0$ depending only on the law and the chosen direction such that for every integer $T\geq1$, every integer $x$, all $n\geq1$, and arbitrary deterministic intervals $J_h$ of lengths less than $\epsilon$,
$$
 \frac1T\sum_{h=T}^{2T-1}\mathbb P(Y_h(x,n)\notin J_h)\geq\frac18,\qquad
 \frac1T\sum_{h=T}^{2T-1}\operatorname{Var}Y_h(x,n)\geq c\,.
 \tag{EV1}
$$
For every fixed pair of positive integers $m,n$,
$$
 v(m+n)-v(m)
 =\operatorname{Var}Y_H(m,n)+2\sum_{h=0}^{H-1} d_m(h,n)+o_{H\to\infty}(1)\,.
 \tag{EV2}
$$
The error term is exactly $2\mathbb E[S(0,m)Y_H(m,n)]$.

**Corollary 2. Conditional on a sign estimate.** Suppose that for all positive integers $m$,
$$
 \limsup_{T\to\infty}\frac1T\sum_{H=T}^{2T-1}\sum_{h=0}^{H-1}d_m(h,1)\geq 0\,.
 \tag{EV3}
$$
Then $v(m+1)-v(m)\geq c$ for every $m\geq1$, where $c$ is as in Proposition 1.

The path length bound used below is [05, (B6)](../../main/results/05-slab/proof.md). The independence of the upper profile from the weights below it and uniqueness of the maximizing path are in [05, Step 2](../../main/results/05-slab/proof.md). The vanishing error in (EV2) uses the ordered-exit estimate and the comparison at two auxiliary directions in [(YM2)](mark.md). No nonnegative sign for the sum in (EV3) is assumed in Proposition 1.

The ordinary maximizing path crosses the interface between rows $h-1$ and $h$ along one vertical edge. Raise the two weights at the endpoints of this edge by the same amount. The first maximum collects both increases, while a competitor which skips $n\geq1$ columns at the interface can collect at most one. The edge remains identifiable after the increase, which allows a measure comparison even though the edge was chosen from the weights.

## Proof of Proposition 1

**Step 1. An injective change of two weights, proved.** By translation take $x=0$. Write $j$ for the first entrance column into row $h$ of the recovering path from zero. This is also the unique maximizing column of the first maximum in [(YM1)](mark.md). Let $E_h$ be the event that the weights at $(j,h-1)$ and $(j,h)$ are both at most $1-\epsilon$. On this event add $\epsilon$ to each.

Use row $h+1$ to normalize the two maxima, as in the proof of (YM3). Their difference is unchanged by the common normalization. The first maximum increases by exactly $2\epsilon$ and retains its maximizing path since that path uses both weights and every path gains at most $2\epsilon$. For the second maximum, a prefix ending in column $i$ on row $h-1$ continues from column $i+n$ on row $h$. If it includes $(j,h-1)$ then $i\geq j$ and $i+n>j$, so its continuation cannot include $(j,h)$. Hence the second maximum increases by at most $\epsilon$. This proves an increase of at least $\epsilon$ in $Y_h(0,n)$.

For each fixed $j$ the map on the event with that entrance column is a translation of two uniform coordinates restricted to a subset whose image stays in the unit square. It preserves measure on this subset and is injective. The images for different $j$ are disjoint since the maximizing entrance is unchanged. The almost sure identities defining the maxima apply also at the images by absolute continuity for each fixed pair and countability. For every interval $J_h$ of length less than $\epsilon$, the part of $E_h$ with $Y_h(0,n)\in J_h$ maps into $\{Y_h(0,n)\notin J_h\}$. Thus
$$
 \mathbb P(Y_h(0,n)\notin J_h)\geq\tfrac12\mathbb P(E_h)\,.
 \tag{EV4}
$$

**Step 2. Many eligible edges, proved.** The prefix to row $2T$ has expected length at most $C T$ by (B6). Fix an integer $M\geq4C$ so that its length exceeds $MT$ with probability at most $1/4$. There are at most $2^{MT+1}$ paths from zero of length at most $MT$. For a deterministic path reaching row $2T$, consider the first entrance edges into the rows $T,\ldots,2T-1$. If at least $T/2$ of these edges have an endpoint weight above $1-\epsilon$ then at least $T/4$ do so among one parity of heights. The pairs in that parity are disjoint and for a fixed pair the probability is at most $2\epsilon$. A union bound over paths, parities and subsets bounds the probability of any such path by
$$
 2^{MT+1}\cdot 2^{T+1}(2\epsilon)^{T/4}\,.
$$
Choose $0<\epsilon<1/2$ sufficiently small in terms of $M$ to make this at most $1/4$ for every $T\geq1$. With probability at least $1/2$ the actual prefix has at least $T/2$ eligible edges in the indicated range. Hence $\sum_{h=T}^{2T-1}\mathbb P(E_h)\geq T/4$. Apply (EV4). Taking intervals of radius $\epsilon/4$ centered at the mean $n\mu$ gives (EV1) with $c=\epsilon^2/128$.

**Step 3. The variance identity, proved.** In [the proof of (YM3)](mark.md) the two marks at successive heights are
$$
 Y_h(m,n)=F_m^0(W)-F_m^n(\tau^n W),\qquad
 Y_{h+1}(m,n)=F_m^0(W)-F_m^n(W)\,.
$$
They have the same mean. The last terms have identical conditional laws given all rows other than $h$. Expanding squares and using translation invariance therefore gives
$$
 \operatorname{Var}Y_h(m,n)-\operatorname{Var}Y_{h+1}(m,n)=2d_0(h,n)\,.
$$
The finite sum in (YM3) is $\sum_{h<H}(d_m(h,n)-d_0(h,n))$ and its remainder is $\mathbb E[S(0,m)Y_H(m,n)]$. Since $\operatorname{Var}Y_0(m,n)=v(n)$, add the two telescoping identities using $v(m+n)-v(m)=v(n)+2C(m,n)$. The stated error tends to zero by (YM2).

## Proof of Corollary 2

Conditional on (EV3). Average (EV2) with $n=1$ over the heights $T\leq H<2T$. The mean of the error tends to zero for each fixed $m$, and the mean of the variances is at least $c$ by (EV1). Take the limit superior.

## What remains

The sign estimate (EV3) is open and would only give the displayed variance increment bound. For the all-length estimate (B4) the required comparison is
$$
 \lim_{H\to\infty}\sum_{h=0}^{H-1}(d_m(h,n)-d_0(h,n))\geq -A(m+n)^\gamma
 \qquad(m,n\geq1)
$$
with one $\gamma<1/4$. It does not follow from (EV1) and (EV3).
