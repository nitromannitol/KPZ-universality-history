# A power that the predictor covariance must recover

Let the weights be independent uniform random variables on $[0,1]$ and let $t$ denote the smallest maximizer of $f(t)+(t-1/2)^2$ with $f(p)=g(p,1-p)$ for the last-passage shape $g$. Use the fixed-direction Busemann limit $B$ in direction $(t,1-t)$ and the initial-weight convention. Let $\mu_i=\mathbb E B(0,e_i)$. For $i\in\mathbb Z$ and $m\geq1$ let
$$
 I_i=B((i,0),(i+1,0)),\qquad S(i,m)=\sum_{j=i}^{i+m-1}(I_j-\mu_1)\,.
$$
For each integer $T\geq1$, let $\mathcal F_T$ be the sigma field of all weights on rows of height at least $T$ and set
$$
\begin{aligned}
 D_T(i)&=B((i,0),(i,T))-\mathbb E[B((i,0),(i,T))\mid\mathcal F_T],\\
 k_T(j)&=\mathbb E[D_T(0)D_T(j)],\qquad U_T(i)=\mathbb E[I_i-\mu_1\mid\mathcal F_T],\\
 C_T(m,n)&=\mathbb E\left[\sum_{i=0}^{m-1}U_T(i)\sum_{j=m}^{m+n-1}U_T(j)\right],\qquad C(m,n)=\mathbb E[S(0,m)S(m,n)]\,.
\end{aligned}
$$
Write $\ell_z=\log(2z)$ for $z\geq1$. Constants may depend on the law and this direction.

**Theorem 1.** Proved at author level with the recorded bound (O9) in [07](../../main/results/07-variation/proof.md). There is $c>0$ and an unbounded sequence of integer heights $T$ such that
$$
 k_T(0)\geq c(T/\ell_T)^{1/4}\,.
 \tag{RP1}
$$
For every fixed $\epsilon>0$ and every sufficiently large $T$ in this sequence,
$$
 C_T(m,n)\geq C(m,n)+\tfrac12 c(T/\ell_T)^{1/4}
 \qquad \big(\min(m,n)\geq T^{1+\epsilon}\big)\,.
 \tag{RP2}
$$
In particular, if [05, (B4)](../../main/results/05-slab/proof.md) holds for some $0\leq\gamma<1/4$ and finite $A$, then for every $\epsilon>0$ with $(1+\epsilon)\gamma<1/4$ and every fixed $M>1$, along the same sequence,
$$
 C_T(m,n)\geq\tfrac14 c(T/\ell_T)^{1/4}\qquad
 (T^{1+\epsilon}\leq m,n\leq M T^{1+\epsilon})
 \tag{RP3}
$$
for all sufficiently large $T$ depending on $\epsilon,M,A,\gamma$.

The direction, moments, shape upper bound for $g-\mathbb E L$ and concentration are from [01, Theorem 1, Corollary 2 and (M3)](../../main/results/01-moments/proof.md), using Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of the [version 1 preprint](https://arxiv.org/pdf/2611.33433v1) for differentiability. The coalescence input is (O9) of 07, namely the $CT^{-1/4}\log(2T)$ bound for distinct first entrances from neighboring starts in one stationary environment. This has the R31, Theorem 3, (CE16) scope recorded in [the registry](../../inputs/RESULTS.md) and [the delta check](../../inputs/checks/2026-12-06-coalescence-exit-delta-check.md). We use the alternating-extrema comparison (O7) of 07, the additive projection and localization (B1) to (B3) of [05](../../main/results/05-slab/proof.md), and the thin level test of [the sign report, Step 6](../../main/notes/sign/REPORT.md). We give the test here. The bound in (RP1) improves the lower half of (SG1) along a sequence of heights. The comparison (RP2) concerns the cost of the lower rows, with the exact signed representation [in (RW1)](proof.md).

If the slab variance were small at every large height, then averaging the changes in predictions between heights $T$ and $2T$ over a short interval would control their size. The variation estimate of 07 bounds the cost of this averaging. The resulting first-moment estimate for a horizontal sum suffices to confine a path to width $O(T^{3/4}\ell_T^{1/4})$. We compare the same exit from two starting points. This uses one stationary sum for each side of the ray and avoids an estimate of the maximum of the boundary profile.

## Proof

**Step 1. A fixed near-axis sector, proved.** For each $A>0$ there are constants $C_A,D_A$ such that
$$
 \mathbb P\{B(0,ke_1)> D_A k\}\leq C_A k^{-A}\qquad(k\geq1)\,.
 \tag{RP4}
$$
This is also a consequence of [the corner report, (DC12)](../../main/notes/corner/REPORT.md). Here is the near-axis argument, following its Steps 2 to 4. Let $\eta>0$ be as in the vertical bound (M4) of 01 with $m=1/2$. Fix $a\in(0,t)$ sufficiently small that $f(p)\leq1/2+\eta/2$ on $[0,a]$ and $1/2+\eta<(1-a)(1/2+2\eta)$. Fix $J=\lceil 3(A+2)\log_2 n\rceil$ and $n_j=2^j n$ for $0\leq j\leq J$. On the levels $n_j$ to $n_{j+1}$ use the concentrations (M3) simultaneously for all triples $0,x,y$ with $x\leq y$ of levels $n_j,2n_j$. The three passage times differ from their shapes by at most $n_j^{3/4}/4$ outside a set of probability $C e^{-c\sqrt n}$, by the bias bound in (M3), a union over $O(n_j^2)$ triples per level and a sum over $j$. Thus along every recovering path with horizontal fractions $p_j,p_{j+1}$ at those two levels, additivity gives
$$
 2f(p_{j+1})-f(p_j)-f(2p_{j+1}-p_j)\leq n^{-1/4}\,.
 \tag{RP5}
$$
The level is the sum of the two vertex coordinates.

Choose a fixed integer $M>64(3(A+2)+1)$. There are $0<s_1<\cdots<s_M<a$ and $\kappa>0$ with $\delta_s(p)=f(s)+f'(s)(p-s)-f(p)\geq\kappa(p-s)^2$ for all $p\in[0,1]$ and each $s=s_i$. Indeed the near-axis expansion in [01, (M5)](../../main/results/01-moments/proof.md) and concavity give $0<u<v<a$ with $f'(u)>f'(v)$. Choose $2\kappa<f'(u)-f'(v)$. For each $\lambda\in(f'(v)+2\kappa,f'(u))$, a maximum of $f(s)+\kappa s^2-\lambda s$ lies in $(u,v)$ by the signs of the derivative off that interval. Its tangent gives the desired inequality, and distinct parameters give distinct points by differentiability.

For $p<s$ the function $2f(q)-f(p)-f(2q-p)$ is nondecreasing for $q\geq p$ on its admissible domain by concavity. At $q'=s-(s-p)/4$ the difference equals $\delta_s(p)+\delta_s(2q'-p)-2\delta_s(q')$ and is at least $\delta_s(p)/2$ since $\delta_s(q')\leq\delta_s(p)/4$ by convexity. This calculation is needed only if there is an admissible $q\geq q'$, so $q'$ itself is admissible. Consequently, when $s-p_j\geq n^{-1/16}$, (RP5) gives $s-p_{j+1}>(s-p_j)/4$ for large $n$. Let $b$ be a fixed positive number smaller than all spacings between the successive points $s_1/2,s_1,\ldots,s_M$. A path with $p_0\leq s_1/2$ and $p_J\geq s_M$ would cross each interval $[s_i-b,s_i]$. Between the first index reaching $s_i-b$ and the first reaching $s_i$, the distance starts above $b/4$ and must drop below $n^{-1/16}$. This requires at least $(\log_2 n)/64$ steps for large $n$. The intervals of indices have disjoint interiors, so this exceeds $J$ in total.

Thus a recovering path whose fraction on level $n$ is at most $s_1/2$ extends to a point $y$ with $y_1/n_J<s_M$ on level $n_J$, on the concentration event. There $B(0,y)=L(0,y)\leq n_J(1/2+\eta)$ by the last concentration estimate. For $l=\lfloor (1-a)n_J\rfloor$, nonnegativity gives $B(0,le_2)\leq l(1/2+2\eta)$ for large $n$. By (M4) of 01 this costs at most $C n_J^{-1/3}\sqrt{\ell_{n_J}}\leq C_A n^{-A}$. Choose $n=D_A k$ with an integer $D_A>2/s_1$. Unless the low-fraction event occurs, the path passes a vertex $y$ on level $n$ with $y\geq ke_1$. Hence $B(0,ke_1)\leq B(0,y)\leq n$. This proves (RP4), with an enlarged constant at finitely many lengths.

**Step 2. Translation of the upper profile, proved.** For all $T\geq1$ and $T^{1/10}\leq k\leq T$,
$$
 \mathbb E|U_T(0)-U_T(k)|\leq C k T^{-1/4}\ell_T + C T^{-2}\,.
 \tag{RP6}
$$
Use the translated-profile coupling and (O7) to (O8) of 07. In detail, from $M+1$ bottom starts, the total absolute difference of output increments is bounded by the total variation of the upper differences $w_j=B((j,T),(j+k,T))$ over a selected list of upper columns in increasing order. Its expected length is at most $2+2Mp_T$ with $p_T\leq C T^{-1/4}\ell_T$ by (O9) there. Each selected column is charged at most twice. Clip $w_j\geq0$ at $D_A k$ for $A=80$ in (RP4), at cost at most $C k^{1-A/2}$ in expectation per column by Cauchy–Schwarz, the second moment of $I_0$ and the triangle inequality. Through column $M$ charge the excess even at unselected columns. Beyond $M$ the cost is bounded uniformly in $M$ for each fixed $k,T$, since every selected column is at most $M+R$ with $R$ the larger of the two final displacements, and $\sum_{r\geq1}\mathbb P(R\geq r)^{1/2}<\infty$ by (B7) of 05. Divide by $M$, let $M$ grow and use stationarity and the conditional Jensen argument of [07, Step 3](../../main/results/07-variation/proof.md) to get (RP6) for this range.

We need the following averaged form over $1\leq k\leq L$ with $T^{1/6}\leq L\leq T$,
$$
 \frac1L\sum_{k=1}^{L}\mathbb E|U_T(0)-U_T(k)|\leq C L T^{-1/4}\ell_T\,.
 \tag{RP7}
$$
For $k\geq T^{1/10}$ use (RP6), and for $k<T^{1/10}$ apply (O1) at $p=1$. The sum over the latter range divided by $L$ is at most $C L^{-1} T^{1/5-1/4}\ell_T^5$, which is absorbed by the right side of (RP7) since $L^2\geq T^{1/3}$. This proves (RP7).

**Step 3. Change of the predictions, proved.** Assume for now there is $D<\infty$ such that
$$
 k_T(0)\leq D T^{1/4}\ell_T^{-1/4} \qquad(T\geq1)\,.
 \tag{RP8}
$$
Use the integer $L=\lceil T^{3/16}\ell_T^{-9/16}\rceil$ for large $T$, so $T^{1/6}\leq L\leq T$. By the tower property, the $L^1$ norms of $U_{2T}(0)-U_{2T}(k)$ are bounded by those with $T$ in place of $2T$. Therefore replacing $U_T(0)-U_{2T}(0)$ by the average of its translates through $1,\ldots,L$ costs at most $2C L T^{-1/4}\ell_T$ in first norm. This average is the difference between the two conditional means of a centered sum divided by $L$. Its first norm is at most $2\sqrt{k_{2T}(0)}/L$ by [05, Step 5](../../main/results/05-slab/proof.md) and orthogonal projection, since the difference is the projection onto $\mathcal F_T$ of $D_{2T}(1)-D_{2T}(1+L)$. Consequently
$$
 \mathbb E|U_T(0)-U_{2T}(0)|\leq C(D)T^{-1/16}\ell_T^{7/16}\,.
$$
The projection onto the remote-row tail is zero for a centered variable, as follows by approximation in first norm by a function of finitely many independent coordinates. Summing the preceding estimate over dyadic multiples of $T$ gives
$$
 \mathbb E|U_T(0)|\leq C(D)T^{-1/16}\ell_T^{7/16}\,.
$$
Using the residual expression in 05 once more,
$$
 \mathbb E|S(0,N)|\leq 2\sqrt{k_T(0)}+N\mathbb E|U_T(0)|\,.
$$
Choose $T=\lceil N^{16/3}\ell_N^3\rceil$. We conclude that
$$
 \mathbb E|S(0,N)|\leq C(D) N^{2/3}\ell_N^{1/4} \qquad(N\geq1)\,.
 \tag{RP9}
$$

**Step 4. Two starts and the same terminal point, proved.** Let $K_m$ be the first column at height $m$ of the recovering path from the origin and $\rho=t/(1-t)$. Let $L(x,y)$ denote last passage omitting the terminal weight. Take
$$
 N=\lceil C_1 T^{3/4}\ell_T^{1/4}\rceil
$$
for a sufficiently large fixed $C_1$. Under (RP8) we have
$$
 \sup_{(1-t)T/2\leq m\leq 2T}\mathbb P\{|K_m-\rho m|\geq2N\}=o(1)\qquad(T\to\infty)\,.
 \tag{RP10}
$$
To see this, set $\Delta_m(k)=\mu_1 k+\mu_2 m-g(k,m)$. By the global quadratic deficit at $t$,
$$
 \Delta_m(k)\geq(1-t)^2\frac{(k-\rho m)^2}{k+m}\,.
$$
Let $d=|k-\rho m|\geq2N$ and $s=\operatorname{sgn}(k-\rho m)$. The point $z=(k,m)$ is reachable from $sNe_1$. Convexity and $\Delta_m(\rho m)=0$ give
$$
 \Delta_m(k)-\Delta_m(k-sN)\geq\frac{N}{d}\Delta_m(k)\geq c(t) N^2/T\,,
$$
since $k+m\leq 2(1+\rho)T+d$ and $N\leq T$ for large $T$.

![Comparison at the same exit](same-exit.svg)

For an exit to the right of the ray both paths end at $(k,m)$. Moving the start from zero to $(N,0)$ reduces the shape deficit.

On $K_m=k$ we have $B(0,z)=L(0,z)$ and $B(sNe_1,z)\geq L(sNe_1,z)$. For $k\leq 4(1+\rho)T$, with probability tending to one uniformly in $m$, both passage values differ from their shapes by at most a fixed constant times $\sqrt{T\ell_T}$ for all such $k$, by (M3) and a union bound. Choose $C_1$ large enough that twice this error is at most half the displayed gain. For $k>4(1+\rho)T$ the gain is at least $c(t) N$, so the same comparison still holds up to $k\leq C_2 T$ for any fixed $C_2>4(1+\rho)$. For larger $k$ use (B8) of 05 to discard $K_m>C_2 T$ with probability $o(1)$, taking $C_2$ at least twice the constant there.

Thus outside an event of probability $o(1)$, if $|K_m-\rho m|\geq2N$, then
$$
 B(0,sNe_1)-sN\mu_1 \leq L(0,z)-L(sNe_1,z)-sN\mu_1\leq-c(t) N^2/T\,.
$$
The variable on the left is $S(0,N)$ for $s=1$ and $-S(-N,N)$ for $s=-1$. The expectations of their absolute values are at most $C(D)N^{2/3}\ell_N^{1/4}$ by (RP9). Markov's inequality at the threshold $c(t) N^2/T$ costs $O_D(\ell_T^{-1/12})$ by the choice of $N$, proving (RP10).

**Step 5. The thin test, proved.** For an integer $r\in[T,2T]$, write $P_r$ for the vertex at level $r$ of this path. On $|K_m-\rho m|<2N$ with $m=\lfloor(1-t)r\rfloor$, the step number $K_m+m$ of first entrance differs from $r$ by at most $2N+(1-t)^{-1}$, and $|K_m-t(K_m+m)|<2N$. Thus (RP10) gives
$$
 \sup_{T\leq r\leq 2T}\mathbb P\{|(P_r)_1-tr|>5N\}=o(1)\,.
$$
Use the centered test variable
$$
 Z=\sum_{r=T}^{2T-1}\ \sum_{i=0}^r \mathbf1_{\{|i-tr|\leq5N\}}(2\omega_{(i,r-i)}-1)\,.
$$
It has variance at most $C TN$ and is independent of $\mathcal F_{2T}$. With $\phi(u)=u(1-u)$, the single-weight differentiation and integration by parts in [05, (B11)](../../main/results/05-slab/proof.md) give
$$
 \mathbb E[D_{2T}(0) Z]
 =\sum_{r=T}^{2T-1}\mathbb E[\phi(\omega_{P_r})\mathbf1_{\{|(P_r)_1-tr|\leq5N\}}]\,.
$$
Each path segment of $T$ vertices starting at level $T$ has at most half its weights outside $[1/256,255/256]$, simultaneously for all such segments, except on an event of probability at most $(T+1)2^{2T}(1/128)^{T/2}=o(1)$ by a union bound. This count applies to those in the nonnegative quadrant. The expected sum without the tube indicators is therefore at least $T/2048$ for all large $T$. Removing the sites outside the tube costs $o(T)$ since $\phi\leq1/4$. Cauchy–Schwarz gives
$$
 k_{2T}(0)\geq c T/N\geq c'(T/\ell_T)^{1/4}\,.
$$
If (RP8) fails for every $D$, then (RP1) holds on an unbounded sequence. If (RP8) holds for some $D$, the last display gives the result at every sufficiently large even height. This proves (RP1). Now [05, (B2) and (B3)](../../main/results/05-slab/proof.md) and $k_T(m+n)\geq0$ give (RP2). Combining (RP2) with (B4) gives (RP3) since $(1+\epsilon)\gamma<1/4$.

## What remains

Open. The estimate $C(m,n)\geq-A(m+n)^\gamma$ for one $0\leq\gamma<1/4$ and all $m,n\geq1$ is not established. In particular (RP2) concerns a height-dependent difference. Under the desired estimate, the positive compensation in (RP3) would be necessary at these taller slabs.
