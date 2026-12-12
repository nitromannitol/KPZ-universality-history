# A conditional power transfer between the two natural filtrations

Take i.i.d. uniform weights on $[0,1]$, the smallest maximizer $t=t_*$ of $g(t,1-t)+(t-1/2)^2$, and the limiting Busemann cocycle in direction $(t,1-t)$ as in [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). Write $\mu_i=\mathbb E B(0,e_i)$, $\rho=(1-t)/t$, $k_0=\lfloor\rho n\rfloor$ and
$$
 H_{n,j}=B((0,j),(n,j))-n\mu_1,\qquad T_i(k)=B((i,0),(i,k))-k\mu_2\,.
$$
Let $V^i$ be the vertical increment ray at column $i$ from row zero upwards, $F_n(V^0)=\mathbb E[H_{n,0}\mid V^0]$ and $h_r(V^0)=-\mathbb E[T_0(-r)\mid V^0]$. Write $b_n^+$ for the norm of the predictor of $H_{n,0}$ from the horizontal increments strictly west of zero. All norms below are probability norms. Constants may depend on the law, the direction and the fixed exponents and bounds in the hypotheses.

**Theorem 1.** Conditional on 01 and a reversed vertical estimate. Suppose some $0\leq a<1/3$ and finite $C$ satisfy
$$
 \|h_{2^j}\|_2\leq C2^{aj}\qquad(j\geq0)\,.
 \tag{FT1}
$$
Then there is a finite $C'$ such that, for every $n\geq1$,
$$
 \big\|\mathbb E[H_{n,0}+T_n(k_0)\mid V^n]\big\|_2\leq C'n^{1/3},\qquad
 b_n^+\leq\|F_n\|_2\leq C'n^{1/3}\,.
 \tag{FT2}
$$
In particular the forward horizontal Maxwell–Woodroofe series is finite. With the additional input of [04, Theorem 1, (P2)](../../main/results/04-spread/proof.md), the centered scaled horizontal partial sums converge in $D[0,1]$ to $\sigma_H W$, where $0<\sigma_H<\infty$. If $\sigma_V^2$ is the limiting variance per vertical step, then $\sigma_H^2=\rho\sigma_V^2$.

The bound at the exponent $1/3$ on the horizontal axis is enough here. Positivity will use the strict exponent in (FT1) on the vertical axis. The proof recasts the slab comparison of [03, Steps 1 and 2](../../main/results/03-exits/proof.md), the quantile comparison of [04, Step 2](../../main/results/04-spread/proof.md), and the tilted estimate of [the diffusivity note, (AD4)](../../main/notes/diffusivity/REPORT.md). We prove the needed versions below. The vertical maximal bound in $L^p$ with $p>8/3$ removes a loss in the quantile comparison and allows the conditional exit cost to be absorbed in $L^2$.

## Proof

**Step 1. A maximal bound, proved under (FT1).** Let $Y_j=J_{0,-j}-\mu_2$ for $j\in\mathbb Z$, where $J_{i,k}=B((i,k),(i,k+1))$. Take $\mathcal F_j=\sigma(Y_l:l\leq j)$, so for $r\geq1$ the norm of $\mathbb E[\sum_{j=1}^r Y_j\mid\mathcal F_0]$ is $\|h_r\|_2$. Choose $a<a'<1/3$. Conditioning each of the successive blocks in a binary decomposition back to $\mathcal F_0$ and using the tower property gives $\|h_r\|_2\leq C' r^{a'}$.

Fix $8/3<p<4(1-a')$. Interpolation with a sufficiently large finite $L^q$ norm gives $\|h_r\|_p\leq C r^b$ for some $0<b<1/2$. In fact $\|h_r\|_q\leq r\|Y_0\|_q$ by 01 and the interpolated exponent tends to $1-2(1-a')/p<1/2$ as $q\to\infty$.

Let $A_{l,j}$ be the conditional expectation of the sum over $Y_{(j-1)2^l+1},\ldots,Y_{j2^l}$ given $\mathcal F_{(j-1)2^l}$. For a length $N=2^d$,
$$
 \sum_{j=1}^N Y_j
 =\sum_{j=1}^N(Y_j-A_{0,j})+
 \sum_{l=0}^{d-1}\sum_{j=1}^{N/2^{l+1}}(A_{l,2j-1}+A_{l,2j}-A_{l+1,j})+A_{d,1}\,.
$$
The first sum and each inner sum consist of martingale differences by conditioning on the sigma field just before the corresponding block. For $m$ such differences of $L^p$ norm at most $D$, the sum has norm at most $C_p\sqrt m D$. Indeed for their partial sums $U_i$ with $U_0=0$ and differences $Z_i$, Taylor's inequality
$$
 |x+y|^p\leq |x|^p+p|x|^{p-2}xy+C_p(|x|^{p-2}y^2+|y|^p)
$$
and Hölder give $\max_{i\leq m}\|U_i\|_p^p\leq C_p m(D^2\max_{i\leq m}\|U_i\|_p^{p-2}+D^p)$, which implies the bound. Apply this with $D\leq C2^{lb}$ at level $l$ and sum the geometric bounds $C\sqrt N 2^{l(b-1/2)}$. Thus a vertical centered sum of dyadic length $N$ has $L^p$ norm at most $C\sqrt N$.

The maximum over the $N/L$ aligned sums of length $L$ in a dyadic interval of length $N$, for dyadic $1\leq L\leq N$, has $L^p$ norm at most $C(N/L)^{1/p}\sqrt L$. Summing over $L$ costs $C\sqrt N$ since $p>2$. Every prefix is a sum of at most one block at each scale. Using also stationarity, terminal intervals, and rounding up the length gives
$$
 \left\|\max_{|k-u|\leq l}|T_i(k)-T_i(u)|\right\|_p\leq C\sqrt l
 \quad(i,u\in\mathbb Z,\ l\geq1)\,.
 \tag{FT3}
$$

**Step 2. Slab exits, proved.** For the strip $0\leq i<n$ let $G_j(k)$ be the last-passage value from $(0,j)$ to $(n-1,j+k)$ including both endpoints. For $k\geq0$ define
$$
 R_j(k)=G_j(k)-n\mu_1-k\mu_2,\qquad U_j=\max_{k\geq0}R_j(k),\qquad
 D_j(k)=T_n(j+k)-T_n(j+k_0)\,.
$$
Use no subscript at $j=0$. By the strip formula in [the forward comparison, Step 1](forward.md),
$$
 M_j:=H_{n,j}+T_n(j+k_0)-T_n(j)=\max_{k\geq0}(R_j(k)-D_j(k))\,.
 \tag{FT4}
$$
Let $J$ maximize $R$, and $K$ maximize $R-D$ at the first entrance of the recovering path to column $n$. The vertical profile is independent of the strip. Every ordinary maximizer to the free boundary with the indicated linear penalty is unique almost surely because any two different finite paths have different counted vertex sets. The stationary maximizer is also unique by conditioning on the profile. Let $\mathbb E_s$ and $\mathbb P_s$ integrate only the strip weights for a fixed boundary profile.

By the coefficient-one supporting inequality at $t$ in 01, homogeneity gives
$$
 n\mu_1+y\mu_2-g(n,y)\geq t^2\frac{(y-\rho n)^2}{n+y}\qquad(y\geq0)\,.
$$
For every integer-valued nonnegative integrable exit rule $Q$ depending on the strip and independent auxiliary randomness,
$$
 \mathbb E R(Q)\leq -t^2\frac{(\mathbb E Q-\rho n)^2}{n+\mathbb E Q}\,.
 \tag{FT5}
$$
Indeed concatenate copies of the chosen crossing, each followed by its final horizontal step into a fresh strip and translated to start at the last exit. The consecutive displacements and rewards are i.i.d., with integrability from $0\leq G(k)\leq n+k$. Apply the strong law and the upper shape bound to the resulting path as the number of strips tends to infinity. At random endpoints the shape bound follows by summing [01, (M3)](../../main/results/01-moments/proof.md) with deviations equal to a fixed positive fraction of the level over all vertices, then applying Borel–Cantelli and continuity. This gives the first inequality $\mathbb E R(Q)\leq g(n,\mathbb E Q)-n\mu_1-\mu_2\mathbb E Q$.

For sufficiently large $C_0$ and sufficiently small $c>0$, (M3) also gives
$$
 \mathbb P(R(k)>-c(n+k))\leq 2e^{-c'(n+k)}\qquad(k\geq C_0 n)
$$
since $G(k)\leq L((0,0),(n,k))$ with the last weight omitted. This proves attainment and exponential tails above $C_1n$ for $J$ and the maximizers with additional tilt $\pm\lambda(k-\rho n)$, uniformly over $0<\lambda\leq\lambda_0$ for sufficiently small $\lambda_0$, by comparison with $k=0$. For $u\geq n$, the run bound (M1) in 01 gives
$$
 \mathbb P(K\geq u)\leq C n(u+1)\exp(-c\lfloor u/n\rfloor^{1/6})\,.
 \tag{FT6}
$$
Indeed at least one of the $n$ strip columns has a run of at least $\lfloor u/n\rfloor$ vertical steps before the $u$th step upwards, with its starting point among the $n(u+1)$ indicated sites. Thus for each fixed $\epsilon>0$ the tail beyond $n^{1+\epsilon}$, including its integral against any fixed polynomial, decays faster than every power of $n$.

**Step 3. Mean displacement, proved under (FT3).** Write
$$
 Y=1+\mathbb E|J-\rho n|+\mathbb E|K-\rho n|\,.
$$
Fix $1<q<2p/(p+2)$. Then
$$
 \|D(J)\|_q+\|D(K)\|_q\leq C\sqrt Y\,.
$$
Indeed out to distance $2Y$ from $k_0$ use (FT3). For distances from $l$ to $2l$, $l=2^j Y$ with $j\geq1$, use Hölder with (FT3) and Markov's inequality to obtain $C\sqrt l(Y/l)^{1/q-1/p}$. The sum is geometric since $1/q-1/p>1/2$. The inequalities $-D(J)\leq M_0-U\leq-D(K)$ and $\mathbb E M_0=0$ yield
$$
 \|M_0-U\|_q+|\mathbb E U|+\mathbb E|R(K)-U|\leq C\sqrt Y\,.
 \tag{FT7}
$$
We claim in addition $\mathbb E|U|\leq C\sqrt Y$.

Here is the quantile argument. For every positive integer $d$ and real $x$,
$$
 \mathbb P(U>x,U_d>x)\leq\mathbb P(U>x)^2+2Y/d\,.
 \tag{FT8}
$$
Indeed paths from starts a distance $d$ apart that meet have identical maximizing tails. The probability of a common endpoint is at most $2Y/d$ by stationarity of their displacements and Markov's inequality. Otherwise the two witnesses are disjoint. To justify the probability bound, first restrict to a finite endpoint range and truncate the uniform weights from below in binary. For increasing events $A,B$ of finitely many fair bits the probability of disjoint certification by sets of ones is at most $\mathbb P(A)\mathbb P(B)$. For the last-bit sections indexed by $0,1$, the zero section of disjoint certification is $A_0\square B_0$. The one section is contained in $(A_1\square B_0)\cup(A_0\square B_1)$, whose intersection contains $A_0\square B_0$. Induction bounds the probability by $\tfrac12[\mathbb P(A_1)\mathbb P(B_0)+\mathbb P(A_0)\mathbb P(B_1)]\leq\mathbb P(A)\mathbb P(B)$. Exhausting the ranges and increasing the number of digits captures every pair of strictly successful disjoint paths.

Let $Q(s)$ be the lower $s$-quantile of $U$. Its law is continuous since the starting weight is an independent summand. Fix $0<s\leq1/2$, put $u=3s/4$ and $d=\lceil32Y/s\rceil$. At $x=Q(1-u)$, (FT8) gives $\mathbb P(U>x,U_d\leq x)\geq u(1-u)-s/16\geq5s/16$. Restricting to $U_d\leq Q(1-s)$ leaves probability at least $s/16$. At $x=Q(u)$, using $U\leq x,U_d>x$ and then requiring $U_d>Q(s)$ gives the same lower bound. Each event has probability at most $s$. Over either event the integral of $|U-U_d|$ is at most
$$
 C\sqrt Y s^{1-1/q} + C\sqrt d s^{1-1/p}\,,
$$
by (FT7) applied at both starts and (FT3) for $M_0-M_d$, a difference of two vertical sums of length $d$. Thus $w(s)=Q(1-s)-Q(s)$ satisfies
$$
 s(w(3s/4)-w(s))\leq C\sqrt Y(s^{1-1/q}+s^{1/2-1/p})\,.
$$
The right side is summable over $s_j=\tfrac12(3/4)^j$. Since $w(s_0)=0$ and $w$ decreases, $\int_0^{1/2} w(s)\,ds\leq\sum_{j\geq0}s_j(w(s_{j+1})-w(s_j))$. The integral equals $\mathbb E|U-Q(1/2)|$, proving the claim using (FT7).

Let $A_\pm=\max_k(R(k)\pm\lambda(k-\rho n))$. By (FT5), completing the square for $\mathbb E Q\leq C_0 n$ and using the linear penalty beyond it gives $\mathbb E A_\pm\leq C n\lambda^2$ for $0<\lambda\leq\lambda_0$. Since $A_++A_-\geq 2U$, we have
$$
 \mathbb E|A_++A_-|\leq C(n\lambda^2+\sqrt Y)\,.
$$
The two maxima are increasing functions of the independent weights, so $\operatorname{Cov}(\operatorname{sgn}(A_+-\mathbb E A_+),A_-)\geq0$. This follows by successive conditioning for a finite product and by conditional approximation for a countable product, using the finite second moments from the exponential tails above. Consequently
$$
 \mathbb E|A_+-\mathbb E A_+|
 \leq\mathbb E|A_++A_- -\mathbb E(A_++A_-)|\leq C(n\lambda^2+\sqrt Y)\,,
$$
and likewise for the minus sign. Hence $\mathbb E\max(A_+,A_-)\leq C(n\lambda^2+\sqrt Y)$. For either $Q=J,K$ use $\lambda |Q-\rho n|\leq \max(A_+,A_-)-R(Q)$. By (FT7),
$$
 \lambda (Y-1)\leq C(n\lambda^2+\sqrt Y)\,.
$$
Choosing $\lambda=\lambda_0 n^{-1/3}$ and solving the quadratic inequality in $\sqrt Y$ proves $Y\leq Cn^{2/3}$.

**Step 4. The conditional mean, proved under (FT3).** Put $L=n^{2/3}$, $z=\mathbb E_s(U-R(K))\geq0$ and $D_*=n^{1/3}+z$. Since the ordinary and tilted maxima depend on the strip alone, the last comparison of Step 3 becomes
$$
 \lambda\,\mathbb E_s|K-\rho n|
 \leq C(n\lambda^2+D_*)\,.
$$
The optimization can be made separately for almost every fixed profile, for instance by continuity in $\lambda$ after first using positive rationals. Take $\lambda=\lambda_0\min(1,\sqrt{D_*/n})$. For $l\geq L$ let $q_l=\mathbb P_s(|K-k_0|>l)$. Markov's inequality and $q_l\leq1$ imply
$$
 q_l\leq C\min(1,c_l\sqrt{D_*}),\qquad
 c_l=\begin{cases}
 \sqrt n/l& l\leq n,\\
 1/\sqrt l& l>n\,.
 \end{cases}
 \tag{FT9}
$$
Indeed $\mathbb E_s|K-k_0|\leq C(\sqrt{nD_*}+D_*)$. When $D_*>n$ for $l\leq n$, or $D_*>l$ for $l>n$, the right side of (FT9) can use the bound one.

Let $A=\mathbb E_s M_0$. The lower bound $A\geq\mathbb E U-\mathbb E_s D(J)$ gives
$$
 \|A^-\|_2\leq Cn^{1/3}\,.
$$
In fact the law of $J$ is independent of the profile, so by (FT3) and Minkowski the second term has norm at most $C\mathbb E\sqrt{|J-k_0|+1}\leq C\sqrt Y$. For the upper bound use $A=\mathbb E U-z-\mathbb E_s D(K)$ and $\mathbb E U\leq0$ by (FT5). The region $|K-k_0|\leq L$ costs at most $C\sqrt L$ in second norm by (FT3). Choose a small $\epsilon>0$ to be specified. The part $|K-k_0|>n^{1+\epsilon}$ has bounded cost, since
$$
 \left\|\mathbb E_s[|D(K)|\mathbf1_{\{|K-k_0|>n^{1+\epsilon}\}}]\right\|_2
 \leq \sum_{k>n^{1+\epsilon}} C\sqrt{k+k_0+1}\,\mathbb P(K\geq k)^{1/2-1/p}
$$
for all sufficiently large $n$, by (FT3), Hölder and conditional Jensen. The sum is bounded by (FT6).

It remains to consider dyadic annuli $l<|K-k_0|\leq2l$ with $l=2^jL\leq n^{1+\epsilon}$, $j\geq0$. Put $M_l'=\max_{k\geq0,\ |k-k_0|\leq 2l}|D(k)|$, so $\|M_l'\|_p\leq C\sqrt l$. Fix a small $\eta>0$ and assign $\delta_j=(1-2^{-\eta})2^{-\eta j}$, whose sum is one. The contribution at this scale, after assigning $\delta_j z$ of the loss, is at most
$$
 M_l' q_l-\delta_j z
 \leq C c_l n^{1/6} M_l'
     +C\min\left(M_l',\frac{c_l^2 (M_l')^2}{\delta_j}\right)\,.
 \tag{FT10}
$$
This uses (FT9), $\sqrt{D_*}\leq n^{1/6}+\sqrt z$, and the maximum over $z\geq0$ of $C c_l M_l'\sqrt z-\delta_j z$. The first terms on the right sum in $L^2$ to at most $C n^{1/3}$. Indeed at $l\leq n$ each costs $C n^{2/3}l^{-1/2}$ and at $l>n$ each costs $C n^{1/6}$, with at most $C_\epsilon\log(2n)$ terms.

Write $\theta=(p-2)/2\in(1/3,1)$. The norm of the second term in (FT10) is at most
$$
 C\sqrt l\left(\frac{c_l^2\sqrt l}{\delta_j}\right)^\theta\,,
$$
using $\min(u,v)\leq u^{1-\theta} v^\theta$ and $2(1+\theta)=p$. For $l\leq n$ this equals at most $C_\eta n^{1/3}2^{j(1/2-3\theta/2+\eta\theta)}$. For $l>n$ it is at most $C_\eta n^{(1+\epsilon)(1/2-\theta/2)+(1/3+\epsilon)\eta\theta}$. Since $\theta>1/3$, one can choose $\eta,\epsilon>0$ so small that the first exponent in $j$ is negative and the second exponent in $n$ is strictly less than $1/3$. Thus the geometric sum in the first range and the at most $C_\epsilon\log(2n)$ terms in the second cost at most $C n^{1/3}$ in second norm. This proves $\|A\|_2\leq C n^{1/3}$. By the independence in (FT4), $A=\mathbb E[M_0\mid V^n]$, proving the first bound of (FT2).

**Step 5. Forward prediction, proved under (FT1).** Decrease $\epsilon$ further so that $(1+\epsilon)a'<1/3$. Take $r=\lceil n^{1+\epsilon}\rceil$, which is larger than $k_0$ for large $n$. Let $\widetilde H$ be the maximum representing $H_{n,0}$ restricted to exits strictly below height $r$. By (FT4), its uncentered value lies between zero and the unrestricted value, with equality to the latter on $K<r$. By (FT6), Cauchy–Schwarz and 01,
$$
 \|H_{n,0}-\widetilde H\|_2\leq n\|B(0,e_1)\|_4\mathbb P(K\geq r)^{1/4}=O(1)\,.
$$
The shifted vertical ray $V^0_{\geq r}$ is a function of $V^n_{\geq r}$ and strip weights in rows at least $r$, by the first step of [the forward comparison](forward.md). The restricted maximum uses $V^n$ and strip weights in rows below $r$. Independence thus gives
$$
 \left\|\mathbb E[H_{n,0}\mid V^0_{\geq r}]\right\|_2
 \leq \left\|\mathbb E[\mathbb E[H_{n,0}\mid V^n]\mid V^n_{\geq r}]\right\|_2+O(1)\,.
$$
Indeed this holds without the error for $\widetilde H$, by conditioning first on the shifted eastern ray and high strip weights, and the two errors are bounded by conditional Jensen. In the right side the inner expectation is $A-T_n(k_0)$. Conditioning $T_n(k_0)$ on $V^n_{\geq r}$ gives $(h_r-h_{r-k_0})(V^n_{\geq r})$, so the right side is bounded by $C n^{1/3}+C r^{a'}$. This bounds the norm of $(S^*)^r F_n$ in (FB1) of the forward comparison. Using (FB1) once more and $\|h_r\|_2\leq C r^{a'}$ yields the second bound in (FT2). A larger constant covers bounded lengths.

**Step 6. Positive diffusivity, conditional on the stated inputs.** Both horizontal and vertical shifts are ergodic since they act on factors of i.i.d. fields with the corresponding product shifts. The horizontal forward predictor in (FT2) and the reversed vertical predictor from Step 1 make the respective Maxwell–Woodroofe series finite, since the weights in the series are $n^{-3/2}$ and the exponents are at most $1/3$. Apply [Peligrad and Utev, Theorem 1.1](https://arxiv.org/pdf/math/0406606v2) to the horizontal variables $B((j-1,0),(j,0))-\mu_1$ and the reversed vertical variables $Y_j$. Thus the forward horizontal functional limit holds with a finite nonnegative variance $\sigma_H^2=\lim_n \|H_{n,0}\|_2^2/n$. Similarly $\sigma_V^2=\lim_n\|T_0(n)\|_2^2/n$ exists and is finite.

For $w_m=\|T_0(m)\|_2/\sqrt m$, the covariance of consecutive vertical blocks of length $m$ is at most $\sqrt m\,w_m\|h_m\|_2$ in absolute value by conditioning the earlier block on the natural vertical future. Hence $|w_{2m}-w_m|\leq\|h_m\|_2/\sqrt m$ by applying the variance identity and dividing by $w_{2m}+w_m$ when positive. If $\sigma_V=0$, telescoping this bound over $m,2m,4m,\ldots$ and using Step 1 yields $\|T_0(m)\|_2^2\leq C m^{2a'}$ for every $m$. This contradicts [04, Theorem 1, (P2)](../../main/results/04-spread/proof.md) after interchanging axes. Indeed the reflected direction $1-t$ has the same coefficient-one quadratic contact by symmetry, and (P2) concerns every fixed direction satisfying that contact.

Finally $\mathbb E|H_{n,0}+T_n(k_0)|=\mathbb E|M_0|\leq C n^{1/3}$ by (FT7) and Step 3. By stationarity $T_n(k_0)$ has the same law as the sum of the first $k_0$ reversed vertical increments after centering. Dividing by $\sqrt n$ and comparing the two normal limits gives $\sigma_H=\sqrt\rho\,\sigma_V>0$.

**Open.** Estimate (FT1) is the perpendicular version of the original reversed projective question, at the same Busemann direction. The argument does not establish (FT1). Without a quantitative vertical hypothesis, (FT3) with $p>8/3$ and the tail prediction bound used in Step 5 remain unproved.
