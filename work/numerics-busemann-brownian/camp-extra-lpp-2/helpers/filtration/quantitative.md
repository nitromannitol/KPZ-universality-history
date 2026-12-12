# Conditional prediction of Lipschitz functionals of a profile

Let the law, direction and cocycle be those of [01, Corollary 2](../../main/results/01-moments/proof.md). Use the estimate [07, Theorem 2, (O5)](../../main/results/07-variation/proof.md) and its recorded R31 input (O9), as well as the fixed-cone estimate [(DC12)](../../main/notes/corner/REPORT.md). The constants below are uniform in interval positions. Write
$$
 X_j=B(je_2,(j+1)e_2)-\mu_2,\qquad
 V_k^u=\sum_{j=u}^{u+k-1}X_j,\qquad V_0^u=0.
$$
At row $u$ put
$$
 \mathcal H_u=\sigma\big(B((i,u),(i+1,u)):i\geq0\big),\qquad
 \mathcal G_u=\mathcal H_u\vee\sigma(\omega_{x,y}:y<u).
$$
These $\mathcal G_u$ form an increasing filtration. The horizontal ray one row lower is computed from the ray at $u$ and the independent row below by the first-entrance formula in [the forward comparison, Step 1](forward.md) with axes interchanged. The same formula gives $X_{u-1}\in\mathcal G_u$. By independence the norm
$$
 \|\mathbb E[V_k^u\mid\mathcal G_u]\|_2
 =\|\mathbb E[V_k^u\mid\mathcal H_u]\|_2=:d_k
$$
is the corner predictor of [the critical comparison](critical.md).

**Theorem 1.** Assume $d_k\leq C k^{1/3}$ for each $k\geq1$. Then with $\zeta=1/204800$, for every $N\geq1$, every integer $u$ and every deterministic function $F$ on $\mathbb R^{N+1}$ that is $1$-Lipschitz for the maximum norm,
$$
 \left\|
 \mathbb E[F((V_k^u)_{k=0}^N)\mid\mathcal G_u]
 -\mathbb E F((V_k^u)_{k=0}^N)
 \right\|_2\leq C' N^{1/2-\zeta}.
 \tag{FQ1}
$$
The constant is independent of $F$. The proof uses only a short-block approximation by martingale differences, a coupling at one increment, and a scalar Gaussian comparison proved below. No positive lower bound on a variance is needed.

## 1. Approximation by a finite square

By [the critical comparison, (FC1)](critical.md),
$$
 \left\|\max_{0\leq k\leq l}|V_k^u|\right\|_{8/3}\leq C\sqrt l.
 \tag{FQ2}
$$
We can therefore apply the coordinate transpose of (O5) with its parameter $\beta=3/2$, since $(1-t_*,t_*)$ satisfies the same quadratic contact and the recorded (O9) applies at this deterministic differentiability direction. In two fields sharing all columns strictly less than $T$ with the other columns independent,
$$
 \mathbb E |X_j-X_j'|\leq C(T^{-1/4}\log(2T))^{1/4}\leq C T^{-1/20}.
$$
Here $X_j'$ is the same increment in the second field. We may further replace the shared weights outside the rectangle
$$
 [0,T-1]\times[j,j+L-1],\qquad T=\lfloor c L\rfloor,
$$
using independent ones, at cost $O_D(L^{-D})$ in first norm for any $D>0$, when $c>0$ is a sufficiently small fixed constant and $L$ is large. In fact for both fields before and after this further replacement the maximizing paths from $(0,j)$ and $(0,j+1)$ reach column $T$ below row $j+L$ except on such an exceptional event. This follows from (DC12) at level $\lfloor L/2\rfloor$ translated to the two starts by taking $c<t_*/4$. On the good event restrict both first-entrance maxima to this row range. Their values use only the rectangle and the unchanged eastern boundary profile, so the two versions of $X_j'$ agree. On the exceptional event use Cauchy–Schwarz and the moments in 01. With $\widetilde X_j$ denoting the final copy and $\alpha=1/160$ this yields
$$
 \|X_j-\widetilde X_j\|_4
 \leq\|X_j-\widetilde X_j\|_1^{1/7}\|X_j-\widetilde X_j\|_8^{6/7}
 \leq C L^{-\alpha}.
 \tag{FQ3}
$$
This also holds at bounded $L$ using a fully independent copy.

For fixed $u,r$ put $S_i=V_r^{u+ir}$. For $i<h$ with $h-i\geq2$ use (FQ3) at $L=\lfloor(h-i)r/2\rfloor$ separately on the $r$ increments in $S_i$, with independent exterior fields independent of the original one. The resulting sum $\widetilde S_i$ is independent of $S_h$, because all shared weights are strictly below row $u+hr$ while $S_h$ uses only weights from that row up. By Hölder, (FQ3), and $\|S_i\|_4+\|\widetilde S_i\|_4\leq Cr$,
$$
 |\operatorname{Cov}(S_i^2,S_h^2)|
 \leq \|S_i^2-\widetilde S_i^2\|_2\|S_h^2-\mathbb E S_h^2\|_2
 \leq C r^4(1+|h-i|)^{-\alpha}.
$$
The crude fourth-moment bound covers $|h-i|\leq1$. Summing the covariance estimate gives
$$
 \left\|\frac1{mr}\sum_{i=0}^{m-1}(S_i^2-\mathbb E S_i^2)\right\|_2
 \leq C r m^{-\alpha/2}.
 \tag{FQ4}
$$

## 2. A martingale array with concentrated variance

Take $L=2^a$, $r=2^{\lfloor a\alpha/4\rfloor}$, $m=L/r$ and put $\mathcal A_i=\mathcal G_{u+ir}$, $\mathbb E_i=\mathbb E[\,\cdot\mid\mathcal A_i]$. With the $S_i$ just defined let
$$
 P_i=\mathbb E_i S_i,\quad D_i=\frac{S_i-P_i}{\sqrt L},\quad v_i=\mathbb E_i D_i^2,
 \quad V=\sum_{i=0}^{m-1}v_i,\quad s^2=\frac{\mathbb E S_0^2}{r}.
$$
Thus $D_i$ is measurable in $\mathcal A_{i+1}$ with conditional mean zero at $\mathcal A_i$. One has
$$
 \left\|\frac{V_L^u}{\sqrt L}-\sum_{i=0}^{m-1}D_i\right\|_2\leq C r^{-1/6}.
 \tag{FQ5}
$$
Indeed pair the conditional predictions of the $r$-blocks and subtract the conditional prediction of each pair at its start. These differences are martingale differences over the pairs. Repeat at lengths $2r,4r,\ldots,L/2$, as in [the critical comparison, Lemma 3](critical.md). At length $l$ each difference has second norm at most $C l^{1/3}$, so by orthogonality and the normalization the cost of all differences at this length is bounded by $C l^{-1/6}$. The last single prediction costs at most $CL^{-1/6}$. Summing gives (FQ5).

We also have
$$
 \begin{aligned}
 \mathbb E|V-s^2|&\leq C(r^{-1/3}+r m^{-1/2}+r m^{-\alpha/2})
                  \leq C L^{-\alpha/12},\\
 \mathbb E\max_i v_i&\leq C r m^{-1/2},\qquad
 \sum_i \mathbb E|D_i|^3\leq C r^2 L^{-1/2}.
 \end{aligned}
 \tag{FQ6}
$$
For the first line write $v_i=(\mathbb E_i S_i^2-P_i^2)/L$. The mean sum of the corrections $P_i^2/L$ is $d_r^2/r\leq C r^{-1/3}$. Orthogonality of $S_i^2-\mathbb E_i S_i^2$ and the crude fourth moment give a second norm $C r m^{-1/2}$ after summation and division by $L$. The remaining cost is (FQ4). The second line follows by $\mathbb E\max_i v_i\leq (\sum_i\mathbb E v_i^2)^{1/2}$, conditional Jensen, and $\|S_i\|_4\leq C r$.

## 3. A conditional scalar estimate

Write $\gamma$ for the standard Gaussian law, $\delta=\alpha/32$. For any $1$-Lipschitz real function $f$ allowed to depend measurably on $\mathcal G_u$, with integrable $f(0)$, we claim
$$
 \left\|\mathbb E\left[f\left(\frac{V_L^u}{\sqrt L}\right)\middle|\mathcal G_u\right]
           -\int f(sz)\,\gamma(dz)\right\|_1\leq C L^{-\delta}.
 \tag{FQ7}
$$
To prove this, write $B_i=\sum_{h=0}^i v_h$ and use stopped differences $\widehat D_i=\mathbf1_{\{B_i\leq s^2\}}D_i$, with $\widehat v_i=\mathbb E_i\widehat D_i^2$. The indicators are $\mathcal A_i$-measurable. Their kept cumulative variance $\widehat V=\sum_i\widehat v_i$ satisfies
$$
 0\leq s^2-\widehat V\leq |V-s^2|+\max_i v_i.
$$
This uses the size of the first omitted variance when there is one. Consequently by orthogonality and (FQ6),
$$
 \left\|\sum_i(D_i-\widehat D_i)\right\|_2^2=\mathbb E(V-\widehat V)\leq C L^{-\alpha/12},
 \qquad \mathbb E(s^2-\widehat V)\leq C L^{-\alpha/12}.
$$

Let $b=L^{-\delta}$ and $f_w(x)=\int f(x+\sqrt w z)\,\gamma(dz)$ for $w>0$. Differentiating the Gaussian kernel, using $|f(x+y)-f(x)|\leq |y|$, gives $\sup_x |f_w'''(x)|\leq C/w$. For $0\leq j\leq m$ put
$$
 Y_j=\sum_{i<j}\widehat D_i,\qquad w_j=s^2+b^2-\sum_{i<j}\widehat v_i.
$$
Then $w_{j+1}\geq b^2$ is $\mathcal A_j$-measurable for $j<m$. By Gaussian convolution $f_{w_j}(Y_j)$ is the integral of $f_{w_{j+1}}(Y_j+\sqrt{\widehat v_j}z)$ against $\gamma$. In the second-order Taylor expansion at $Y_j$, the terms of orders zero through two coincide with those of $\mathbb E_j f_{w_{j+1}}(Y_j+\widehat D_j)$ by the conditional mean and variance. The two remainders are bounded together by $C b^{-2}\mathbb E_j |D_j|^3$, using $\widehat v_j^{3/2}\leq\mathbb E_j|D_j|^3$. Taking conditional expectations at $\mathcal G_u$ and telescoping gives
$$
 \|\mathbb E[f_{w_m}(Y_m)\mid\mathcal G_u]-f_{s^2+b^2}(0)\|_1
 \leq C b^{-2}r^2 L^{-1/2}.
$$
Remove the terminal smoothing using $\mathbb E\sqrt{w_m}\leq b+C L^{-\alpha/24}$, and the initial smoothing at cost $C b$. Together with (FQ5) and the stopping cost this proves (FQ7), since $r^{-1/6}\leq C L^{-\alpha/24}$ and $b^{-2}r^2 L^{-1/2}\leq C L^{-\delta}$.

## 4. The path estimate

Take $N=2^h$, $m=2^{\lfloor h\delta\rfloor}$, $L=N/m$. First replace the partial sum path by the path constant between multiples of $L$ and equal to the true values at these multiples. By (FQ2) and a maximum over $m$ blocks, this changes $F$ in first norm by at most
$$
 C m^{3/8}\sqrt L=C\sqrt N\,m^{-1/8}.
$$
Replace the successive coarse increments by independent centered Gaussians of variance $L s^2$ with $s^2$ as in Section 2 for this length $L$. To compare expectations conditional on $\mathcal G_u$, telescope from the last increment backwards. At the $i$th increment integrate out all the later Gaussians. The previous actual path is $\mathcal G_{u+iL}$-measurable, indexing from $i=0$. As a function of the normalized current increment the resulting quantity is $\sqrt L$-Lipschitz, because all subsequent coarse values shift by the same amount. Thus (FQ7), the tower property and contraction bound the change in first norm of the conditional expectation by $C\sqrt L L^{-\delta}$ per block. The Gaussian expectation is deterministic. Comparing also with the unconditional expectation gives
$$
 \|\mathbb E[F\mid\mathcal G_u]-\mathbb E F\|_1
 \leq C\sqrt N(m^{-1/8}+m^{1/2} L^{-\delta})
 \leq C\sqrt N N^{-\delta/8},
$$
where $F$ denotes its evaluation on the original partial sums. Subtracting $F(0)$ and using (FQ2) also bounds the $L^{8/3}$ norm by $C\sqrt N$. Interpolate with weight $1/5$ on the first norm to obtain (FQ1) at $\zeta=\delta/40$. For non-dyadic $N$ extend $F$ to the next dyadic length by ignoring the extra coordinates. This proves the theorem.

**Limit of the conclusion.** Applying (FQ1) to a linear functional yields a weaker exponent than the hypothesis. Its use is on nonlinear functionals of an interval of size close to $n^{2/3}$, where an arbitrarily small free power improves the cost below $n^{1/3}$.
