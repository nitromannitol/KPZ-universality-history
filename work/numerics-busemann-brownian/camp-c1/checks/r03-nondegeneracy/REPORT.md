# A one-sided estimate on a single dyadic sequence

Let $S_n$ be the sum of the first $n$ variables of a centered weakly stationary square-integrable sequence, let $v(n)=\mathbb E S_n^2$ for $n\geq0$ and set
$$
d_j=2^{-j}v(2^j),\qquad c_j=\mathbb E[S_{2^j}(S_{2^{j+1}}-S_{2^j})]\qquad(j\geq0)\,.
$$
Every proof here has author status pending the coordinator's check and independent review.

The strongest current result is [the endpoint theorem, (EN2)–(EN3)](endpoint.md). For the uniform model at $t_*$, it gives $\limsup_n v(n)/n^{2/3}>0$ and gives a matching lower bound at every length if $v(n)\leq C_0 n^{2/3}$ at every length. The [work log](log.md) records the check of the inputs.

**Theorem 1.** Proved at author level. Suppose $A\geq0$ and $0\leq\gamma<1$ satisfy
$$
 c_j\geq-A2^{(j+1)\gamma}\qquad(j\geq0)\,.
\tag{ND1}
$$
Define $K=2^\gamma A/(1-2^{\gamma-1})$. Then $d_j$ has a limit $d\in[0,\infty]$, and
$$
 d=\sup_{j\geq0}\{d_j-K2^{-j(1-\gamma)}\}\,.
\tag{ND2}
$$
The following statements hold.

1. If $d=0$ and $0<\gamma<1$, then $v(n)\leq K n^\gamma/(1-2^{-\gamma/2})^2$ for every positive integer $n$. If $d=\gamma=0$, then $v(n)\leq K(1+\log_2 n)^2$ for every such $n$.
2. If $0<d<\infty$, then
$$
 \frac d{256}\leq\liminf_{n\to\infty}\frac{v(n)}n\leq d\leq\limsup_{n\to\infty}\frac{v(n)}n\leq(1-2^{-1/2})^{-2}d\,.
\tag{ND3}
$$
3. If $d=\infty$, then $v(n)/n\to\infty$. In either case $d>0$, one has $\inf_{n\geq1}v(n)/n>0$.

**Corollary 2.** Conditional on (ND1). Let the vertex weights be i.i.d. uniform on $[0,1]$, the passage values $L(x,y)$ omit the last vertex and $g$ be their shape. Let $t_*$ be the smallest maximizer on $[0,1]$ of $g(t,1-t)+(t-1/2)^2$. In direction $(t_*,1-t_*)$ put $B(x,y)=\lim_z[L(x,z)-L(y,z)]$ and $S_n=B(0,ne_1)-n\mathbb E B(0,e_1)$. If (ND1) holds for some $A<\infty$ and $0\leq\gamma<2/3$, or if $\max(0,-c_j)=o(2^{2j/3})$, then $\inf_{n\geq1}v(n)/n>0$.

The dyadic iteration is from [R37, Theorem 1, Step 1](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md), which has [partial review](../../inputs/checks/2026-12-07-homogenization-lower-referee.md). That report uses all adjacent lengths in passing to general $n$. Compare [the two-sided equal-length result](../diffusivity/equal.md), which assumes an absolute defect bound at every integer. The change here is to write a larger dyadic length as a bounded number of copies of $n$ plus a shorter remainder. The upper bound on the remainder follows by reading the lower dyadic inequality backwards. No upper covariance estimate is required. The lower bound used in the corollary is [04, Theorem 1, (P2)](../../results/04-spread/proof.md).

## Proof of Theorem 1

**Step 1. Dyadic lengths, proved.** Set $b=2^{\gamma-1}\in(0,1)$. By stationarity,
$$
 d_{j+1}=d_j+2^{-j}c_j\geq d_j-K(1-b)b^j\,.
$$
Thus $d_j-Kb^j$ is nondecreasing, giving (ND2) since $Kb^j\to0$. For $j\leq J$ we also get $d_j\leq d_J+Kb^j$.

**Step 2. A remainder bound, proved.** Let $0\leq r\leq n\leq 2^J$. Put $C=(1-2^{-1/2})^{-1}<4$ and set
$$
 E_n=\sqrt K\begin{cases}
 n^{\gamma/2}/(1-2^{-\gamma/2})&\text{if }\gamma>0,\\
 1+\log_2 n&\text{if }\gamma=0\,.
 \end{cases}
$$
Decompose $r$ in binary and use stationarity and the triangle inequality for the $L^2$ norms of the corresponding blocks. With $n\geq1$ this gives
$$
 \sqrt{v(r)}
 \leq\sum_{0\leq j\leq\log_2 n}2^{j/2}\sqrt{d_j}
 \leq C\sqrt{n d_J}+E_n\,.
\tag{ND4}
$$
If $d<\infty$, pass to $J\to\infty$ with $r=n$ fixed. Since $E_n=o(\sqrt n)$ this proves the upper bound in (ND3), and the case $d=0$ gives part 1.

**Step 3. From a larger dyadic length to $n$, proved.** Assume $d>0$. For each integer $n\geq1$, choose $J$ with $32n\leq 2^J<64n$, and put $s=2^J/n$. Write $2^J=q n+r$ where $0\leq r<n$. Again by stationarity and the triangle inequality, (ND4) gives
$$
 \sqrt{sn d_J}\leq q\sqrt{v(n)}+C\sqrt{n d_J}+E_n\,.
$$
Since $q\leq s$, we obtain
$$
 \sqrt{v(n)/n}\geq \frac{\sqrt s-C}{s}\sqrt{d_J}-\frac{E_n}{s\sqrt n}\,.
$$
The function $(\sqrt s-C)/s$ on $[32,64]$ has its minimum at an endpoint, and the endpoint values are $(3\sqrt2-2)/32>1/16$ and $(6-\sqrt2)/64>1/16$. This proves the lower bound in (ND3), as well as divergence when $d=\infty$. The middle inequalities in (ND3) follow by taking the dyadic subsequence. A finite length $l\geq1$ with $v(l)=0$ would give $v(kl)=0$ for every integer $k\geq1$ by the triangle inequality, contradicting the positive lower limit. Thus the infimum over all lengths is positive.

## Proof of Corollary 2

**Proved under (ND1) at author level.** Existence, stationarity, moments and the contact coefficient one at this interior direction follow from [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md), using [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf) for differentiability. This direction lies outside every closed flat edge. Uniform weights are bounded with sixth moment $1/7$ and top mass zero. By [04, (P2)](../../results/04-spread/proof.md) one has $\limsup_n v(n)/n^\beta=\infty$ whenever $\gamma<\beta<2/3$. This excludes part 1 of Theorem 1 under (ND1) for $\gamma<2/3$.

In the little-oh case apply Theorem 1 with $\gamma=2/3$ and a sufficiently large finite $A$. If $d=0$, then telescoping the dyadic inequality gives
$$
 d_j\leq\sum_{i\geq j}2^{-i}\max(0,-c_i)=o(2^{-j/3})\,.
$$
Hence $\sqrt{v(2^j)}=o(2^{j/3})$. Summing the dyadic bounds in a binary expansion, first above a fixed threshold and then adding the fixed finite cost below it, gives $v(n)=o(n^{2/3})$. This contradicts [the endpoint theorem, (EN2)](endpoint.md).

## What remains

The estimate (ND1) for $\gamma<2/3$ is open. The exact [target (B4)](../../results/05-slab/proof.md) requires all positive lengths and some $0\leq\gamma<1/4$. Neither convergence of $v(n)/n$ to a finite positive constant nor a functional limit follows here. At the level of stationary sequences, [the example for equal lengths](../diffusivity/equal.md) already precludes inferring convergence from an absolute equal-length defect of order one.
