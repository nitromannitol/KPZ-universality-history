# Equal-length adjacent covariance

Let $v(n)=\mathbb E S_n^2$ for the first $n$ terms of a centered stationary square-integrable sequence, with $v(0)=0$. The all-length bound in [R38, (QH6)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization/REPORT.md) is stronger than its equal-length restriction. R38 has no independent verdict. We use only elementary arguments.

**Lemma 1.** Proved at author level. Let $0<\delta\leq1$ and $C<\infty$. If
$$
|v(2n)-2v(n)|\leq C n^{1-\delta}\qquad(n\geq1)\,,
$$
then some continuous function $F$ of period one satisfies
$$
|v(n)-nF(\log_2 n)|\leq \frac{C}{2(1-2^{-\delta})} n^{1-\delta}\qquad(n\geq1)\,.
\tag{EL1}
$$
Either $F=0$ or $\min F>0$. If also $v(3n)-3v(n)\leq o(n)$, or if $v(3n)-3v(n)\geq -o(n)$, then $F$ is constant and the corresponding all-length bound holds with the same exponent. For the uniform model at $t_*$, the equal-length condition with $\delta>1/3$ already gives $\inf_{n\geq1}v(n)/n>0$, subject to the author result [04-spread, (P2)](../../results/04-spread/proof.md).

Proof. Dyadic summation gives $v(2^j)\leq C'2^j$. The binary decomposition and triangle inequality give $v(n)\leq C'' n$. On positive dyadic rationals $x$ define
$$
L(x)=\lim_{j\to\infty}2^{-j}v(2^j x)\,.
$$
Existence follows by summability of the errors, which gives the right side of (EL1) at integer $x=n$. By stationarity $|\sqrt{L(x)}-\sqrt{L(y)}|\leq\sqrt{L(|x-y|)}\leq C'''\sqrt{|x-y|}$, with $L(0)=0$. Hence $L$ extends continuously and $L(2x)=2L(x)$ gives (EL1) for $F(u)=2^{-u}L(2^u)$. A positive zero of $L$ would be a period on the positive axis by the same inequality, and all of its dyadic fractions would be periods, proving $L=0$. A one-sided hypothesis at the multiplier three gives $L(3x)\leq3L(x)$ or the opposite inequality, first on the dyadic rationals and then everywhere. The continuous difference $F(u+\log_2 3)-F(u)$ has one sign and integral zero over a period. Hence it vanishes and the irrationality of $\log_2 3$ gives constancy. The all-length defect is now bounded by the sum of three errors in (EL1). Finally (P2) excludes $F=0$ if $1-\delta<2/3$, and $v(n)\geq 1/12$ at each fixed $n$ by the independent first weight in the selected model.

**Example 2.** Proved at author level. Bounded, nonnegative horizontal variables measurable in the forward weight quadrant, with independent uniform contributions at their starting sites and recovery at individual corners, can satisfy the equal-length condition with $\delta=1$ and have $v(n)/n$ nonconvergent. This example has no asserted cocycle additivity or queue invariance.

Proof. Take independent standard Gaussian variables $Z_{i,j}$ for $i\in\mathbb Z$, $j\geq0$, obtained by the normal quantile from the independent uniform weight at $(i+1,j+1)$. For $r=2^j$ put
$$
H_i^j=\sin\Big(r^{-1/2}\sum_{q=0}^{r-1}Z_{i+q,j}\Big),\qquad X_i=\sum_{j\geq0} r^{-1/2}(H_i^j-H_{i+2r}^j)\,.
$$
The sum is absolutely bounded. The covariance of the $j$th summand at distance $k$ equals $r^{-1}K(k/r)$ with
$$
g(x)=e^{-1}\sinh((1-|x|)^+),\qquad K(x)=2g(x)-g(x-2)-g(x+2)\,.
$$
Indeed the normal arguments have correlation $(1-|k|/r)^+$ and the sine product is half the difference of the cosines of their difference and sum. For this summand write $v_j(n)$ for its block variance. Then $v_j$ is constant for $n\geq3r$, since the covariance sums to zero and vanishes past $3r$. For $n\leq3r$, grouping the indices into consecutive pairs gives
$$
v_{j+1}(2n)-2v_j(n)=\frac{1}{2r}\sum_{a,b=0}^{n-1}
\left(K\left(\frac{a-b+1/2}{r}\right)+K\left(\frac{a-b-1/2}{r}\right)-2K\left(\frac{a-b}{r}\right)\right)\,.
$$
The bracket is $O(r^{-2})$ by bounded second derivatives except for the at most $7n$ pairs with $(a-b)/r$ an integer in $[-3,3]$. There it is $O(r^{-1})$ by Lipschitz continuity. Thus the difference is $O(1/r)$ for all $n$, using constancy for $n\geq3r$. Summing over $j$ and including the bounded $v_0(2n)$ proves the equal-length condition with bounded error.

For $n=2^a\geq4$ and $n\leq k\leq2n$, the covariance of $X$ at distance $k$ is $n^{-1}Q(k/n)$ with
$$
Q(x)=\sum_{b=-1}^\infty 2^{-b}K(2^{-b}x)\,.
$$
This function is continuous on $[1,2]$ by uniform convergence, and
$$
Q(1)=-2g(0)+2\sum_{b\geq1} 2^{-b}g(2^{-b})<0\,.
$$
For a sufficiently small fixed $\eta>0$, the covariance of sums on $[0,l)$ and $[n+l,n+2l)$ with $l=\lfloor\eta n\rfloor$ is therefore at most $-c n$. A finite variance ratio limit would give $o(n)$ for this covariance by expressing it as half the variance difference $v(n+2l)+v(n)-2v(n+l)$. An infinite limit is excluded by Lemma 1.

Finally take independent fair bits $B_i=\mathbf1_{\{\omega_{(i,1)}^*\leq1/2\}}$ from an independent layer of uniforms in the forward quadrants. To realize all uniforms on the original plane, use $(i+1,2j+2)$ for the Gaussian array above and $(i,1)$ for these bits. For constants $b_1,b_2>0$ and sufficiently small $\epsilon>0$, put
$$
I_i=\omega_{(i,0)}+B_i(b_1+\epsilon X_i),\qquad J_i=\omega_{(i,0)}+(1-B_i)b_2\,.
$$
Then $\min(I_i,J_i)=\omega_{(i,0)}$ and the off-diagonal covariances of $I$ are exactly $\epsilon^2/4$ times those of $X$. Only a linear term is added to the rescaled variances, preserving both conclusions.
