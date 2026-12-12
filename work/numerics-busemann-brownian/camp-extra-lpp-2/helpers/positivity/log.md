# A stronger variance bound for the natural projective criterion

Let the vertex weights on $\mathbb Z^2$ be independent uniforms on $[0,1]$, let $L$ omit the last vertex, let $g$ be the shape, and put $f(s)=g(s,1-s)$. Fix the smallest maximizer $t$ of $f(s)+(s-1/2)^2$. Use the cocycle $B$ in direction $(t,1-t)$ and let $\mu=\nabla g(t,1-t)$, $\rho=t/(1-t)$. For $j\in\mathbb Z$ put $S_j=B(0,je_1)-j\mu_1$, $v(j)=\mathbb E S_j^2$ and $I_j=B(je_1,(j+1)e_1)$. Use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) at its stated author scope, including the version 1 differentiability input.

All logarithms without a subscript are natural.

**Theorem 1.** Proved at author level using 01 as stated. We have
$$
 \Delta_*:=\limsup_{n\to\infty}\frac{\log(1+v(n)/n^{2/3})}{\sqrt{\log(2+n)}}>0\,. \tag{SP1}
$$

**Corollary 2.** Conditional on the specified predictor estimate. Fix either $b_n=\|\mathbb E[S_n\mid\sigma(I_i:i<0)]\|_2$ or $b_n=\|\mathbb E[-S_{-n}\mid\sigma(I_i:i\geq0)]\|_2$. Choose any $\gamma\geq0$ with $2\gamma<\sqrt{\log 2}\,\Delta_*$. If some $C<\infty$ satisfies $b_{2^k}\leq C2^{k/3}\exp(\gamma\sqrt{k})$ for every integer $k\geq0$, then $v(n)/n\to\sigma_B^2\in(0,\infty)$ and $n^{-1/2}S_{\lfloor n\cdot\rfloor}$ converges in law in $D[0,1]$ to $\sigma_B$ times standard Brownian motion.

In particular an arbitrary fixed polynomial in $1+k$ multiplying the critical bound $2^{k/3}$ is allowed.

We sharpen the estimates of [04, (P2)](../../main/results/04-spread/proof.md). In a contrary regime where the variance is close to $n^{2/3}$, the transverse scale is close to $m^{3/5}$ and the reward scale is close to $m^{1/5}$. We first control the losses in the corresponding slab estimates, then perturb the weights near an ordinary optimizing path to get fluctuations from below.

The rest of the argument uses ordinary maxima at a collection of widely separated scales. On each of these scales the normalized maximum has a negative mean bounded away from zero. We build bounded statistics that preserve the negative mean and have small conditional biases given much earlier rows. A martingale approximation at the selected scales yields a concentration estimate. On a recovering path their average must be large, because a potential makes it possible to truncate the positive part while retaining a telescoping bound on the path rewards. Orthogonal site tests with coefficients measurable in strictly later levels show that this sampling of unlikely environments would require a larger variance.

## Proof of Theorem 1

Assume $\Delta_*=0$. Fix a sufficiently large integer $N$ and put
$$
 D=\log N+\max_{1\leq l\leq N^{20000}} l^{-1/3}\sqrt{v(l)},\qquad
 \eta=N^{-10},\qquad a=7/16,\qquad G(l)=l^{1/3}+\eta l^a\,.
$$
All constants may depend on the selected direction and the law, uniformly in $N$. Positive constants $c,C$ may change between inequalities. The assumption gives
$$
 \log D=o(\sqrt{\log N}),\qquad \sqrt{v(l)}\leq C D G(l)\quad(l\geq1)\,. \tag{SP0}
$$
Indeed the first claim follows by using any small positive multiple of $\sqrt{\log(2+l)}$ in (SP1) above a fixed threshold. Above $N^{20000}$ use $\sqrt{v(l)}\leq C l^{1/3+1/100}$ and $a-1/3>1/10$ for the second claim.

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
 \qquad(b\geq0)\,. \tag{SP2}
$$
Here are the details. The shape deficit at every real $k\geq0$ satisfies
$$
 \Delta_m(k)=\mu_1 k+\mu_2m-g(k,m)
 \geq (1-t)^2(k-\rho m)^2/(k+m)
$$
by the supporting parabola of 01 and homogeneity. Concatenate independent translates of the rule $L'$ on successive slabs of height $m$, translating each slab to start at the preceding exit. The displacements and rewards in the slabs are independent identically distributed pairs. Their means are finite since uncentered rewards are between zero and $L'+m$. The concatenated up-right path has weight no larger than $L$ at the resulting random endpoint. Divide by the number of slabs and apply the strong law and the shape upper bound to obtain $\mathbb E R(L')\leq-\Delta_m(\mathbb E L')$. For random endpoints the required shape upper bound follows from (M3) of 01, summed over all endpoints at each level with deviation a fixed positive fraction of the level, then Borel–Cantelli and continuity of $g$. On $k\leq(4\rho+4)m$ the deficit is at least $c(k-\rho m)^2/m$, and above that range it is at least $c(k+m)$. These two cases give (SP2).

Cocycle domination bounds each $R_x(k)-F_x(k)$ by $H_x$. A recovering path reaches row $m$ almost surely by the finite horizontal run bound at every start in (M1) of 01, and its first entrance realizes equality. Applying the preceding shape comparison to $J$ gives $\mathbb E U\leq0$ once integrability is checked. Since $U-R(K)\geq0$ and $\mathbb E R(K)=\mathbb E F(K)$, we have $\mathbb E|R(K)|\leq\mathbb E|U|+\mathbb E[U-R(K)]\leq Q$.

The rule can depend on a fixed external profile. The test (SP2) then uses expectation over the slab with this profile fixed. Above a sufficiently large constant times $m$, [03, Step 1](../../main/results/03-exits/proof.md) gives $\mathbb P(R(k)>-c(k+m))\leq C e^{-c(k+m)}$ and an exponential tail for $J$. Indeed the far linear deficit and (M3) apply to $R(k)$ since the final vertical step is an admissible last step, and $U\geq -\mu_2 m$. For $K$ we use [03, (E7)](../../main/results/03-exits/proof.md). If $K\geq u\geq m^2$ then a run of at least $\lfloor u/m\rfloor$ horizontal steps starts among the first $(\lfloor u\rfloor+1)m$ possible sites. By (M1) this has probability at most $C m(u+1)\exp(-c\lfloor u/m\rfloor^{1/6})$. These tails justify the integrability assertions, also using $F(K)=R(K)-H$.

Let $a_0=87/200<a$, $p=4/3$ and $M_l=\max_{|j|\leq l}(-S_j)$ for $l\geq1$. The dyadic argument of [03, (E13)](../../main/results/03-exits/proof.md) gives
$$
 \left\|\max_{|j|\leq l}|S_j|\right\|_2\leq C l^{a_0}\,. \tag{SP3}
$$
Indeed round $l$ up to a power of two. For a dyadic length $d\leq l$ the maximum of the absolute sums over the $l/d$ aligned intervals has $L^2$ norm at most $C_b l^{1/2+1/b}d^{-1/6}$ by $\Delta_*=0$, for any fixed $b>2$. By the triangle inequality and every fixed $b>2$ it also has norm at most $C_b l^{1/b}d^{1-1/b}$ by the moments of 01. Each prefix uses at most one interval of each length. Sum the second estimate up to $d=l^{3/7}$ and the first above it. Both geometric sums cost at most $C_b l^{3/7+1/b}$. Take $b$ so large that $3/7+1/b<a_0$. The negative side follows by writing a suffix as a whole interval minus a prefix and using stationarity. In particular $Q=o(m)$. The contribution from $|F(K)|$ is $O(m^{2a})$ by (SP3) up to a constant times $m^2$, and the contribution from larger dyadic annuli is bounded by Cauchy–Schwarz and (E7). For $\mathbb E|U|$ the exponential tail of $J$ handles $J>Cm$. In the remaining range the upper deviations of $R(k)$ use the supporting upper plane and (M3) of 01. A union bound and integration cost $O(\sqrt{m\log(2m)})$. The lower deviations use $U\geq R(k_0)$, (M3) and the bounded difference between $g(k_0,m-1)$ and $\mu_1 k_0+\mu_2 m$ by local Lipschitz continuity of the concave shape.

The tilted comparison of [the diffusivity note, Step 1, (AD4)](../../main/notes/diffusivity/REPORT.md) gives
$$
 Y\leq CW\,. \tag{SP4}
$$
Here is the argument. For $\lambda=c\sqrt{Q/m}$ with sufficiently small $c>0$, the two tilted maxima $A_\pm=\max_k\{R(k)\pm\lambda(k-\rho m)\}$ have means at most $C\lambda^2m$ by [03, (E4) and (E5)](../../main/results/03-exits/proof.md), completing the square for $k\leq C m$ and using the far linear deficit otherwise. Their maximizers are integrable by the same exponential tail argument as for $J$. Since $A_++A_-\geq2U$, the means are also bounded below by $-CQ$, and $\mathbb E|A_++A_-|\leq CQ$. The increasing functions $A_-$ and $\operatorname{sgn}(A_+-\mathbb E A_+)$ of the independent slab weights have nonnegative covariance by Harris's inequality, first for finite maxima and then by truncation. Hence $\mathbb E|A_+-\mathbb E A_+|\leq\mathbb E|A_++A_- -\mathbb E(A_++A_-)|$, and likewise for $A_-$. Now use $\lambda|L'-\rho m|\leq\max(A_+,A_-)-R(L')$ for $L'=J,K$.

### 2. A bound with losses controlled by $D$

Put
$$
 A=\max\left(D,\sup_{l\geq1}\|M_l\|_p/G(l)\right)\,.
$$
This is finite by (SP3). We prove that
$$
 Q+\|R(K)\|_{101/100}+\|U\|_{101/100}
 \leq C A G(W)\,. \tag{SP5}
$$

First let $q=51/50$, and write $\mathbb E_s$, $\mathbb P_s$ for expectation and probability conditional on the entire upper row profile. Set $z=\mathbb E_s[U-R(K)]\geq0$. Its mean is at most $Q$. Choosing $K$ when $K-\rho m\geq l$ and $J$ otherwise gives conditional mean reward at least $-Q-z$ and conditional mean displacement from $\rho m$ at least $l\mathbb P_s(K-\rho m\geq l)-Y$. Use (SP2) and also the opposite choice for the lower tail. Thus $q_l=\mathbb P_s(|K-\rho m|\geq l)$ satisfies
$$
 l q_l\leq C(Y+\sqrt{m(Q+z)}+Q+z)\,.
$$
For $l\leq C_1m$ this implies $\|q_l\|_2\leq C(C_1) W/l$. Indeed if $Q+z\leq m$ then the square root absorbs $Q+z$, and otherwise use $q_l\leq1$. For $l>C_1m$ with $C_1$ sufficiently large we have $\mathbb E q_l\leq C Q/l$ by the far exponential reward bound and $\mathbb E|R(K)|\leq Q$.

For $|K-\rho m|\leq W$ the $L^q$ cost of $(-F(K))^+$ is at most $CA G(W)$ by the definition of $A$. On the annulus $l<|K-\rho m|\leq2l$ for $l=2^jW\leq C_1m$ it is bounded by
$$
 C A G(l)\|q_l\|_{p/(p-q)}^{1/q}
 \leq C A G(l)(W/l)^{2(1/q-1/p)}\,.
$$
This follows by conditioning on the profile and applying Hölder to its maximum about $k_0$ out to radius $2l+1$. We used $q_l\leq1$ and $p/(p-q)>2$. Since $2(1/q-1/p)>a$, the sum costs at most $CA G(W)$. On the remaining annuli use (SP3) and the unconditional tail, at a total cost at most $C m^{a-r}Q^r$, where $r=1/q-1/2>a$. Also $\|F(J)\|_2\leq C D G(Y)$ by independence of $J$ and the top profile and (SP0), since $2a<1$. The inequalities
$$
 F(K)\leq U-H\leq F(J),\qquad
 0\leq U-R(K)\leq F(J)-F(K)
$$
therefore bound each of $\|F(K)\|_q,\|U-H\|_q,\|U-R(K)\|_q$ by $C(A G(W)+m^{a-r}Q^r)$.

For the ordinary maximum use the disjoint occurrence argument of [04, Step 2, (P10)](../../main/results/04-spread/proof.md). For every integer $d\geq1$ and real $u$ this gives
$$
 \mathbb P(U>u,U_d>u)\leq\mathbb P(U>u)^2+2Y/d\,. \tag{SP5a}
$$
Two maximizing paths that meet must have a common suffix by uniqueness of the ordinary optimizer from their meeting point. A shared final column costs probability at most $2Y/d$ by Markov's inequality on the two displacements from their respective characteristics. Otherwise both events have disjoint witnessing paths. For independent fair bits, write $A\square B$ for disjoint occurrence of two increasing events via disjoint sets of ones certifying them. The zero section of $A\square B$ in the last bit equals $A_0\square B_0$ and the one section lies in $(A_1\square B_0)\cup(A_0\square B_1)$, whose intersection contains $A_0\square B_0$. Induction gives
$$
 \mathbb P(A\square B)\leq
 \tfrac12\{\mathbb P(A_1)\mathbb P(B_0)+\mathbb P(A_0)\mathbb P(B_1)\}
 \leq\mathbb P(A)\mathbb P(B)\,.
$$
Restrict the column range and truncate each uniform weight's binary expansion from below. Two disjoint paths above the strict threshold supply disjoint witnesses for the finite approximations once the range and precision are large enough. This proves (SP5a).

If $Q_U$ denotes the lower quantile of $U$ and $w(s)=Q_U(1-s)-Q_U(s)$, then taking $d=\lceil32Y/s\rceil$ gives
$$
 s\{w(3s/4)-w(s)\}\leq
 C s^{1-1/q}\|U-H\|_q+C D s^{1/2}G(d)
 \qquad(0<s\leq1/2)\,.
$$
In detail, the events $U>Q_U(1-3s/4), U_d\leq Q_U(1-s)$ and $U\leq Q_U(3s/4), U_d>Q_U(s)$ each have probability between $s/16$ and $s$ by (SP5a) and continuity of the distribution of $U$, which has the independent summand $\omega_0$. For example the upper-tail disagreement before imposing the lower threshold on $U_d$ has probability at least $(3s/4)(1-3s/4)-s/16$, and imposing that threshold removes at most $s/4$. The same computation for the lower tail uses the complement and identical marginals. Integrate $|U-U_d|$ over each, bounding the two comparison errors by Hölder and $H-H_d$ by the two centered row sums of length $d$ using Cauchy–Schwarz. Since $G(d)\leq C s^{-a}G(Y)$ and $1/q>1/2+a$, geometric summation from $s=1/2$ down gives $w(s)\leq C s^{-1/q}(\|U-H\|_q+D G(Y))$. Integration gives $\|U-Q_U(1/2)\|_{101/100}\leq C(\|U-H\|_q+D G(Y))$. The absolute value of the mean of $U$ is at most $\mathbb E|U-H|$ because $\mathbb E H=0$. Consequently $Q\leq C(A G(W)+m^{a-r}Q^r)$. Since $r<1$ and $a-r<0$, the last term is bounded by $Q/2+C'$ after including its constant. Substitution proves (SP5).

### 3. Closing the maximum estimate

We prove $A\leq C D^{12/5}$. Let $T$ be an integer in $C_* D^2\leq T\leq N^{10001}$, for sufficiently large $C_*$. Following [04, Step 4, (P16)](../../main/results/04-spread/proof.md), we show there is an integer $m\in[T,2T]$ and nonnegative integers $b_-<b_+$ such that
$$
 b_+-b_-\geq c D^{-6/5} T^{3/5},\qquad
 \mathbb P(K_m\leq b_-)\geq 1/16,\qquad
 \mathbb P(K_m\geq b_+)\geq1/16\,. \tag{SP6}
$$
That step only needs $\mathbb E K_{2T+1}\leq C T$ from (SP4), the uniform law and $v(h)\leq C D^2 h^{2/3}$ on the required lengths $h$. Here are the details, using the site identity (SP17) below, whose proof is independent of this step. Let $a_j$ be an integer median of $K_j$ for $T\leq j\leq 2T$. Suppose that $\mathbb P(|K_j-a_j|\geq h)\leq 1/8$ on every such row. Write $\phi(u)=u(1-u)$. The number of vertices of the path $\Gamma_0$ before row $2T+1$ has mean at most $C_3 T$ by (SP4). Some $s_0>0$ then satisfies
$$
 \mathbb E\sum_{j=T}^{2T}\mathbf1_{\{\phi(\omega_{(K_j,j)})<s_0\}}\leq(T+1)/4
$$
for all large $T$. Indeed the path before that row has length at most $R=\lceil32 C_3 T\rceil$ except with probability at most $1/32$. For paths of $R$ vertices, the probability some path has at least $T/8$ such small values is at most $4^R\mathbb P(\phi(\omega_0)<s_0)^{T/8}$ by counting paths and subsets. Choose $s_0$ so this tends to zero. Shorter paths can be extended.

Take $\psi$ equal to the identity on $[-2,2]$, extended with slope $-\beta$ to zero on each side and set zero thereafter, with a fixed small $\beta>0$. Test against
$$
 X=\sum_{j=T}^{2T}\sum_{i\geq0}\psi((i-a_j)/h)(2\omega_{(i,j)}-1)\,.
$$
Its variance is at most $C(\beta)Th$. By (SP17) with deterministic multipliers and translation of the second start,
$$
 \mathbb E[S_h X]=
 \mathbb E\sum_{(i,j)\in\Gamma_0,\ T\leq j\leq2T}
 \phi(\omega_{(i,j)})\big[\psi((i-a_j)/h)-\psi((i-a_j)/h+1)\big]\,.
$$
The bracket is $-1$ at the entrances with $|K_j-a_j|<h$, and at most $\beta$ everywhere. The expected number of these entrances with $\phi\geq s_0$ is at least $(T+1)/2$. Hence $\mathbb E[S_h X]\leq-s_0 T/2+\beta C_3 T/4\leq-s_0 T/4$ on choosing $\beta$ small. Thus $v(h)\geq c T/h$ by Cauchy–Schwarz. Taking $h=\lfloor c'D^{-6/5} T^{3/5}\rfloor$ with small $c'>0$ gives a contradiction, taking $C_*$ large enough that rounding loses at most a factor of two. On the row where concentration fails one tail at distance $h$ from its median has probability greater than $1/16$. Take the median and that threshold in increasing order. Both thresholds in (SP6) are within $C W_m$ of $\rho m$ by (SP4).

For this height, for every integer $b_-\leq y\leq b_+$,
$$
 \mathbb P(R_0(y)\geq-C A G(W_m))\geq c_5\,. \tag{SP7}
$$
For clarity we give the argument of [04, Step 5](../../main/results/04-spread/proof.md) with the present bounds. Each of the two ranges $k\geq b_+$ and $k\leq b_-$ with $|k-\rho m|\leq C W_m$ contains an ordinary exit of reward at least $-C Q_m$ with probability at least $1/32$ by (SP4), (SP6) and $\mathbb E|R(K)|\leq Q_m$. Rotate the second event by a half turn about $(y/2,(m-1)/2)$. Both events are increasing, so with probability at least $1/1024$ there are $k\geq b_+$ and $l\leq b_-$ in these ranges with $R_0(k),R_{y-l}(l)\geq-C Q_m$. Choose the least witnesses. Their paths must intersect by their opposite order at the two ends, so exchanging tails gives
$$
 R_0(y)+R_{y-l}(k-y+l)\geq-2 C Q_m\,.
$$
By cocycle domination $R_{y-l}(k-y+l)\leq H+F(k)-S_{y-l}$. On the event considered, the integral of the positive part of this upper bound is at most $C A G(W_m)$. Indeed $\mathbb E|H|\leq 2Q_m$, $k$ uses only the slab so the integral of $|F(k)|$ costs $C D G(W_m)$, and $0\leq y-l\leq C W_m$ allows use of $M_{C W_m}$. This proves (SP7) by (SP5) and Markov's inequality with $c_5=1/2048$.

Write $F^*(y)=B((0,m),(y,m))-\mu_1 y$, $M_l^*=\max_{|y|\leq l}(-F^*(y))$ and $V_x=B((x,0),(0,m))+\mu_1 x-\mu_2 m$. Thus $V_x=\max_{k\geq0}\{R_x(k)-F^*(x+k)\}$ and $V_{x_*}=H_{x_*}$ for $x_*=-\lfloor\rho m\rfloor$. For $u\geq1$ put $R=\max(\sqrt{mu},u)$. The deterministic implication in [04, Step 6, (P19) to (P21)](../../main/results/04-spread/proof.md) gives constants $c_6,\delta_0>0$ such that
$$
 Q_m/u+(Y_m+W_m)/R\leq c_6,\quad
 M_{2^{j+1}R}^*\leq\delta_0 2^j u\quad(j\geq0)
 \quad\Longrightarrow\quad
 \mathbb P_s(V_{x_*}>u/2)<c_5/2\,. \tag{SP8}
$$
Indeed that implication uses only (SP2), $\mathbb E|U|\leq Q_m$ and $\mathbb E|J-\rho m|\leq Y_m$. For $U_{x_*}>u/4$ use the bound $4Q_m/u$. Otherwise an exit achieving $V_{x_*}>u/2$ under the profile restrictions must have terminal column $y$ with $|y|>R$ if $\delta_0<1/4$. Fix one sign and one annulus $l<|y|\leq2l$, $l=2^jR$, and let $r$ be the conditional probability of this event. The ordinary reward of the chosen path is at least $-\delta_0 u l/R$. Use this path there and the ordinary optimizer otherwise. Its conditional mean reward is at least $-2Q_m-r\delta_0 u l/R$ and its absolute mean displacement from the characteristic is at least $r(l-1)-Y_m$. By (SP2),
$$
 r l\leq C\big(Y_m+W_m+Q_m+\sqrt{mr\delta_0 u l/R}+r\delta_0 u l/R\big)\,.
$$
Absorb the last term using $u\leq R$ and small $\delta_0$. Bound the square-root term, including its constant, by $rl/4+C'\delta_0 m u/R\leq rl/4+C'\delta_0 R$. Summing $r\leq C(Y_m+W_m+Q_m+\delta_0 R)/l$ over the dyadic annuli and both signs gives (SP8) on taking $\delta_0$ and $c_6$ small enough. If $u>m$ then (SP3) bounds the probability of failure of the profile conditions by $C u^{-2(1-a)}$.

Fix $0<d<1$ and $0<\lambda<1$ to be chosen in this order. For each integer $L$ in $C_{d,\lambda}D^3\leq L\leq N^{5000}$, with sufficiently large $C_{d,\lambda}$, and each
$$
 d A G(L)\leq u\leq L^{11/10}
$$
take $T=\lfloor\lambda L^2/u\rfloor$ and choose $m,b_\pm$ by (SP6). Here $T\geq\lfloor\lambda L^{9/10}\rfloor$ and $T\leq d^{-1}L^{5/3}$, so (SP6) applies. We can take $Q_m/u$ arbitrarily small uniformly in $\eta,L,u$ by taking $\lambda$ small enough given $d$. Indeed for $s=Q_m/u$, (SP5) gives
$$
 s\leq (C/d) G(L\sqrt{2\lambda s})/G(L)
 \leq (C/d)\max\{(2\lambda s)^{1/6},(2\lambda s)^{a/2}\}\,.
$$
The same argument now makes $A G(W_m)/u$ arbitrarily small. Thus $Y_m+W_m\leq C\sqrt{mQ_m}$ is arbitrarily small relative to $R$ and to $L$. This ensures the first requirement of (SP8), $C A G(W_m)\leq u/4$ in (SP7), and $|b_\pm-\rho m|\leq L/2$.

When $M_L^*\geq u$ choose the least $y\in[-L,L]$ witnessing this. For each integer $x\in[y-b_+,y-b_-]$, (SP7) gives $\mathbb P_s(V_x\geq3u/4)\geq c_5$. Outside the exceptional set of profiles in (SP8), this gives conditional probability at least $c_5/2$ for $V_x-V_{x_*}\geq u/4$. The interval contains at least $c D^{-6/5}T^{3/5}$ integers and lies within $2L$ of $x_*$. On the other hand
$$
 \sum_{|x-x_*|\leq2L}\mathbb E(V_x-V_{x_*})^2
 =\sum_{|k|\leq2L}v(k)\leq C D^2 L^{5/3}\,.
$$
For $u\leq m$ we have $R\leq\sqrt{2\lambda}L$. Using (SP8) and the law of $M^*$ gives
$$
 \mathbb P(M_L\geq u)
 \leq C D^{16/5}\lambda^{-3/5}L^{7/15}u^{-7/5}
 +\sum_{j\geq0}\mathbb P(M_{2^{j+1}\sqrt{2\lambda}L}>\delta_0 2^j u)
 + C u^{-2(1-a)}\,. \tag{SP9}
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
The same estimate holds outside this range. For $L<C_{d,\lambda}D^3$ use (SP3) and $G(L)\geq L^{1/3}$, giving ratio before the $p$th power at most $C_{d,\lambda}D^{3(a_0-1/3)}$. For $L>N^{5000}$ use $\eta L^a\geq L^{a_0}$ and (SP3). For every noninteger radius the ratio is bounded above by its value at the integer part. Choose $d$ and then $\lambda$ so that the coefficient of $A^p$ is below $1/2$. The supremum bound and $D^p\leq D^{16/5}$ yield $A\leq C D^{12/5}$.

Consequently, for $1\leq m\leq N^{10}$,
$$
 Q_m+\|R(K_m)\|_{101/100}+\|U\|_{101/100}\leq C D^3 m^{1/5},\qquad
 Y_m\leq C D^{3/2}m^{3/5}\,. \tag{SP10}
$$
Indeed $W_m\leq C m$ by the preliminary estimate $Q_m=o(m)$, and $G(l)\leq C l^{1/3}$ up to $N^{11}$. Hence by (SP5), $Q_m\leq C D^{12/5}(m Q_m)^{1/6}$, giving $Q_m\leq C D^{72/25} m^{1/5}$. Conclude using (SP5) and (SP4).

### 4. Fluctuations in an ordinary slab

First we extend (SP10) to exits of nearly optimal paths. At height $1\leq m\leq N^{10}$ with a tolerance $e\geq0$ let
$$
 L_e\in\operatorname*{arg\,max}\{|k-\rho m|:R(k)-F(k)\geq H-e\}\,,
$$
taking the least index in case of ties. The set is finite almost surely by the far reward estimate and the ergodic theorem for the top profile. We claim
$$
 \mathbb E|L_e-\rho m|\leq C\big(\sqrt{m(D^3m^{1/5}+e)}+D^3m^{1/5}+e\big)\,. \tag{SP11}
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
Indeed use $\|M_l\|_p\leq C D^{12/5}l^{1/3}$ up to radius $\min(\sqrt{m B'},2C_1 m)+1$ by Step 3. On successive dyadic annuli starting at this minimum and of inner radius $l\leq C_1m$ the bound is $C D^{12/5} l^{1/3}(\sqrt{mB'}/l)^{1/2}$ by conditioning, and for radii above $C_1m$ it is $C l^a(B'/l)^{1/2}$ by (SP3). Both sums converge. Since $0\leq U-R(L')\leq F(J)+e-F(L')$ and $\mathbb E F(J)=0$, we have
$$
 B'\leq Q+2e+C D^{12/5}(mB')^{1/6}+C m^{a-1/2}(B')^{1/2}
 \leq C(D^3m^{1/5}+e)+B'/2\,.
$$
Finally choose $L'$ on $L'\geq\rho m$ and $J$ otherwise and then interchange the two ranges. Each choice has mean ordinary reward at least $-B'$. Applying (SP2) and adding the two bounds with $2Y$ bounds $\mathbb E|L'-\rho m|$ by the right side of (SP11). Let the truncation increase and apply monotone convergence to the maximum distance.

A path from the origin through a point $(i,j)$ of level $l=i+j$ with $|i-tl|\geq r$ must have a first entrance with displacement from the characteristic at least $r-2\rho$ at one of the two rows
$$
 m_-=\lfloor(1-t)l\rfloor,\qquad m_+=m_-+1\,.
$$
Indeed if $i-tl\leq-r$, then $j\geq m_-$ and the entrance there is at most $i$. For the opposite sign the entrance at $m_+$ is at least $i$ since $j<m_+$. Restrict attention to paths following recovering steps after a finite prefix, so every row is reached. Suppose the sum of a path's nonnegative cocycle excesses $B(z,z')-\omega_z$ is at most $e$, where $z'$ is the next vertex. Each first entrance then has reward with the top profile within $e$ of the maximum by additivity. By (SP11), for all sufficiently large $l\leq N^9$, the probability that some such path has the deviation above is at most
$$
 C\big(\sqrt{l(D^3l^{1/5}+e)}+D^3l^{1/5}+e\big)/r
 \qquad(r\geq 4\rho+1)\,. \tag{SP12}
$$

From now on $U_m$ denotes the ordinary maximum starting at zero for height $m$, so the subscript is the height. Write $P$ for the product law. We assert
$$
 P(|U_m|\geq cD^{-3/4}m^{1/5})\geq c
 \qquad (N^{1/10}\leq m\leq N)\,. \tag{SP13}
$$
Take an ordinary optimizer realizing $U_m$ with its final vertical step to $(J,m)$, then continue by recovering steps. Its total cocycle excess is $H-U_m+F(J)$, a nonnegative variable with mean $-\mathbb E U_m\leq Q_m$ by independence of $J$ and the upper profile. By (SP10), it is at most $e=C_1' D^3m^{1/5}$ except with probability $1/16$, for sufficiently large $C_1'$. At levels $\lceil m/2\rceil\leq l<m$ take the deterministic strip
$$
 i+j=l,\qquad |i-tl|\leq C_2' D^{3/2}m^{3/5}\,.
$$
By (SP12), the expected fraction of these levels where some path of excess at most $e$ misses the strip is at most $C(C_1')/C_2'$. Choose $C_2'$ so large that this fraction exceeds $1/4$ with probability at most $1/16$. There is also a fixed $s>0$ such that with probability at least $15/16$ every path from zero has $\phi(\omega_z)\geq s$ on at least $3/4$ of the indicated levels for large $m$. This follows from the path and subset count of Step 3 with failure probability at most $4^m P(\phi(\omega_0)<s)^{\lfloor m/2\rfloor/4}$.

Raise the weights in the strip by the increasing map $u\mapsto u+\alpha\phi(u)$ with $\alpha=D^{-3/4}m^{-4/5}$. This gives a product law absolutely continuous with respect to $P$. The squared $L^2(P)$ norm of the density at a single raised vertex is
$$
 \int_0^1 (1+\alpha(1-2u))^{-1}\,du\leq 1+C\alpha^2
$$
by expansion to first order with bounded remainder for $\alpha\leq1/2$. The number of raised sites is at most $C D^{3/2}m^{8/5}$, so the squared norm of the product density is at most a constant. With probability at least $3/4$, the original ordinary optimizer gains at least $(s/5)D^{-3/4}m^{1/5}$, since all tested levels occur before its endpoint. Either the original absolute value already exceeds one third of this bound with probability at least $1/4$, or with probability at least $1/2$ the raised maximum exceeds one third of the bound. Cauchy–Schwarz with the product density proves (SP13).

### 5. Selecting heights with a substantial mean deficit

For $n\geq1$ use
$$
 \chi=1/5,\qquad d_n=n^{-\chi}\mathbb E U_n^-,\qquad
 e_n=-n^{-\chi}\mathbb E U_n\,.
$$
Here $x^-=\max(0,-x)$. Thus $0\leq e_n\leq d_n$ and $\mathbb E|U_n|\leq 2 n^\chi d_n$ by Step 1. Set $U_0=0$ with zero displacement. The numbers $n^\chi d_n$ are subadditive, because concatenating ordinary maxima on two successive slabs gives a competitor for the maximum on their union. The second maximum, taken from the first one's terminal column, has its original law conditionally on the entire first slab.

For integers $j\geq0$ with $2^{j+1}\leq N^{10}$ put
$$
 a_j=\max_{2^j\leq n<2^{j+1}}d_n,\qquad
 \Lambda_j=\max_i 2^{-|i-j|/20}a_i,\qquad A_j=2^{j\chi}\Lambda_j\,,
$$
where $i$ ranges over the same set of indices. We have $a_j\leq C D^3$ throughout by (SP10), and $a_j\geq cD^{-3/4}$ for $N^{1/10}\leq 2^j\leq N^{1/2}$ by (SP13). If $L=2^j$, then
$$
 \mathbb E|U_m|\leq C A_j\max\{(m/L)^{3/20},(m/L)^{1/4}\}
 \qquad(1\leq m\leq N^9)\,. \tag{SP14}
$$
This follows by assigning $m$ to its dyadic block and using the definition of $\Lambda_j$.

We claim that for every fixed $C_6>0$, with $b=\lceil C_6\log D\rceil$, there is a deterministic set $\mathcal J$ of indices with
$$
 \begin{gathered}
 N^{1/10}\leq 2^j\leq N^{1/2},\qquad
 |j-i|\geq 3b\quad(j\ne i\text{ in }\mathcal J),\qquad
 q_*:=|\mathcal J|\geq c(C_6)\log N/\log D,\\
 \frac1L\sum_{n=L}^{2L-1}\mathbb E U_n/A_j\leq-c_0
 \qquad(L=2^j,\ j\in\mathcal J)\,,
 \end{gathered} \tag{SP15}
$$
with $c_0>0$ independent of $C_6$.

First, for each integer $i$ with $N^{1/5}\leq 2^i\leq N^{2/5}$, choose $l$ attaining the maximum in $\Lambda_i$. Then $|l-i|\leq C\log D$ by the bounds on $a_j$ above. Furthermore $a_l=\Lambda_l$, since any strict improvement in the maximization at $l$ would give a strict improvement at $i$ by the triangle inequality. There exists $n$ in block $l$ with $d_n=a_l$. Subadditivity averaged over splits $1\leq m<n$ gives
$$
 n^\chi d_n\leq\frac2{n-1}\sum_{m=1}^{n-1}m^\chi d_m\,.
$$
Writing $\bar d_j$ for the block average over $2^j\leq m<2^{j+1}$ yields
$$
 \Lambda_l\leq C\sum_{j\leq l}2^{-(1+\chi)(l-j)}\bar d_j\,.
$$
Since $\bar d_j\leq 2^{(l-j)/20}\Lambda_l$ for $j\leq l$, the terms $j<l-C_7$ contribute at most $\Lambda_l/2$ for a fixed sufficiently large $C_7$. Some $j\in[l-C_7,l]$ therefore satisfies $\bar d_j\geq c\Lambda_j$.

For every integer $k\geq1$ we have
$$
 d_n\leq C\sqrt k\,e_n+C k^{\chi-1/2}d_{kn}\,.
$$
Indeed concatenate $k$ successive ordinary optima of height $n$, translating to start each at the preceding optimum's exit column. Their scores divided by $n^\chi$ are independent copies $X_i$ of $X=U_n/n^\chi$, and $\sum_i X_i\leq U_{kn}/n^\chi$. Symmetrizing gives
$$
 c\sqrt k\,\mathbb E|X-\mathbb E X|\leq
 \mathbb E\left|\sum_i(X_i-\mathbb E X)\right|
 \leq 2k^\chi d_{kn}+2k e_n\,.
$$
For the lower bound, the middle term dominates half the expectation with the means replaced by independent copies $X_i'$. The differences are independent and symmetric, so one may multiply them by independent fair signs. For fixed coefficients the expectation of the absolute signed sum is at least a constant times their Euclidean norm by the second and fourth moments and Hölder's inequality. This norm is at least $k^{-1/2}\sum_i|X_i-X_i'|$, and Jensen's inequality gives the stated bound. For the upper bound use twice the mean positive part of the centered sum. The claimed inequality for $d_n$ now follows by $d_n\leq\mathbb E|X-\mathbb E X|+e_n$.

For the selected $j$ and $n$ in block $j$ we have $d_{kn}\leq C k^{1/20}\Lambda_j$ by definition for fixed $k$ and large $N$. Average over $n$ and take $k$ sufficiently large and fixed, since $\chi-1/2+1/20=-1/4$. Thus the block average of $e_n$ is at least $c_0\Lambda_j$, which gives the desired mean bound because $n^\chi\geq L^\chi$. We have found such a block $j$ within $C_8\log D$ of every $i$ in the indicated interior range. The block lies in the larger required range by (SP0). Taking the $i$ regularly spaced by $\lceil 2C_8\log D\rceil+3b$ proves (SP15).

### 6. Uniform tails at the selected scales

For $j\in\mathcal J$, $L=2^j$, $L\leq n<2L$ and $1\leq l\leq 3N/L$ integral, we have
$$
 \|U_n^-\|_2\leq C A_j,\qquad
 P(U_{ln}>u A_j)\leq C l\,u^{-4}\quad(u>0)\,. \tag{SP16}
$$

For the lower tail, $F(x)=P(U_n\leq x)$ is log-concave. Here is the volume argument, also used in [the coalescence argument, (TC8)](../../helpers/tilt/coalescence.md). For a maximum over finitely many endpoints, the set of pairs consisting of weights in their unit cube and a threshold $x$ for which the maximum is at most $x$ is convex. Its indicator is log-concave, and integration in one weight at a time preserves log-concavity. To see this, for two sections $f_0,f_1$ in the integrated weight with positive integrals $a_0',a_1'$, map their equal quantiles by $y=T(x)$ for the normalized densities. On the interiors of the support intervals the densities are positive and continuous by log-concavity and $T'(x)=f_0(x)a_1'/(a_0' f_1(T(x)))$. For $0<\theta<1$ the middle section at $(1-\theta)x+\theta T(x)$ is at least $f_0(x)^{1-\theta} f_1(T(x))^\theta$ by joint log-concavity. The derivative of this interpolation is at least $T'(x)^\theta$ by the arithmetic-geometric mean inequality. Integrating gives at least $(a_0')^{1-\theta}(a_1')^\theta$ for the middle integral. Zero section integrals require no argument. Passing to the decreasing limit of these distribution functions proves the claim.

The distribution is continuous because the starting weight is an independent summand. Thus $F(U_n)$ is uniform, so $\log F(0)\geq\log F(\mathbb E U_n)\geq-1$ by Jensen's inequality. Put $a'=4\exp(1)\,\mathbb E U_n^->0$. Then $F(-a')\leq1/(4\exp(1))$ by Markov's inequality. Log-concavity gives $F(-s a')\leq \exp(-1)4^{-s}$ for $s\geq1$. Integration and (SP14) prove the first assertion.

For the upper tail put $m=ln$. By (SP14) there is a fixed $C_9\geq1$ such that for $1\leq k\leq N^7$,
$$
 \max_{0\leq i\leq k}\mathbb E|U_{im}|\leq C_9 A_j(kl)^{1/4}\,.
$$
This uses $km\leq 6N^8\leq N^9$. Take $200 C_9 l^{1/4}\leq u\leq N^{6/5}$, set $k=\lfloor (u/(100 C_9))^4/l\rfloor$ and $p_u=P(U_m>u A_j)$. For each $i=0,\ldots,k-1$ follow the ordinary optimum through $im$ rows and start a new ordinary $m$-row optimum from its terminal column. Call the trial successful if this segment scores above $u A_j$. These trials are independent with common success probability $p_u$, since the probability is constant given all preceding rows.

After a success, concatenate its optimal prefix, the successful segment and the optimum for the remaining $(k-i-1)m$ rows starting at the segment's terminal column. Given the success of this trial alone, the prefix and suffix have their usual marginal laws by the preceding conditional probability and independence of the remaining rows. With conditional probability at least $9/10$ both scores exceed $-u A_j/4$, by Markov's inequality and the choice of $k$. Let $Z$ count such good successes. On $\{Z>0\}$ we have $U_{km}>u A_j/2$, an event of probability at most $1/50$. Since $Z$ is bounded by the total success count, Cauchy–Schwarz gives
$$
 (9 k p_u/10)^2\leq(\mathbb E Z)^2
 \leq P(Z>0)\mathbb E Z^2\leq(kp_u+k^2p_u^2)/50\,.
$$
Consequently $p_u\leq C/k\leq C l u^{-4}$. The bound for smaller $u$ is trivial. For $u>N^{6/5}$ use $A_j\geq cD^{-3/4}L^\chi\geq1$, $U_m\leq m+J$ and the exponential tail for $J$ beyond $C m$ from Step 1, since $m\leq 6N$. This proves (SP16).

### 7. A bounded statistic of many slabs

For a constant $B_0\geq1$ let $[x]_{B_0}=\min(B_0,\max(-B_0,x))$. For $j\in\mathcal J$, $L=2^j$, put $M_j=\lfloor3N/L\rfloor$ and define
$$
 f_j=\frac1L\sum_{n=L}^{2L-1}
 \left[\max_{1\leq l\leq M_j}\left\{U_{ln}/A_j-B_0(l-1)\right\}\right]_{B_0}.
$$
Let $f'_j$ be the same statistic with every $U_{ln}$ replaced by $U_{ln}-\omega_0$. Thus $f'_j\leq f_j$ and $f'_j$ is measurable in levels strictly above zero. By (SP15) and (SP16) one can fix $B_0$ so that
$$
 \mathbb E f_j\leq-c_0/2 \qquad(j\in\mathcal J)\,. \tag{SP16a}
$$
Indeed, writing $X=U_n/A_j$, the corresponding summand of $f_j$ is at most
$$
 X+(-B_0/2-X)^++\sum_{l=2}^{M_j}(U_{ln}/A_j-B_0(l-3/2))^+.
$$
The expectation of the second term is at most $C/B_0$. By integrating the upper tail in (SP16), the expectation of each term in the sum is at most $C B_0^{-3} l^{-2}$. These errors have small total for large $B_0$. Likewise, if $f_j^{(K)}$ restricts the maximum to $l\leq \min(K,M_j)$ for an integer $K\geq2$, then
$$
 \|f_j-f_j^{(K)}\|_1\leq C/K\,. \tag{SP16b}
$$
For the omitted indices, use $(U_{ln}/A_j-B_0(l-2))^+$ since the retained clipped statistic at each $n$ is at least $-B_0$.

Write $\mathcal F_m$ for the weights in rows $0,\ldots,m-1$. We claim
$$
 \|\mathbb E[f_j\mid\mathcal F_m]-\mathbb E f_j\|_1
 \leq C(m/L)^{1/20}\qquad (1\leq m\leq L)\,. \tag{SP16c}
$$
Let $J_m$ be the terminal column of the ordinary optimizer through row $m-1$. Start ordinary maxima $\widetilde U_v$ of all heights $v\geq0$ from $(J_m,m)$. They have their original joint law given $\mathcal F_m$. For each $l,n$ used in $f_j$, concatenation gives
$$
 U_{ln}\geq U_m+\widetilde U_{ln-m},\qquad
 \mathbb E|U_{ln}-\widetilde U_{ln-m}|
 \leq \mathbb E U_{ln}-\mathbb E U_{ln-m}+2\mathbb E|U_m|\,.
$$
The second estimate uses the mean of the difference plus twice the mean of its negative part. Put $s=\lceil m/l\rceil\leq L$. Since $ln-m=l(n-s)+(ls-m)$, superadditivity of the means gives
$$
 \mathbb E U_{ln-m}\geq \mathbb E U_{l(n-s)}+\mathbb E U_{ls-m}\,.
$$
In the average over $L\leq n<2L$, the terms $\mathbb E U_{ln}-\mathbb E U_{l(n-s)}$ cancel except for at most $2s$ terms, each bounded in absolute value by $C A_j l^{1/4}$ by (SP14). Also $ls-m<l$, so by (SP14) we have $\mathbb E|U_{ls-m}|\leq C A_j l^{1/4}(m/L)^{3/20}$, with the zero-height convention. Thus
$$
 \frac1{L A_j}\sum_{n=L}^{2L-1}
 \mathbb E|U_{ln}-\widetilde U_{ln-m}|
 \leq C l^{1/4}(m/L)^{3/20}\,.
$$
Replace each score in $f_j^{(K)}$ by this independently continued score. The replacement is independent of $\mathcal F_m$ and the $L^1$ cost is bounded by the sum of the displayed estimates. Taking also (SP16b) into account and using conditional contraction, the left side of (SP16c) is at most
$$
 C/K+C K^{5/4}(m/L)^{3/20}\,.
$$
Choose $K=1+\lceil(L/m)^{1/20}\rceil$ to prove (SP16c).

Define
$$
 h=\left(\frac1{q_*}\sum_{j\in\mathcal J}(f'_j-\mathbb E f_j)-c_0/4\right)^+ .
$$
For sufficiently large fixed $C_6$ in (SP15), we have
$$
 \|h\|_4\leq C D^{-5}\,. \tag{SP16d}
$$
To see this, for $j\in\mathcal J$ put
$$
 Y_j=\mathbb E[f_j\mid\mathcal F_{2^{j+b}}]-
     \mathbb E[f_j\mid\mathcal F_{2^{j-b}}].
$$
By (SP0), $j-b\geq0$ for large $N$. In increasing order of $j$ these are martingale differences for the increasing filtration $\mathcal F_{2^{j+b}}$ because the index gaps are at least $3b$. They are bounded by $2B_0$ in absolute value. By (SP16b) with $K=2^{b-1}$, the first conditional expectation differs from $f_j$ in $L^1$ by at most $C2^{-b}$, since the truncated statistic uses only the indicated rows. By (SP16c) the second differs from $\mathbb E f_j$ in $L^1$ by at most $C2^{-b/20}$. Choose $C_6$ so large that the total $L^1$ cost of these two replacements in the average is at most $C D^{-24}$.

For a centered variable bounded by $2B_0$, its conditional exponential moment given a sigma field on which it has conditional mean zero is at most $\cosh(2B_0t)\leq\exp(2B_0^2t^2)$ at real parameter $t$, by convexity. Iteration and a fixed sufficiently small $t>0$ therefore give
$$
 P\left(q_*^{-1}\sum_j Y_j>c_0/8\right)\leq \exp(-c q_*)\,.
$$
Since $f'_j\leq f_j$, Markov's inequality for the replacement errors yields $P(h>0)\leq \exp(-c q_*)+C D^{-24}$. By (SP0) and (SP15), $q_*/\log D\to\infty$. Now $h$ is bounded by $2B_0$, proving (SP16d).

### 8. A path weighted by an arbitrary function of the later levels

Let $\theta_z$ denote translation of the field by $z$, set $\phi(u)=u(1-u)$ and write $\Gamma_z$ for the recovering path from $z$. In this step let $h$ be any function in $L^4(P)$ measurable in levels strictly greater than zero. For deterministic coefficients $\psi_z$ of finite support on the lattice put
$$
 X=\sum_z\psi_z(2\omega_z-1)h(\theta_z\omega)^2,\qquad
 \mathcal A(\psi)=\mathbb E\sum_{z\in\Gamma_0}
 \psi_z\phi(\omega_z)h(\theta_z\omega)^2\,.
$$
Conditioning on later levels and using independence within a level gives $\mathbb E X^2=\|\psi\|_{\ell^2}^2\|h\|_4^4/3$. For any integer $b\geq1$ let $(\tau_b\psi)_z=\psi_{z+b e_1}$. Then
$$
 \mathbb E[S_b X]=\mathcal A(\psi)-\mathcal A(\tau_b\psi)\,. \tag{SP17}
$$
This is the site identity of [02, (V10)](../../main/results/02-variance/proof.md) with coefficients measurable in strictly later levels. Indeed relative to a common reference vertex on a level above both starts and the test site, the heights of the two starts are finite maxima of path weights to that level plus terminal differences measurable on the level and beyond. Their difference is $B(0,be_1)$. The derivative of each height in the test weight equals its recovering path's site indicator almost surely by uniqueness. One may use a terminal level at least two steps above the site, so any tied paths visiting the site differently can tie only on a null set by independence and continuity. Lipschitz dependence permits integration by parts against $-\phi'(u)=2u-1$ with the remaining factors fixed. Translation of the second path gives (SP17). All products are integrable by Cauchy–Schwarz or by the finite support. The deterministic multiplier version in Step 3 takes $h\equiv1$.

Fix $C_{13}>4(1+\rho)$. We prove
$$
 \frac1N\mathbb E\sum_{\substack{z=(i,j)\in\Gamma_0\\N/2\leq i+j\leq C_{13}N}}
 \phi(\omega_z)|h(\theta_z\omega)|
 \leq C D^{5/4}\|h\|_4\,. \tag{SP18}
$$
For $1\leq R\leq C' N^{2/5}$ let $\psi$ be the indicator of
$$
 i,j\geq0,\qquad N/2\leq i+j\leq C_{13}N,\qquad |i-\rho j|\leq w=R N^{3/5}\,.
$$
Here $C'$ is a sufficiently large fixed constant for the largest width to cover the entire level range in the quadrant. For dyadic $l\geq1$ define $\psi_l=l^{-1}\sum_{r=0}^{l-1}\tau_r\psi$, with $\tau_0$ the identity. Then
$$
 \psi_l-\psi_{2l}=(\psi_l-\tau_l\psi_l)/2,\qquad
 \|\psi_l\|_{\ell^2}\leq C\sqrt N\min(\sqrt w,w/\sqrt l)\,.
$$
The norm bound uses the $O(N)$ rows, with mass at most $Cw$ and maximum at most $\min(1,Cw/l)$ per row. Moreover $\mathcal A(\psi_l)\to0$ by the latter bound since all sites in its support reachable from zero lie on levels at most $C_{13}N$, a fixed finite set for this $N$. Telescoping over $l$ and using (SP17), (SP0) and Cauchy–Schwarz gives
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

Sum over dyadic annuli with outer radii $R=1,2,4,\ldots$, stopping when the entire level range has been covered. Take the first annulus to include the central strip. For $R>1$ the expected number of visits to the annulus is at most $C N D^{3/2}/R$. Indeed on each level $l$ a visit requires $|i-tl|>(1-t)R N^{3/5}/2$, so apply (SP12) at $e=0$ to the recovering path. The same visit bound at $R=1$ follows by counting levels. Cauchy–Schwarz against the measure that integrates over $P$ and counts the visited vertices now bounds the contribution to (SP18) by
$$
 C(D R^{5/6})^{1/2}(D^{3/2}/R)^{1/2}\|h\|_4
 =C D^{5/4}R^{-1/12}\|h\|_4\,.
$$
This proves (SP18) by geometric summation.

### 9. Contradiction along the recovering path

Use the $h$ of Step 7. Let $a_N=\lceil C_{10}\log N\rceil$ for a sufficiently large constant $C_{10}$ and write $z_s=(K_s,s)$ for the first entrance to row $s$. We will work on an event $E$ of probability tending to one with these properties.

* $K_{2N}+2N\leq C_{13} N$.
* Every directed segment of $a_N$ vertices starting in the quadrant at level at most $C_{13}N$ has $\phi\geq s_0'$ on at least half of its vertices, for a fixed sufficiently small $s_0'>0$.
* For every quadrant vertex $z$ on a level at most $C_{13}N+1$ and every $1\leq r\leq 6N$,
$$
 \begin{aligned}
 U_r(\theta_z\omega)&\leq C_{11}(\sqrt{r\log N}+\log N),\\
 U_r(\theta_z\omega)-U_{r-1}(\theta_z\omega)&\leq C_{11}\log N.
 \end{aligned} \tag{SP19}
$$

The first item follows by (SP10) and Markov's inequality. The second follows from the path and subset count, with exception probability at most $C N^2 4^{a_N}P(\phi(\omega_0)<s_0')^{a_N/2}$. Choose $s_0'$ small, then $C_{10}$ large. For the last item, all the ordinary exit displacements in question are bounded by $C_{12}(r+\log N)$ except with vanishing probability, by the exponential tails from Step 1 and a union bound. The first estimate in (SP19) then follows from (M3) of 01 and the supporting plane, with a union bound over all polynomially many starts, heights and allowed exit displacements. Indeed the path score at displacement $k$ is at most the ordinary passage value to $(k,r)$ relative to the start, minus its supporting plane, and its length is $O(r+\log N)$.

For the second estimate remove the last row of the maximizing path. If the last row contains $d$ horizontal steps, its contribution to the centered score is the sum of the $d+1$ visited weights minus $\mu_1 d+\mu_2$. The remainder is a candidate for the preceding height. By the supporting parabola at the horizontal axis, $\mu_1\geq 1/2+(1-t)^2>1/2$. Thus $\mathbb E\exp(\lambda(\omega_0-\mu_1))<1$ for sufficiently small positive $\lambda$. Each row contribution for fixed initial site and $d$ has a uniformly bounded exponential moment at this $\lambda$. A union bound over all row segments in the required box proves (SP19), with $C_{11}$ sufficiently large. This argument includes $r=1$ with the empty prefix convention.

Write $Z_s=R(K_s)$ for the centered reward through the vertex just before $z_s$. We claim
$$
 \frac1N\mathbb E\left[\mathbf1_E\sum_{s=N}^{2N-1} h(\theta_{z_s}\omega)\right]\geq c\,. \tag{SP20}
$$
For each $j\in\mathcal J$ and $L\leq n<2L$ with $L=2^j$, introduce the path potential
$$
 P_s=\max_{0\leq l\leq \lfloor(3N-s)/n\rfloor}
       \{Z_{s+ln}-Z_s-B_0 l A_j\}\qquad (N\leq s\leq 3N).
$$
The term $l=0$ is zero. For $N\leq s<2N$ we have $\lfloor(3N-s)/n\rfloor\geq1$. Separating off the first segment gives
$$
 P_s=(Z_{s+n}-Z_s-B_0 A_j+P_{s+n})^+.
$$
The recovering segment from $z_s$ to $z_{s+ln}$ is a competitor for $U_{ln}(\theta_{z_s}\omega)$ and $\lfloor(3N-s)/n\rfloor\leq M_j$. Therefore the corresponding summand in $f_j(\theta_{z_s}\omega)$ is at least
$$
 \min\{B_0,(Z_{s+n}-Z_s+P_{s+n})/A_j\}
 = (Z_{s+n}-Z_s+P_{s+n}-P_s)/A_j.
$$
For the summand in $f'_j$ there is an additional cost at most $1/A_j$. This argument is the reason for including the longer multiples of each height.

Sum the last bound for $N\leq s<2N$. Only $2n$ boundary terms in $Z$ and $P$ survive. By (SP10) the cost of the $Z$ terms after averaging over $s$ and multiplying by $\mathbf1_E$ has expectation at most
$$
 C\frac{nD^3 N^{1/5}}{N A_j}\leq C D^{15/4}(L/N)^{4/5}=o(1)\,.
$$
For the potential only the first $n$ values require an upper bound, since $P_s\geq0$. For $N\leq s<N+n$ on $E$, the level of $z_s$ is at most $C_{13}N$. By (SP19),
$$
 P_s\leq \max_{l\geq0}\{C_{11}\sqrt{ln\log N}-B_0 l A_j\}+C_{11}\log N
 \leq C(1+n/A_j)\log N\,.
$$
Thus the contribution to the lower-bound error is at most $C (n/(N A_j))(1+n/A_j)\log N=o(1)$, since $A_j\geq c D^{-3/4} L^{1/5}$, $L\leq N^{1/2}$ and (SP0) holds. The cost $1/A_j$ is also $o(1)$ uniformly. Hence after averaging in $n$ and $j$ the $f'_j$ contribute at least $-o(1)$ in expectation on $E$. The terms $-\mathbb E f_j$ contribute at least $(c_0/2)P(E)$ by (SP16a), and the subtraction $c_0/4$ in $h$ leaves a positive constant. This proves (SP20).

On $E$, for a site $z$ on the path up to level $C_{13}N$ and its successor $z'$ we have
$$
 h(\theta_z\omega)\geq h(\theta_{z'}\omega)-\epsilon_N,\qquad
 \epsilon_N=C D^{3/4}N^{-1/50}\log N\,.
$$
Indeed, for a horizontal step $U_r(\theta_z\omega)-\omega_z\geq U_r(\theta_{z'}\omega)-\mu_1$ by taking that first step. For a vertical step the lower bound is $U_{r-1}(\theta_{z'}\omega)-\mu_2$. Apply (SP19) at $z'$ for every height $r=ln$ in the statistic, all at most $6N$. The maxima, clipping and positive part preserve these bounds after division by $A_j\geq cD^{-3/4}N^{1/50}$, since $f'_j\leq f_j$.

Each of the $a_N$ vertices immediately preceding $z_s$, $N\leq s<2N$, lies between levels $N/2$ and $C_{13}N$ on $E$. At least half have $\phi\geq s_0'$. The preceding inequality controls $h(\theta_{z_s}\omega)$ from above by its value at any one of them plus $a_N\epsilon_N$. Averaging over those with $\phi\geq s_0'$ and summing over $s$, each path vertex is used at most $a_N$ times since entrance levels are strictly increasing. By (SP20), (SP18) and (SP16d) this gives
$$
 c\leq C a_N\epsilon_N+C D^{5/4}\|h\|_4
 \leq C a_N\epsilon_N+C D^{-15/4}=o(1)\,.
$$
This contradiction proves (SP1).

## Proof of Corollary 2

Conditional on the stated estimate. As in [the projective note, Proposition 1](../../main/notes/projective/REPORT.md), let $Y_i=I_{i-1}-\mu_1$ or $Y_i=I_{-i}-\mu_1$ respectively, $\mathcal F_k=\sigma(Y_i:i\leq k)$ and $A_n=\sum_{i=1}^n Y_i$. These sequences are centered, square integrable, stationary and ergodic by 01. Since $b_n=\|\mathbb E[A_n\mid\mathcal F_0]\|_2$, stationarity and the tower property give $b_{m+n}\leq b_m+b_n$. Binary decomposition now gives $b_n\leq C'n^{1/3}\exp(\gamma\sqrt{\log_2 n})$. The series $\sum_{n\geq1} n^{-3/2}b_n$ converges. By [Peligrad and Utev, Theorem 1.1, (1) and (2)](https://arxiv.org/pdf/math/0406606v2), $v(n)/n=\mathbb E A_n^2/n\to\sigma_B^2\geq0$ and $n^{-1/2}A_{\lfloor n\cdot\rfloor}$ converges in law in $D[0,1]$ to Brownian motion multiplied by $\sigma_B$. Ergodicity makes the variance factor deterministic. In the reverse case stationarity identifies the forward partial sums with $(A_n-A_{n-j})_{j=0}^n$ in law. After polygonal interpolation the map $u\mapsto u(1)-u(1-\cdot)$ is continuous in the uniform topology and preserves Brownian law. Passage to and from interpolation is valid because the limit is continuous and $\max_{i\leq n,\ i\geq1}|Y_i|/\sqrt n\to0$ in probability by a union bound and the fourth moment.

Writing $w_n=\sqrt{v(n)/n}$, we have
$$
 |w_{2n}^2-w_n^2|=n^{-1}|\mathbb E[A_n(A_{2n}-A_n)]|\leq w_n b_n/\sqrt n
$$
by conditioning on $\mathcal F_n$. Divide by $w_{2n}+w_n$ when positive to get $|w_{2n}-w_n|\leq b_n/\sqrt n$, also true when both vanish. If the limit is zero, sum at $n,2n,4n,\ldots$ and use $\sqrt{x+k}\leq\sqrt{x}+\sqrt{k}$. This gives $w_n\leq C''n^{-1/6}\exp(\gamma\sqrt{\log_2 n})$ for every $n$, since $\sum_{k\geq0}2^{-k/6}\exp(\gamma\sqrt k)<\infty$. It would follow that $\Delta_*\leq 2\gamma/\sqrt{\log 2}$, contradicting the choice of $\gamma$.

## What remains

The predictor estimate in Corollary 2 is an assumption. Positivity given only natural projective summability remains open in this argument.
