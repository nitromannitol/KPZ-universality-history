# A projective criterion on a single antidiagonal

Use the uniform law, the selected $t=t_*$, the cocycle $B$, the centered horizontal sum $S_n$ and $v(n)$ of [REPORT](REPORT.md). Put $\xi=(t,1-t)$, $\mu=\nabla g(\xi)$, $u=e_1-e_2$ and $p_r(i)=(i,r-i)$ for all integers $i,r$. Write
$$
 A_r(i,j)=B(p_r(i),p_r(j))-(j-i)(\mu_1-\mu_2),\qquad
 Z_i=A_0(i,i+1),\qquad v_A(n)=\mathbb E A_0(0,n)^2\,.
$$
Set
$$
 b_n^{A,+}=\|\mathbb E[A_0(0,n)\mid\sigma(Z_i:i<0)]\|_2,\qquad
 b_n^{A,-}=\|\mathbb E[A_0(-n,0)\mid\sigma(Z_i:i\geq0)]\|_2\,.
$$

## Theorem 6. Transfer from a signed profile

Author claim using [01, (M1) to (M3)](../../results/01-moments/proof.md), [04, (P2)](../../results/04-spread/proof.md) and [Peligrad and Utev, Theorem 1.1](../../sources/PU.pdf). In particular the differentiability input to 01 is [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, v1](../../sources/2611.33433v1.pdf).

1. For every $0\leq\beta<2/3$,
$$
 \limsup_{n\to\infty} v_A(n)/n^\beta=+\infty\,.\tag{A1}
$$
2. Suppose for one fixed sign, some $0\leq a<1/2$ and $C<\infty$,
$$
 b_{2^k}^{A,\pm}\leq C\, 2^{ka}\qquad(k\geq0)\,.\tag{A2}
$$
Then $v_A(n)/n$ converges to $\sigma_A^2\in[0,\infty)$, $v(n)/n\longrightarrow (1-t)\sigma_A^2$, and
$$
 n^{-1/2} S_{\lfloor n\cdot\rfloor}\ \Longrightarrow\ \sqrt{1-t}\,\sigma_A W
 \quad\text{in }D[0,1]\,.\tag{A3}
$$
Here $W$ is standard Brownian motion. If $a<1/3$, then $\sigma_A>0$.

The proof of part 1 uses an ordinary point-to-line maximum with the same slope as the stationary profile. An upper bound on antidiagonal variances prices large positive deviations of the terminal profile. This gives a horizontal variance upper bound contradicting 04. The proof of part 2 needs an error small compared with $\sqrt n$ when the profile already has a diffusive upper bound. For this we restrict the ordinary maximizers to two disjoint deterministic tubes. No rate of convergence in law is assumed.

## Proof

**Step 1. Common setup, proved.** All unit increments along $u$ have finite moments of every order by additivity, stationarity and (M1). For $x\in\mathbb Z^2$ let $r=x_1+x_2$, and for $0\leq k\leq n$ put $y_k=x+(k,n-k)$, $k_0=\lfloor tn\rfloor$. Define
$$
 \begin{aligned}
 R_{n,x}(k)&=L(x,y_k)-\mu\cdot(y_k-x),\qquad U_n(x)=\max_{0\leq k\leq n}R_{n,x}(k),\\
 F_{n,x}(k)&=B(y_k,y_{k_0})-\mu\cdot(y_{k_0}-y_k)=A_{r+n}(x_1+k,x_1+k_0),\\
 H_n(x)&=B(x,y_{k_0})-\mu\cdot(y_{k_0}-x)
       =\max_{0\leq k\leq n}\{R_{n,x}(k)+F_{n,x}(k)\}\,.
 \end{aligned}\tag{A4}
$$
The maximum representation follows from domination, additivity and a recovering path. In particular $\mathbb E H_n(x)=0$. We allow $n=0$ with all three functions and maxima zero. Write
$$
 M_d(n,x)=\max_{|k-k_0|\leq d}|A_{r+n}(x_1+k,x_1+k_0)|
$$
for integers $d\geq1$ without restricting $k$ to $[0,n]$. Its law is that of $M_d=\max_{|j|\leq d}|A_0(0,j)|$.

For $n\geq2$ take an event of probability at least $1-Cn^{-12}$ on which
$$
 |L(y,z)-g(z-y)|\leq C_0\sqrt{n\log(2n)}\tag{A5}
$$
for all comparable vertices in the triangle from $x$ to level $r+n$. This follows by (M3) with large $C_0$ and a union bound over at most $(n+1)^4$ pairs. By (M2), for every $j\geq1$ and $0\leq i\leq j$,
$$
 g(i,j-i)-\mu\cdot(i,j-i)\leq -(i-tj)^2/j\,.
$$
For $j=n,i=k_0$ the left side is at least $-C$, by local Lipschitz continuity of the concave shape in the interior. On (A5), $U_n(x)\geq -C-C_0\sqrt{n\log(2n)}$. Any path to the terminal level through $x+(i,j-i)$ has centered weight at most
$$
 -(i-tj)^2/n+2C_0\sqrt{n\log(2n)}\,,
$$
by splitting at the vertex in (A5) and applying the tangent bound to the rest. Consequently, for
$$
 b=b(n)=\left\lceil C_1 n^{3/4}\log^{1/4}(2n)\right\rceil
$$
with fixed sufficiently large $C_1$, all ordinary maximizing paths stay in the tube $|i-tj|\leq b$. Also
$$
 R_{n,x}(k)-U_n(x)\leq-c\,|k-k_0|^2/n\quad \text{if }|k-k_0|\geq b\,.\tag{A6}
$$
Constants can be enlarged at bounded $n$.

On (A5), $H_n(x)-U_n(x)$ is at least $-M_b(n,x)$ by (A6) at the ordinary maximizer. For the upper bound use the profile at the stationary maximizer and (A6) outside the central interval. With $d$ taking the dyadic values $b,2b,4b,\dots$ up to $n$, this gives
$$
 |H_n(x)-U_n(x)|^2
 \leq M_b(n,x)^2+\sum_d M_{2d}(n,x)^2
        \mathbf1_{\{M_{2d}(n,x)\geq c d^2/n\}}\,.
$$
On the complementary event use $|H_n(x)-U_n(x)|\leq M_n(n,x)$ and $\|M_n\|_4\leq Cn$ by the unit moments. Thus for any $p>2$,
$$
 \|H_n(x)-U_n(x)\|_2^2
 \leq Cn^{-4}+\|M_b\|_2^2+C_p\sum_d (d^2/n)^{2-p}\,\mathbb E M_{2d}^p\,.\tag{A7}
$$

**Step 2. Variance from a translate, proved.** Let $\widehat U_n(x)$ be the same ordinary maximum restricted to the tube above. There is a feasible path following $i=\lfloor tj\rfloor$. Since all weights are in $[0,1]$, both maxima are bounded in absolute value by $Cn$, so their difference has norm at most $Cn^{-5}$ by (A5). Let $D=2b+1$. The restricted maxima from $x$ and $x+Du$ are independent with equal law because their tubes are disjoint. By additivity,
$$
 \|H_n(x)-H_n(x+Du)\|_2\leq 2\sqrt{v_A(D)}\,.
$$
Indeed the two translated starts and the two translated anchors are each separated by $Du$. Subtract the means on both antidiagonals. Thus
$$
 \begin{aligned}
 \sqrt{2\operatorname{Var}(\widehat U_n(x))}
 &=\|\widehat U_n(x)-\widehat U_n(x+Du)\|_2\\
 &\leq 2\sqrt{v_A(D)}+2\|H_n(x)-U_n(x)\|_2+Cn^{-5}\,.
 \end{aligned}
$$
Since $H_n(x)$ has mean zero, centering the difference from $\widehat U_n(x)$ only decreases its norm. We obtain
$$
 \|H_n(x)\|_2^2\leq C\left(v_A(D)+\|H_n(x)-U_n(x)\|_2^2+n^{-10}\right)\,.\tag{A8}
$$
All constants are independent of $x$. For integers $0\leq m\leq N$ write $j_m=m+\lfloor t(N-m)\rfloor$. Additivity gives the identity
$$
 S_m=H_N(0)-H_{N-m}(me_1)+A_N(j_0,j_m)\,.\tag{A9}
$$

**Step 3. Antidiagonal variance lower bound, proved.** Suppose contrary to (A1) that $v_A(n)\leq C n^\beta$ for some $0\leq\beta<2/3$. Fix
$$
 7/3<p<\min(3-\beta,5/2)\,.
$$
Then for some $\eta>0$ and every $l\geq1$,
$$
 \mathbb E|A_0(0,l)|^p\leq C l^{1-\eta}\,.
$$
Indeed for $q>p$ use Hölder with $\lambda=(q-p)/(q-2)$ on the second moment to the power $\lambda$ and the $q$th moment to the power $1-\lambda$. Minkowski bounds the latter moment before exponentiation by $C_q l^q$. The resulting exponent $\beta\lambda+q(1-\lambda)$ tends to $\beta+p-2<1$.

Consequently $\mathbb E M_l^p\leq Cl$. To see this, round $l$ up to a power of two $L$. The maximum absolute increment over the $L/h$ aligned dyadic intervals of length $h$ in $[0,L]$ has $p$th moment at most $C L h^{-\eta}$ by summing the individual moments. Each prefix uses at most one interval per dyadic length. Summing the norms is bounded by $C L^{1/p}$, and the same argument applies to prefixes to the left. Equation (A7) gives
$$
 \|H_n(x)-U_n(x)\|_2^2
 \leq C(n^{-4}+b^{2/p}+n^{p-2}\textstyle\sum_d d^{5-2p})
 \leq C'(1+b^{2/p}+n^{3-p})\,.
$$
Here $5-2p>0$. All powers $3/(2p),3-p,3\beta/4,\beta$ are strictly smaller than $2/3$. Choose $\gamma$ strictly between their maximum and $2/3$ to absorb logarithms. Equations (A8) and (A9) with $m=N=n$ yield $v(n)\leq Cn^\gamma$, contradicting (P2). This proves (A1).

**Step 4. Consequences of the predictor hypothesis, proved under (A2).** The signed process $Z_i$ is an ergodic stationary factor of the product weights under shifts by $u$ and also under shifts by $-u$. In the selected orientation let $Y_i=Z_i$ or $Z_{-1-i}$, $\mathcal G_j=\sigma(Y_i:i<j)$, and $Y(j,l)=\sum_{i=j}^{j+l-1}Y_i$. As in [REPORT, Proposition 1, Steps 1 and 3](REPORT.md), the dyadic hypothesis gives $\|\mathbb E[Y(0,n)\mid\mathcal G_0]\|_2\leq C_{a'} n^{a'}$ for every $a<a'<1/2$. The summability criterion of Peligrad and Utev gives $v_A(n)/n\to\sigma_A^2$ and the Brownian functional limit in the forward orientation with this possibly zero variance. If $a<1/3$, choose $a'<1/3$. The standard deviation comparison (J2) applies to $Y$, so $\sigma_A=0$ would imply $v_A(n)\leq C n^{2a'}$, contradicting (A1).

We need a maximal bound in a moment higher than two. Fix $a<a'<1/2$. By interpolation with $\|Y(0,n)\|_4\leq C n$ there are $2<p<8/3$ and $a''<1/2$ such that
$$
 \|\mathbb E[Y(0,n)\mid\mathcal G_0]\|_p\leq C n^{a''}\,.
$$
Indeed the exponent tends to $a'$ as $p$ decreases to two. Put $C_{k,j}=\mathbb E[Y(j2^k,2^k)\mid\mathcal G_{j2^k}]$. By stationarity $\|C_{k,j}\|_p\leq C 2^{ka''}$. For each $k$ the variables
$$
 D_{k,j}=C_{k,2j}+C_{k,2j+1}-C_{k+1,j}
$$
have zero conditional expectation given $\mathcal G_{j2^{k+1}}$ by the tower property and are measurable in $\mathcal G_{(j+1)2^{k+1}}$. They have $p$-norms at most $C'2^{ka''}$. Also $Y_j-C_{0,j}$ are martingale differences with bounded $p$-norms.

For any finite martingale difference sequence $(D_i)$,
$$
 \Big\|\sum_i D_i\Big\|_p^2\leq (p-1)\sum_i\|D_i\|_p^2\,.
$$
For completeness, if $M$ is the previous sum then the derivative at zero of $s\mapsto\|M+sD_i\|_p^2$ vanishes by conditioning. Its second derivative is at most $2(p-1)\|D_i\|_p^2$ by differentiating the $p$th moment, dropping the nonpositive term and using Hölder. If $M$ is nonzero in $L^p$, the norm cannot vanish for any $s$ by conditioning. For $M=0$ the assertion follows directly. Integrating on $[0,1]$ and iterating proves the inequality.

The sum $Y(0,2^m)$ telescopes into the sum of $Y_j-C_{0,j}$, the sums of $D_{k,j}$ over $0\leq j<2^{m-k-1}$ at $0\leq k<m$, and $C_{m,0}$. The martingale inequality bounds its $p$-norm by
$$
 C\left(2^{m/2}+\sum_{k=0}^{m-1}2^{(m-k-1)/2}2^{ka''}+2^{ma''}\right)\leq C'2^{m/2}\,.
$$
Binary decomposition gives $\|A_0(0,n)\|_p\leq C\sqrt n$ in either orientation. As in Step 3, the maximum over aligned intervals of length $h$ now has norm bounded by $C(L/h)^{1/p}\sqrt h$. Since $1/2-1/p>0$, dyadic summation gives
$$
 \|M_l\|_p\leq C\sqrt l\,.\tag{A10}
$$

**Step 5. Characteristic error and horizontal convergence, proved under (A2).** With this $p$, (A7) and (A10) give
$$
 \|H_n(x)-U_n(x)\|_2^2
 \leq C(n^{-4}+b+n^{p-2}\textstyle\sum_d d^{4-3p/2})
 \leq C'(1+b+n^{2-p/2})\,.
$$
The dyadic exponent is positive. Since $D=2b+1=o(n)$ and $v_A(D)=O(D)$, (A8) implies $\|H_n(x)\|_2=o(\sqrt n)$. We also have $\|H_n(x)\|_p\leq C\sqrt n$. In fact $|H_n(x)-U_n(x)|\leq M_n(n,x)$, so this difference has $p$-norm at most $C\sqrt n$ and $|\mathbb E U_n(x)|\leq C\sqrt n$. Changing all weights on one of the $n$ independent levels changes $U_n(x)$ by at most one. Bounded differences as in (M3) and integration of the tail give $\|U_n(x)-\mathbb E U_n(x)\|_p\leq C_p\sqrt n$.

For $m=N$ in (A9) we obtain $v(N)/N\to(1-t)\sigma_A^2$ by comparing the $L^2$ norms, since $(j_N-j_0)/N\to1-t$. Also $\|S_m\|_p\leq C\sqrt m$ by taking $N=m$. For any finite list of times $s\in[0,1]$, take $m=\lfloor Ns\rfloor$ in (A9) with a common terminal level $N$. After division by $\sqrt N$ the two $H$ terms tend to zero in $L^2$. The process of antidiagonal sums based at $j_0$ has the law of the signed process of Step 4 by stationarity. Since $(j_m-j_0)/N=(1-t)s+O(1/N)$, its finite-dimensional limit is Brownian motion run at time $(1-t)s$ and scaled by $\sigma_A$.

For tightness use polygonal interpolation of $S_m/\sqrt N$ at the mesh $m/N$. By stationarity and the block $p$-norm bound, the increments at times $s<s'$ have $p$-norm at most $C|s'-s|^{1/2}$. For a partial mesh interval this follows by linearity, and for general times use the two partial intervals and the whole mesh block. The moment criterion for tightness in $C[0,1]$ applies because $p/2>1$. The step functions differ from the interpolations by $o_{\mathbb P}(1)$ in uniform norm by the second moment argument in REPORT, Proposition 1. This proves (A3). $\square$

## What remains

Theorem 6 changes which filtration would suffice for the functional limit. The signed antidiagonal profile admits a simultaneous update with fresh i.i.d. uniforms on all sites. The missing input is still (A2), or a substitute of comparable strength. No deduction of (J1) from (A2) has been made.
