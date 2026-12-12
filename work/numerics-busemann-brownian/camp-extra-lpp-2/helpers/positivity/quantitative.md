# A logarithmic improvement in the projective criterion

Let the vertex weights on $\mathbb Z^2$ be independent uniforms on $[0,1]$, let $L$ omit the last vertex, let $g$ be the shape, and put $f(s)=g(s,1-s)$. Fix the smallest maximizer $t$ of $f(s)+(s-1/2)^2$. Use the cocycle $B$ in direction $(t,1-t)$ and let $\mu=\nabla g(t,1-t)$, $\rho=t/(1-t)$. For $j\in\mathbb Z$ put $S_j=B(0,je_1)-j\mu_1$, $v(j)=\mathbb E S_j^2$ and $I_j=B(je_1,(j+1)e_1)$. Use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) at its stated author scope, including the version 1 differentiability input.

Set $\gamma=1/1000$.

**Theorem 1.** Proved at author level using 01 as stated. We have
$$
 \limsup_{n\to\infty}\frac{v(n)}{n^{2/3}(\log(2+n))^{2\gamma}}=\infty\,. \tag{QP1}
$$

**Corollary 2.** Conditional on the specified predictor estimate. Fix either $b_n=\|\mathbb E[S_n\mid\sigma(I_i:i<0)]\|_2$ or $b_n=\|\mathbb E[-S_{-n}\mid\sigma(I_i:i\geq0)]\|_2$. If some $C<\infty$ satisfies $b_{2^k}\leq C2^{k/3}(1+k)^\gamma$ for every integer $k\geq0$, then $v(n)/n\to\sigma_B^2\in(0,\infty)$ and $n^{-1/2}S_{\lfloor n\cdot\rfloor}$ converges in law in $D[0,1]$ to $\sigma_B$ times standard Brownian motion.

We assume the contrary to (QP1) and sharpen the estimates of [04, (P2)](../../main/results/04-spread/proof.md) through the tenth power of a large scale. At the critical powers the transverse scale is $m^{3/5}$ and the reward scale is $m^{1/5}$. We will control logarithmic losses explicitly.

The ordinary centered slab maximum has strictly negative mean on this scale up to those losses, even after truncating large negative values. To see this, perturb the weights in a tube containing much of its optimizing path, then concatenate independent optima and use the sublinear growth of their fluctuations. Average the ordinary maxima over many scales to obtain a statistic with small positive deviations under the product law. Along the recovering path, the ordinary maxima dominate the path rewards whose averages telescope. The path must therefore sample environments exhibiting exceptionally positive deviations. Orthogonal site tests with coefficients depending on all strictly later levels show that sampling such deviations would force a higher variance than the assumed upper bound.

## Proof of Theorem 1

Assume throughout that $\sqrt{v(n)}\leq C_0 n^{1/3}(\log(2+n))^\gamma$ for all $n\geq1$. Failure of (QP1) implies this bound by increasing $C_0$ at the finitely many small lengths. Fix a sufficiently large integer $N$ and use
$$
 D=(\log N)^\gamma,\qquad \eta=N^{-10},\qquad a=7/16,\qquad
 G(l)=l^{1/3}+\eta l^a\,.
$$
All constants may depend on $C_0$, the selected direction and the law, uniformly in $N$. Positive constants $c,C$ may change between inequalities. In particular
$$
 \sqrt{v(l)}\leq C D l^{1/3}\quad(1\leq l\leq N^{20000}),\qquad
 \sqrt{v(l)}\leq C D G(l)\quad(l\geq1)\,. \tag{QP0}
$$
The second follows above the cutoff by $a-1/3>1/10$.

### 1. Slab estimates

For a slab of $m\geq1$ rows, use $k_0=\lfloor\rho m\rfloor$ and let
$$
\begin{aligned}
 R_x(k)&=L((x,0),(x+k,m-1))+\omega_{(x+k,m-1)}-\mu_1 k-\mu_2m,\\
 F_x(k)&=B((x+k_0,m),(x+k,m))-\mu_1(k-k_0),\\
 U_x&=\max_{k\geq0} R_x(k),\\
 H_x&=B((x,0),(x+k_0,m))-\mu_1k_0-\mu_2m
      =\max_{k\geq0}\{R_x(k)-F_x(k)\}\,.
\end{aligned}
$$
Here and below the exit columns and displacements are integers. The maximizers of $U_x$ and $H_x$ are unique almost surely by the independent continuous weights in the slab conditional on the higher rows. Write $J$ for the maximizer of $U_0$ and $K=K_m$ for the maximizer of $H_0$. This is the first entrance column at row $m$ of the path from zero following recovering edges. Suppress the zero subscript. Put
$$
 Q=1+\mathbb E|F(K)|+\mathbb E|U|,\quad
 Y=1+\mathbb E|J-\rho m|+\mathbb E|K-\rho m|,\quad
 W=\sqrt{mQ}\,.
$$
A subscript $m$ will distinguish heights as needed. Since $H=R(K)-F(K)$ has mean zero, $\mathbb E R(K)=\mathbb E F(K)$. The independent slab comparison [03, (E4), (E5) and (E6)](../../main/results/03-exits/proof.md) gives the representation above, $\mathbb E U\leq0$, $\mathbb E|R(K)|\leq Q$ and for every integrable nonnegative integer rule $L'$ using the slab and independent randomization,
$$
 \mathbb E R(L')\geq-b
 \quad\Longrightarrow\quad
 |\mathbb E L'-\rho m|\leq C(\sqrt{mb}+b)
 \qquad(b\geq0)\,. \tag{QP2}
$$
Here are the details. The shape deficit at every real $k\geq0$ satisfies
$$
 \Delta_m(k)=\mu_1 k+\mu_2m-g(k,m)
 \geq (1-t)^2(k-\rho m)^2/(k+m)
$$
by the supporting parabola of 01 and homogeneity. Concatenate independent translates of the rule $L'$ on successive slabs of height $m$, translating each slab to start at the preceding exit. The displacements and rewards in the slabs are independent identically distributed pairs. Their means are finite since uncentered rewards are between zero and $L'+m$. The concatenated up-right path has weight no larger than $L$ at the resulting random endpoint. Divide by the number of slabs and apply the strong law and the shape upper bound to obtain $\mathbb E R(L')\leq-\Delta_m(\mathbb E L')$. For random endpoints the required shape upper bound follows from (M3) of 01, summed over all endpoints at each level with deviation a fixed positive fraction of the level, then Borel–Cantelli and continuity of $g$. On $k\leq(4\rho+4)m$ the deficit is at least $c(k-\rho m)^2/m$, and above that range it is at least $c(k+m)$. These two cases give (QP2).

Cocycle domination bounds each $R_x(k)-F_x(k)$ by $H_x$. A recovering path reaches row $m$ almost surely by the finite horizontal run bound at every start in (M1) of 01, and its first entrance realizes equality. Applying the preceding shape comparison to $J$ gives $\mathbb E U\leq0$ once integrability is checked. Since $U-R(K)\geq0$ and $\mathbb E R(K)=\mathbb E F(K)$, we have $\mathbb E|R(K)|\leq\mathbb E|U|+\mathbb E[U-R(K)]\leq Q$.

The rule can depend on a fixed external profile. The test (QP2) then uses expectation over the slab with this profile fixed. Above a sufficiently large constant times $m$, [03, Step 1](../../main/results/03-exits/proof.md) gives $\mathbb P(R(k)>-c(k+m))\leq C e^{-c(k+m)}$ and an exponential tail for $J$. Indeed the far linear deficit and (M3) apply to $R(k)$ since the final vertical step is an admissible last step, and $U\geq -\mu_2 m$. For $K$ we use [03, (E7)](../../main/results/03-exits/proof.md). If $K\geq u\geq m^2$ then a run of at least $\lfloor u/m\rfloor$ horizontal steps starts among the first $(\lfloor u\rfloor+1)m$ possible sites. By (M1) this has probability at most $C m(u+1)\exp(-c\lfloor u/m\rfloor^{1/6})$. These tails justify the integrability assertions, also using $F(K)=R(K)-H$.

Let $a_0=87/200<a$, $p=4/3$ and $M_l=\max_{|j|\leq l}(-S_j)$ for $l\geq1$. The dyadic argument of [03, (E13)](../../main/results/03-exits/proof.md) gives
$$
 \left\|\max_{|j|\leq l}|S_j|\right\|_2\leq C l^{a_0}\,. \tag{QP3}
$$
Indeed round $l$ up to a power of two. For a dyadic length $d\leq l$ the maximum of the absolute sums over the $l/d$ aligned intervals has $L^2$ norm at most $C l^{1/2}d^{-1/6}(\log(2l))^\gamma$ by the variance assumption. By the triangle inequality and every fixed $b>2$ it also has norm at most $C_b l^{1/b}d^{1-1/b}$ by the moments of 01. Each prefix uses at most one interval of each length. Sum the second estimate up to $d=l^{3/7}$ and the first above it. Both geometric sums cost at most $C_b l^{3/7+1/b}$. Take $b$ so large that $3/7+1/b<a_0$. The negative side follows by writing a suffix as a whole interval minus a prefix and using stationarity. In particular $Q=o(m)$. The contribution from $|F(K)|$ is $O(m^{2a})$ by (QP3) up to a constant times $m^2$, and the contribution from larger dyadic annuli is bounded by Cauchy–Schwarz and (E7). For $\mathbb E|U|$ the exponential tail of $J$ handles $J>Cm$. In the remaining range the upper deviations of $R(k)$ use the supporting upper plane and (M3) of 01. A union bound and integration cost $O(\sqrt{m\log(2m)})$. The lower deviations use $U\geq R(k_0)$, (M3) and the bounded difference between $g(k_0,m-1)$ and $\mu_1 k_0+\mu_2 m$ by local Lipschitz continuity of the concave shape.

The tilted comparison of [the diffusivity note, Step 1, (AD4)](../../main/notes/diffusivity/REPORT.md) gives
$$
 Y\leq CW\,. \tag{QP4}
$$
Here is the argument. For $\lambda=c\sqrt{Q/m}$ with sufficiently small $c>0$, the two tilted maxima $A_\pm=\max_k\{R(k)\pm\lambda(k-\rho m)\}$ have means at most $C\lambda^2m$ by [03, (E4) and (E5)](../../main/results/03-exits/proof.md), completing the square for $k\leq C m$ and using the far linear deficit otherwise. Their maximizers are integrable by the same exponential tail argument as for $J$. Since $A_++A_-\geq2U$, the means are also bounded below by $-CQ$, and $\mathbb E|A_++A_-|\leq CQ$. The increasing functions $A_-$ and $\operatorname{sgn}(A_+-\mathbb E A_+)$ of the independent slab weights have nonnegative covariance by Harris's inequality, first for finite maxima and then by truncation. Hence $\mathbb E|A_+-\mathbb E A_+|\leq\mathbb E|A_++A_- -\mathbb E(A_++A_-)|$, and likewise for $A_-$. Now use $\lambda|L'-\rho m|\leq\max(A_+,A_-)-R(L')$ for $L'=J,K$.

### 2. A bound with controlled logarithmic losses

Put
$$
 A=\max\left(D,\sup_{l\geq1}\|M_l\|_p/G(l)\right)\,.
$$
This is finite by (QP3). We prove that
$$
 Q+\|R(K)\|_{101/100}+\|U\|_{101/100}
 \leq C A G(W)\,. \tag{QP5}
$$

First let $q=51/50$, and write $\mathbb E_s$, $\mathbb P_s$ for expectation and probability conditional on the entire upper row profile. Set $z=\mathbb E_s[U-R(K)]\geq0$. Its mean is at most $Q$. Choosing $K$ when $K-\rho m\geq l$ and $J$ otherwise gives conditional mean reward at least $-Q-z$ and conditional mean displacement from $\rho m$ at least $l\mathbb P_s(K-\rho m\geq l)-Y$. Use (QP2) and also the opposite choice for the lower tail. Thus $q_l=\mathbb P_s(|K-\rho m|\geq l)$ satisfies
$$
 l q_l\leq C(Y+\sqrt{m(Q+z)}+Q+z)\,.
$$
For $l\leq C_1m$ this implies $\|q_l\|_2\leq C(C_1) W/l$. Indeed if $Q+z\leq m$ then the square root absorbs $Q+z$, and otherwise use $q_l\leq1$. For $l>C_1m$ with $C_1$ sufficiently large we have $\mathbb E q_l\leq C Q/l$ by the far exponential reward bound and $\mathbb E|R(K)|\leq Q$.

For $|K-\rho m|\leq W$ the $L^q$ cost of $(-F(K))^+$ is at most $CA G(W)$ by the definition of $A$. On the annulus $l<|K-\rho m|\leq2l$ for $l=2^jW\leq C_1m$ it is bounded by
$$
 C A G(l)\|q_l\|_{p/(p-q)}^{1/q}
 \leq C A G(l)(W/l)^{2(1/q-1/p)}\,.
$$
This follows by conditioning on the profile and applying Hölder to its maximum about $k_0$ out to radius $2l+1$. We used $q_l\leq1$ and $p/(p-q)>2$. Since $2(1/q-1/p)>a$, the sum costs at most $CA G(W)$. On the remaining annuli use (QP3) and the unconditional tail, at a total cost at most $C m^{a-r}Q^r$, where $r=1/q-1/2>a$. Also $\|F(J)\|_2\leq C D G(Y)$ by independence of $J$ and the top profile and (QP0), since $2a<1$. The inequalities
$$
 F(K)\leq U-H\leq F(J),\qquad
 0\leq U-R(K)\leq F(J)-F(K)
$$
therefore bound each of $\|F(K)\|_q,\|U-H\|_q,\|U-R(K)\|_q$ by $C(A G(W)+m^{a-r}Q^r)$.

For the ordinary maximum use the disjoint occurrence argument of [04, Step 2, (P10)](../../main/results/04-spread/proof.md). For every integer $d\geq1$ and real $u$ this gives
$$
 \mathbb P(U>u,U_d>u)\leq\mathbb P(U>u)^2+2Y/d\,. \tag{QP5a}
$$
Two maximizing paths that meet must have a common suffix by uniqueness of the ordinary optimizer from their meeting point. A shared final column costs probability at most $2Y/d$ by Markov's inequality on the two displacements from their respective characteristics. Otherwise both events have disjoint witnessing paths. For independent fair bits, write $A\square B$ for disjoint occurrence of two increasing events via disjoint sets of ones certifying them. The zero section of $A\square B$ in the last bit equals $A_0\square B_0$ and the one section lies in $(A_1\square B_0)\cup(A_0\square B_1)$, whose intersection contains $A_0\square B_0$. Induction gives
$$
 \mathbb P(A\square B)\leq
 \tfrac12\{\mathbb P(A_1)\mathbb P(B_0)+\mathbb P(A_0)\mathbb P(B_1)\}
 \leq\mathbb P(A)\mathbb P(B)\,.
$$
Restrict the column range and truncate each uniform weight's binary expansion from below. Two disjoint paths above the strict threshold supply disjoint witnesses for the finite approximations once the range and precision are large enough. This proves (QP5a).

If $Q_U$ denotes the lower quantile of $U$ and $w(s)=Q_U(1-s)-Q_U(s)$, then taking $d=\lceil32Y/s\rceil$ gives
$$
 s\{w(3s/4)-w(s)\}\leq
 C s^{1-1/q}\|U-H\|_q+C D s^{1/2}G(d)
 \qquad(0<s\leq1/2)\,.
$$
In detail, the events $U>Q_U(1-3s/4), U_d\leq Q_U(1-s)$ and $U\leq Q_U(3s/4), U_d>Q_U(s)$ each have probability between $s/16$ and $s$ by (QP5a) and continuity of the distribution of $U$, which has the independent summand $\omega_0$. For example the upper-tail disagreement before imposing the lower threshold on $U_d$ has probability at least $(3s/4)(1-3s/4)-s/16$, and imposing that threshold removes at most $s/4$. The same computation for the lower tail uses the complement and identical marginals. Integrate $|U-U_d|$ over each, bounding the two comparison errors by Hölder and $H-H_d$ by the two centered row sums of length $d$ using Cauchy–Schwarz. Since $G(d)\leq C s^{-a}G(Y)$ and $1/q>1/2+a$, geometric summation from $s=1/2$ down gives $w(s)\leq C s^{-1/q}(\|U-H\|_q+D G(Y))$. Integration gives $\|U-Q_U(1/2)\|_{101/100}\leq C(\|U-H\|_q+D G(Y))$. The absolute value of the mean of $U$ is at most $\mathbb E|U-H|$ because $\mathbb E H=0$. Consequently $Q\leq C(A G(W)+m^{a-r}Q^r)$. Since $r<1$ and $a-r<0$, the last term is bounded by $Q/2+C'$ after including its constant. Substitution proves (QP5).

### 3. Closing the maximum estimate

We prove $A\leq C D^{12/5}$. Let $T$ be an integer in $C_* D^2\leq T\leq N^{10001}$, for sufficiently large $C_*$. Following [04, Step 4, (P16)](../../main/results/04-spread/proof.md), we show there is an integer $m\in[T,2T]$ and nonnegative integers $b_-<b_+$ such that
$$
 b_+-b_-\geq c D^{-6/5} T^{3/5},\qquad
 \mathbb P(K_m\leq b_-)\geq 1/16,\qquad
 \mathbb P(K_m\geq b_+)\geq1/16\,. \tag{QP6}
$$
That step only needs $\mathbb E K_{2T+1}\leq C T$ from (QP4), the uniform law and $v(h)\leq C D^2 h^{2/3}$ on the required lengths $h$. Here are the details, using the site identity (QP17) below, whose proof is independent of this step. Let $a_j$ be an integer median of $K_j$ for $T\leq j\leq 2T$. Suppose that $\mathbb P(|K_j-a_j|\geq h)\leq 1/8$ on every such row. Write $\phi(u)=u(1-u)$. The number of vertices of the path $\Gamma_0$ before row $2T+1$ has mean at most $C_3 T$ by (QP4). Some $s_0>0$ then satisfies
$$
 \mathbb E\sum_{j=T}^{2T}\mathbf1_{\{\phi(\omega_{(K_j,j)})<s_0\}}\leq(T+1)/4
$$
for all large $T$. Indeed the path before that row has length at most $R=\lceil32 C_3 T\rceil$ except with probability at most $1/32$. For paths of $R$ vertices, the probability some path has at least $T/8$ such small values is at most $4^R\mathbb P(\phi(\omega_0)<s_0)^{T/8}$ by counting paths and subsets. Choose $s_0$ so this tends to zero. Shorter paths can be extended.

Take $\psi$ equal to the identity on $[-2,2]$, extended with slope $-\beta$ to zero on each side and set zero thereafter, with a fixed small $\beta>0$. Test against
$$
 X=\sum_{j=T}^{2T}\sum_{i\geq0}\psi((i-a_j)/h)(2\omega_{(i,j)}-1)\,.
$$
Its variance is at most $C(\beta)Th$. By (QP17) with deterministic multipliers and translation of the second start,
$$
 \mathbb E[S_h X]=
 \mathbb E\sum_{(i,j)\in\Gamma_0,\ T\leq j\leq2T}
 \phi(\omega_{(i,j)})\big[\psi((i-a_j)/h)-\psi((i-a_j)/h+1)\big]\,.
$$
The bracket is $-1$ at the entrances with $|K_j-a_j|<h$, and at most $\beta$ everywhere. The expected number of these entrances with $\phi\geq s_0$ is at least $(T+1)/2$. Hence $\mathbb E[S_h X]\leq-s_0 T/2+\beta C_3 T/4\leq-s_0 T/4$ on choosing $\beta$ small. Thus $v(h)\geq c T/h$ by Cauchy–Schwarz. Taking $h=\lfloor c'D^{-6/5} T^{3/5}\rfloor$ with small $c'>0$ gives a contradiction, taking $C_*$ large enough that rounding loses at most a factor of two. On the row where concentration fails one tail at distance $h$ from its median has probability greater than $1/16$. Take the median and that threshold in increasing order. Both thresholds in (QP6) are within $C W_m$ of $\rho m$ by (QP4).

For this height, for every integer $b_-\leq y\leq b_+$,
$$
 \mathbb P(R_0(y)\geq-C A G(W_m))\geq c_5\,. \tag{QP7}
$$
For clarity we give the argument of [04, Step 5](../../main/results/04-spread/proof.md) with the present bounds. Each of the two ranges $k\geq b_+$ and $k\leq b_-$ with $|k-\rho m|\leq C W_m$ contains an ordinary exit of reward at least $-C Q_m$ with probability at least $1/32$ by (QP4), (QP6) and $\mathbb E|R(K)|\leq Q_m$. Rotate the second event by a half turn about $(y/2,(m-1)/2)$. Both events are increasing, so with probability at least $1/1024$ there are $k\geq b_+$ and $l\leq b_-$ in these ranges with $R_0(k),R_{y-l}(l)\geq-C Q_m$. Choose the least witnesses. Their paths must intersect by their opposite order at the two ends, so exchanging tails gives
$$
 R_0(y)+R_{y-l}(k-y+l)\geq-2 C Q_m\,.
$$
By cocycle domination $R_{y-l}(k-y+l)\leq H+F(k)-S_{y-l}$. On the event considered, the integral of the positive part of this upper bound is at most $C A G(W_m)$. Indeed $\mathbb E|H|\leq 2Q_m$, $k$ uses only the slab so the integral of $|F(k)|$ costs $C D G(W_m)$, and $0\leq y-l\leq C W_m$ allows use of $M_{C W_m}$. This proves (QP7) by (QP5) and Markov's inequality with $c_5=1/2048$.

Write $F^*(y)=B((0,m),(y,m))-\mu_1 y$, $M_l^*=\max_{|y|\leq l}(-F^*(y))$ and $V_x=B((x,0),(0,m))+\mu_1 x-\mu_2 m$. Thus $V_x=\max_{k\geq0}\{R_x(k)-F^*(x+k)\}$ and $V_{x_*}=H_{x_*}$ for $x_*=-\lfloor\rho m\rfloor$. For $u\geq1$ put $R=\max(\sqrt{mu},u)$. The deterministic implication in [04, Step 6, (P19) to (P21)](../../main/results/04-spread/proof.md) gives constants $c_6,\delta_0>0$ such that
$$
 Q_m/u+(Y_m+W_m)/R\leq c_6,\quad
 M_{2^{j+1}R}^*\leq\delta_0 2^j u\quad(j\geq0)
 \quad\Longrightarrow\quad
 \mathbb P_s(V_{x_*}>u/2)<c_5/2\,. \tag{QP8}
$$
Indeed that implication uses only (QP2), $\mathbb E|U|\leq Q_m$ and $\mathbb E|J-\rho m|\leq Y_m$. For $U_{x_*}>u/4$ use the bound $4Q_m/u$. Otherwise an exit achieving $V_{x_*}>u/2$ under the profile restrictions must have terminal column $y$ with $|y|>R$ if $\delta_0<1/4$. Fix one sign and one annulus $l<|y|\leq2l$, $l=2^jR$, and let $r$ be the conditional probability of this event. The ordinary reward of the chosen path is at least $-\delta_0 u l/R$. Use this path there and the ordinary optimizer otherwise. Its conditional mean reward is at least $-2Q_m-r\delta_0 u l/R$ and its absolute mean displacement from the characteristic is at least $r(l-1)-Y_m$. By (QP2),
$$
 r l\leq C\big(Y_m+W_m+Q_m+\sqrt{mr\delta_0 u l/R}+r\delta_0 u l/R\big)\,.
$$
Absorb the last term using $u\leq R$ and small $\delta_0$. Bound the square-root term, including its constant, by $rl/4+C'\delta_0 m u/R\leq rl/4+C'\delta_0 R$. Summing $r\leq C(Y_m+W_m+Q_m+\delta_0 R)/l$ over the dyadic annuli and both signs gives (QP8) on taking $\delta_0$ and $c_6$ small enough. If $u>m$ then (QP3) bounds the probability of failure of the profile conditions by $C u^{-2(1-a)}$.

Fix $0<d<1$ and $0<\lambda<1$ to be chosen in this order. For each integer $L$ in $C_{d,\lambda}D^3\leq L\leq N^{5000}$, with sufficiently large $C_{d,\lambda}$, and each
$$
 d A G(L)\leq u\leq L^{11/10}
$$
take $T=\lfloor\lambda L^2/u\rfloor$ and choose $m,b_\pm$ by (QP6). Here $T\geq\lfloor\lambda L^{9/10}\rfloor$ and $T\leq d^{-1}L^{5/3}$, so (QP6) applies. We can take $Q_m/u$ arbitrarily small uniformly in $\eta,L,u$ by taking $\lambda$ small enough given $d$. Indeed for $s=Q_m/u$, (QP5) gives
$$
 s\leq (C/d) G(L\sqrt{2\lambda s})/G(L)
 \leq (C/d)\max\{(2\lambda s)^{1/6},(2\lambda s)^{a/2}\}\,.
$$
The same argument now makes $A G(W_m)/u$ arbitrarily small. Thus $Y_m+W_m\leq C\sqrt{mQ_m}$ is arbitrarily small relative to $R$ and to $L$. This ensures the first requirement of (QP8), $C A G(W_m)\leq u/4$ in (QP7), and $|b_\pm-\rho m|\leq L/2$.

When $M_L^*\geq u$ choose the least $y\in[-L,L]$ witnessing this. For each integer $x\in[y-b_+,y-b_-]$, (QP7) gives $\mathbb P_s(V_x\geq3u/4)\geq c_5$. Outside the exceptional set of profiles in (QP8), this gives conditional probability at least $c_5/2$ for $V_x-V_{x_*}\geq u/4$. The interval contains at least $c D^{-6/5}T^{3/5}$ integers and lies within $2L$ of $x_*$. On the other hand
$$
 \sum_{|x-x_*|\leq2L}\mathbb E(V_x-V_{x_*})^2
 =\sum_{|k|\leq2L}v(k)\leq C D^2 L^{5/3}\,.
$$
For $u\leq m$ we have $R\leq\sqrt{2\lambda}L$. Using (QP8) and the law of $M^*$ gives
$$
 \mathbb P(M_L\geq u)
 \leq C D^{16/5}\lambda^{-3/5}L^{7/15}u^{-7/5}
 +\sum_{j\geq0}\mathbb P(M_{2^{j+1}\sqrt{2\lambda}L}>\delta_0 2^j u)
 + C u^{-2(1-a)}\,. \tag{QP9}
$$
Here the last term alone covers the profile exception if $u>m$.

Integrate with $p u^{p-1}$ over the indicated range. Since $p=4/3<7/5$, the first term costs at most $C(d,\lambda)D^{16/5}L^{7/15-1/45}=C(d,\lambda)D^{16/5}L^{4/9}$. The last costs at most $C L^{(11/10)(p-2+2a)}=C L^{11/48}$. For the middle term use the full tail integral on every summand. It costs at most
$$
 C A^p\sum_{j\geq0}2^{-jp} G(2^{j+1}\sqrt{2\lambda}L)^p
 \leq C \lambda^{p/6} A^p G(L)^p\,.
$$
We used $G(2^{j+1}\sqrt{2\lambda}L)\leq C2^{ja}\lambda^{1/6}G(L)$. The range below $d A G(L)$ costs at most $d^p A^p G(L)^p$. The range above $L^{11/10}$ costs at most $C$ by the twentieth moment of the increments and $20+(11/10)(p-20)<0$. These bounds also cover an empty integration range. Thus
$$
 \|M_L\|_p^p/G(L)^p\leq
 (d^p+C\lambda^{p/6})A^p+C(d,\lambda)D^{16/5}\,.
$$
The same estimate holds outside this range. For $L<C_{d,\lambda}D^3$ use (QP3) and $G(L)\geq L^{1/3}$, giving ratio before the $p$th power at most $C_{d,\lambda}D^{3(a_0-1/3)}$. For $L>N^{5000}$ use $\eta L^a\geq L^{a_0}$ and (QP3). For every noninteger radius the ratio is bounded above by its value at the integer part. Choose $d$ and then $\lambda$ so that the coefficient of $A^p$ is below $1/2$. The supremum bound and $D^p\leq D^{16/5}$ yield $A\leq C D^{12/5}$.

Consequently, for $1\leq m\leq N^{10}$,
$$
 Q_m+\|R(K_m)\|_{101/100}+\|U\|_{101/100}\leq C D^3 m^{1/5},\qquad
 Y_m\leq C D^{3/2}m^{3/5}\,. \tag{QP10}
$$
Indeed $W_m\leq C m$ by the preliminary estimate $Q_m=o(m)$, and $G(l)\leq C l^{1/3}$ up to $N^{11}$. Hence by (QP5), $Q_m\leq C D^{12/5}(m Q_m)^{1/6}$, giving $Q_m\leq C D^{72/25} m^{1/5}$. Conclude using (QP5) and (QP4).

### 4. Fluctuations in an ordinary slab

First we extend (QP10) to exits of nearly optimal paths. At height $1\leq m\leq N^{10}$ with a tolerance $e\geq0$ let
$$
 L_e\in\operatorname*{arg\,max}\{|k-\rho m|:R(k)-F(k)\geq H-e\}\,,
$$
taking the least index in case of ties. The set is finite almost surely by the far reward estimate and the ergodic theorem for the top profile. We claim
$$
 \mathbb E|L_e-\rho m|\leq C\big(\sqrt{m(D^3m^{1/5}+e)}+D^3m^{1/5}+e\big)\,. \tag{QP11}
$$
First maximize with $k$ bounded by a deterministic integer, adding $K$ to the candidate set, and denote the choice by $L'$. It has finite expectation. Put $z=\mathbb E_s[U-R(L')]$ and $B'=Q+e+\mathbb E z$. These are finite by integrability of $R(K)$ and the truncation. Choosing $L'$ in either one-sided tail and $J$ otherwise, as in Step 2, gives
$$
 \|\mathbb P_s(|L'-\rho m|\geq l)\|_2\leq C\sqrt{mB'}/l
 \qquad(l\leq C_1m)\,.
$$
For $l>C_1m$ use $\mathbb E|R(L')|\leq C B'$ and the far exponential estimate, giving unconditional probability at most $C B'/l$. Consequently
$$
 \mathbb E(-F(L'))^+\leq C D^{12/5}(m B')^{1/6}+C m^{a-1/2}(B')^{1/2}\,.
$$
Indeed use $\|M_l\|_p\leq C D^{12/5}l^{1/3}$ up to radius $\min(\sqrt{m B'},2C_1 m)+1$ by Step 3. On successive dyadic annuli starting at this minimum and of inner radius $l\leq C_1m$ the bound is $C D^{12/5} l^{1/3}(\sqrt{mB'}/l)^{1/2}$ by conditioning, and for radii above $C_1m$ it is $C l^a(B'/l)^{1/2}$ by (QP3). Both sums converge. Since $0\leq U-R(L')\leq F(J)+e-F(L')$ and $\mathbb E F(J)=0$, we have
$$
 B'\leq Q+2e+C D^{12/5}(mB')^{1/6}+C m^{a-1/2}(B')^{1/2}
 \leq C(D^3m^{1/5}+e)+B'/2\,.
$$
Finally choose $L'$ on $L'\geq\rho m$ and $J$ otherwise and then interchange the two ranges. Each choice has mean ordinary reward at least $-B'$. Applying (QP2) and adding the two bounds with $2Y$ bounds $\mathbb E|L'-\rho m|$ by the right side of (QP11). Let the truncation increase and apply monotone convergence to the maximum distance.

A path from the origin through a point $(i,j)$ of level $l=i+j$ with $|i-tl|\geq r$ must have a first entrance with displacement from the characteristic at least $r-2\rho$ at one of the two rows
$$
 m_-=\lfloor(1-t)l\rfloor,\qquad m_+=m_-+1\,.
$$
Indeed if $i-tl\leq-r$, then $j\geq m_-$ and the entrance there is at most $i$. For the opposite sign the entrance at $m_+$ is at least $i$ since $j<m_+$. Restrict attention to paths following recovering steps after a finite prefix, so every row is reached. Suppose the sum of a path's nonnegative cocycle excesses $B(z,z')-\omega_z$ is at most $e$, where $z'$ is the next vertex. Each first entrance then has reward with the top profile within $e$ of the maximum by additivity. By (QP11), for all sufficiently large $l\leq N^9$, the probability that some such path has the deviation above is at most
$$
 C\big(\sqrt{l(D^3l^{1/5}+e)}+D^3l^{1/5}+e\big)/r
 \qquad(r\geq 4\rho+1)\,. \tag{QP12}
$$

From now on $U_m$ denotes the ordinary maximum starting at zero for height $m$, so the subscript is the height. Write $P$ for the product law. We assert
$$
 P(|U_m|\geq cD^{-3/4}m^{1/5})\geq c
 \qquad (N^{1/10}\leq m\leq N)\,. \tag{QP13}
$$
Take an ordinary optimizer realizing $U_m$ with its final vertical step to $(J,m)$, then continue by recovering steps. Its total cocycle excess is $H-U_m+F(J)$, a nonnegative variable with mean $-\mathbb E U_m\leq Q_m$ by independence of $J$ and the upper profile. By (QP10), it is at most $e=C_1' D^3m^{1/5}$ except with probability $1/16$, for sufficiently large $C_1'$. At levels $\lceil m/2\rceil\leq l<m$ take the deterministic strip
$$
 i+j=l,\qquad |i-tl|\leq C_2' D^{3/2}m^{3/5}\,.
$$
By (QP12), the expected fraction of these levels where some path of excess at most $e$ misses the strip is at most $C(C_1')/C_2'$. Choose $C_2'$ so large that this fraction exceeds $1/4$ with probability at most $1/16$. There is also a fixed $s>0$ such that with probability at least $15/16$ every path from zero has $\phi(\omega_z)\geq s$ on at least $3/4$ of the indicated levels for large $m$. This follows from the path and subset count of Step 3 with failure probability at most $4^m P(\phi(\omega_0)<s)^{\lfloor m/2\rfloor/4}$.

Raise the weights in the strip by the increasing map $u\mapsto u+\alpha\phi(u)$ with $\alpha=D^{-3/4}m^{-4/5}$. This gives a product law absolutely continuous with respect to $P$. The squared $L^2(P)$ norm of the density at a single raised vertex is
$$
 \int_0^1 (1+\alpha(1-2u))^{-1}\,du\leq 1+C\alpha^2
$$
by expansion to first order with bounded remainder for $\alpha\leq1/2$. The number of raised sites is at most $C D^{3/2}m^{8/5}$, so the squared norm of the product density is at most a constant. With probability at least $3/4$, the original ordinary optimizer gains at least $(s/5)D^{-3/4}m^{1/5}$, since all tested levels occur before its endpoint. Either the original absolute value already exceeds one third of this bound with probability at least $1/4$, or with probability at least $1/2$ the raised maximum exceeds one third of the bound. Cauchy–Schwarz with the product density proves (QP13).

### 5. Independent tests of ordinary slab maxima

For $N^{1/10}\leq m\leq N$ we have
$$
 \mathbb E\max\{U_m,-D^{17}m^{1/5}\}\leq-cD^{-8}m^{1/5},
 \qquad \|U_m^+\|_{9/2}\leq C D^3m^{1/5}\,. \tag{QP14}
$$

First put $k=\lceil D^{13}\rceil$. Concatenate $k$ independent ordinary optima of successive $m$-row slabs, each starting at the entrance selected by the preceding optimum. The maxima divided by $m^{1/5}$ are independent copies of $X=U_m/m^{1/5}$ by translation and slab independence. Their sum is bounded above by $U_{km}/m^{1/5}$. By (QP10) and a union bound all $k$ copies are at least $-D^{17}$ with probability $1-O(k D^{-14})=1-o(1)$. Given this event they are independent with the law of $V$ defined as $X$ conditioned on $X\geq-D^{17}$. Thus, using (QP10) for $km\leq N^{10}$,
$$
 \mathbb E\Big(\sum_{i=1}^k V_i\Big)^+ \leq C D^3 k^{1/5}
$$
for independent copies $V_i$. By (QP13), $\mathbb E|V|\geq cD^{-3/4}$. For $b=\mathbb E V$ we have
$$
 \mathbb E\left|\sum_{i=1}^k(V_i-b)\right|\geq c\sqrt{k}\,\mathbb E|V-b|\,.
$$
Indeed the left side dominates half the expectation with $b$ replaced by independent copies $V_i'$. The differences are symmetric, so one can multiply them by independent fair signs. For fixed coefficients the expected absolute value of the signed sum is at least a constant times their Euclidean norm by the second and fourth moments and Hölder's inequality. The norm is at least $k^{-1/2}\sum_i|V_i-V_i'|$, and Jensen's inequality concludes.

The positive part of a centered sum has half its absolute first moment. Fix $c_1=1$. If $b\geq-c_1D^{-8}$, then
$$
 \mathbb E\Big(\sum_i V_i\Big)^+
 \geq c\sqrt{k}\,(\mathbb E|V|-|b|)-k c_1 D^{-8},
 \qquad b\leq C D^3 k^{-4/5}\,.
$$
Thus $|b|\leq c_1D^{-8}+C D^{-37/5}=o(D^{-3/4})$. This contradicts the previous upper bound since $D^{-3/4}\sqrt{k}\geq D^{23/4}$, $D^3 k^{1/5}=O(D^{28/5})$, and $kD^{-8}=O(D^5)$. Hence $b\leq-c D^{-8}$. The clipped law has mean at most $b$, proving the first assertion.

For the second let $A_1=C D^3$ bound $\mathbb E|U_s|/s^{1/5}$ for $1\leq s\leq N^{10}$ and take $A_1\geq1$. For $200\leq u\leq N^{6/5}$ put $k=\lfloor(u/100)^5\rfloor$, so $km\leq N^{10}$. Write $p_u=P(U_m>u A_1 m^{1/5})$. At the start of slab $i=0,\ldots,k-1$ follow the optimum from zero through $im$ rows and start a new $m$-row optimum there. Use the convention $U_0=0$ with no displacement. Call the trial successful if this latter optimum exceeds $u A_1 m^{1/5}$. The success indicators are independent with common probability $p_u$, because the next slab is independent of all preceding rows and gives this conditional probability at the chosen starting column.

After a success, concatenate the prefix, the successful segment and the optimum for the remaining $(k-i-1)m$ rows starting at the end of this segment. Given the success of this trial alone, the preceding optimal prefix and the following optimal suffix have their usual marginal laws, by the constant conditional probability of success and independence of rows after the segment. With conditional probability at least $9/10$ both rewards exceed $-u A_1 m^{1/5}/4$ by Markov's inequality and $k^{1/5}\leq u/100$. Let $Z$ count such good successes. On $\{Z>0\}$ we have $U_{km}>u A_1m^{1/5}/2$, an event of probability at most $1/50$. Since $Z$ is bounded by the total number of successes, Cauchy–Schwarz gives
$$
 (9k p_u/10)^2\leq (\mathbb E Z)^2\leq
 P(Z>0)\mathbb E Z^2\leq(kp_u+k^2p_u^2)/50\,.
$$
Therefore $p_u\leq C/k\leq C u^{-5}$. For $u>N^{6/5}$, $U_m\leq m+J$, and the exponential tail for $J$ beyond $C m$ gives the same bound for large $N$. Integrating proves the $9/2$ moment estimate.

### 6. A statistic of many ordinary slabs

Let $\mathcal L$ be the set of powers of two in $[N^{1/10},N^{1/2}]$ and $q_* = |\mathcal L|\geq c\log N$. For each $L\in\mathcal L$ write
$$
 u_L(x)=\max\{x/L^{1/5},-2D^{17}\},\qquad
 f_L=\frac1L\sum_{n=L}^{2L-1}u_L(U_n),\qquad
 f'_L=\frac1L\sum_{n=L}^{2L-1}u_L(U_n-\omega_0)\,.
$$
By (QP14), $\mathbb E f_L\leq-cD^{-8}$ since $2L^{1/5}\geq n^{1/5}$, and $\|f_L\|_{9/2}\leq C D^{17}$. Define
$$
 h=\left(\frac1{q_*}\sum_{L\in\mathcal L}(f'_L-\mathbb E f_L)\right)^+\,.
$$
In particular $h$ is measurable in the quadrant strictly above level zero, since all paths use the starting weight. We claim
$$
 \|h\|_4\leq C D^{17}(\log N)^{-1/20}\,. \tag{QP15}
$$

Write $\mathcal F_m$ for the weights on rows $0,\ldots,m-1$. For $1\leq m\leq L$ concatenate an ordinary optimum for height $m$ and, from its final column, an ordinary optimum for height $n-m$. The latter has its original law conditionally on $\mathcal F_m$. Therefore
$$
 \mathbb E[f_L\mid\mathcal F_m]\geq
 \frac1L\sum_{n=L}^{2L-1}\mathbb E u_L(U_{n-m})-\frac{|U_m|}{L^{1/5}}\,.
$$
The sum divided by $L$ differs from $\mathbb E f_L$ by at most $C D^3 m/L$, by cancellation of the overlapping terms and (QP10). The conditional deviation from the mean has mean zero, so its absolute first moment equals twice the mean of its negative part. We obtain
$$
 \|\mathbb E[f_L\mid\mathcal F_m]-\mathbb E f_L\|_1
 \leq C D^3 (m/L)^{1/5}\,. \tag{QP16}
$$
Its fourth norm is at most $C D^{17}$. Interpolating with weights $1/3,2/3$ gives a second norm at most $C D^{17}(m/L)^{1/15}$. For $L'<L$ in $\mathcal L$ take $m=2L'$. Since $f_{L'}$ is $\mathcal F_m$-measurable, Cauchy–Schwarz gives
$$
 |\operatorname{Cov}(f_{L'},f_L)|\leq C D^{34}(L'/L)^{1/15}\,.
$$
The same bound at $L'=L$ follows from the moments. The geometric sum shows that the average of $f_L-\mathbb E f_L$ has second norm at most $C D^{17}q_*^{-1/2}$. Its $9/2$ norm is at most $C D^{17}$. Because $f_L'\leq f_L$, the same bounds hold for $h$. Interpolating with weights $1/10,9/10$ proves (QP15).

### 7. A path weighted by an arbitrary function of the later levels

Let $\theta_z$ denote translation of the field by $z$, set $\phi(u)=u(1-u)$ and write $\Gamma_z$ for the recovering path from $z$. In this step let $h$ be any function in $L^4(P)$ measurable in levels strictly greater than zero. For deterministic coefficients $\psi_z$ of finite support on the lattice put
$$
 X=\sum_z\psi_z(2\omega_z-1)h(\theta_z\omega)^2,\qquad
 \mathcal A(\psi)=\mathbb E\sum_{z\in\Gamma_0}
 \psi_z\phi(\omega_z)h(\theta_z\omega)^2\,.
$$
Conditioning on later levels and using independence within a level gives $\mathbb E X^2=\|\psi\|_{\ell^2}^2\|h\|_4^4/3$. For any integer $b\geq1$ let $(\tau_b\psi)_z=\psi_{z+b e_1}$. Then
$$
 \mathbb E[S_b X]=\mathcal A(\psi)-\mathcal A(\tau_b\psi)\,. \tag{QP17}
$$
This is the site identity of [02, (V10)](../../main/results/02-variance/proof.md) with coefficients measurable in strictly later levels. Indeed relative to a common reference vertex on a level above both starts and the test site, the heights of the two starts are finite maxima of path weights to that level plus terminal differences measurable on the level and beyond. Their difference is $B(0,be_1)$. The derivative of each height in the test weight equals its recovering path's site indicator almost surely by uniqueness. One may use a terminal level at least two steps above the site, so any tied paths visiting the site differently can tie only on a null set by independence and continuity. Lipschitz dependence permits integration by parts against $-\phi'(u)=2u-1$ with the remaining factors fixed. Translation of the second path gives (QP17). All products are integrable by Cauchy–Schwarz or by the finite support. The deterministic multiplier version in Step 3 takes $h\equiv1$.

Fix $A_0>4(1+\rho)$. We prove
$$
 \frac1N\mathbb E\sum_{\substack{z=(i,j)\in\Gamma_0\\N/2\leq i+j\leq A_0N}}
 \phi(\omega_z)|h(\theta_z\omega)|
 \leq C D^{5/4}\|h\|_4\,. \tag{QP18}
$$
For $1\leq R\leq C' N^{2/5}$ let $\psi$ be the indicator of
$$
 i,j\geq0,\qquad N/2\leq i+j\leq A_0N,\qquad |i-\rho j|\leq w=R N^{3/5}\,.
$$
Here $C'$ is a sufficiently large fixed constant for the largest width to cover the entire level range in the quadrant. For dyadic $l\geq1$ define $\psi_l=l^{-1}\sum_{r=0}^{l-1}\tau_r\psi$, with $\tau_0$ the identity. Then
$$
 \psi_l-\psi_{2l}=(\psi_l-\tau_l\psi_l)/2,\qquad
 \|\psi_l\|_{\ell^2}\leq C\sqrt N\min(\sqrt w,w/\sqrt l)\,.
$$
The norm bound uses the $O(N)$ rows, with mass at most $Cw$ and maximum at most $\min(1,Cw/l)$ per row. Moreover $\mathcal A(\psi_l)\to0$ by the latter bound since all sites in its support reachable from zero lie on levels at most $A_0N$, a fixed finite set for this $N$. Telescoping over $l$ and using (QP17), (QP0) and Cauchy–Schwarz gives
$$
 \begin{aligned}
 \mathcal A(\psi)
 &\leq C\sqrt N \|h\|_4^2
 \sum_{l\ \mathrm{dyadic}}\sqrt{v(l)}\,\min(\sqrt w,w/\sqrt l)\\
 &\leq C D\sqrt{Nw}\,G(w)\|h\|_4^2
 \leq C D R^{5/6} N\|h\|_4^2\,.
 \end{aligned}
$$
Both geometric sums converge in the required direction because the two powers in $G$ lie strictly between zero and $1/2$.

Sum over dyadic annuli with outer radii $R=1,2,4,\ldots$, stopping when the entire level range has been covered. Take the first annulus to include the central strip. For $R>1$ the expected number of visits to the annulus is at most $C N D^{3/2}/R$. Indeed on each level $l$ a visit requires $|i-tl|>(1-t)R N^{3/5}/2$, so apply (QP12) at $e=0$ to the recovering path. The same visit bound at $R=1$ follows by counting levels. Cauchy–Schwarz against the measure that integrates over $P$ and counts the visited vertices now bounds the contribution to (QP18) by
$$
 C(D R^{5/6})^{1/2}(D^{3/2}/R)^{1/2}\|h\|_4
 =C D^{5/4}R^{-1/12}\|h\|_4\,.
$$
This proves (QP18) by geometric summation.

### 8. Contradiction along the recovering path

Use the $h$ of Step 6. Write $z_s=(K_s,s)$ for the first entrance to row $s$ and $Z_m=R(K_m)$ for the centered reward through the vertex just before $z_m$. By pathwise concatenation
$$
 U_n(\theta_{z_s}\omega)\geq Z_{s+n}-Z_s\,.
$$
Thus for every event $E$ of probability at least $1/2$,
$$
 \frac1N\mathbb E\left[\mathbf1_E\sum_{s=N}^{2N-1} h(\theta_{z_s}\omega)\right]
 \geq c D^{-8}\,. \tag{QP19}
$$
Indeed $\mathbb E f_L\leq-cD^{-8}$ from Step 6 contributes at least $cD^{-8}/2$. Also $u_L(x)\geq x/L^{1/5}$. The cost of removing each starting weight is at most $N^{-1/50}$ after normalization. For each $n\in[L,2L)$, cancellation of the overlapping $Z_s$ terms gives
$$
 \frac1{N L^{1/5}}\mathbb E\left|\sum_{s=N}^{2N-1}(Z_{s+n}-Z_s)\right|
 \leq C D^3 (L/N)^{4/5}
$$
by (QP10) on the $2n$ uncancelled terms. Both errors are $o(D^{-8})$ uniformly, proving (QP19).

To remove the factors $\phi$ in (QP18), let $a_N=\lceil C_4\log N\rceil$ for a sufficiently large fixed $C_4$. Use the event $E$ on which all the following hold.

* $K_{2N}+2N\leq A_0N$.
* Every directed segment of $a_N$ vertices starting in the quadrant at level at most $A_0N$ has $\phi\geq s_0'$ at least half the time, for a fixed sufficiently small $s_0'>0$.
* For every quadrant site $z$ of level at most $A_0N+1$ and every $L\in\mathcal L$, $U_{2L-1}(\theta_z\omega)\leq C_5 L$, for a sufficiently large fixed $C_5$.

Then $P(E)\to1$. The first item follows by (QP10) and Markov's inequality. For the second, the path and subset count bounds the exception by $C N^2 4^{a_N}P(\phi(\omega_0)<s_0')^{a_N/2}$, so choose $s_0'$ small, then $C_4$ large. The last follows from the exponential tail for ordinary exits beyond a large multiple of height, $U_m\leq m+J$, and a union bound.

On this event, for any such site $z$ up to level $A_0N$ and its next vertex $z'$ on the path,
$$
 h(\theta_z\omega)\geq h(\theta_{z'}\omega)-C N^{-1/50}\,.
$$
For a horizontal step, $U_n(\theta_z\omega)-\omega_z\geq U_n(\theta_{z'}\omega)-\mu_1$ by taking that first step. For a vertical step the lower bound is $U_{n-1}(\theta_{z'}\omega)-\mu_2$. The function $u_L$ is $L^{-1/5}$-Lipschitz. In the vertical case shifting the sum over $n$ down one index loses at most $C L^{-1/5}$ in the average, since $U_{L-1}\geq-\mu_2(L-1)$ and the last item defining $E$ bounds $U_{2L-1}$ from above. Since $f'_L\leq f_L$ this proves the displayed inequality.

Each of the $a_N$ vertices immediately preceding $z_s$, $N\leq s<2N$, lies between levels $N/2$ and $A_0N$ on $E$. At least half have $\phi\geq s_0'$. The inequality just proved controls $h(\theta_{z_s}\omega)$ from above by the value at any one of them plus $C a_N N^{-1/50}$. Averaging over those with $\phi\geq s_0'$ and summing over $s$, each path vertex is used at most $a_N$ times since entrance levels are strictly increasing. By (QP19), (QP18), and (QP15) this gives
$$
 cD^{-8}\leq C a_N N^{-1/50}+C D^{5/4}\|h\|_4
 \leq C a_N N^{-1/50}+C D^{73/4}(\log N)^{-1/20}\,.
$$
This is impossible since $(8+73/4)\gamma<1/20$. The proof of (QP1) is complete.

## Proof of Corollary 2

Conditional on the stated estimate. As in [the projective note, Proposition 1](../../main/notes/projective/REPORT.md), let $Y_i=I_{i-1}-\mu_1$ or $Y_i=I_{-i}-\mu_1$ respectively, $\mathcal F_k=\sigma(Y_i:i\leq k)$ and $A_n=\sum_{i=1}^n Y_i$. These sequences are centered, square integrable, stationary and ergodic by 01. Since $b_n=\|\mathbb E[A_n\mid\mathcal F_0]\|_2$, stationarity and the tower property give $b_{m+n}\leq b_m+b_n$. Binary decomposition now gives $b_n\leq C'n^{1/3}(\log(2+n))^\gamma$. The series $\sum_{n\geq1} n^{-3/2}b_n$ converges. By [Peligrad and Utev, Theorem 1.1, (1) and (2)](https://arxiv.org/pdf/math/0406606v2), $v(n)/n=\mathbb E A_n^2/n\to\sigma_B^2\geq0$ and $n^{-1/2}A_{\lfloor n\cdot\rfloor}$ converges in law in $D[0,1]$ to Brownian motion multiplied by $\sigma_B$. Ergodicity makes the variance factor deterministic. In the reverse case stationarity identifies the forward partial sums with $(A_n-A_{n-j})_{j=0}^n$ in law. After polygonal interpolation the map $u\mapsto u(1)-u(1-\cdot)$ is continuous in the uniform topology and preserves Brownian law. Passage to and from interpolation is valid because the limit is continuous and $\max_{i\leq n,\ i\geq1}|Y_i|/\sqrt n\to0$ in probability by a union bound and the fourth moment.

Writing $w_n=\sqrt{v(n)/n}$, we have
$$
 |w_{2n}^2-w_n^2|=n^{-1}|\mathbb E[A_n(A_{2n}-A_n)]|\leq w_n b_n/\sqrt n
$$
by conditioning on $\mathcal F_n$. Divide by $w_{2n}+w_n$ when positive to get $|w_{2n}-w_n|\leq b_n/\sqrt n$, also true when both vanish. If the limit is zero, sum this estimate at $n,2n,4n,\ldots$ to get $w_n\leq C''n^{-1/6}(\log(2+n))^\gamma$ for every $n$, since $\sum_{k\geq0}2^{-k/6}(1+k)^\gamma<\infty$. This contradicts (QP1).

## What remains

The predictor bound of Corollary 2 is an assumption. Positivity given only natural projective summability remains open in this argument.

