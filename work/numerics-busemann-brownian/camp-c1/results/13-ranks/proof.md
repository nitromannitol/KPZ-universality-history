# A square-root all-length estimate up to a logarithm

Take independent uniform $[0,1]$ weights on $\mathbb Z^2$, let $L(x,y)$ omit the final vertex of a last-passage path, and let $g$ be the shape. Write $f(t)=g(t,1-t)$. Assume $0<t<1$, differentiability at $t$, and for some $\kappa>0$
$$
 f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2\qquad(0\leq u\leq1)\,.
\tag{HA1}
$$
In direction $(t,1-t)$ let $B(x,y)$ be the limit of $L(x,z)-L(y,z)$, write $\mu=\nabla g(t,1-t)$ and set
$$
 S_n=B(0,ne_1)-\mu_1 n,\qquad v(n)=\mathbb E S_n^2\,.
$$

**Theorem 1.** Proved, author claim. For every $t,\kappa$ as in (HA1), some $c=c(t,\kappa)>0$ satisfies
$$
 v(N)\geq c\frac{\sqrt N}{(\log(2N))^{1/10}}\qquad(N\geq1)\,.
\tag{HA2}
$$
This applies to the smallest maximizer $t_*$ of $f(u)+(u-1/2)^2$, with $\kappa=1$, using [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf) for differentiability.

We use [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md) for moments and passage concentration, [02, (V8)–(V11)](../../results/02-variance/proof.md) for a test of two paths, [03, (E5)–(E6)](../../results/03-exits/proof.md) for a mean cost bound and a maximum representation, [05, (B6)–(B9)](../../results/05-slab/proof.md) for slab estimates and [09, (L1)](../../results/09-labels/proof.md) for fixed relative deviations. The rank argument refines the [comparison on translated intervals, (PM2)–(PM6)](../12-period/proof.md). We use its period estimate in addition to the estimate averaged over the chosen starting columns. The argument for log-concavity is the Brunn–Minkowski comparison of [the ordinary mean cost argument, Step 5](../../checks/r05-sign/intrinsic.md).

The reason for testing one interval against a larger one is that a single high score forces many scores nearly as high. Either the geodesic is already confined within a few periods of length $N$, or the shape cost of shifting the terminal column by one period is small in one direction. In the latter case the shape cost also stays small over shorter distances at lower heights. This allows us to move the start of a high path to many nearby alternatives. Revealing the highest paths and using a random one of their starting columns in a comparison then reduces the cost of the exceptional period errors.

## Proof

**Step 1. Errors over whole periods, proved.** Put
$$
 \ell=\log(2N),\quad V=a\sqrt N\,\ell^{-1/10},\quad T=\lfloor NV\rfloor,\quad
 D=(NV)^{1/3},\qquad J=(NV^2\ell)^{1/4},\qquad L_*=D^{3/7}J^{4/7}
$$
for a small constant $a\in(0,1]$ to be fixed. It suffices to treat large $N$ under $v(N)\leq V$. Constants $c,C$ may depend on $t,\kappa$, and are independent of $a$ unless specified. We let $N$ tend to infinity with $a$ fixed.

On any fixed row in coordinates relative to any fixed origin on it, let $S(i,j)$ be the centered cocycle from column $i$ to column $j$. Define
$$
 Z=\max_{0\leq i<N}\sup_{p\in\mathbb Z\setminus\{0\}}
          |S(i,i+pN)|/|p|\,.
$$
We claim
$$
 \|Z\|_2\leq C D,\qquad \mathbb P(Z>u)\leq C (D/u)^3\quad(0<u\leq N)\,.
\tag{HA3}
$$
This is [12, Step 1, (PM3)](../12-period/proof.md) with the present $V$. The proof there uses $v(N)\leq V$, $N^{1/3}\leq D\leq N$ and $V\ell\leq C D^2$. All these inequalities hold for large $N$ here. In particular a value above $u$ for $D\leq u\leq N$ forces at least $c u$ starting sites with a value above $u/2$ except on an event of probability $O(N^{-20})$, by (L1) and nonnegativity of uncentered increments. The second moment and probability estimates hold also for a fixed number of adjacent intervals of $N$ starting columns, by translation and a union bound.

**Step 2. Slab notation and the alternative for the shape, proved.** Write $\rho=t/(1-t)$ and $k_s=\lfloor\rho(s-1)\rfloor$ for $s\geq1$. For absolute columns $x\leq y$ put
$$
 R_x^s(y)=L((x,0),(y,s-1))+\omega_{(y,s-1)}
                -\mu_1(y-x)-\mu_2s\,,
 \qquad U_x^s=\max_{y\geq x} R_x^s(y)\,.
$$
For $s\geq1$ and $z\geq0$ set
$$
 \Delta_s(z)=\mu_1z+\mu_2 s-g(z,s)
 \geq c\frac{(z-\rho s)^2}{z+s}\,.
\tag{HA4}
$$
The function is convex in $z$, vanishes at $\rho s$, and is homogeneous in $(z,s)$. The lower bound is (V4) of 02. The ordinary concentration estimate (M3) gives the following controls. For $N^{1/2}\leq s\leq N^2$ and $|x|\leq 10N$, outside probability $O(N^{-20})$, simultaneously for those integers and all $k\geq0$,
$$
\begin{aligned}
 |R_x^s(x+k)+\Delta_{s-1}(k)|&\leq C_1\sqrt{s\ell} &&(k\leq C_2 s),\\
 R_x^s(x+k)&\leq-c_1(k+s) &&(k>C_2s).
\end{aligned}
\tag{HA5}
$$
Indeed one first fixes $C_2>4(1+\rho)$ and then takes $C_1$ sufficiently large. In the first line the mean error has size $O(\sqrt{s\ell})$ and the union is polynomial in $N$. In the second use (HA4) and the summable exponential tails at a fixed fraction of $k+s$. The bounded extra vertex weight and $\mu_2$ affect only constants.

For height $h$ denote by $K_h(x)$ the first entrance column on row $h$ of the recovering path from $(x,0)$. The profile
$$
 H_h(y)=-B((k_h,h),(y,h))+\mu_1(y-k_h)
$$
is independent of the slab. By 03 and 05, $K_h(x)$ maximizes $R_x^h(y)+H_h(y)$ over $y\geq x$. At a fixed height the maximizing columns are nondecreasing in $x$ by planarity and uniqueness of continuations.

We use the heights
$$
 \mathcal H=[(1-t)T/2,2T]\cap\mathbb Z.
$$
For a sufficiently large fixed $C_3$, consider whether
$$
 \Delta_{h-1}(\rho(h-1)+\sigma N)\leq C_3\sqrt{T\ell}
 \quad\text{for some } h\in\mathcal H,\quad \sigma\in\{-1,1\}.
\tag{HA6}
$$
If (HA6) fails, then for each $h\in\mathcal H$ separately,
$$
 \mathbb P(|K_h(0)-\rho h|>3N)=o(1)
\tag{HA7}
$$
uniformly in $h$. Indeed for $k$ at distance $d\geq2N$ from $\rho(h-1)$, move $k$ toward this point by $pN$, $p=\lfloor d/N\rfloor$, to $k'$. Convexity gives $\Delta_{h-1}(k')\leq\Delta_{h-1}(k)/2$ and $\Delta_{h-1}(k)\geq p C_3\sqrt{T\ell}$. By (HA5), for $k\leq C_2 h$ the gain in ordinary reward exceeds $c p C_3\sqrt{T\ell}$ if $C_3$ is sufficiently large. For $k>C_2 h$ the same follows by the first bound of (HA5) at $k'$, the bound $\Delta_{h-1}(k')\leq C N$ from local Lipschitz continuity near the interior direction, and $N/\sqrt{T\ell}\to\infty$. The profile change is bounded by $p$ times the period error in (HA3) on the interval of at most $2N+1$ possible columns $k'$. This error is $o(\sqrt{T\ell})$ in probability. Such a $k$ cannot maximize. This proves (HA7) and in that case one can go directly to Step 8.

**Step 3. One high start forces many, proved when (HA6) holds.** Fix $h\in\mathcal H$. Suppress the subscript $h$ on $H,K$ and write $R_x=R_x^h$, $U_x=U_x^h$. Let
$$
 F_x=\max_{y\geq x}\{R_x(y)+H(y)\}
 =B((x,0),(k_h,h))-\mu_1(k_h-x)-\mu_2 h\,.
$$
Consider a pair of intervals $I\subset I'$ of integer starts with $I$ of length $N$, $I'\subseteq[-5N,5N]$ and containing every integer within distance $2N$ of $I$. Write $M=\max_{x\in I}F_x$ and take
$$
 W=\sqrt h\,\ell^8,\qquad D\leq u\leq W,\qquad
 m=\left\lfloor\delta\frac{\min(u^2,N^{4/3})}{\ell}\right\rfloor,\qquad
 r=\lfloor c_2 m/V\rfloor\,.
\tag{HA8}
$$
Take $c_2>0$ small and then $\delta>0$ small, independently of $a$. For large $N$ we have $N^{1/2}\leq m<h$ and $1\leq r<N/2$.

We prove that outside probability $O(N^{-20})+C D^2/N^{4/3}$, there are at least $r$ different $x'\in I'$ with
$$
 F_{x'}\geq M-u/2\,.
\tag{HA9}
$$
Let $h_0,\sigma$ witness (HA6). For $j=1,\ldots,r$ put $k'=k_m+\sigma j$. For large $N$ these are nonnegative. The columns lie on the side $\sigma$ of $\rho(m-1)$ and differ from it by at most $r+1\leq (m-1)N/(h_0-1)$ on choosing $c_2$ small. Homogeneity and convexity therefore give
$$
 \Delta_{m-1}(k')\leq C m\sqrt{\ell/T}=o(u)
$$
uniformly in (HA8), using $m\leq\delta u^2/\ell$, $m\leq\delta N^{4/3}/\ell$, and $N^{2/3}/\sqrt{T\ell}\to0$. By (HA5), these displacements have reward at least $-u/8$ from every start in $I'$ after choosing $\delta$ small. Also every displacement from a start in $I$ has reward at most $u/8$.

![A high start and its nearby alternatives](ranks.svg)

The path from $x$ first reaches row $m$ at $y$. After a translation of the terminal by $p$ periods, several starts in the larger interval can reach $y'$ with small cost.

Choose $x\in I$ attaining $M$, and put $y=K_m(x)$, $k=y-x$. At row $m$, with
$$
 H'(z)=B((z,m),(k_h,h))+\mu_1(z-k_h)-\mu_2(h-m),
$$
we have $M=R_x^m(y)+H'(y)$ by recovery. For every start $x'$ and every reachable $y'$ one has $F_{x'}\geq R_{x'}^m(y')+H'(y')$. If $|k-k_m|\leq N$ let $y'=y$. Otherwise move $y$ toward $x+k_m$ by $pN$ where $p=\lfloor|k-k_m|/N\rfloor\geq1$, obtaining $y'$. By (HA4)–(HA5), in this latter case
$$
 R_x^m(y)\leq u/8-c p\min(N,N^2/m)\leq u/8-c' p N^{2/3}.
$$
Indeed the shape cost is bounded below by $c (pN)^2/(pN+m)$, and for $k>C_2m$ the second inequality of (HA5) suffices. The change in $H'$ is bounded by $p$ times the maximum period error at the translated columns $y'$, all within $6N$ of $k_m$. Thus (HA3) gives
$$
 R_x^m(y)+H'(y)\leq H'(y')+u/8
$$
except for the probability allowed in (HA9), with this bound automatic when $y'=y$. For each of the $r$ displacements $k'$ above, the start $x'=y'-k'$ is within $N+r\leq 2N$ of $x$, so belongs to $I'$. Its reward to $y'$ is at least $-u/8$. This proves (HA9). The exceptional probability is per $u$ and no union over heights chosen in (HA8) is needed.

**Step 4. Selecting a start before sampling the slab, proved.** Given the upper rows at heights at least $h$, use $\mathbb E_s,\mathbb P_s$ for slab expectation and probability. Set
$$
 q_x=\mathbb E_s F_x,\quad q=\max_{x\in I'} q_x,\qquad
 x_* =\min\{x\in I':q_x=q\}\,.
$$
Then $x_*$ is independent of the slab. For every fixed upper profile in a common full-probability set,
$$
 \mathbb P_s(F_x\leq q_x)\geq e^{-1}.
\tag{HA10}
$$
In fact the conditional distribution function $G$ of $F_x$ is log-concave. For maxima restricted to finitely many terminal columns this follows by taking the convex sublevel sets of a maximum of affine functions in the unit cube and applying Brunn–Minkowski and weighted arithmetic-geometric mean to their volumes. The property survives the decreasing limit of the distribution functions as the maxima increase. The conditional law is continuous since the initial uniform weight enters independently and additively. Consequently $G(F_x)$ is uniform on $[0,1]$. Jensen's inequality for $\log G$ gives $\log G(q_x)\geq \mathbb E_s\log G(F_x)=-1$, proving (HA10).

Write $Y=\mathbb E|K(0)-\rho h|$ and $y_0=1+Y/N$. For every $1\leq r\leq |I'|$, integer $p\geq 20$ and $u>0$ we claim
$$
 \mathbb P\{\text{at least }r\text{ starts in }I'\text{ have } F_x>q+u/2\}
 \leq C\left(\frac{|I'| p^2 V}{r u^2}+\frac{y_0}{p}\right)\,.
\tag{HA11}
$$
This comparison also holds for a singleton $I'=\{0\}$, with no reference to $I$.

Condition on the upper rows. Order the starts in $I'$ by their scores and, on the event on the left of (HA11), choose one of the first $r$ uniformly, using independent randomness. Each selected start $x$ has a partner $x+pN$. The conditional probability that the selected pair have score difference greater than $u/4$ in absolute value and the event on the left occurs is at most
$$
 d_s=\frac1r\sum_{x\in I'}\mathbb P_s(|F_x-F_{x+pN}|>u/4).
$$
The conditional probability of intersection of the selected path with any optimizing path from the partner is part of the following larger error. Allow an intersection of the partner path with any of the first $r$ paths. All these are stationary maximizing paths to the common profile. An intersection forces equality of their terminal columns by uniqueness of the continuation. Thus it requires $K(5N)\geq K((p-5)N)$ by monotonicity of $K$. Write $e_s$ for the conditional probability of this last event. We have
$$
 \mathbb E d_s\leq C |I'|p^2 V/(r u^2),\qquad \mathbb E e_s\leq C Y/(pN)\,.
$$
Indeed $F_x-F_{x+pN}$ is a centered bottom sum over $p$ periods, with $L^2$ norm at most $p\sqrt V$. For the second inequality use the law $K(x)\overset{d}=x+K(0)$ and Markov's inequality.

We detail the remaining disjoint comparison. For each possible ordered list of the first $r$ starts and their optimizing paths, expose the weights on the union of these paths. The scores of the listed paths and the threshold comparison for the last of them are now fixed. The event that this is the winning list is decreasing in all remaining weights, because each other candidate is required not to exceed a fixed score. This includes the competitors at listed starts as well as paths from unlisted starts. There are no ties almost surely by continuity and distinct counted vertex sets. For the partner of any listed start, existence of a path avoiding the union with score above $q+u/4$ is increasing in the remaining weights. By Harris's inequality its conditional probability together with the winning-list event is at most the probability of the winning-list event times the unrestricted partner probability of a score above $q+u/4$. The comparison uses the independent product law on the remaining coordinates and the fact that the avoiding paths use only those coordinates. Countable comparisons follow by exhausting finite sets.

For each $x\in I'$ the unrestricted partner probability is at most
$$
 1-e^{-1}+\mathbb P_s(|F_x-F_{x+pN}|>u/4)
$$
by $q_x\leq q$ and (HA10). Average over the $r$ listed starts, integrate over the exposed weights and sum over lists. On the event of the left side of (HA11), unless the discrepancy or intersection occurs, the required avoiding path exists. Hence if $b_s$ is the conditional probability of that event,
$$
 b_s\leq d_s+e_s+(1-e^{-1}+d_s)b_s\leq2d_s+e_s+(1-e^{-1})b_s\,.
$$
Taking expectations proves (HA11).

**Step 5. Integrating the selection estimate, proved.** The bound above $W=\sqrt h\ell^8$ in the integral of $\mathbb P(M>q+u)$ is $o(1)$, and likewise for the singleton version $\mathbb P(F_0>q_0+u)$. Here is a justification for conditional means. In $F_x$ restrict $0\leq y-x\leq C_2 h$ and replace $R_x(y)$ by $-\Delta_{h-1}(y-x)$, writing the resulting profile function as $A_x$. The bound (L1) of 09 gives
$$
 \mathbb P\{K(x)-x>C_2h\}\leq C_A N^{-A}
$$
for every fixed $A>0$. Indeed the path must then complete $\lfloor C_2 h\rfloor$ steps before reaching row $h$, with transverse fraction separated from $t$ since $C_2>4(1+\rho)$. The estimate (M3) and a union bound now give $\max_{|x|\leq5N}|F_x-A_x|\leq W/8$ except with probability $O_A(N^{-A})$. The maxima of $|F_x|,|A_x|$ here have polynomially bounded second moments by (M1), additivity and the finite ranges. Thus the expected positive part of $\max_{|x|\leq5N}|F_x-A_x|-W/8$ is $o(1)$. Conditional Jensen gives the same bound replacing $F_x$ by $q_x$. This proves the two integral cutoffs.

For $D\leq u\leq W$ we first use (HA11) with a single highest start, $r=1$, replacing $d_s$ by the conditional probability that some $x\in I'$ has $|F_x-F_{x+pN}|>u/4$. This still bounds both uses of $d_s$ in the last display, and now its expectation is at most $C(pD/u)^3$ by (HA3). Take $p=\max(20,\lceil y_0^{1/4}(u/D)^{3/4}\rceil)$. Since $M$ is bounded by the maximum over $I'$, we obtain
$$
 \mathbb P(M>q+u)\leq C(Dy_0/u)^{3/4}\,.
$$
Also for $D\leq u\leq W$ use (HA9) and (HA11) with $r$ from (HA8). For $A=N V/(r u^2)$, minimizing the estimate $C(Ap^2+y_0/p)$ over integers $p\geq20$, with a bound one for probabilities, costs at most $C A^{1/3}y_0^{2/3}$. Indeed when $A\leq1$ use $p=\max(20,\lceil(y_0/A)^{1/3}\rceil)$, and when $A>1$ the result is immediate. Hence
$$
 \mathbb P(M>q+u)\leq O(N^{-20})+C D^2/N^{4/3}
 + C y_0^{2/3}\left(\frac{N V^2\ell}{u^2\min(u^2,N^{4/3})}\right)^{1/3}.
$$
The first two terms integrated to $W$ cost $o(L_*)$ since $W D^2/N^{4/3}$ has power $N^{5/12}$ up to logarithms and $L_*$ has power $N^{1/2}$. Below $D$ we pay at most $D\leq L_*$ for large $N$. On $[D,N^{2/3}]$ use the smaller of the two estimates. Extend the integral of the minimum to the positive half-line and split at $u_0=J^{16/7}D^{-9/7} y_0^{-1/7}$. This gives
$$
 C\int_0^{u_0} (D y_0/u)^{3/4}\,du+
 C\int_{u_0}^\infty y_0^{2/3}(J/u)^{4/3}\,du
 \leq C L_* y_0^{5/7}\,.
$$
Above $N^{2/3}$ the cost is at most
$$
 C y_0^{2/3} J^{4/3}N^{-4/9}W^{1/3}=o(L_*)y_0^{2/3}
$$
since $J^{4/3}W^{1/3}N^{-4/9}/L_*$ has power $N^{-1/36}$ up to logarithms. As $\mathbb E F_{x_*}=\mathbb E q$, this proves
$$
 \mathbb E M-\mathbb E F_{x_*}\leq C L_* y_0^{5/7}.
\tag{HA12}
$$

The singleton form of (HA11), with $r=1$, integrated up to $W$ gives
$$
 \mathbb E|F_0-q_0|=2\mathbb E(F_0-q_0)^+
 \leq C(V W)^{1/3}y_0^{2/3}+o(1)\leq C L_* y_0^{5/7}.
$$
The ordinary cost $b=-\mathbb E U_0$ is nonnegative by (E5) of 03. Since $\mathbb E_t F_0\geq U_0$ with $\mathbb E_t$ denoting the average over the independent upper rows, and $\mathbb E_t q_0=0$, we obtain
$$
 \mathbb E|U_0|\leq b+C L_* y_0^{5/7}.
\tag{HA13}
$$
Indeed testing the optimizing column for $U_0$ against the centered upper profile yields the conditional inequality. The column has finite mean by 03.

**Step 6. Bounding the displacement of the selected start, proved.** Let
$$
 A=K(x_*)-x_*-\rho h,\qquad
 B_s=-\mathbb E_s R_{x_*}(K(x_*)),\quad B_0=\mathbb E B_s,\quad L_0=L_* y_0^{5/7}.
$$
We have $B_s\geq b$ by independence of the selected start from the slab. For small $\lambda>0$ consider the ordinary maxima
$$
 A_\pm(x)=\sup_{k\geq0}\{R_x(x+k)\pm\lambda(k-\rho h)\}.
$$
We give the tilted estimate of [the endpoint argument, proof of (EN8)](../10-endpoint/endpoint.md) for this situation. The expectation of each maximum at zero is at most $C h\lambda^2$ by (E5) applied to its optimizing rule. In detail the expected cost is at least $c(\mathbb E k-\rho h)^2/(\mathbb E k+h)$, so one completes the square for $\mathbb E k\leq 2(1+\rho)h$ and uses the linear cost to absorb the tilt for larger means. Integrability of the chosen column follows from the ordinary far bound in (HA5), with its exponential estimate for each sufficiently large $k$. The sum of the two maxima is at least $2U_0$. By (HA13) its absolute first moment and the absolute means of both maxima are bounded by $C(h\lambda^2+b+L_0)$. Both maxima are increasing functions of the weights, so Harris's inequality applied to one and the sign of the centered other bounds the centered absolute moment of each by that of their sum.

Using the independence of $x_*$ from the slab and translation, we have
$$
 \lambda\mathbb E_s|A|\leq \mathbb E_s\max(A_+(x_*),A_-(x_*))+B_s
 \leq C(h\lambda^2+B_s+L_0).
$$
Taking $\lambda$ a small fixed constant times $\min(1,\sqrt{(B_s+L_0)/h})$ for each profile gives
$$
 \mathbb E_s |A|\leq C(\sqrt{h(B_s+L_0)}+B_s+L_0),\qquad
 \mathbb E_s(|A|\wedge C_4h)\leq C(C_4)\sqrt{h(B_s+L_0)}.
\tag{HA14}
$$
For the second inequality distinguish $B_s+L_0\leq h$ and its complement.

Let $M^+=\max_{0\leq i<N}H(k_h+i)$ and $Z^+$ be the period error (HA3) with origin $k_h$ on the top row. Additivity and stationarity give $\mathbb E M=\mathbb E M^+$ since both maxima use $N$ consecutive columns and the centered increments on each row have the same law. By Euclidean division of $K(x_*)-k_h$ and $|x_*|\leq5N$,
$$
 H(K(x_*))\leq M^++C(1+|A|/N)Z^+.
$$
Subtract $F_{x_*}$ and apply (HA12) to get
$$
 B_0\leq C(L_0+D)+C N^{-1}\mathbb E[Z^+ |A|].
$$
In the last expectation the cap $C_4h$ from (HA14) costs $o(1)$ for $C_4$ sufficiently large. Indeed (L1) of 09 as used in Step 5 gives any inverse power bound after summing over the possible starts, and $A$ has polynomially bounded fourth moment by (B6) of 05. Use (HA3) and Cauchy–Schwarz. Since $Z^+$ is fixed given the top, (HA14) gives
$$
 B_0\leq C(L_0+D)+C D N^{-1}\sqrt{h(B_0+L_0)}\,.
$$
Absorbing the square root and averaging the first inequality of (HA14), we obtain
$$
 B_0\leq C E_0,\qquad
 \mathbb E|A|\leq C(\sqrt{h E_0}+E_0),\qquad
 E_0=L_0+D+D^2 h/N^2\,.
\tag{HA15}
$$

**Step 7. Confinement, proved.** Take $I=[2N,3N-1]$ and $I'=[0,5N]$, and also their reflections. Monotonicity of the terminal columns puts $K(0)$ between the two selected terminal columns. Thus
$$
 y_0\leq 6+C(\sqrt{h E_0}+E_0)/N\,.
$$
Uniformly over $h\in\mathcal H$ one has
$$
 hL_*/N^2\leq C a^{10/7},\qquad hD/N^2=o(1)\,.
$$
Indeed $J=a^{1/2}N^{1/2}\ell^{1/5}$, $D=a^{1/3}N^{1/2}\ell^{-1/30}$ and $L_*=a^{3/7}N^{1/2}\ell^{1/10}$. Therefore $h E_0/N^2\leq C(a^{10/7}+o(1))y_0^{5/7}$. Since $h\geq N$, the preceding inequality first gives $y_0\leq C$ uniformly, with $C$ independent of $a$. Then (HA15) gives $\mathbb E|A|/N\leq C a^{5/7}+o(1)$ for either selected start. In particular
$$
 \sup_{h\in\mathcal H}\mathbb P(|K_h(0)-\rho h|>6N)
 \leq C a^{5/7}+o(1)\,.
\tag{HA16}
$$
This also holds in the alternative (HA7).

**Step 8. The path test, proved.** For each level $T\leq j\leq2T$, take $h=\lfloor(1-t)j\rfloor\in\mathcal H$. Write $P_j$ for the vertex at level $j$ of the recovering path from zero. As in (V8) of 02, an entrance within $6N$ of $\rho h$ has level differing from $j$ by at most $6N+(1-t)^{-1}$. The transverse displacement changes by at most one in a step, so
$$
 \sup_{T\leq j\leq2T}\mathbb P(|(P_j)_1-tj|>14N)\leq C a^{5/7}+o(1).
$$
Apply (V9)–(V11) of 02 with a continuous test equal to $x$ on $[-15,15]$, zero off $[-16,16]$ and affine on the two remaining intervals. In (V11) the difference of the two tests is $-(1-t)$ outside the preceding exceptional event, and always bounded by $30$. The path count below (V11) gives a lower bound $(T-N+1)/2048$ on the sum of expected $\phi(\omega_{P_j})$ over the common levels, with $\phi(u)=u(1-u)$. The error from bad levels is at most $C T(a^{5/7}+o(1))$ and the unmatched levels cost $O(N)$. Choose $a>0$ small in terms of $t,\kappa$ and then $N$ large. The test therefore has covariance of magnitude at least $c T$ with $S_N$ and variance at most $C TN$. Cauchy–Schwarz yields $v(N)\geq c T/N\geq c' V$. When $v(N)>V$ this holds with the constant reduced to at most one. Each remaining bounded length has variance at least $1/12$ by the independent initial weight as in 02. This proves (HA2).

## What remains

The estimate (HA2) concerns every length separately. It gives no estimate on $v(m+n)-v(m)-v(n)$ at the order required in [(B4)](../05-slab/proof.md), and no functional limit.
