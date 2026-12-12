# Variances at the exponent two thirds

Use $t=t_*$ and the notation of [Theorem 6](antidiagonal.md). In particular $v_A(n)=\mathbb E A_0(0,n)^2$ is the variance of the centered signed antidiagonal sum, and $v(n)$ is the horizontal variance. Set
$$
 L_A(n)=1+\max_{1\leq j\leq n}v_A(j)/j^{2/3},\qquad
 L_H(n)=1+\max_{1\leq j\leq n}v(j)/j^{2/3}\,.
$$
Write $L_V(n)$ for the analogous vertical quantity. In this note $H_n(x)$ is the centered stationary increment from $x$ to $x+(\lfloor tn\rfloor,n-\lfloor tn\rfloor)$.

## Theorem 14. A comparison at the running variance scale

Author claim using [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md), [09, (L1)](../../results/09-labels/proof.md) and [10, (CR2)](../../results/10-endpoint/critical.md). In the selected uniform model,
$$
 \begin{aligned}
 \mathbb E H_n(0)^2 &=o(n^{2/3}L_A(n)),\\
 v(n)&=v_A(\lceil(1-t)n\rceil)+o(n^{2/3}L_A(n)),\\
 \operatorname{Var} B(0,ne_2)&=v_A(\lfloor tn\rfloor)+o(n^{2/3}L_A(n))\,.
 \end{aligned}\tag{E1}
$$
Moreover,
$$
 \begin{aligned}
 \limsup_{n\to\infty} v_A(n)/n^{2/3}&=\infty\,,\\
 L_H(n)&\sim (1-t)^{2/3}L_A(\lceil(1-t)n\rceil)\,,\\
 L_V(n)&\sim t^{2/3}L_A(\lfloor tn\rfloor)\,.
 \end{aligned}\tag{E2}
$$
The estimate (E1) does not use (CR2). The comparison is on the running scale, so (E1) asserts no relative error at lengths with variance much smaller than that scale.

**Step 1. A maximal estimate, proved.** Write $M_d=\max_{|j|\leq d}|A_0(0,j)|$ as in Theorem 6. We claim for $n\geq1$, $1\leq d\leq 2n$ and $x\geq1$ that
$$
 \mathbb P(M_d>x)\leq C d L_A(n)x^{-7/3}\,.\tag{E3}
$$
By stationarity and additivity the second moment of any signed sum of length $h\leq4n$ is at most $C L_A(n)h^{2/3}$, splitting into at most four pieces of length at most $n$ if needed. The sums also have every finite norm bounded by $C_b h$ by (M1). For every fixed $\delta>0$ and $B>0$,
$$
 \mathbb P\{|A_0(0,h)|\geq\delta h\}\leq C_{\delta,B} h^{-B}\qquad(h\geq1)\,.\tag{E4}
$$
Indeed the sum is the difference of a centered horizontal and a translated centered vertical sum, both of length $h$, by completing the path to $(h,0)$. Apply 09, (L1).

Round $d$ up to a power of two $D<2d$ and use dyadic intervals aligned on $[0,D]$ and on $[-D,0]$. Fix $0<\gamma<1/6$. For each dyadic length $h\leq D$ put
$$
 \lambda_h=c_0 x\min\{(h/x)^\gamma,(h/x)^{-\gamma}\}
$$
where $c_0>0$ is small enough that $\sum_h\lambda_h\leq x$. Each prefix to either side uses at most one interval per length, so exceeding $x$ implies an increment exceeding its threshold. For $h\geq x$, the union bound and the second moments cost at most
$$
 C d L_A(n) x^{-7/3}\sum_{h\geq x}(h/x)^{2\gamma-1/3}
 \leq C' d L_A(n) x^{-7/3}
$$
with the sum restricted to dyadic $h$. For $h<x$, $\lambda_h\geq c_0 h$, and a single interval costs at most
$$
 C h^{-4}(h/x)^4\,.
$$
To see this, take the geometric mean of the bounds (E4) with $B=8$ and Markov using a moment of order $b\geq8/(1-\gamma)$ at threshold $\lambda_h$. Thus all these shorter lengths together cost at most $C d x^{-4}\sum_{h<x} h^{-1}\leq C' d x^{-4}$ on the dyadic scales. This proves (E3). Integration, allowing a change of constant for a weak threshold, now gives
$$
 \mathbb E M_d^2\leq C(dL_A(n))^{6/7},\qquad
 \mathbb E[M_d^2\mathbf1_{\{M_d\geq x\}}]\leq C d L_A(n)x^{-1/3}
 \quad(x\geq1)\,.\tag{E5}
$$

**Step 2. The centered characteristic error, proved.** Use the antidiagonal ordinary maximum $U_n(x)$ and the deterministic tube of [Theorem 6, Steps 1 and 2](antidiagonal.md). The radius is $b=\lceil C_1 n^{3/4}\log^{1/4}(2n)\rceil$. Retaining the indicators in the proof of (A7), for all sufficiently large $n$,
$$
 \|H_n(0)-U_n(0)\|_2^2
 \leq C n^{-4}+\mathbb E M_b^2
 +\sum_{d=b,2b,4b,\dots\leq n}\mathbb E[M_{2d}^2\mathbf1_{\{M_{2d}\geq c d^2/n\}}]\,.\tag{E6}
$$
The central contribution is at most $C(bL_A(n))^{6/7}=o(n^{2/3} L_A(n))$, since $(3/4)(6/7)=9/14<2/3$ and $L_A(n)\geq1$. For any fixed $0<\epsilon<1$ the terms with $d<\epsilon n$ have sum at most
$$
 C n^{1/3} L_A(n)\sum_{d<\epsilon n} d^{1/3}
 \leq C'\epsilon^{1/3} n^{2/3} L_A(n)
$$
by (E5), with constants independent of $\epsilon$.

For the remaining annuli we have for every $\eta>0$ and $B>0$,
$$
 \mathbb P\{M_{2n}>\eta n\}\leq C_{\eta,B} n^{-B}\,.\tag{E7}
$$
Indeed take a union over $|j|\leq2n$. For $|j|\geq\sqrt n$ apply (E4) with fixed fraction $\eta/2$ and large power. For smaller $|j|$ use the individual norm bound $C_b |j|$ with large $b$. This gives (E7). Since $\|M_{2n}\|_4\leq C n$ by the unit moments and the triangle inequality, all the annuli $d\geq\epsilon n$ together are negligible by (E7) with threshold $c\epsilon^2 n/2$ and Cauchy–Schwarz. Letting $\epsilon\downarrow0$ in (E6) gives
$$
 \|H_n(0)-U_n(0)\|_2^2=o(n^{2/3}L_A(n))\,.
$$
The comparison to two disjoint ordinary tubes in (A8) now gives the first line of (E1) because $v_A(2b+1)\leq L_A(n)(2b+1)^{2/3}$ for large $n$.

**Step 3. Line sums, proved.** For $m\leq N$ the exact identity (A9) and its vertical analogue give, for $j_0=\lfloor tN\rfloor$,
$$
 \begin{aligned}
 S_m &= H_N(0)-H_{N-m}(me_1)+A_N(j_0,m+\lfloor t(N-m)\rfloor),\\
 B(0,me_2)-\mu_2m &= H_N(0)-H_{N-m}(me_2)+A_N(j_0,\lfloor t(N-m)\rfloor)\,.
 \end{aligned}\tag{E8}
$$
The two characteristic terms on either line have norms $o(N^{1/3}\sqrt{L_A(N)})$ uniformly in the choice of one deterministic $m$, by monotonicity of the running maximum, stationarity and the first line of (E1). This does not estimate the norm of a maximum over $m$. The antidiagonal terms have norm $O(N^{1/3}\sqrt{L_A(N)})$. Taking $m=N=n$ and comparing second moments proves (E1). In particular (CR2) forces $L_A(n)\to\infty$, proving the first part of (E2).

**Step 4. Running maxima, proved.** For $0<c<1$ fixed and $j_c(h)=\lceil ch\rceil$ or $\lfloor ch\rfloor$, we have $L_A(n)\leq C_c L_A(j_c(n))$ for large $n$ by splitting every block into at most $2/c+1$ pieces of length at most $j_c(n)$ and using Minkowski. The map $h\mapsto j_c(h)$ visits every positive integer through $j_c(n)$. Applying the appropriate comparison in (E1) at all $h\leq n$, dividing by $h^{2/3}$ and replacing $L_A(h)$ by its upper bound $C_c L_A(j_c(n))$, the supremum of the errors is $o(L_A(j_c(n)))$. For this last step, first take the times above any large fixed threshold and then absorb the bounded initial errors using divergence of $L_A$. Since $(j_c(h)/h)^{2/3}\to c^{2/3}$, the replacing factor costs the same type of error, with the terms at $j_c(h)=0$ interpreted as zero. Taking maxima proves the last two lines of (E2). $\square$

## Corollary 15. The projective endpoint

Proved conditionally on the specified predictor bound, using the author claims cited above. In [REPORT, Proposition 1](REPORT.md) or [Theorem 6, part 2](antidiagonal.md), the exponent $a=1/3$ is also sufficient for a Brownian functional limit with strictly positive variance. Indeed binary subadditivity gives $b_n\leq C'n^{1/3}$ at all lengths from the dyadic hypothesis without any exponent loss. If the limiting variance were zero then the comparison (J2), starting at any $n$ and doubling, would give the variance upper bound $Cn^{2/3}$ at every length of the assumed line. This contradicts (CR2) for the horizontal line and (E2) for the antidiagonal. The same inclusive endpoint applies to [Proposition 11](frequency.md).
