# A rare event on all paths of high reward

Take independent uniform $[0,1]$ weights on $\mathbb Z^2$. Let $L$ omit the last vertex, let $g$ be the shape and set $f(t)=g(t,1-t)$. Fix an interior $t$ with $f$ differentiable at $t$ and
$$
 f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2\qquad(0\leq u\leq1)
$$
for some $\kappa>0$. Let $\rho=t/(1-t)$ and $\mu=\nabla g(t,1-t)$. For a path $P$ from zero to $(j,N-1)$ put
$$
 R(P)=\sum_{z\in P}\omega_z-\mu_1 j-\mu_2 N,\qquad
 R_N(j)=\max_{P:0\to(j,N-1)}R(P),\qquad U_N=\max_{j\geq0}R_N(j).
$$
Let $J_N$ denote the maximizing column, $D_N=\mathbb E|U_N|$, $a_N(j)=-\mathbb E R_N(j)$, and $w_N$ the number of columns with $a_N(j)\leq2(D_N+\min_i a_N(i))$. Write $\theta_z$ for translation to $z$ and $\phi(u)=u(1-u)$.

**Theorem 1.** Proved at author level, pending check. There are $c,C,\gamma,\beta>0$ depending only on $t,\kappa$ with the following properties. For every sufficiently large integer $N$, let $T=\lfloor N/4\rfloor$. There is an event $E_N$ measurable in rows $[1,T^{1/4}]$ with
$$
 \mathbb P(E_N)\leq N^{-\gamma}.
\tag{OP1}
$$
Outside an event of probability at most $C e^{-cN^\beta}$ every path $P$ from zero to row $N-1$ with $R(P)\geq-N^{7/10}$ satisfies
$$
 \sum_{r=T}^{2T-1}\phi(\omega_{z_r})\mathbf1_{E_N}(\theta_{z_r}\omega)\geq cN ,
 \qquad z_r=\text{first vertex on row }r\text{ of }P .
\tag{OP2}
$$

**Theorem 2.** Proved at author level, pending check. For every integer $N\geq1$, every deterministic finite set $W\subseteq\mathbb Z$ and every bounded interval $I\subseteq\mathbb R$,
$$
 \mathbb P(U_N\in I,\ J_N\in W)
 \leq C |I|\sqrt{|W|/N^{1+\gamma}}+C e^{-cN^\beta}.
\tag{OP3}
$$
Here $|I|$ is length and $|W|$ is cardinality. With $r_N=\inf_{z\in\mathbb R}\mathbb E|U_N-z|$ one has
$$
 r_N^2 w_N\geq c N^{1+\gamma},\qquad
 r_N^4 D_N\geq c N^{1+2\gamma},\qquad
 D_N\geq c N^{1/5+2\gamma/5}.
\tag{OP4}
$$
There is $\epsilon>0$ depending only on $t,\kappa$ such that for every $j\geq0$ with $a_N(j)\leq \sqrt N\log(2N)$, and also for $U_N$ in place of $R_N(j)$,
$$
 \mathbb P\{R_N(j)\in I\}\leq C |I| N^{-1/8-\epsilon}+C e^{-cN^\beta},\qquad
 \operatorname{Var} R_N(j)\geq c N^{1/4+2\epsilon}.
\tag{OP5}
$$
This includes $j=\lfloor \rho N\rfloor$ for all sufficiently large $N$.

Let $B$ be the point-to-point Busemann limit in the chosen direction. Write $\mathcal F_N$ for the sigma field of rows at heights at least $N$, $K_N$ for the first column of the recovering path from zero at row $N$, $C_N=R_N(K_N)$ and $S_d=B(0,de_1)-\mu_1 d$.

**Theorem 3.** Proved at author level, pending check. The same constants can be used, after decreasing $c,\beta,\gamma$ and increasing $C$ if necessary, for every integer $N\geq1$, every deterministic finite set $W\subseteq\mathbb Z$ and every interval $I$ measurable in $\mathcal F_N$ of length at most $u<\infty$,
$$
 \mathbb P(B(0,Ne_2)\in I,\ K_N\in W,\ C_N\geq-N^{7/10})
 \leq C u\sqrt{|W|/N^{1+\gamma}}+C e^{-cN^\beta}.
\tag{OP6}
$$
For all sufficiently large $N$ and integers $d\geq1$ one has
$$
 \mathbb P(K_N\in W,\ C_N\geq-N^{7/10})\geq1-c,\quad W\cap(W-d)=\varnothing
 \quad\Longrightarrow\quad
 \mathbb E\left(S_d-\mathbb E[S_d\mid\mathcal F_N]\right)^2
      \geq c\,N^{1+\gamma}/|W|.
\tag{OP7}
$$

The selected direction $t_*$ of [01, Corollary 2](../../results/01-moments/proof.md) has the stated support with $\kappa=1$. We use existence and moments as in [15, Theorem 1 and Step 1](../../results/15-all-lengths/proof.md). Theorem 1 gives a simultaneous version of the entrance event of [17, (ET2)](../../results/17-variance-power/tests.md). Its proof uses the same sublists of cells and the same delayed tests, with a sum of scores exceeding a fixed threshold in place of the number of exceedances. Theorems 2 and 3 use the terminal score of [the single-column test, (TW4)–(TW5)](terminal.md), the displacement bound (TW6) there and [01, (M3)](../../results/01-moments/proof.md).

The sum of displacements on a path is controlled by a sum of positive scores in successive slabs, plus the loss of the whole path. A bound on the contribution from large scores holds simultaneously over all sequences of visited cells, at a cost of a small multiple of the sum of displacements. This gives pathwise control of both terms. Under the product law a delayed slab test has negative mean, while the same average along the path is bounded below using the sum of the actual scores. We can make this comparison for many disjoint tests. The resulting rare event marks a positive fraction of entrances on each path of high reward. To test an optimizing path ending in a short interval of columns, we also mark each site whose own continuation ends in that interval. The two marks use the same environment. Summing the second moment over starting columns gives the product of the probability of the first mark and the size of the terminal interval by translation.

## Proof of Theorem 1

**Step 1. Bounds on all pieces in a fixed region, proved.** There is a fixed $C_1$ such that outside probability $C e^{-cN^{2/5}}$ every path of reward at least $-N^{7/10}$ as in Theorem 1 ends by column $C_1 N$. Indeed [15, Step 1](../../results/15-all-lengths/proof.md) gives $a_N(j)\geq c(j-\rho N)^2/(j+N)$, so for $j>C_1 N$ this cost is at least $c'j$. Changing a full antidiagonal changes $R_N(j)$ by at most one. The bounded differences argument of (M3) and summation over $j$ give the bound. The same concentration and a union bound over the polynomially many pairs of vertices in $[0,C_1 N]\times[0,N-1]$ give
$$
 R(P')\leq N^{7/10}
\tag{OP8}
$$
for every path piece $P'$ in this rectangle, with the same error bound after a change of constants. Here and below the charge for a piece is $\mu_1$ times its horizontal displacement plus $\mu_2$ times the number of rows visited, with both end weights counted. Each corresponding maximum has nonpositive mean by the bound on $a_N$ at the height of the piece. The scale $N^{7/10}$ gives tail $e^{-c N^{2/5}}$.

For a path as in Theorem 1, write $z_r=(x_r,r)$, and put $x_N=j$ for its last column. Write $C_r(P)$ for its centered score on rows $[0,r)$ ending just before first entrance to row $r$, with $C_0(P)=0$. Since prefix and remaining suffix satisfy (OP8),
$$
 |C_r(P)|\leq2N^{7/10}\qquad(0\leq r\leq N).
\tag{OP9}
$$

**Step 2. A uniform bound on the large scores, proved.** Take a dyadic $m\leq T^{1/4}$, a parameter $V\geq A_m=D_m+\min_i a_m(i)$, and assume $A_j\leq C_2(j/m)^\delta V$ for every dyadic $j\leq m$, for fixed $C_2\geq1$ and $0<\delta<1$. Let $j_m$ be a minimizing column and set
$$
 v=j_m/m,\qquad w=w_m(V)=|\{j:a_m(j)\leq2V\}|.
$$
For $1\leq h\leq m$ and an interval $[r_*,r_*+T)$ with $T\leq r_*\leq T+T^{1/4}$, take a residue class modulo $h$ within the interval. Write its elements $r_i=r_0+ih$, $0\leq i<n$, so $n\geq c N^{3/4}$. Write $R^{(i)}_{h,x}(y)$ for the maximum centered score in rows $[r_i,r_i+h)$ from $x$ to $y$. In slab $i$ set
$$
 k_i(x)=\left\lfloor(x-ihv)/w\right\rfloor,\qquad
 Y_{i,k}=\left[\sup_{\substack{x:k_i(x)=k\\y\geq x}}
 \left(\frac{R^{(i)}_{h,x}(y)}{V}+c_0\frac{|y-x-hv|}{w}\right)\right]^+.
$$
For a uniform $c_0>0$, [17, (ET4)](../../results/17-variance-power/tests.md) gives
$$
 \mathbb P(Y_{i,k}>z)\leq C e^{-c z}\qquad(z\geq0).
\tag{OP10}
$$
This only uses [the upper tail on paths, (BX3) and Corollary 2](../../results/17-variance-power/boxes.md) under the stated assumptions. The constants here and below in this step depend on $C_2,\delta$ and the direction. Different slabs are independent.

For the path write $k_i=k_i(x_{r_i})$, including $i=n$, and $L=\sum_{i<n}|k_{i+1}-k_i|$. Comparison with the actual scores using (OP9) gives
$$
 c_0(L-n)\leq\sum_{i<n}Y_{i,k_i}+4N^{7/10}/V.
\tag{OP11}
$$
We claim that for every fixed $M\geq1$, with probability at least $1-C e^{-cN^{1/2}}$,
$$
 \sum_{i<n} Y_{i,k_i}\mathbf1_{\{Y_{i,k_i}>M\}}
 \leq C e^{-c M}(n+L)+C N^{1/2}
\tag{OP12}
$$
for every such path, with constants independent of $M$. In fact the bound applies to every list of cells with $|k_0|\leq C_1 N+1$.

Choose $\lambda,a>0$ so that $\mathbb E[e^{\lambda Y_{i,k}}\mathbf1_{\{Y_{i,k}>M\}}]\leq C e^{-2aM}$ by (OP10). Set $b=e^{-aM}$. Sum, over every subset $0\leq i_1<\cdots<i_s<n$ and integers $a_0,\ldots,a_s$, the variables
$$
 \frac1{(1+|a_0|)^2}\prod_{l=1}^s
 \left(e^{\lambda Y_{i_l,a_l}-b|a_l-a_{l-1}|}
      \mathbf1_{\{Y_{i_l,a_l}>M\}}\right).
$$
For the empty subset sum only over $a_0$. Since $\sum_{j\in\mathbb Z}e^{-b|j|}\leq C/b$, independence in the row index bounds the expectation by $C(1+C e^{-aM})^n$. Except on the stated probability the logarithm of the sum is at most $C+Cne^{-aM}+N^{1/2}$ by Markov's inequality. For a given list $k_i$ take $a_0=k_0$ and choose the sublist of all exceedances, with $a_l=k_{i_l}$. The sum of its jumps is at most $L$. The logarithm is at least $\lambda$ times the left hand side of (OP12) minus $bL+2\log(1+|k_0|)$. This proves (OP12).

First take a fixed $M_0$ large enough that the coefficient of $L$ in (OP12) is at most $c_0/2$. Bound the other summands of (OP11) by $M_0$ each. Since $V\geq1/4$ by the independent initial weight, $N^{7/10}/V\leq C n$, so $L\leq C n$. Apply (OP12) again at a fixed $M$ to be chosen. Summing over the residue classes, we obtain
$$
 \frac1T\sum_{r=r_*}^{r_*+T-1}\frac{|x_{r+h}-x_r-hv|}{w}\leq C,\qquad
 \frac1T\sum_{r=r_*}^{r_*+T-1}Y_r^+\mathbf1_{\{Y_r>M\}}
          \leq C e^{-c M}+C N^{-1/4},
\tag{OP13}
$$
where $Y_r=(C_{r+h}(P)-C_r(P))/V$. The first estimate uses $|x_{r_{i+1}}-x_{r_i}-hv|\leq w(1+|k_{i+1}-k_i|)$, and the second uses $Y_{r_i}\leq Y_{i,k_i}$. These estimates hold on the event of Step 1 with additional failure probability at most $C e^{-cN^{1/2}}$, including the union over all residue classes. We use only polynomially many deterministic parameter choices, so the same probability bound applies to their union after adjusting constants.

**Step 3. An event in the rows after each entrance, proved.** Use [17, (ET7)–(ET9)](../../results/17-variance-power/tests.md). There are fixed $c_2,c_3>0$, $0<\delta<1$ and $C_2\geq1$ with at least $c_3\log T$ dyadic $m\leq T^{1/4}$ satisfying
$$
 -\mathbb E U_m\geq c_2 A_m,\qquad A_j\leq C_2(j/m)^\delta A_m
        \quad\text{at every dyadic }j\leq m.
\tag{OP14}
$$
Discard heights below the fixed thresholds needed below. Write $A=A_m$, $s=m/K$, $l=m/L_0$, $h=m-s$, where $K$ and $L_0>K$ are fixed powers of two and $m\geq L_0$. Let $I_m$ be the interval of $w_s$ integer columns centered to within one half at $j_l$. Write $U_{h,x}$ for the ordinary maximum of height $h$ starting at $(x,0)$ with centering relative to that start. Set
$$
 X_m=A^{-1}\max_{x\in I_m} U_{h,x}(\theta_{(0,l)}\omega),
 \qquad Z_m=\max(-M,\min(M,X_m)).
$$
For $K$ fixed sufficiently large, (ET9) gives $\mathbb E Z_m\leq-3c_2/4+C/M$ under the product law. Indeed a preceding slab of $s$ rows can connect to the maximizing start at mean cost at most $2A_s$, and $A_s\leq C_2 K^{-\delta}A$. The negative second moment bound used in the truncation there follows from [15, (AT5)](../../results/15-all-lengths/proof.md) and $D_h\leq C A$ by concatenating ordinary maxima at heights $m/2,\ldots,m/K$.

For the paths of Step 1, the fraction of rows $T\leq r<2T$ with $x_{r+l}-x_r\notin I_m$ is at most $C(K)L_0^{-\delta}$ by (OP13) for height $l$ and $V_l=C_2L_0^{-\delta}A$. Indeed (OP14) supplies the required envelope at that height, and [17, (ET8)](../../results/17-variance-power/tests.md) gives $w_s\geq c(K)w_m$ and $w_l(V_l)\leq C L_0^{-\delta} w_m$. Outside these exceptional rows,
$$
 X_m(\theta_{z_r}\omega)\geq \frac{C_{r+l+h}(P)-C_{r+l}(P)}A .
$$
Truncating the right side above at $M$ and then paying at most $2M$ on every exceptional row gives
$$
 \frac1T\sum_{r=T}^{2T-1} Z_m(\theta_{z_r}\omega)
 \geq -\frac{4h N^{7/10}}{T A}
       -C e^{-c M}-C N^{-1/4}-C(K)M L_0^{-\delta}.
\tag{OP15}
$$
Here the first term comes from telescoping and (OP9), and the other truncation errors use (OP13) at $r_*=T+l$, height parameter $m$, segment length $h$ and $V=A$. Since $h\leq T^{1/4}$ and $A\geq1/4$, the first term tends to zero uniformly. Choose $M$ sufficiently large, then $L_0$ sufficiently large and finally $N$ sufficiently large. The left side of (OP15) is at least $\mathbb E Z_m+c_2/4$ for all chosen $m$ and all these paths on the common event.

As in [17, Step 3 of the entrance tests](../../results/17-variance-power/tests.md), take $k\geq c_4\log T$ of the chosen heights with ratios at least $2L_0$ between successive heights. This is possible by fixing a residue class of the dyadic indices modulo $\log_2(2L_0)$. Define
$$
 Z_*=\frac1k\sum_m(Z_m-\mathbb E Z_m),\qquad E_N=\{Z_*\geq c_2/8\}
$$
using this set of heights. The tests use disjoint slabs of rows $[l,l+h)$ since $l+h<m$. Under the product law the summands are independent, centered and bounded by $2M$ in absolute value. The exponential moment bound for bounded independent summands gives (OP1) for a fixed $\gamma>0$. By (OP15), the average of $Z_*(\theta_{z_r}\omega)$ over $T\leq r<2T$ is at least $c_2/4$, so at least $c_2T/(16M)$ of the entrances satisfy the event.

Choose $c_5>0$ so small that this count is at least $2c_5 N$ for large $N$. On a prescribed set of $b$ vertices of a path the probability of $\phi(\omega_z)<\nu$ at all those vertices is at most $(4\nu)^b$ for small $\nu>0$. There are at most $2^{\lceil(C_1+2)N\rceil}$ paths to check after extending to a common length and at most as many subsets of their vertices per path. Choose a fixed $\nu>0$ sufficiently small. With failure probability at most $C e^{-cN}$, fewer than $c_5 N$ vertices on each path have $\phi(\omega_z)<\nu$. This proves (OP2).

## Proofs of Theorems 2 and 3

**Step 4. Marking a terminal set, proved.** Use either ordinary or stationary optimization. At $z=(x,r)$, $0\leq r<N$, let $\kappa_z$ denote the maximizing terminal column for the path from $z$ to first entrance to row $N$. In the ordinary case the objective is the centered score on rows $[r,N)$. In the stationary case add the terminal profile $B((y,N),(0,N))+\mu_1 y$ at terminal column $y$ by [05, (B9)](../../results/05-slab/proof.md). Thus at zero the maxima $H_0$ are $U_N$ and $B(0,Ne_2)-\mu_2 N$, respectively. The objectives have unique maximizing paths almost surely as in [15, Step 1](../../results/15-all-lengths/proof.md) and [05, Step 2](../../results/05-slab/proof.md). The definition of the terminal profile makes a common additive change under horizontal translation, so the displacements $\kappa_z-x$ are stationary in $x$.

For $W$ as in the theorems, define
$$
 X=\sum_{\substack{T\leq r<2T\\0\leq x\leq C_1N}}
       (2\omega_z-1)\mathbf1_{E_N}(\theta_z\omega)\mathbf1_{\{\kappa_z\in W\}},
 \qquad z=(x,r).
\tag{OP16}
$$
The mark multiplying $2\omega_z-1$ is measurable in strictly higher rows and vertices strictly to the right on its row. Indeed $\omega_z$ is additive for every candidate path. Thus the sum is centered given $\mathcal F_N$ and its terms are pairwise orthogonal by conditioning on the variables after the earlier vertex in row order and then column order. For each row $r$,
$$
 \sum_{x\in\mathbb Z}\mathbb P(E_N(\theta_{(x,r)}\omega),\ \kappa_{(x,r)}\in W)
 =\mathbb E\left[\mathbf1_{E_N}(\theta_{(0,r)}\omega)
    \sum_{x\in\mathbb Z}\mathbf1_{\{x+\kappa_{(0,r)}\in W\}}\right]
 =|W|\mathbb P(E_N).
$$
Here $E_N(\omega')$ in a probability means $\omega'\in E_N$. Consequently
$$
 \mathbb E X^2\leq T |W|\mathbb P(E_N)/3.
\tag{OP17}
$$

![A mark requires both a rare event ahead and a terminal column in the chosen interval](ordinary-power.svg)

The event at a vertex uses only the shaded future slabs. The path from that vertex ends in the marked interval on the top row. At a fixed row the sum over columns of the joint probability is the length in columns of that interval times the probability of the event.

For the stationary case shift the interval by $-\mu_2 N$, so in both cases the interval refers to $H_0$. Use $\psi$ with derivative the interval indicator and values between zero and the length of the interval. Conditional on $\mathcal F_N$ the thresholds are fixed. As in [the terminal test, (TW5)](terminal.md), integration by parts at each site gives
$$
 \mathbb E[\psi(H_0)X]=
 \mathbb E\left[
 \mathbf1_{\{H_0\in I,\ \kappa_0\in W\}}
 \sum_{\substack{z\in P_0\\ T\leq z_2<2T\\0\leq z_1\leq C_1 N}}
 \phi(\omega_z)\mathbf1_{E_N}(\theta_z\omega)\right]
\tag{OP18}
$$
with $P_0$ the optimizing path. In fact the maximum as a function of the varied weight is the larger of an affine function of slope one and a constant, allowing the absent branch. Its derivative almost everywhere equals the visit indicator. On a visited vertex the maximizing continuation ends at the same terminal column. The chain rule holds almost everywhere through clipping since the derivative is zero on a constant segment.

By (OP2), the right side is at least $cN$ times the probability of the indicated event with $R_N(\kappa_0)\geq-N^{7/10}$, up to $C N e^{-cN^\beta}$. On the good event the path stays within the prescribed columns by Step 1, and the sum over all its visited vertices dominates the sum over first entrances. Cauchy–Schwarz and (OP17) now prove (OP6). In the ordinary case $U_N<-N^{7/10}$ costs at most $C e^{-c N^{2/5}}$ by comparing to $R_N(\lfloor\rho N\rfloor)$, of mean at least $-C\sqrt{N\log(2N)}$ by [01, (M3)](../../results/01-moments/proof.md) and local Lipschitz continuity of $g$ at the chosen interior direction. This proves (OP3).

**Step 5. Consequences for the ordinary scores, proved.** By [15, (AT3)](../../results/15-all-lengths/proof.md) and Markov's inequality for $|U_N|$, the interval within $C w_N$ of $j_N$ contains $J_N$ with probability at least $3/4$ for large fixed $C$. The same is true of the interval within $C\sqrt{N D_N}$ of $\rho N$ by [the tilted displacement bound, (TW6)](terminal.md), which uses only the quadratic supporting inequality and [04, (P5)–(P6)](../../results/04-spread/proof.md). For every real $y$, the interval within $4\mathbb E|U_N-y|$ of $y$ has probability at least $3/4$. Apply (OP3) with each of the two terminal intervals, using $D_N\geq1/4$ to absorb the extra column from rounding. This gives the first two bounds of (OP4), and $r_N\leq D_N$ gives the last. Bounded heights are covered by decreasing $c$ using the independent initial weight.

For (OP5), choose $0<\tau<\min(1/10,\gamma/2)$. With failure probability at most $C e^{-c N^{2\tau}}$, every path piece in the rectangle of Step 1 has reward at most
$$
 -c\frac{(y-x-\rho h)^2}{y-x+h}+N^{1/2+\tau}
$$
for starting column $x$, ending column $y$ and height $h$, by the lower bound on $a_h(y-x)$ and a union bound as in (OP8). For large $N$ all columns under consideration satisfy $j\leq C_1 N$ by the bound on $a_N(j)$. The same concentration gives $R_N(j)\geq-2N^{1/2+\tau}$ for each of them simultaneously, since $\log(2N)=o(N^\tau)$. The ordinary maximizing path also has at least this score by the comparison of Step 4. The prefix and suffix bounds imply that for every one of these optimizing paths,
$$
 |x_r-\rho r|\leq C N^{3/4+\tau/2}\qquad(T\leq r<2T).
$$
Indeed the prefix reward is at least $-3N^{1/2+\tau}$ by subtracting the bound on the suffix. Apply (OP2), and in the score (OP16) omit the terminal mark and sum only over columns in this last window on each row. Its second moment is at most $C N^{7/4+\tau/2-\gamma}$. The calculation of (OP18) with the given fixed endpoint, or the ordinary optimizer, has the same lower bound on the indicated events without a terminal condition. Cauchy–Schwarz gives (OP5) with $\epsilon=\gamma/2-\tau/4>0$ and with $\beta$ decreased to at most $2\tau$. Concentration inside an interval of radius twice the standard deviation has probability at least $3/4$, giving the variance bound. Again bounded heights use the independent initial weight and adjusted constants.

**Step 6. Two starting columns, proved.** For the stationary score (OP16) apply (OP18) without clipping to the two starts $0$ and $d e_1$ using the same target $(0,N)$ for the corresponding Busemann values. This is allowed by [01, Theorem 1](../../results/01-moments/proof.md) for integrability. Their difference after centering is $S_d$. The first path contributes at least $c' N(1-c-C e^{-c'N^\beta})$ by the hypothesis of (OP7), for constants $c'$ fixed before choosing the error $c$ there. The second contributes at most $(C_1+2)N$ times its probability of ending in $W$, since the sum only counts vertices in the indicated rectangle. This probability is at most $c$ by translation and disjointness of $W$ and $W-d$. Taking $c$ sufficiently small gives $\mathbb E[S_d X]\geq c' N/2$ for large $N$. Since $\mathbb E[X\mid\mathcal F_N]=0$, (OP17) and Cauchy–Schwarz give (OP7).

## What remains

Open. The event in (OP6) still includes a lower bound on the actual centered score of the stationary path. The covariance of adjacent differences is uncontrolled by (OP7). In particular the one-sided estimate [in (PW2)](power.md) and the Brownian functional limit remain open.
