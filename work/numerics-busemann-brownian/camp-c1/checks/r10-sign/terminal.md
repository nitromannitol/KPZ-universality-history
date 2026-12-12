# A test following the chosen terminal column

Use independent uniform $[0,1]$ weights and the smallest maximizer $t$ of $g(t,1-t)+(t-1/2)^2$ as in [01, Corollary 2](../../results/01-moments/proof.md). Write $\mu=\nabla g(t,1-t)$ and $\rho=t/(1-t)$. For integers $m\geq1$ let
$$
 R_m(j)=L(0,(j,m-1))+\omega_{(j,m-1)}-\mu_1 j-\mu_2 m\qquad(j\geq0),
 \qquad U_m=\max_{j\geq0}R_m(j)\,.
$$
Let $J_m$ be its maximizing column and put $D_m=\mathbb E|U_m|$. Let $B$ be the point-to-point Busemann limit in direction $(t,1-t)$ and $S(0,n)=B(0,ne_1)-\mu_1 n$. Let $K_m(x)$ be the first column on row $m$ of the recovering path from $(x,0)$, and $v(n)=\mathbb E S(0,n)^2$. Write $\mathcal F_m$ for the sigma field of weights on rows at heights at least $m$. All constants below depend only on the law and direction.

**Theorem 1.** Proved at author level, pending check. There are constants $c,C>0$ such that for every integer $m\geq1$, finite set $W\subseteq\mathbb Z$ and bounded interval $I\subset\mathbb R$ of length $|I|$,
$$
 \mathbb P(U_m\in I,\ J_m\in W)
 \leq C |I|\sqrt{|W|/m}+ C e^{-cm}\,.
\tag{TW1}
$$
The same bound holds for the pair $(B(0,me_2),K_m(0))$, allowing $I$ to depend measurably on $\mathcal F_m$ with a deterministic upper bound on its length in place of $|I|$. The terminal set $W$ is deterministic. Also
$$
 D_m\geq c m^{1/5},\qquad
 \inf_{z\in\mathbb R}\mathbb E |U_m-z|\geq c (m/D_m)^{1/4}\,.
\tag{TW2}
$$

**Theorem 2.** Proved at author level, pending check. There are constants $\eta,c>0$ such that for every $m,n\geq1$ with
$$
 \mathbb P(K_m(0)\in W)\geq1-\eta
$$
for some interval $W$ of at most $n$ consecutive integer columns, one has
$$
 v(n)-\big\|\mathbb E[S(0,n)\mid\mathcal F_m]\big\|_2^2
 \geq c\,m/|W|\,.
\tag{TW3}
$$
The assertion also holds for the ordinary pair if the hypothesis uses $J_m$ in place of $K_m(0)$ and the left side is replaced by $\operatorname{Var}(U_0^m-U_n^m)$.

The sum of centered weights uses [11, (BA7)](../../results/11-basins/proof.md) and uses the horizontal ordering in [the ordinary coalescence test, Step 3](ordinary.md). The tilted displacement bound follows [the proof of (EN8)](../../results/10-endpoint/endpoint.md). The differentiability and moment inputs are [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md). The first estimate in (TW2) improves the ordinary first moment bound [in the mean cost proof, (IN10)](intrinsic.md) from a subsequence to every height.

Mark each site of the slab whose own optimal continuation ends in the prescribed terminal window. Multiply its centered weight by the mark. The test has variance at most $m|W|/3$ since the mark at each site uses only the later weights and the expected number of marks per row is $|W|$. On the event that the optimizing path ends in $W$, the entire path carries marks. Thus a terminal concentration estimate at one height suffices, with no information about the displacements at intermediate heights.

## Proofs

**Step 1. A score for a terminal window, proved.** Use either the ordinary slab with horizontal centering or the stationary terminal profile as in [05, (B9)](../../results/05-slab/proof.md). For the latter condition on $\mathcal F_m$. In both cases write $\mathbb E_s,\mathbb P_s$ for expectation and probability over the independent slab. Starting at $z=(j,r)$ with $0\leq r<m$, write $\kappa_z$ for the maximizing terminal column. Uniqueness and attainment for all sites follow from [04, (P5)](../../results/04-spread/proof.md) and continuity in the ordinary case, and from [05, Step 2](../../results/05-slab/proof.md) in the stationary case. For a prescribed finite $W$, consider
$$
 Z=\sum_{\substack{0\leq r<m\\ 0\leq j+r<m}}
       \mathbf1_{\{\kappa_{(j,r)}\in W\}}(2\omega_{(j,r)}-1)\,.
$$
Keep $W$ deterministic. The coefficient at $z$ uses only later antidiagonals, since $\omega_z$ enters every candidate path additively. Thus the terms are centered and orthogonal conditional on the upper rows and
$$
 \mathbb E_s Z^2=\frac13\sum_{\substack{0\leq r<m\\0\leq j+r<m}}
                    \mathbb P_s(\kappa_{(j,r)}\in W)\,.
\tag{TW4}
$$

We will use $\mathbb E_s Z^2\leq m|W|/3$ in the ordinary case by summing over all $j$ on each row and translating. In the stationary case for deterministic $W$ the corresponding bound holds after averaging over the upper rows. No bound on the right side of (TW4) proportional to $m|W|$ uniformly in the upper configuration is used.

Let $\Pi_x$ be the maximizing path from $(x,0)$, omitting the first vertex on row $m$. Denote the corresponding height by $H_x$, using $U_m$ at $x=0$ in the ordinary case and $B((x,0),(0,m))$ in the stationary case. For $\phi(u)=u(1-u)$, integration by parts at each site gives for every bounded interval $I$ and $\psi$ the function with derivative $\mathbf1_I$ and values between zero and $|I|$,
$$
 \mathbb E_s[\psi(H_0) Z]=
 \mathbb E_s\left[\mathbf1_{\{H_0\in I,\ \kappa_0\in W\}}
        \sum_{\substack{z\in\Pi_0\\0\leq z_1+z_2<m}}\phi(\omega_z)\right]\,.
\tag{TW5}
$$
Each coefficient is constant when the coordinate it multiplies is varied. The height as a function of this weight is the larger of two affine functions, one with unit slope and one constant, and its derivative almost everywhere is the visit indicator. At the two clipping thresholds the chain rule holds almost everywhere, since a constant segment has derivative zero. On visiting the site the continuation must have the same terminal column by uniqueness. This proves (TW5).

The sum in (TW5) uses the first $m$ vertices of the path since the final vertical step cannot occur before step $m$. With probability at least $1-C e^{-cm}$, every such path from zero has sum at least $c_1m$. Indeed there are at most $2^m$ paths of $m$ vertices and at most $2^m$ subsets per path. The probability that a prescribed half of the vertices have $\phi(\omega)<\delta$ is at most $(4\delta)^{m/2}$ for small $\delta>0$. Choose $\delta$ so that $4\sqrt{4\delta}<1$, and take $c_1=\delta/2$. This event is defined on the slab, so its bound also holds given the upper rows.

**Step 2. An interval of heights, proved.** Combining (TW4), (TW5) and Cauchy–Schwarz after averaging gives
$$
 c_1m\big[\mathbb P(H_0\in I,\ \kappa_0\in W)-C e^{-cm}\big]
 \leq \mathbb E[\psi(H_0)Z]\leq |I|\sqrt{m|W|/3}\,.
$$
If the interval of heights depends on the upper rows, use the deterministic length bound in the last inequality. This proves (TW1) in both cases.

**Step 3. A displacement bound from the ordinary first moment, proved.** We claim
$$
 \mathbb E |J_m-\rho m|\leq C \sqrt{mD_m}\,.
\tag{TW6}
$$
By [04, (P5)](../../results/04-spread/proof.md), $D_m\leq C m$, using the deterministic bound $|R_m(j)|\leq C(m+j)$ and the exponential tail for $J_m>C' m$. Also $D_m\geq1/4$ by the independent weight at zero.

For small $\lambda>0$ let $A_\pm=\max_j\{R_m(j)\pm\lambda(j-\rho m)\}$. The mean bound [04, (P6)](../../results/04-spread/proof.md) gives $\mathbb E A_\pm\leq C m\lambda^2$. For mean displacement at most $2(\rho+1)m$ this follows by completing a square, and for larger displacements the linear lower bound on the cost there absorbs the tilt. The maximizing displacements are integrable by the same far exponential estimate as above. Since $A_++A_-\geq2U_m$,
$$
 |\mathbb E A_\pm|+\mathbb E|A_++A_-|\leq C (m\lambda^2+D_m)\,.
$$
The two tilted maxima are increasing in the independent weights. By Harris's inequality applied to $A_-$ and $\operatorname{sgn}(A_+-\mathbb E A_+)$,
$$
 \mathbb E |A_+-\mathbb E A_+|
 \leq \mathbb E |A_++A_- -\mathbb E(A_++A_-)|\leq2\mathbb E|A_++A_-|\,.
$$
The infinite maxima can first be restricted to finite columns, passing to the limit by the far tail bound. The same inequality holds with signs exchanged. Finally $\lambda|J_m-\rho m|\leq\max(A_+,A_-)-U_m$. Take $\lambda=c_2\sqrt{D_m/m}$, uniformly small for sufficiently small $c_2$, to prove (TW6).

**Step 4. A lower bound at every height, proved.** Let $W$ be the integer columns within $C_3\sqrt{mD_m}$ of $\rho m$ for $C_3$ sufficiently large. Its size is at most $C\sqrt{mD_m}$ and $\mathbb P(J_m\in W)\geq3/4$ by (TW6). For every real $z$ put $r=\mathbb E|U_m-z|$. The event $|U_m-z|\leq4r$ also has probability at least $3/4$. Applying (TW1) with $I=[z-4r,z+4r]$ gives $r\geq c(m/D_m)^{1/4}$ for large $m$. At bounded $m$ use $r\geq1/4$ from the independent initial weight. Taking $z=0$ proves $D_m^5\geq c m$.

## Proof of Theorem 2

**Step 5. Comparing two starts, proved.** At a deterministic $W$ of at most $n$ consecutive columns, the assumption gives $\mathbb P(K_m(n)\in W)\leq\eta$ by stationarity since $W$ and $W-n$ are disjoint. This holds also for the two ordinary optimizing columns under the corresponding assumption. Use the same score $Z$ as above. The centered difference of the two heights $H_0-H_n$ equals $S(0,n)$ in the stationary case and $U_0^m-U_n^m$ in the ordinary case, writing $U_x^m$ for the ordinary maximum from $x$ with the horizontal centering at $x$.

Apply the calculation of (TW5) without clipping to the two heights and subtract. The affine slopes are bounded by one and the integrability follows from [01](../../results/01-moments/proof.md) and [04, (P5)](../../results/04-spread/proof.md). For the first path the expected contribution is at least $c_1 m(1-\eta-Ce^{-cm})$ by the path count. For the second path it is at most $m\eta/4$, since the sum in the selected antidiagonals uses at most $m$ sites and can contribute only when that terminal column is in $W$. Thus for sufficiently small fixed $\eta$ and all large $m$ one obtains
$$
 \mathbb E[(H_0-H_n)Z]\geq c_4 m\,.
$$
In the stationary case the upper conditional mean of the difference has zero product expectation with $Z$ by (TW4) and conditional centering. In either case the desired estimate follows by Cauchy–Schwarz and $\mathbb E Z^2\leq m|W|/3$. At the bounded remaining heights the variance, including after the upper projection, is at least $1/12$ by the independent additive weight at zero.

## What remains

Open. The test gives the norm of the centered difference a lower bound. To control the sign in [the covariance estimates, (SG3)](REPORT.md) one would need to bound an inner product of two adjacent differences. The signed contributions of their common starting column can have opposite signs.
