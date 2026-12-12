# The critical exponent in the projective criterion

Let the vertex weights on $\mathbb Z^2$ be independent uniforms on $[0,1]$, let $L$ omit the last vertex, let $g$ be the shape, and put $f(s)=g(s,1-s)$. Fix the smallest maximizer $t$ of $f(s)+(s-1/2)^2$. Use the cocycle $B$ in direction $(t,1-t)$ and let $\mu=\nabla g(t,1-t)$, $\rho=t/(1-t)$. For $j\in\mathbb Z$ put $S_j=B(0,je_1)-j\mu_1$, $v(j)=\mathbb E S_j^2$ and $I_j=B(je_1,(j+1)e_1)$. Use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) at its stated author scope, including the version 1 differentiability input.

**Theorem 1.** Proved at author level using 01 as stated. We have
$$
\limsup_{n\to\infty} n^{-2/3} v(n)=\infty\,. \tag{CP1}
$$

**Corollary 2.** Conditional on the specified predictor estimate. Fix either $b_n=\|\mathbb E[S_n\mid\sigma(I_i:i<0)]\|_2$ or $b_n=\|\mathbb E[-S_{-n}\mid\sigma(I_i:i\geq0)]\|_2$. If some $C<\infty$ satisfies $b_{2^k}\leq C2^{k/3}$ for every integer $k\geq0$, then $v(n)/n\to\sigma_B^2\in(0,\infty)$ and $n^{-1/2}S_{\lfloor n\cdot\rfloor}$ converges in law in $D[0,1]$ to $\sigma_B$ times standard Brownian motion.

The argument strengthens [04, (P2)](../../main/results/04-spread/proof.md) at the endpoint. At the critical variance exponent the characteristic transverse and reward scales are $T^{3/5}$ and $T^{1/5}$. A bound without logarithmic losses lets us weight the site tests of [02, (V10)](../../main/results/02-variance/proof.md) by arbitrary bounded functions of the weights in the strictly higher rows. A stationary law of the environment at the successive entrances of the recovering path would then exist absolutely continuously with respect to the product law. This is stationarity of a one-sided environment, without an assumption of stationarity of the weights behind the path.

Under that stationary law the successive centered path rewards over a fixed number of rows have equal distributions. On large scales a change of finitely many initial weights has a negligible effect. Consequently every limit of the rescaled rewards under the product law inherits equality of these marginal distributions. Our moment bound then forces zero mean in every such limit. We contradict that conclusion by letting a fluctuating terminal profile choose between two high ordinary paths. An independent perturbation of the weights supplying this profile gives a uniform lower probability at each fixed multiple of the reward scale.

## Proof of Theorem 1

Assume throughout that $v(n)\leq C_0 n^{2/3}$ for all $n\geq1$. Failure of (CP1) implies this bound after increasing $C_0$ at the finitely many small lengths. All constants may depend on $C_0$, the selected direction and the law. Positive constants $c,C$ may change between inequalities. Each step below is proved under this assumption.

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
 \qquad(b\geq0)\,. \tag{CP2}
$$
Here are the details. The shape deficit at every real $k\geq0$ satisfies
$$
 \Delta_m(k)=\mu_1 k+\mu_2m-g(k,m)
 \geq (1-t)^2(k-\rho m)^2/(k+m)
$$
by the supporting parabola of 01 and homogeneity. Concatenate independent translates of the rule $L'$ on successive slabs of height $m$, translating each slab to start at the preceding exit. The displacements and rewards in the slabs are independent identically distributed pairs. Their means are finite since uncentered rewards are between zero and $L'+m$. The concatenated up-right path has weight no larger than $L$ at the resulting random endpoint. Divide by the number of slabs and apply the strong law and the shape upper bound to obtain $\mathbb E R(L')\leq-\Delta_m(\mathbb E L')$. For random endpoints the required shape upper bound follows from (M3) of 01, summed over all endpoints at each level with deviation a fixed positive fraction of the level, then Borel–Cantelli and continuity of $g$. On $k\leq(4\rho+4)m$ the deficit is at least $c(k-\rho m)^2/m$, and above that range it is at least $c(k+m)$. These two cases give (CP2).

Cocycle domination bounds each $R_x(k)-F_x(k)$ by $H_x$. A recovering path reaches row $m$ almost surely by the finite horizontal run bound at every start in (M1) of 01, and its first entrance realizes equality. Applying the preceding shape comparison to $J$ gives $\mathbb E U\leq0$ once integrability is checked. Since $U-R(K)\geq0$ and $\mathbb E R(K)=\mathbb E F(K)$, we have $\mathbb E|R(K)|\leq\mathbb E|U|+\mathbb E[U-R(K)]\leq Q$.

The rule can depend on a fixed external profile. The test (CP2) then uses expectation over the slab with this profile fixed. Above a sufficiently large constant times $m$, [03, Step 1](../../main/results/03-exits/proof.md) gives $\mathbb P(R(k)>-c(k+m))\leq C e^{-c(k+m)}$ and an exponential tail for $J$. Indeed the far linear deficit and (M3) apply to $R(k)$ since the final vertical step is an admissible last step, and $U\geq -\mu_2 m$. For $K$ we use [03, (E7)](../../main/results/03-exits/proof.md). If $K\geq u\geq m^2$ then a run of at least $\lfloor u/m\rfloor$ horizontal steps starts among the first $(\lfloor u\rfloor+1)m$ possible sites. By (M1) this has probability at most $C m(u+1)\exp(-c\lfloor u/m\rfloor^{1/6})$. These tails justify the integrability assertions, also using $F(K)=R(K)-H$.

Let $a=7/16$, $p=4/3$ and $M_l=\max_{|j|\leq l}(-S_j)$ for $l\geq1$. The dyadic argument of [03, (E13)](../../main/results/03-exits/proof.md) gives
$$
 \left\|\max_{|j|\leq l}|S_j|\right\|_2\leq C l^a\,. \tag{CP3}
$$
Indeed round $l$ up to a power of two. For a dyadic length $d\leq l$ the maximum of the absolute sums over the $l/d$ aligned intervals has $L^2$ norm at most $C l^{1/2}d^{-1/6}$ by the variance assumption. By the triangle inequality and every fixed $b>2$ it also has norm at most $C_b l^{1/b}d^{1-1/b}$ by the moments of 01. Each prefix uses at most one interval of each length. Sum the second estimate up to $d=l^{3/7}$ and the first above it. Both geometric sums cost at most $C_b l^{3/7+1/b}$. Take $b$ so large that $3/7+1/b<a$. The negative side follows by writing a suffix as a whole interval minus a prefix and using stationarity. In particular $Q=o(m)$. The contribution from $|F(K)|$ is $O(m^{2a})$ by (CP3) up to a constant times $m^2$, and the contribution from larger dyadic annuli is bounded by Cauchy–Schwarz and (E7). For $\mathbb E|U|$ the exponential tail of $J$ handles $J>Cm$. In the remaining range the upper deviations of $R(k)$ use the supporting upper plane and (M3) of 01. A union bound and integration cost $O(\sqrt{m\log(2m)})$. The lower deviations use $U\geq R(k_0)$, (M3) and the bounded difference between $g(k_0,m-1)$ and $\mu_1 k_0+\mu_2 m$ by local Lipschitz continuity of the concave shape.

The tilted comparison of [the diffusivity note, Step 1, (AD4)](../../main/notes/diffusivity/REPORT.md) gives
$$
 Y\leq CW\,. \tag{CP4}
$$
Here is the argument. For $\lambda=c\sqrt{Q/m}$ with sufficiently small $c>0$, the two tilted maxima $A_\pm=\max_k\{R(k)\pm\lambda(k-\rho m)\}$ have means at most $C\lambda^2m$ by [03, (E4) and (E5)](../../main/results/03-exits/proof.md), completing the square for $k\leq C m$ and using the far linear deficit otherwise. Their maximizers are integrable by the same exponential tail argument as for $J$. Since $A_++A_-\geq2U$, the means are also bounded below by $-CQ$, and $\mathbb E|A_++A_-|\leq CQ$. The increasing functions $A_-$ and $\operatorname{sgn}(A_+-\mathbb E A_+)$ of the independent slab weights have nonnegative covariance by Harris's inequality, first for finite maxima and then by truncation. Hence $\mathbb E|A_+-\mathbb E A_+|\leq\mathbb E|A_++A_- -\mathbb E(A_++A_-)|$, and likewise for $A_-$. Now use $\lambda|L'-\rho m|\leq\max(A_+,A_-)-R(L')$ for $L'=J,K$.

### 2. A bound without logarithmic losses

For $0<\eta\leq1$ put
$$
 G(l)=l^{1/3}+\eta l^a,\qquad
 A=\max\left(1,\sup_{l\geq1}\|M_l\|_p/G(l)\right)\,.
$$
This is finite by (CP3). We prove with constants independent of $\eta$ that
$$
 Q+\|R(K)\|_{101/100}+\|U\|_{101/100}
 \leq C A G(W)\,. \tag{CP5}
$$

First let $q=51/50$, and write $\mathbb E_s$, $\mathbb P_s$ for expectation and probability conditional on the entire upper row profile. Set $z=\mathbb E_s[U-R(K)]\geq0$. Its mean is at most $Q$. Choosing $K$ when $K-\rho m\geq l$ and $J$ otherwise gives conditional mean reward at least $-Q-z$ and conditional mean displacement from $\rho m$ at least $l\mathbb P_s(K-\rho m\geq l)-Y$. Use (CP2) and also the opposite choice for the lower tail. Thus $q_l=\mathbb P_s(|K-\rho m|\geq l)$ satisfies
$$
 l q_l\leq C(Y+\sqrt{m(Q+z)}+Q+z)\,.
$$
For $l\leq C_1m$ this implies $\|q_l\|_2\leq C(C_1) W/l$. Indeed if $Q+z\leq m$ then the square root absorbs $Q+z$, and otherwise use $q_l\leq1$. For $l>C_1m$ with $C_1$ sufficiently large we have $\mathbb E q_l\leq C Q/l$ by the far exponential reward bound and $\mathbb E|R(K)|\leq Q$.

For $|K-\rho m|\leq W$ the $L^q$ cost of $(-F(K))^+$ is at most $CA G(W)$ by the definition of $A$. On the annulus $l<|K-\rho m|\leq2l$ for $l=2^jW\leq C_1m$ it is bounded by
$$
 C A G(l)\|q_l\|_{p/(p-q)}^{1/q}
 \leq C A G(l)(W/l)^{2(1/q-1/p)}\,.
$$
This follows by conditioning on the profile and applying Hölder to its maximum about $k_0$ out to radius $2l+1$. We used $q_l\leq1$ and $p/(p-q)>2$. Since $2(1/q-1/p)>a$, the sum costs at most $CA G(W)$. On the remaining annuli use (CP3) and the unconditional tail, at a total cost at most $C m^{a-r}Q^r$, where $r=1/q-1/2>a$. Also $\|F(J)\|_2\leq C Y^{1/3}$ by independence of $J$ and the top profile and the variance bound. The inequalities
$$
 F(K)\leq U-H\leq F(J),\qquad
 0\leq U-R(K)\leq F(J)-F(K)
$$
therefore bound each of $\|F(K)\|_q,\|U-H\|_q,\|U-R(K)\|_q$ by $C(A G(W)+m^{a-r}Q^r)$.

For the ordinary maximum use the disjoint occurrence argument of [04, Step 2, (P10)](../../main/results/04-spread/proof.md). For every integer $d\geq1$ and real $u$ this gives
$$
 \mathbb P(U>u,U_d>u)\leq\mathbb P(U>u)^2+2Y/d\,. \tag{CP5a}
$$
Two maximizing paths that meet must have a common suffix by uniqueness of the ordinary optimizer from their meeting point. A shared final column costs probability at most $2Y/d$ by Markov's inequality on the two displacements from their respective characteristics. Otherwise both events have disjoint witnessing paths. For independent fair bits, write $A\square B$ for disjoint occurrence of two increasing events via disjoint sets of ones certifying them. The zero section of $A\square B$ in the last bit equals $A_0\square B_0$ and the one section lies in $(A_1\square B_0)\cup(A_0\square B_1)$, whose intersection contains $A_0\square B_0$. Induction gives
$$
 \mathbb P(A\square B)\leq
 \tfrac12\{\mathbb P(A_1)\mathbb P(B_0)+\mathbb P(A_0)\mathbb P(B_1)\}
 \leq\mathbb P(A)\mathbb P(B)\,.
$$
Restrict the column range and truncate each uniform weight's binary expansion from below. Two disjoint paths above the strict threshold supply disjoint witnesses for the finite approximations once the range and precision are large enough. This proves (CP5a).

If $Q_U$ denotes the lower quantile of $U$ and $w(s)=Q_U(1-s)-Q_U(s)$, then taking $d=\lceil32Y/s\rceil$ gives
$$
 s\{w(3s/4)-w(s)\}\leq
 C s^{1-1/q}\|U-H\|_q+C s^{1/2}d^{1/3}
 \qquad(0<s\leq1/2)\,.
$$
In detail, the events $U>Q_U(1-3s/4), U_d\leq Q_U(1-s)$ and $U\leq Q_U(3s/4), U_d>Q_U(s)$ each have probability between $s/16$ and $s$ by (CP5a) and continuity of the distribution of $U$, which has the independent summand $\omega_0$. For example the upper-tail disagreement before imposing the lower threshold on $U_d$ has probability at least $(3s/4)(1-3s/4)-s/16$, and imposing that threshold removes at most $s/4$. The same computation for the lower tail uses the complement and identical marginals. Integrate $|U-U_d|$ over each, bounding the two comparison errors by Hölder and $H-H_d$ by the two centered row sums of length $d$ using Cauchy–Schwarz. Since $1/q>5/6$, geometric summation from $s=1/2$ down gives $w(s)\leq C s^{-1/q}(\|U-H\|_q+Y^{1/3})$. Integration gives $\|U-Q_U(1/2)\|_{101/100}\leq C(\|U-H\|_q+Y^{1/3})$. The absolute value of the mean of $U$ is at most $\mathbb E|U-H|$ because $\mathbb E H=0$. Consequently $Q\leq C(A G(W)+m^{a-r}Q^r)$. Since $r<1$ and $a-r<0$, the last term is bounded by $Q/2+C'$ after including its constant. Substitution proves (CP5).

### 3. Closing the maximum estimate

We prove that $A$ is bounded independently of $\eta$. Throughout let $T$ be a sufficiently large integer. By [04, Step 4, (P16)](../../main/results/04-spread/proof.md), there is an integer $m\in[T,2T]$ and nonnegative integers $b_-<b_+$ such that
$$
 b_+-b_-\geq c T^{3/5},\qquad
 \mathbb P(K_m\leq b_-)\geq 1/16,\qquad
 \mathbb P(K_m\geq b_+)\geq1/16\,. \tag{CP6}
$$
That step only needs $\mathbb E K_{2T+1}\leq C T$ from (CP4), the uniform law and $v(N)\leq C_0 N^{2/3}$. Here are the details, using the site identity (CP11) below, whose proof is independent of this step. Let $a_j$ be an integer median of $K_j$ for $T\leq j\leq 2T$. Suppose that $\mathbb P(|K_j-a_j|\geq N)\leq 1/8$ on every such row. Write $\phi(u)=u(1-u)$. The number of vertices of the path $\Gamma_0$ before row $2T+1$ has mean at most $C_3 T$ by (CP4). Some $s_0>0$ then satisfies
$$
 \mathbb E\sum_{j=T}^{2T}\mathbf1_{\{\phi(\omega_{(K_j,j)})<s_0\}}\leq(T+1)/4
$$
for all large $T$. Indeed the path before that row has length at most $R=\lceil32 C_3 T\rceil$ except with probability at most $1/32$. For paths of $R$ vertices, the probability some path has at least $T/8$ such small values is at most $4^R\mathbb P(\phi(\omega_0)<s_0)^{T/8}$ by counting paths and subsets. Choose $s_0$ so this tends to zero. Shorter paths can be extended.

Take $\psi$ equal to the identity on $[-2,2]$, extended with slope $-\beta$ to zero on each side and set zero thereafter, with a fixed small $\beta>0$. Test against
$$
 X=\sum_{j=T}^{2T}\sum_{i\geq0}\psi((i-a_j)/N)(2\omega_{(i,j)}-1)\,.
$$
Its variance is at most $C(\beta)TN$. By (CP11) with deterministic multipliers and translation of the second start,
$$
 \mathbb E[S_N X]=
 \mathbb E\sum_{(i,j)\in\Gamma_0,\ T\leq j\leq2T}
 \phi(\omega_{(i,j)})\big[\psi((i-a_j)/N)-\psi((i-a_j)/N+1)\big]\,.
$$
The bracket is $-1$ at the entrances with $|K_j-a_j|<N$, and at most $\beta$ everywhere. The expected number of these entrances with $\phi\geq s_0$ is at least $(T+1)/2$. Hence $\mathbb E[S_N X]\leq-s_0 T/2+\beta C_3 T/4\leq-s_0 T/4$ on choosing $\beta$ small. Thus $v(N)\geq c T/N$ by Cauchy–Schwarz. Taking $N=\lfloor c' T^{3/5}\rfloor$ with small $c'>0$ gives a contradiction. On the row where concentration fails one tail at distance $N$ from its median has probability greater than $1/16$. Take the median and that threshold in increasing order. Both thresholds in (CP6) are within $C W_m$ of $\rho m$ by (CP4).

For this height, for every integer $b_-\leq y\leq b_+$,
$$
 \mathbb P(R_0(y)\geq-C A G(W_m))\geq c_5\,. \tag{CP7}
$$
For clarity we give the argument of [04, Step 5](../../main/results/04-spread/proof.md) with the present bounds. Each of the two ranges $k\geq b_+$ and $k\leq b_-$ with $|k-\rho m|\leq C W_m$ contains an ordinary exit of reward at least $-C Q_m$ with probability at least $1/32$ by (CP4), (CP6) and $\mathbb E|R(K)|\leq Q_m$. Rotate the second event by a half turn about $(y/2,(m-1)/2)$. Both events are increasing, so with probability at least $1/1024$ there are $k\geq b_+$ and $l\leq b_-$ in these ranges with $R_0(k),R_{y-l}(l)\geq-C Q_m$. Choose the least witnesses. Their paths must intersect by their opposite order at the two ends, so exchanging tails gives
$$
 R_0(y)+R_{y-l}(k-y+l)\geq-2 C Q_m\,.
$$
By cocycle domination $R_{y-l}(k-y+l)\leq H+F(k)-S_{y-l}$. On the event considered, the integral of the positive part of this upper bound is at most $C A G(W_m)$. Indeed $\mathbb E|H|\leq 2Q_m$, $k$ uses only the slab so the integral of $|F(k)|$ costs $C W_m^{1/3}$, and $0\leq y-l\leq C W_m$ allows use of $M_{C W_m}$. This proves (CP7) by (CP5) and Markov's inequality with $c_5=1/2048$.

Write $F^*(y)=B((0,m),(y,m))-\mu_1 y$, $M_l^*=\max_{|y|\leq l}(-F^*(y))$ and $V_x=B((x,0),(0,m))+\mu_1 x-\mu_2 m$. Thus $V_x=\max_{k\geq0}\{R_x(k)-F^*(x+k)\}$ and $V_{x_*}=H_{x_*}$ for $x_*=-\lfloor\rho m\rfloor$. For $u\geq1$ put $R=\max(\sqrt{mu},u)$. The deterministic implication in [04, Step 6, (P19) to (P21)](../../main/results/04-spread/proof.md) gives constants $c_6,\delta_0>0$ such that
$$
 Q_m/u+(Y_m+W_m)/R\leq c_6,\quad
 M_{2^{j+1}R}^*\leq\delta_0 2^j u\quad(j\geq0)
 \quad\Longrightarrow\quad
 \mathbb P_s(V_{x_*}>u/2)<c_5/2\,. \tag{CP8}
$$
Indeed that implication uses only (CP2), $\mathbb E|U|\leq Q_m$ and $\mathbb E|J-\rho m|\leq Y_m$. For $U_{x_*}>u/4$ use the bound $4Q_m/u$. Otherwise an exit achieving $V_{x_*}>u/2$ under the profile restrictions must have terminal column $y$ with $|y|>R$ if $\delta_0<1/4$. Fix one sign and one annulus $l<|y|\leq2l$, $l=2^jR$, and let $r$ be the conditional probability of this event. The ordinary reward of the chosen path is at least $-\delta_0 u l/R$. Use this path there and the ordinary optimizer otherwise. Its conditional mean reward is at least $-2Q_m-r\delta_0 u l/R$ and its absolute mean displacement from the characteristic is at least $r(l-1)-Y_m$. By (CP2),
$$
 r l\leq C\big(Y_m+W_m+Q_m+\sqrt{mr\delta_0 u l/R}+r\delta_0 u l/R\big)\,.
$$
Absorb the last term using $u\leq R$ and small $\delta_0$. Bound the square-root term, including its constant, by $rl/4+C'\delta_0 m u/R\leq rl/4+C'\delta_0 R$. Summing $r\leq C(Y_m+W_m+Q_m+\delta_0 R)/l$ over the dyadic annuli and both signs gives (CP8) on taking $\delta_0$ and $c_6$ small enough. If $u>m$ then (CP3) bounds the probability of failure of the profile conditions by $C u^{-2(1-a)}$.

Fix $0<d<1$ and $0<\lambda<1$ to be chosen in this order. For each sufficiently large integer $L$ and each
$$
 d A G(L)\leq u\leq L^{11/10}
$$
take $T=\lfloor\lambda L^2/u\rfloor$ and choose $m,b_\pm$ by (CP6). In this range $T\to\infty$ uniformly. We can take $Q_m/u$ arbitrarily small uniformly in $\eta,L,u$ by taking $\lambda$ small enough given $d$. Indeed for $s=Q_m/u$, (CP5) gives
$$
 s\leq (C/d) G(L\sqrt{2\lambda s})/G(L)
 \leq (C/d)\max\{(2\lambda s)^{1/6},(2\lambda s)^{a/2}\}\,.
$$
The same argument now makes $A G(W_m)/u$ arbitrarily small. Thus $Y_m+W_m\leq C\sqrt{mQ_m}$ is arbitrarily small relative to $R$ and to $L$. This ensures the first requirement of (CP8), $C A G(W_m)\leq u/4$ in (CP7), and $|b_\pm-\rho m|\leq L/2$.

When $M_L^*\geq u$ choose the least $y\in[-L,L]$ witnessing this. For each integer $x\in[y-b_+,y-b_-]$, (CP7) gives $\mathbb P_s(V_x\geq3u/4)\geq c_5$. Outside the exceptional set of profiles in (CP8), this gives conditional probability at least $c_5/2$ for $V_x-V_{x_*}\geq u/4$. The interval contains at least $cT^{3/5}$ integers and lies within $2L$ of $x_*$. On the other hand
$$
 \sum_{|x-x_*|\leq2L}\mathbb E(V_x-V_{x_*})^2
 =\sum_{|k|\leq2L}v(k)\leq C L^{5/3}\,.
$$
For $u\leq m$ we have $R\leq\sqrt{2\lambda}L$. Using (CP8) and the law of $M^*$ gives
$$
 \mathbb P(M_L\geq u)
 \leq C\lambda^{-3/5}L^{7/15}u^{-7/5}
 +\sum_{j\geq0}\mathbb P(M_{2^{j+1}\sqrt{2\lambda}L}>\delta_0 2^j u)
 + C u^{-2(1-a)}\,. \tag{CP9}
$$
Here the last term alone covers the profile exception if $u>m$.

Integrate with $p u^{p-1}$ over the indicated range. Since $p=4/3<7/5$, the first term costs at most $C(d,\lambda)L^{7/15-1/45}=C(d,\lambda)L^{4/9}$. The last costs at most $C L^{(11/10)(p-2+2a)}=C L^{11/48}$. For the middle term use the full tail integral on every summand. It costs at most
$$
 C A^p\sum_{j\geq0}2^{-jp} G(2^{j+1}\sqrt{2\lambda}L)^p
 \leq C \lambda^{p/6} A^p G(L)^p\,.
$$
We used $G(2^{j+1}\sqrt{2\lambda}L)\leq C2^{ja}\lambda^{1/6}G(L)$. The range below $d A G(L)$ costs at most $d^p A^p G(L)^p$. The range above $L^{11/10}$ costs at most $C$ by the twentieth moment of the increments and $20+(11/10)(p-20)<0$. These bounds also cover an empty integration range. Thus
$$
 \|M_L\|_p^p/G(L)^p\leq
 (d^p+C\lambda^{p/6})A^p+C(d,\lambda)\,.
$$
The finitely many smaller lengths obey this with a larger last constant independent of $\eta$. For every noninteger radius the ratio is bounded above by its value at the integer part. Choose $d$ and then $\lambda$ so that the coefficient of $A^p$ is below $1/2$. Taking a supremum and then $\eta\downarrow0$ proves $\|M_L\|_p\leq C L^{1/3}$. From (CP5) and (CP4) it follows that
$$
 Q_m+\|R(K_m)\|_{101/100}+\|U\|_{101/100}\leq C m^{1/5},\qquad
 Y_m\leq C m^{3/5}\,. \tag{CP10}
$$
Indeed $Q_m\leq C (mQ_m)^{1/6}$. In particular the normalized centered path rewards in (CP10) are uniformly integrable.

### 4. A stationary law at row entrances

Let $P$ denote the product law on the quadrant $\mathbb Z_+^2$ and let $\theta_x$ restrict the translated environment to this quadrant. The chosen cocycle on the quadrant and the recovering path $\Gamma_0$ are functions of these weights by their limit representation. Define $\Psi\omega=\theta_{(K_1,1)}\omega$ on the full-measure set of finite first entrances and simultaneous cocycle limits at all translates. Extend the map measurably elsewhere. Then $\Psi^m\omega=\theta_{(K_m,m)}\omega$ almost surely. For integers $T\geq1$ let
$$
 \nu_T=\frac1T\sum_{m=T}^{2T-1}P\circ(\Psi^m)^{-1}\,.
$$
We show that the measures $\nu_T$ are uniformly absolutely continuous with respect to $P$.

For $0\leq h\leq1$ a measurable function of the quadrant and a finite subset $\Lambda$ of it, write $h_z=h(\theta_{z+e_2}\omega)$, $\phi(u)=u(1-u)$, and
$$
 X=\sum_{z\in\Lambda}(2\omega_z-1)h_z\,.
$$
Each $h_z$ is measurable in rows strictly higher than $z_2$, so conditioning on the higher rows and using independence within a row gives $\mathbb E X^2=|\Lambda|\|h\|_{L^2(P)}^2/3$. By integration in each tested weight, for any positive integer $N$,
$$
 \mathbb E[S_N X]=\sum_{z\in\Lambda}
 \mathbb E\left[h_z\phi(\omega_z)
 (\mathbf1_{\{z\in\Gamma_0\}}-\mathbf1_{\{z\in\Gamma_{Ne_1}\}})\right]\,. \tag{CP11}
$$
The same identity applies to deterministic signed multipliers in place of $h_z$. This is [02, (V10)](../../main/results/02-variance/proof.md) with a multiplier independent of the tested weight given the others. Indeed relative to a common reference on a level above the test and both starts, each height is a finite maximum of path weights plus terminal differences measurable on that level and beyond. Its derivative in the test weight is the path indicator almost surely by uniqueness and its Lipschitz dependence permits integration by parts with $-\phi'(u)=2u-1$.

Fix $b\geq1$, take $W=T^{3/5}$ and choose a constant $A_0>4(1+\rho)$. Put
$$
 \Lambda=\{(i,j)\in\mathbb Z_+^2:
 T-1\leq i+j\leq A_0 T,\ |i-\rho j|\leq bW\},\qquad
 N=\lceil 3 b W\rceil\,.
$$
Then $|\Lambda|\leq C b WT$ and by the variance assumption
$$
 |\mathbb E[S_N X]|\leq C b^{5/6} W^{1/3}\sqrt{WT}\,\|h\|_2
 =C b^{5/6} T\,\|h\|_2\,.
$$
The expected number of visits to $\Lambda$ by $\Gamma_{Ne_1}$ is at most $C T/b$ for large $T$ depending on $b$. At level $l$ in the indicated range let $j_0=\lfloor(l-N)/(1+\rho)\rfloor$. For large $T$, $j_0\geq1$. A visit at $(i,j)$ forces $j\geq j_0$ and
$$
 i-N-\rho j_0
 \leq (bW-N)/(1+\rho)+\rho\leq-c bW\,.
$$
The first entrance at row $j_0$ is no farther right, and its displacement from $Ne_1$ has law $K_{j_0}$. Thus (CP10) and Markov's inequality give probability at most $C/b$ per level.

For each $T\leq m<2T$ the vertex $z=(K_m,m-1)$ immediately preceding the first entrance at row $m$ lies in $\Lambda$ outside probability $C/b$ for large $T$, again by (CP10). Also for every $\epsilon>0$ there is a $\delta>0$ such that, outside probability $o(1)$, fewer than $\epsilon T$ vertices of the first $\lfloor A_0 T\rfloor+1$ vertices of $\Gamma_0$ have $\phi(\omega_z)<\delta$. Indeed for paths of length $L$ vertices from zero the probability of such an event for at least one path is bounded by $4^L P(\phi(\omega_0)<\delta)^{\epsilon T}$ by counting paths and subsets. Choose $\delta$ sufficiently small. Using nonnegativity, first the term for $\Gamma_0$ in (CP11) and then the estimate on $\Gamma_{Ne_1}$ give
$$
 \nu_T(h)\leq C/b+\epsilon+o(1)
 +\delta^{-1}\big(C b^{5/6}\|h\|_2+C/b\big)\,. \tag{CP12}
$$
Taking $h$ to be an indicator, choose $\epsilon$, then $\delta$, then $b$, then make the $P$-probability small. This gives the asserted uniform absolute continuity since each of the finitely many omitted measures is absolutely continuous by countability of the possible entrances.

There is a subsequence converging on all bounded measurable functions to a probability measure $\nu\ll P$. Indeed extract on a countable generating algebra of cylinder sets with rational intervals, and approximate every measurable set in $P$-probability by such sets. Uniform absolute continuity implies convergence on all measurable sets and continuity at the empty set of the limiting finitely additive measure, hence countable additivity. Approximation by simple functions gives the assertion. Since the difference between $\nu_T(h\circ\Psi)$ and $\nu_T(h)$ is bounded by $2\|h\|_\infty/T$, the measure $\nu$ is invariant under $\Psi$.

### 5. The path reward has negligible mean on the critical scale

Write $Z_m=R(K_m)$ at height $m$. Thus $Z_m$ is the weight of the path through the vertex before its first entrance to row $m$, minus $\mu_1 K_m+\mu_2 m$. In particular
$$
 Z_{m+n}=Z_m+Z_n\circ\Psi^m
$$
holds $P$-almost surely and $\nu$-almost surely.

First, for every fixed integer $k\geq1$, the laws under $P$ and $\nu$ of
$$
 m^{-1/5}(Z_m,Z_{2m},\ldots,Z_{km}) \tag{CP13}
$$
have asymptotically equal integrals against every bounded Lipschitz function. To see this, couple $\omega$ with a field obtained by independent resampling of finitely many weights on rows below some fixed $m_0$. For both paths the entrances at $m_0$ have the same marginal law, so with probability arbitrarily close to one they lie between $0$ and a fixed $M$. From height $m_0$ onward they use the same field. Paths in this field from $(0,m_0)$ and $(M,m_0)$ bound both entrance columns at every later height, since ordered starting positions give ordered entrances by planarity and uniqueness. The expectation of the difference of the two bounding columns is exactly $M$ by translation and (CP10). Thus $K_m$ changes by a tight amount.

The centered common-reference height $H$ at height $m$ changes by at most the number of resampled weights by the slab maximum and the unchanged top profile. Also $K_m$ in each environment is at most $C m$ with probability tending to one by (CP10). On those columns the maximum increment of the common upper row divided by $m^{1/5}$ tends to zero in probability by the union bound and the sixth moment from 01. Consequently $F(K_m)$ changes by $o_P(m^{1/5})$ and $Z_m=H+F(K_m)$ does too. This proves the same conclusion for every component of (CP13). The independently resampled vector is independent of the original resampled weights. The assertion about $\nu$ follows by approximating $d\nu/dP$ in $L^1(P)$ by bounded functions of finitely many original weights.

For a fixed $k$ take an arbitrary subsequence along which $m^{-1/5}\mathbb E Z_m$ converges to $z$. By (CP10) and tightness pass to a further subsequence of joint convergence of (CP13) under $P$. The preceding comparison gives the same limit under $\nu$. The successive differences of the vector, starting from zero, each have the same marginal law under $\nu$ by invariance and additivity. Hence the same holds in the limit. Under $P$ every component is uniformly integrable by (CP10) for fixed $k$, so the first limit mean is $z$ and the last is $kz$. By (CP10), $k|z|\leq C k^{1/5}$ with $C$ independent of $k$. Since $k$ is arbitrary, $z=0$. Thus
$$
 \mathbb E Z_m=o(m^{1/5}),\qquad
 0\leq\mathbb E[H-U+F(J)]=-\mathbb E U\leq-\mathbb E Z_m=o(m^{1/5})\,. \tag{CP14}
$$
Here $J$ is independent of the upper profile, so $F(J)$ has mean zero, and $Z_m\leq U$. The proof uses no moment bound under $\nu$.

### 6. A perturbation lemma for the stationary profile

We show that for every fixed $D>0$ there are $c_D>0$ and $n_D<\infty$ such that
$$
 \min\{P(S_n>D n^{1/3}),P(S_n<-D n^{1/3})\}\geq c_D
 \qquad(n\geq n_D)\,. \tag{CP15}
$$

First we extend (CP10) to exits of nearly optimal paths. At height $m$ with a tolerance $e\geq0$ let
$$
 L_e\in\operatorname*{arg\,max}\{|k-\rho m|:R(k)-F(k)\geq H-e\}\,,
$$
taking the least index in case of ties. The set is finite almost surely by the far reward estimate and the ergodic theorem for the top profile. We claim
$$
 \mathbb E|L_e-\rho m|\leq C\big(\sqrt{m(m^{1/5}+e)}+m^{1/5}+e\big)\,. \tag{CP16}
$$
First maximize with $k$ bounded by a deterministic integer, adding $K$ to the candidate set, and denote the choice by $L'$. It has finite expectation. Put $z=\mathbb E_s[U-R(L')]$ and $B'=Q+e+\mathbb E z$. These are finite by integrability of $R(K)$ and the truncation. Choosing $L'$ in either one-sided tail and $J$ otherwise, as in Step 2, gives
$$
 \|\mathbb P_s(|L'-\rho m|\geq l)\|_2\leq C\sqrt{mB'}/l
 \qquad(l\leq C_1m)\,.
$$
For $l>C_1m$ use $\mathbb E|R(L')|\leq C B'$ and the far exponential estimate, giving unconditional probability at most $C B'/l$. Consequently
$$
 \mathbb E(-F(L'))^+\leq C (m B')^{1/6}+C m^{a-1/2}(B')^{1/2}\,.
$$
Indeed use $\|M_l\|_p\leq C l^{1/3}$ up to radius $\sqrt{m B'}+1$. On the successive dyadic annuli of inner radius $l\leq C_1m$ the bound is $C l^{1/3}(\sqrt{mB'}/l)^{1/2}$ by conditioning, and above this cutoff it is $C l^a(B'/l)^{1/2}$ by (CP3). Both sums converge. Since $0\leq U-R(L')\leq F(J)+e-F(L')$ and $\mathbb E F(J)=0$, we have
$$
 B'\leq Q+2e+C (mB')^{1/6}+C m^{a-1/2}(B')^{1/2}
 \leq C(m^{1/5}+e)+B'/2\,.
$$
Finally choose $L'$ on $L'\geq\rho m$ and $J$ otherwise and then interchange the two ranges. Each choice has mean ordinary reward at least $-B'$. Applying (CP2) and adding the two bounds with $2Y$ bounds $\mathbb E|L'-\rho m|$ by the right side of (CP16). Let the truncation increase and apply monotone convergence to the maximum distance.

We use (CP16) on levels, where the level of $(i,j)$ is $i+j$. For a start $xe_1$ and a later level $l$ let $d=l-x$. A path from this start through a point $(i,j)$ of level $l$ with $|i-x-td|\geq r$ must have a first row entrance with displacement from the characteristic at least $r-2\rho$ at one of the two rows
$$
 m_-=\lfloor(1-t)d\rfloor,\qquad m_+=m_-+1\,.
$$
Indeed if $i-x-td\leq-r$, then $j\geq m_-$ and the entrance there is at most $i$. For the opposite sign the entrance at $m_+$ is at least $i$ since $j<m_+$. Restrict attention to paths that follow recovering steps after a finite prefix, so every row is reached. Assume the sum of its nonnegative cocycle excesses $B(z,z')-\omega_z$ is at most $e$, where $z'$ denotes its next vertex. Every first entrance therefore has reward with the top profile within $e$ of the maximum, by additivity and the slab representation. By (CP16), if $d$ is between $M/2$ and $2M$ and $M$ is sufficiently large, the probability that some such path has this deviation is bounded by
$$
 C\big(\sqrt{M(M^{1/5}+e)}+M^{1/5}+e\big)/r
 \qquad(r\geq 4\rho+1)\,. \tag{CP17}
$$

To prove either sign in (CP15), choose the favored start $x=0$ for the positive sign or $x=n$ for the negative sign. The other start is $y=n-x$. Take $M=\lfloor\epsilon n^{5/3}\rfloor$, where $0<\epsilon<1$ will depend on $D$. At levels $l=M,\ldots,2M-1$ raise the weights in the deterministic strip
$$
 |i-x-t(l-x)|\leq(1-t)n/4\,,\qquad i+j=l\,,
$$
by the increasing map $u\mapsto u+\alpha\phi(u)$ with $\alpha=4b n^{1/3}/M$ and fixed $b$ to be chosen. For large $n$, $0<\alpha\leq1/2$. Call the raised environment $\omega'$. Its law is absolutely continuous with respect to $P$. At one modified site the squared $L^2$ norm of the density is
$$
 \int_0^1 (1+\alpha(1-2u))^{-1}\,du\leq1+C\alpha^2
$$
by expansion to first order with bounded remainder. There are at most $C n M$ sites, so the product density has squared norm at most $\exp(C b^2/\epsilon)$.

Compare both start heights relative to a common reference on level $2M$. Terminal differences are unchanged, as they use only weights on levels at least $2M$. Each height is the maximum over its path prefixes to that level with these terminal differences added. A path in the raised maximum, continued by original recovering steps from its terminal point, has total original cocycle excess at most $b n^{1/3}$ because no prefix gains more than $\alpha M/4$. A path from $y$ intersecting the strip has deviation at least $3(1-t)n/4$ on each level of intersection. Conversely a path from $x$ missing the strip has deviation at least $(1-t)n/4$ there. Apply (CP17) with $e=b n^{1/3}$ on these levels, noting that $M/2\leq l-x,l-y\leq2M$ for large $n$. The expected fraction of levels at which some such path from $y$ enters the strip, or the original recovering path from $x$ misses it, is at most
$$
 C\sqrt{\epsilon(\epsilon^{1/5}+b)}+o(1)\,.
$$

There is a fixed $s\in(0,1/4)$ such that with probability tending to one every path from $xe_1$ to level $2M$ has $\phi(\omega_z)\geq s$ on at least $3M/4$ of the tested levels. This follows by the path and subset count of Step 4 with at most $2^{2M}2^M P(\phi(\omega_0)<s)^{M/4}$ for the exception probability. Fix $C_2$ with $P(|S_n|>C_2 n^{1/3})\leq1/8$ by the variance assumption. Choose $b$ so large that $s b>D+C_2$, then $\epsilon$ so small that the exceptional fraction in the preceding paragraph exceeds $s$ with probability at most $1/8$ for large $n$, by Markov's inequality. With probability at least $1/2$ all three requirements hold. The original recovering path from $x$ gains at least $\alpha s M/2=2s b n^{1/3}$. The raised maximizing prefix from $y$ gains at most $s b n^{1/3}$, so the favored height increases relative to the other by at least $s b n^{1/3}$. This yields the desired strict inequality for $S_n(\omega')$ on this event. Cauchy–Schwarz with the product density transfers probability at least $\tfrac14\exp(-C b^2/\epsilon)$ to $P$, proving (CP15).

### 7. Contradiction

Take $m\in[T,2T]$ with (CP6) for each large $T$. Let $D_m=m^{1/5}$. With probability at least $1/32$ for each sign separately the slab has a column $k$ with
$$
 R(k)\geq-C D_m,\qquad |k-\rho m|\leq C m^{3/5}
$$
in the corresponding range $k\leq b_-$ or $k\geq b_+$. This follows by (CP10), (CP6) and Markov's inequality as in Step 3. These are increasing events of the independent slab weights. Their intersection has probability at least $1/1024$. Further requiring $|U|\leq C D_m$ and $|J-\rho m|\leq C m^{3/5}$ leaves probability at least $1/2048$ with a sufficiently large constant by (CP10). On this event choose an exit $l$ from one of the two ranges so that $|l-J|\geq (b_+-b_-)/2$, breaking ties measurably using only the slab. Hence $c m^{3/5}\leq|l-J|\leq C m^{3/5}$ and $U-R(l)\leq2C D_m$.

Conditional on this slab, $F(J)-F(l)$ has law $S_{|l-J|}$ or $-S_{|l-J|}$ according to the order, by independence and stationarity. Use (CP15) with a fixed large $D$ to get $F(J)-F(l)>(2C+1)D_m$ with probability at least $c_D>0$. On this event
$$
 H-U+F(J)\geq R(l)-U+F(J)-F(l)>D_m\,.
$$
The left side is always nonnegative by the slab maximization, so its expectation is at least $c_D D_m/2048$. This contradicts (CP14), completing the proof.

## Proof of Corollary 2

Conditional on the stated estimate. As in [the projective note, Proposition 1](../../main/notes/projective/REPORT.md), let $Y_i=I_{i-1}-\mu_1$ or $Y_i=I_{-i}-\mu_1$ respectively, $\mathcal F_k=\sigma(Y_i:i\leq k)$ and $A_n=\sum_{i=1}^n Y_i$. These sequences are centered, square integrable, stationary and ergodic by 01. Since $b_n=\|\mathbb E[A_n\mid\mathcal F_0]\|_2$, stationarity and the tower property give $b_{m+n}\leq b_m+b_n$. Binary decomposition now gives $b_n\leq C'n^{1/3}$ with $C'=C/(1-2^{-1/3})$. The series $\sum_{n\geq1} n^{-3/2}b_n$ converges. By [Peligrad and Utev, Theorem 1.1, (1) and (2)](https://arxiv.org/pdf/math/0406606v2), $v(n)/n=\mathbb E A_n^2/n\to\sigma_B^2\geq0$ and $n^{-1/2}A_{\lfloor n\cdot\rfloor}$ converges in law in $D[0,1]$ to Brownian motion multiplied by $\sigma_B$. Ergodicity makes the variance factor deterministic. In the reverse case stationarity identifies the forward partial sums with $(A_n-A_{n-j})_{j=0}^n$ in law. After polygonal interpolation the map $u\mapsto u(1)-u(1-\cdot)$ is continuous in the uniform topology and preserves Brownian law. Passage to and from interpolation is valid because the limit is continuous and $\max_{i\leq n,\ i\geq1}|Y_i|/\sqrt n\to0$ in probability by a union bound and the fourth moment.

Writing $w_n=\sqrt{v(n)/n}$, we have
$$
 |w_{2n}^2-w_n^2|=n^{-1}|\mathbb E[A_n(A_{2n}-A_n)]|\leq w_n b_n/\sqrt n
$$
by conditioning on $\mathcal F_n$. Divide by $w_{2n}+w_n$ when positive to get $|w_{2n}-w_n|\leq b_n/\sqrt n$, also true when both vanish. If the limit is zero, sum this estimate at $n,2n,4n,\ldots$ to get $w_n\leq C'n^{-1/6}/(1-2^{-1/6})$ for every $n$. This contradicts (CP1).

## What remains

The estimate $b_{2^k}\leq C 2^{k/3}$ has not been obtained here. Natural summability without this rate does not by the argument above force positive variance.
