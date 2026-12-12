# Moments of directional Busemann increments for bounded weights

Let $(\omega_x)_{x\in\mathbb Z^2}$ be i.i.d. with nonconstant law $F$ on a bounded interval $[a,b]$ with essential endpoints $a,b$. Translate the weights by $-a$ and write $M=b-a$, $m=\mathbb E\omega_0$ and $\sigma^2=\operatorname{Var}\omega_0$ in the translated model. Let $L(u,v)$ be the maximum weight of an up-right path from $u$ to $v$, omitting $v$. Let $g$ be its shape and $f(t)=g(t,1-t)$. For $0<t<1$ write $\xi(t)=(t,1-t)$. Let $B_t$ be the cocycle with this direction and $B_t(x,y)=\lim_k[L(x,v_k)-L(y,v_k)]$ for targets tending to infinity in direction $\xi(t)$ whenever this limit is identified. Write $I_t=B_t(0,e_1)$ and $V_t=B_t(0,e_2)$. Translation adds the same constant to every unit increment when undone.

**Theorem 1.** Proved, author claim. Fix $0<d<1/2$. For deterministic $t\in[d,1-d]$, let $R_2$ be the greatest number of consecutive initial vertical steps from the origin along which the cocycle recovers the weights, with $R_2=\infty$ allowed. Define $R_1$ by interchanging the coordinates. For each $0<\alpha<1/5$ and $0<\beta<1/3$ there are $c>0$ and $C<\infty$ depending only on $F,d,\alpha,\beta$ such that for every integer $K\geq 1$ and real $u\geq 1$,
$$
\begin{aligned}
\mathbb P(R_1\vee R_2\geq K)&\leq C\exp(-cK^\alpha),\\
\mathbb P(I_t\vee V_t>u)&\leq C\exp(-cu^\beta).
\end{aligned} \tag{M1}
$$
These bounds hold for either one-sided stationary cocycle of Georgiou, Rassoul-Agha and Seppäläinen on the extended space. In particular both increments have every finite moment. For the point-to-point limits at every fixed interior direction we use the differentiability theorem of Janjigian, Rassoul-Agha and Seppäläinen, a version 1 preprint.

**Corollary 2.** Proved, author claim using that preprint. For uniform weights on $[0,1]$ set
$$
t_*=\min\operatorname*{arg\,max}_{0\leq t\leq 1}\{f(t)+(t-1/2)^2\}\,.
\tag{M2}
$$
Then $0<t_*<1$, and $\xi(t_*)$ lies outside every closed flat edge. It is a direction of curvature with coefficient one. The point-to-point Busemann process exists, is square integrable and is ergodic under horizontal translation. The two outgoing increments are dependent. The law is bounded, has no top atom and lies outside the exponential and geometric cases.

The shape and cocycles are from [GRS, Theorems 3.1 and 5.2](https://arxiv.org/pdf/1510.00859v2). The quantitative input for ordinary passage times is [R19, Lemma 4.1(1), (PV16)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md). The first-moment estimate at an auxiliary direction is a version of R19, Lemma 4.1(2). The comparison with the exponential shape uses a block form of strong approximation, related to [R7](../../inputs/RESULTS.md) and to [Martin, Section 4](https://arxiv.org/pdf/math/0301055v4). The choice in (M2) uses the supporting parabola argument of R19, Theorem 1. The independence test follows the argument in [R38, Lemma 1.1](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization/REPORT.md).

The point of the proof is to stop the geometric argument at a finite level. A long vertical start forces a path to remain close to the vertical axis through many doublings. At the last level we compare the vertical sum with a cocycle of a different direction at which an upper bound on the tangent error is available. The two directions serve different purposes. We need no upper bound on the tangent error at the direction in the theorem, and no lower curvature at the auxiliary direction.

## Proof of Theorem 1

**Step 1. A lower tail on a vertical segment, proved.** Use the coupled family $B_t^\pm$ of GRS, Theorem 5.2(i) to (iv), in particular (5.2) to (5.4). These are stationary integrable cocycles with $\min_i B_t^\pm(x,x+e_i)=\omega_x$. They dominate $L$ on comparable pairs, by summing along a maximizing path. Vertical increments are nondecreasing in $t$, and horizontal increments are nonincreasing. At a differentiability point $s$ the two versions agree and the mean vector is $h=\nabla g(\xi(s))$.

Choose one $s\in(0,d)$ where the monotone right derivative $f'_+$ has a finite derivative. Such points have full Lebesgue measure there. Continuity of $f'_+$ at $s$ gives differentiability of $f$ there, and integration of $|f'_+(s+r)-f'(s)|\leq C_s|r|$ gives
$$
0\leq h\cdot \xi(s+r)-f(s+r)\leq C_s r^2
$$
for sufficiently small $|r|$. Here and below constants indexed by $s$ can depend on $F$ and this fixed choice from $F,d$. We have $h_2>m$. Indeed $f(z)=m+2\sigma\sqrt z+o(\sqrt z)$ as $z\downarrow0$ by [Martin, Theorem 2.4, (2.8)](https://arxiv.org/pdf/math/0301055v4), homogeneity and symmetry. A supporting line at $s$ with value at most $m$ at zero would contradict this expansion.

For every $z\in\mathbb Z_+^2$ of level $n=|z|_1\geq1$, (PV16) and bounded differences on the $n$ independent antidiagonal layers give
$$
0\leq g(z)-\mathbb E L(0,z)\leq104M\sqrt{n\log_2(2n)},\qquad
\mathbb P(|L(0,z)-\mathbb E L(0,z)|>x)\leq2e^{-2x^2/(nM^2)}.
\tag{M3}
$$
Each path collects one weight per layer, so changing a layer changes the maximum by at most $M$. In particular the expected absolute fluctuation is at most $C M\sqrt n$. Since $B_s(0,z)-L(0,z)\geq0$, adding and subtracting $L(0,z)$ and its expectation gives
$$
\mathbb E|B_s(0,z)-h\cdot z|
\leq 2(h\cdot z-g(z))+C M\sqrt{n\log(2n)}\,.
$$
For an integer $\ell\geq 1$ take $n=\lceil\ell^{4/3}\rceil$, $z=(\lfloor sn\rfloor,n-\lfloor sn\rfloor)$ and $z'=z+\ell e_2$. The tangent errors at both endpoints are at most $C_s(\ell+1)^2/n$ for all large $\ell$. Subtraction, additivity and stationarity give
$$
\mathbb E|B_s(0,\ell e_2)-\ell h_2|\leq C_s\ell^{2/3}\sqrt{\log(2\ell)}
$$
with a larger constant covering small $\ell$. Put $\eta=(h_2-m)/4$. By monotonicity and Markov's inequality, for $B=B_t^\pm$ and all $\ell\geq1$,
$$
\mathbb P\{B(0,\ell e_2)\leq(m+2\eta)\ell\}
\leq C_s\ell^{-1/3}\sqrt{\log(2\ell)}\,.
\tag{M4}
$$
The horizontal version follows with a fixed auxiliary direction to the right of $1-d$.

**Step 2. Near-axis shape error, proved.** We use
$$
|f(p)-m-2\sigma\sqrt p|\leq C(F)p\log(2/p),\qquad 0<p\leq1/2\,.
\tag{M5}
$$
Here is a direct derivation. Couple $X=(\omega-m)/\sigma$ to $Y=E-1$ with $E$ of exponential law of mean one. In every vertical block of $r$ sites in a column use two Komlós–Major–Tusnády couplings to the same Brownian motion, with independent copies from block to block. The laws of $X,Y$ have mean zero, variance one and moment generating functions finite in a neighborhood of zero. By the [KMT inequality as stated in Szabados, Section 5, (42)](https://arxiv.org/pdf/1008.1702v1), in a block $b$ we can take
$$
D_b=2\max_{0\leq i\leq r}\left|\sum_{k=1}^i(X_{b,k}-Y_{b,k})\right|,\qquad
\mathbb P(D_b>C_0\log(2r)+x)\leq C_1e^{-c_1x},\quad x\geq0\,.
$$
Indeed couple conditionally independently given the Brownian values and use the triangle inequality. Each marginal field is i.i.d. The error on every consecutive subinterval of the block is at most $D_b$.

For a path to $(k,n)$ the distinct blocks it visits form a directed path of $H=k+\lfloor n/r\rfloor+1$ blocks from the origin, counting the terminal block even if the last vertex is omitted. Each block intersection is consecutive. There are at most $2^H$ block paths. For $\lambda=c_1/2$, integration of the tail gives $\mathbb E e^{\lambda D_b}\leq e^{C_2\log(2r)}$. Taking the logarithm of the sum of exponential moments over the block paths bounds the expected maximum of their sums of $D_b$ by $H(\log 2+C_2\log(2r))/\lambda$. This bounds the expected absolute difference of the two last-passage values.

Fix $p$, put $r=\lceil1/p\rceil$, take $(k,n)=(\lfloor Np\rfloor,\lfloor N(1-p)\rfloor)$ and divide by $N$. The $L^1$ shape limit from Martin, Proposition 2.1, gives $|g_X(\xi(p))-g_Y(\xi(p))|\leq C(F)p\log(2/p)$. By [GRS, (3.8)](https://arxiv.org/pdf/1510.00859v2), $g_Y(\xi(p))=2\sqrt{p(1-p)}$. Undo the normalization and use $0\leq\sqrt p-\sqrt{p(1-p)}\leq p^{3/2}$ to obtain (M5).

**Step 3. Control of turns up to a finite level, proved.** Fix $0<\alpha<1/5$ and choose $b_0$ with $4\alpha<b_0<1-\alpha$. Put $P=K^{-b_0}$, $J=\lfloor K^\alpha\rfloor$ and $n_j=2^j K$ for $0\leq j\leq J$. We claim that outside an event of probability at most $C(F,\alpha,b_0)e^{-c(F,\alpha,b_0)K^\alpha}$, every geodesic from zero to level $n_J$ which begins with $K$ vertical steps has horizontal fraction at most $P$ at level $n_J$. We work for $K$ sufficiently large in terms of $F,\alpha,b_0$.

For each $j<J$ consider every pair $x\leq y$ of vertices in the first quadrant of levels $n_j$ and $2n_j$. By (M3) the three passage values between $0,x,y$ differ from their respective shapes by at most
$$
C M\sqrt{n_j\{K^\alpha+\log(2n_j)\}}
$$
simultaneously outside the stated exceptional event. Indeed the bias is covered by (M3), and the tail with a sufficiently large numerical constant is at most $2e^{-2K^\alpha}(2n_j)^{-6}$ per value. Sum over at most $(n_j+1)(2n_j+1)$ pairs and then over $j$. Since $j\leq J$, we can replace the expression in braces by $C(\alpha)K^\alpha$.

For points $x,y$ on such a geodesic set $p=x_1/n_j$ and $q=y_1/(2n_j)$. The fraction for the displacement $y-x$ is $2q-p$. Additivity of $L$ along the path gives
$$
0\leq D(p,q):=2f(q)-f(p)-f(2q-p)\leq C(F,\alpha)\sqrt{K^\alpha/n_j}\,.
\tag{M6}
$$
When $0\leq p\leq q\leq1/4$, (M5) gives
$$
D(p,q)\geq c(F)(q-p)^2 q^{-3/2}-C(F)q\log(2/q)\,,\qquad q>0\,.
\tag{M7}
$$
For the square root the bound follows by integrating $-(\sqrt z)''\geq(4(2q)^{3/2})^{-1}$ on $(0,2q]$ against the triangular kernel of area $(q-p)^2$, with continuity at zero. The three errors in (M5) are bounded by $C(F)q\log(2/q)$ because $0\leq p,2q-p\leq2q$. For fixed $p$, $D(p,q)$ is nondecreasing in $q\geq p$ on its admissible interval, by concavity of $f$.

Let $p_j$ be the fractions on the successive levels. If $p_j\leq P$ and $p_{j+1}>p_j$, set $q=\min(p_{j+1},P)$. By monotonicity the upper bound in (M6) still holds with this $q$. Thus (M7) implies
$$
q-p_j\leq C(F,\alpha)\left\{P^{5/4}\sqrt{\log(2/P)}
+P^{3/4}(K^\alpha/n_j)^{1/4}\right\}.
\tag{M8}
$$
We used that $z^{5/4}\sqrt{\log(2/z)}$ increases on $(0,1/4]$. Since $p_0=0$, even reaching $P$ by level $n_J$ would require the sum of the positive capped increases up to the first such index to be at least $P$. Dividing the sum of the bounds by $P$ gives at most
$$
C(F,\alpha)\left\{K^{\alpha-b_0/4}\sqrt{\log(2K^{b_0})}
+ K^{(\alpha-1+b_0)/4}\sum_{j\geq0}2^{-j/4}\right\}=o(1)\,.
$$
This proves the claim.

**Step 4. The terminal comparison and the increment, proved.** On $\{R_2\geq K\}$ extend the vertical segment along recovering edges to level $T=n_J$. This is possible by recovery. The path is a geodesic and $B(0,y)=L(0,y)$ at its endpoint $y$, since its weight equals the cocycle and the cocycle dominates all path weights. On the good event from Step 3, $y_1/T\leq P$ and $L(0,y)\leq T(m+\eta)$ for all large $K$ by continuity of $f$ at zero and the bound of Step 3 for the last pair. With $\ell=\lfloor(1-P)T\rfloor$, nonnegativity and additivity imply
$$
B(0,\ell e_2)\leq B(0,y)\leq T(m+\eta)\leq\ell(m+2\eta)\,.
$$
The last inequality holds for all large $K$ since $\ell/T\to1$. By (M4) this costs at most $C_s T^{-1/3}\sqrt{\log(2T)}\leq C_s'e^{-cK^\alpha}$. Interchanging coordinates proves the first part of (M1).

If $R_2=k<K$ then the path takes a recovering horizontal step after $k$ vertical ones. Comparing with the column starting at $e_1$ gives
$$
I_t\leq M+\sum_{j=0}^{k-1}(\omega_{je_2}-\omega_{e_1+je_2})\,.
$$
For the two-sided family this denotes the horizontal increment of the chosen version. The differences on the right are independent and centered with range in $[-M,M]$. For $u\geq 2M$ the probability that the right side exceeds $u$ for some $0\leq k<K$ is at most $K\exp\{-u^2/(8M^2 K)\}$ by bounded differences. No conditioning on $k$ is used. Given $\beta<1/3$, choose $3\beta/5<\alpha'<1/5$ in the run estimate and take $K=\lceil u^{5/3}\rceil$. Both probabilities are at most $C\exp(-cu^\beta)$. Enlarge $C$ on bounded ranges and interchange the axes to finish the proof.

**Alternative for finite moments, proved.** Step 2 can be omitted for this conclusion. Fix an arbitrarily large real $A>1$ and take $J=\lceil(A-1)\log_2 K\rceil$. In Step 3 use $K^{1/4}$ in place of $K^\alpha$ in the concentration error. Fix $\epsilon>0$ with $(A-1)\log_2(1+\epsilon)<1/4$. By Martin's $o(\sqrt p)$ expansion alone, for some $q_0>0$,
$$
D(p,q)\geq c(F,\epsilon)\sqrt q
\quad\text{if }0<q\leq q_0\text{ and }0\leq p\leq q/(1+\epsilon)\,.
$$
Indeed the normalized square-root gap has a positive minimum over $p/q\in[0,1/(1+\epsilon)]$, and all three errors divided by $\sqrt q$ tend uniformly to zero. Cap the new fraction at $q_0$ through the first crossing as in Step 3. At each increase the capped fraction is at most $(1+\epsilon)p_j+C(F,\epsilon)K^{1/4}/n_j$ by (M6). Thus through the first crossing it is at most $C(F,\epsilon)(1+\epsilon)^J K^{-3/4}=o(1)$, excluding the crossing. Step 4 now gives $\mathbb P(R_2\geq K)\leq C(F,s,A) K^{-A/3}\sqrt{\log(2K)}+C e^{-cK^{1/4}}$ since $K^A\leq T\leq2K^A$. Already $I_t\leq M(R_2+1)$ proves all finite moments.

## Proof of Corollary 2

Proved using [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](https://arxiv.org/pdf/2611.33433v1). The law is nonconstant with bounded positive and negative parts, so (A1) to (A3) there hold and $f$ is differentiable throughout $(0,1)$. This use of the preprint is consistent with [R19, Theorem 1(1)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md). By compactness and continuity (M2) is defined. Martin's expansion at the two endpoints gives a positive gain of order $\sqrt p$ over either endpoint, while the quadratic term changes by $O(p)$. Thus $t_*$ is interior. Differentiating at the maximizer gives $f'(t_*)=1-2t_*$ and maximality gives
$$
f(t_*)+f'(t_*)h-f(t_*+h)\geq h^2,\qquad -t_*\leq h\leq1-t_*\,.
$$
This excludes every closed nontrivial affine interval containing $t_*$. For each fixed direction, GRS, Theorem 3.1 and its proof on page 25, identify the limit with the cocycle of Theorem 5.2 since every interior point and both ends of every maximal linear segment are differentiability points. The expansion excludes a segment ending on an axis. At the selected exposed direction only case (i) is needed. Ergodicity follows also from being a factor of the horizontal i.i.d. shift. Apply Theorem 1 with $0<d<\min(t_*,1-t_*)$.

For the independence test write $I=I_{t_*}, V=V_{t_*}$ and $Z=I-V=B_{t_*}(e_2,e_1)$. The limit expression makes $Z$ independent of $\omega_0$. Recovery gives $I=\omega_0+Z_+$ and $V=\omega_0+(-Z)_+$. Both means exceed $m$ by the supporting-line argument of Step 1 at both endpoints, so each of $Z_+$ and $(-Z)_+$ is positive with positive probability. Consequently $\mathbb P(I>1)$ and $\mathbb P(V>1)$ are positive while $\mathbb P(I>1,V>1)=0$. This verifies failure of the outgoing independence of the classical Burke setting. The mass at the top is zero, below the directed site threshold, which is at least $1/2$ by counting paths. The sixth moment is $1/7$.

## What remains

The estimates above give no decay rate for the negative part of the adjacent covariance. For the selected direction the [R37, §9](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md) bound
$$
\operatorname{Cov}(B_{t_*}(0,me_1),B_{t_*}(me_1,(m+n)e_1))\geq-A(m+n)^\gamma
$$
for every $m,n\geq1$ with $A<\infty$ and $0\leq\gamma<1/4$ remains open here. The functional limit requires additional information.

