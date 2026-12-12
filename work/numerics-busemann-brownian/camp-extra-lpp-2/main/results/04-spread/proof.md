# A subsequence variance bound from the spread of exits

Let the vertex weights on $\mathbb Z^2$ be independent and uniform on $[0,1]$. Let $L(x,y)$ omit the final weight, let $g$ be the shape, and let $f(u)=g(u,1-u)$. Fix $t\in(0,1)$ where $f$ is differentiable. Suppose that $\kappa>0$ satisfies
$$
f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2\qquad (0\leq u\leq1)\,.
\tag{P1}
$$
Write $\mu=\nabla g(t,1-t)$ and $\rho=t/(1-t)$. Let $B(x,y)$ be the limit of $L(x,z)-L(y,z)$ in direction $(t,1-t)$. For $k\in\mathbb Z$ write $S_k=B(0,ke_1)-k\mu_1$ and $v(k)=\mathbb E S_k^2$.

**Theorem 1.** Proved, author claim. For every such $t,\kappa$,
$$
\limsup_{n\to\infty}\frac{v(n)}{n^\beta}=\infty
\qquad\text{for every }0\leq\beta<2/3\,.
\tag{P2}
$$
This includes the smallest maximizer $t_*$ of $f(t)+(t-1/2)^2$, with $\kappa=1$, using [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of the version 1 preprint](https://arxiv.org/pdf/2611.33433v1) for differentiability.

**Corollary 2.** Conditional on the stated covariance estimate. For every $t,\kappa$ as above, if some $A\geq0$ and $0\leq\gamma<2/3$ satisfy
$$
\operatorname{Cov}(S_m,S_{m+n}-S_m)\geq-A(m+n)^\gamma
\qquad\text{for all integers }m,n\geq1\,,
\tag{P3}
$$
then $\inf_{n\geq1}v(n)/n>0$.

The cocycle inputs and the choice of $t_*$ are in [01-moments, Theorem 1 and Corollary 2](../01-moments/proof.md), with the ordinary passage estimate there from [R19, Lemma 4.1(1)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md). The derivative identity is from [02-variance, (V10)](../02-variance/proof.md). The slab estimates are from [03-exits, Steps 1, 2 and 4](../03-exits/proof.md), which give a first version of the argument with exponent $2-\sqrt2$. The iteration in the corollary is that of [R37, Theorem 1](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md), proved in 02-variance. R37 has only a partial independent check.

The proof assumes a global variance bound and works towards a contradiction. First we control the fluctuations of an ordinary maximum by comparing it with a translate. If two maximizing paths have distinct ends, then they use disjoint sets of weights. Varying the translation with the quantile handles the case of a shared end. Conditioning on the top row then allows us to use a one-sided maximal estimate in $L^{4/3}$ to control the stationary exit.

We improve this maximal estimate by evolving the row through an independent slab. The variance bound forces two separated ranges of likely exits at some height. A pair of crossing paths then gives ordinary passage estimates throughout the interval between the ranges. Thus a single high value of the top profile can raise the values at many starting points below. The variances of horizontal sums limit how often this happens. We vary the slab height with the size of the high value to control the reference point for these sums.

## Proof of Theorem 1

**Step 1. The assumption and the slab, proved.** It suffices to contradict
$$
v(n)\leq C_0 n^\beta\qquad(n\geq1)
\tag{P4}
$$
for every fixed $3/5<\beta<2/3$ and $C_0<\infty$. Smaller exponents follow by increasing $\beta$, and each fixed variance is finite by 01-moments. Constants denoted by $C,c$ may depend on $t,\kappa,\beta,C_0$, and later on the parameters and constant of a maximal bound when used.

For an integer $T\geq1$ use the slab of rows $0,\dots,T-1$. Write $k_0=\lfloor\rho T\rfloor$ and for $x\in\mathbb Z$, $k\in\mathbb Z_+$ put
$$
\begin{aligned}
R_x(k)&=L((x,0),(x+k,T-1))+\omega_{(x+k,T-1)}-\mu_1 k-\mu_2T,\\
U_x&=\max_{k\geq0} R_x(k),\\
F_x(k)&=B((x+k_0,T),(x+k,T))-\mu_1(k-k_0),\\
H_x&=B((x,0),(x+k_0,T))-\mu_1 k_0-\mu_2 T
=\max_{k\geq0}\{R_x(k)-F_x(k)\}\,.
\end{aligned}
$$
Drop the subscript at $x=0$. Let $J$ maximize $R$ and $K=K_T$ be the first column at row $T$ of a recovering path from $0$, choosing $e_2$ first at ties. The top profile is independent of the slab.

We list the estimates from 03-exits used below. Its Step 1 gives $\mathbb E U^2\leq C T^2$ and, for $k\geq C_1 T$,
$$
\mathbb P\{R(k)>-c(k+T)\}\leq C e^{-c(k+T)}\,.
\tag{P5}
$$
The exit $J$ has an exponential tail above a sufficiently large constant times $T$, and $K$ has the tail (E7) there above $T^2$. By (E4) and (E5) there, each nonnegative integer choice $Q$ measurable in the slab and independent additional randomness, with finite mean, satisfies
$$
\mathbb E R(Q)\leq-c\frac{(\mathbb E Q-\rho T)^2}{\mathbb E Q+T}\,.
\tag{P6}
$$
In particular, if $\mathbb E R(Q)\geq-b$ for some $b\geq0$, then
$$
|\mathbb E Q-\rho T|\leq C(\sqrt{Tb}+b)\,.
\tag{P7}
$$
Indeed, below $2(\rho+1)T$ use the quadratic bound and above it the linear bound. The same assertions apply with the profile fixed, taking expectations over the slab for every integrable rule so obtained.

Put
$$
Z=\mathbb E|F(K)|,\quad
D=1+Z+\mathbb E|U|,\quad
Y=1+\mathbb E|J-\rho T|+\mathbb E|K-\rho T|\,.
$$
The identity $R(K)=H+F(K)$ and (E8) of 03-exits give
$$
|\mathbb E U|\leq Z,\quad
0\leq\mathbb E[U-R(K)]\leq Z,\quad
\mathbb E|U-H|\leq 2Z,\quad
\mathbb E|R(K)|\leq D\,.
\tag{P8}
$$
Here $\mathbb E H=0$ and $\mathbb E F(K)=\mathbb E R(K)\leq0$.

**Step 2. Disjoint occurrence and quantiles, proved.** We show
$$
D\leq C\big(1+Z\log(2T)+Y^{\beta/2}\big)\,.
\tag{P9}
$$
For $d\geq1$ an integer, write $J_d$ for the maximizing displacement of $U_d$. At every starting vertex with rows remaining, the ordinary maximizer up to the last slab row with the same linear penalty is unique almost surely. Indeed distinct finite paths have different vertex sets and there are only countably many pairs. Thus two maximizing paths that meet share their remaining path. When the final columns differ they are disjoint. Consequently for real $s$,
$$
\mathbb P(U>s,U_d>s)\leq\mathbb P(U>s)^2+2Y/d\,.
\tag{P10}
$$
Here the probability that $J=d+J_d$ is at most $\mathbb E(|J-\rho T|+|J_d-\rho T|)/d$.

For completeness the product bound for the disjoint paths follows by the increasing-event disjoint occurrence inequality. For two increasing events $A,B$ of finitely many fair bits let $A\square B$ mean that they have disjoint sets of ones certifying them. Write subscripts $0,1$ for the sections in the last bit. The zero section is $A_0\square B_0$. The one section is contained in the union of $A_1\square B_0$ and $A_0\square B_1$, whose intersection contains $A_0\square B_0$. Induction starting with zero bits gives
$$
\mathbb P(A\square B)\leq \tfrac12\{\mathbb P(A_1)\mathbb P(B_0)+\mathbb P(A_0)\mathbb P(B_1)\}
\leq \mathbb P(A)\mathbb P(B)
$$
by monotonicity of the sections. Restrict the column range and truncate the binary digits of each uniform weight from below. Two disjoint paths of reward strictly above $s$ certify the two increasing events with disjoint bits. Increasing the range and the number of digits captures every such pair, which proves (P10).

Let $Q(r)$ be the lower $r$-quantile of $U$ for $0<r<1$. Its distribution is continuous since $\omega_0$ adds independently to every choice. Fix $0<p\leq1/2$, let $q=3p/4$ and take $d=\lceil32Y/p\rceil$. From (P10) the probability of $U>Q(1-q)$ and $U_d\leq Q(1-q)$ is at least $q(1-q)-p/16\geq5p/16$. Restricting to $U_d\leq Q(1-p)$ leaves probability at least $p/16$. At $Q(q)$ the opposite disagreement $U\leq Q(q)$ and $U_d>Q(q)$ has the same lower bound $5p/16$ before restriction. Requiring $U_d>Q(p)$ leaves at least $p/16$. Each restricted event has probability at most $p$. By additivity $H-H_d$ is a difference of centered row sums of length $d$. On each event the integral of $|U-U_d|$ is at most $4Z+2\sqrt{p v(d)}$ by (P8) and Cauchy–Schwarz. Thus for $w(p)=Q(1-p)-Q(p)$,
$$
p\{w(q)-w(p)\}\leq C Z+C p^{(1-\beta)/2}Y^{\beta/2}\,.
$$
Sum over $p_j=(3/4)^j/2$, stopping at the first $j$ with $p_j\leq T^{-4}/2$. The integral of $w$ from this last $p_j$ to $1/2$ is bounded by the sum of $p_i\{w(p_{i+1})-w(p_i)\}$ over previous $i$, since $w(1/2)=0$. The omitted integral is at most $C T\sqrt{p_j}$ by $\mathbb E U^2\leq C T^2$. The full integral equals $\mathbb E|U-Q(1/2)|$. The geometric sum converges since $\beta<1$. Since $\mathbb E|U|\leq|\mathbb E U|+2\mathbb E|U-Q(1/2)|$, this proves (P9).


**Step 3. From a maximal bound to an exit bound, proved.** Write
$$
M_l=\max_{|k|\leq l}(-S_k),\quad p=4/3,\quad a=7/16\,.
$$
For every $l\geq1$,
$$
\left\|\max_{|k|\leq l}|S_k|\right\|_2\leq C l^a\,.
\tag{P11}
$$
In fact the dyadic proof of [03-exits, (E13)](../03-exits/proof.md) uses only (P4), all finite moments of the unit increments and $a>1/(3-\beta)$, which holds since $7/16>3/7$. For the negative side use stationarity and express a terminal interval as the whole interval minus a prefix. In particular we can assume for now, with $\beta/2\leq h<1/2$ and $C_h<\infty$, that
$$
\|M_l\|_p\leq C_h l^h\qquad(l\geq1)\,.
\tag{P12}
$$
We prove that whenever (P12) holds, for every $\epsilon>0$,
$$
D\leq C_\epsilon T^{h/(2-h)+\epsilon},\qquad
Y+\sqrt{TD}\leq C_\epsilon T^{1/(2-h)+\epsilon}\,.
\tag{P13}
$$
Constants here and subsequently may depend on $h,C_h$.

First $D=o(T)$. Indeed $Y\leq C T^2$ by the tails in Step 1. The maximum in (P11) about $k_0$ up to distance $C T^2$ costs at most $C T^{2a}$ in expectation. Above that range use Cauchy–Schwarz on the dyadic annuli with the tail (E7) from 03-exits. The sum is bounded since the exponential of $-c(l/T)^{1/6}$ for $l\geq C T^2$ absorbs every power of $l$. Thus $Z\leq C T^{2a}$. Use (P9) with $2a<1$ and $\beta<1$.

Now
$$
Y\leq C\sqrt{TD}\log(2T)\,.
\tag{P14}
$$
This follows from [03-exits, Step 4](../03-exits/proof.md) applied separately with $K$ and $J$. To make explicit the required inputs, each of these exits has expected absolute reward at most $D$ by (P8), $\mathbb E|U|\leq D$, and $D\leq T$ for large $T$. For a tail of probability $s>0$ at distance $r$ from the median, each of the tail range and the opposite median range contains an exit of ordinary reward at least $-4D/s$ with probability at least $3s/4$ and $1/4$ respectively. The increasing-event comparison of that step and the restriction $U\leq16D/s$ give simultaneous choices on an event of probability at least $s/8$. Thinning to $s/8$ and retaining the original exit elsewhere gives two rules with expected rewards at least $-4D$ and mean exits differing by at least $sr/8$. Apply (P7), integrate the resulting $C\sqrt{TD}/r$ tail up to $2T^2$ and use the tails in Step 1 above that. Comparing the mean to $\rho T$ by (P7) proves (P14).

Condition on the entire centered horizontal profile of row $T$. Write $\mathbb P_s,\mathbb E_s$ for probability and expectation over the slab with that profile fixed. Put $z=\mathbb E_s[U-R(K)]\geq0$, so $\mathbb E z\leq Z$. For $l\geq1$ let $q_l=\mathbb P_s(|K-\rho T|\geq l)$. Use the choice $K$ when $K-\rho T\geq l$ and $J$ otherwise. Its conditional mean reward is at least $\mathbb E U-z\geq-D-z$, and its conditional mean exit minus $\rho T$ is at least $l\mathbb P_s(K-\rho T\geq l)-Y$. All such rules are integrable for almost every profile by Step 1. Using the opposite tail as well and applying (P7) gives
$$
l q_l\leq C\{Y+\sqrt{T(D+z)}+D+z\}\,.
$$
For $l\leq C_2T$ with fixed $C_2$, the final $D+z$ can be dropped at cost of a constant. For $D+z\leq T$ this follows from the square root, and otherwise from $q_l\leq1$. Hence for $W=\sqrt{TD}\log(2T)$, (P14) gives
$$
\|q_l\|_2\leq C(C_2) W/l,\qquad
\|q_l\|_4\leq C(C_2)(W/l)^{1/2}\quad(1\leq l\leq C_2T)\,.
\tag{P15}
$$
For $l\geq C_2T$ with $C_2$ sufficiently large, (P5) and $\mathbb E|R(K)|\leq D$ give $\mathbb P(|K-\rho T|\geq l)\leq C D/l$. Indeed $K\geq l$ on this event, and outside an event of probability at most $C e^{-cl}$ all such exits have $R(K)\leq-cl$.

Since $\mathbb E F(K)\leq0$, it suffices to bound $Z\leq 2\mathbb E(-F(K))^+$. For $|K-\rho T|\leq W$ use (P12) about $k_0$ with radius $W+1$. On each annulus $l<|K-\rho T|\leq2l$ for $l=2^j W$ and $j\geq0$, use the maximum of $-F$ out to distance $2l+1$ from $k_0$. If $l\leq C_2T$, then its expected contribution is at most $C l^h(W/l)^{1/2}$ by conditioning and applying Hölder with (P12) and (P15). Above $C_2T$ use (P11) and the unconditional tail to obtain $C l^a(D/l)^{1/2}$. The sums converge since $h,a<1/2$. Thus
$$
Z\leq C\big(W^h+T^{a-1/2}\sqrt D\big)\,.
$$
By (P9), (P14) and $h\geq\beta/2$, the term $C T^{a-1/2}\log(2T)\sqrt D$ is absorbed into $D/2$ for large $T$ since $D\geq1$. It follows that $D\leq C (TD)^{h/2}(\log(2T))^{1+h}$. This and (P14) give (P13).

**Step 4. A row where exits are spread out, proved.** We continue under (P4) and (P12). At some integer height $m$ in $[T,2T]$ there are nonnegative integers $b_-<b_+$ such that
$$
\begin{aligned}
b_+-b_-&\geq c T^{1/(1+\beta)},\\
\mathbb P(K_m\leq b_-)&\geq1/16,\qquad
\mathbb P(K_m\geq b_+)\geq1/16\,.
\end{aligned}
\tag{P16}
$$
This holds for all sufficiently large $T$. Constants are independent of $T$. In particular, (P13) and Markov's inequality imply
$$
|b_\pm-\rho m|\leq C_\epsilon T^{1/(2-h)+\epsilon}\,.
\tag{P17}
$$

We prove (P16) with a version of the linear test in [02-variance, Step 3](../02-variance/proof.md). Fix an integer $N\geq1$. For each $j\in[T,2T]\cap\mathbb Z$ let $a_j$ be an integer median of $K_j$. Suppose that $\mathbb P(|K_j-a_j|\geq N)\leq1/8$ for all such $j$. Write $P$ for the full path from $0$. By (P13) with a small fixed $\epsilon$ the expected number of vertices of $P$ up to and including its entrance to row $2T+1$ is at most $C_3 T$ for a fixed $C_3$. This number equals $K_{2T+1}+2T+2$.

Let $\phi(u)=u(1-u)$. There is $\eta>0$ depending only on $C_3$ such that the expected number of entrances among these $T+1$ tested rows with $\phi(\omega_{(K_j,j)})<\eta$ is at most $(T+1)/4$ for large $T$. Indeed the path up to row $2T+1$ has at most $R=\lceil32 C_3 T\rceil$ vertices outside a set of probability $1/32$ or less. The probability that any path of $R$ vertices from zero has at least $T/8$ such bad vertices is at most
$$
4^R\,\mathbb P(\phi(\omega_0)<\eta)^{T/8}\,.
$$
This counts paths and subsets of their vertices. It tends to zero for small enough $\eta$. Shorter segments can be extended, which proves the expectation bound.

Let $\psi$ be equal to the identity on $[-2,2]$, continue it with slope $-\lambda$ to zero on both sides and set it zero beyond, for a fixed $\lambda>0$ to be chosen. Put
$$
X=\sum_{j=T}^{2T}\ \sum_{i\geq0}\psi((i-a_j)/N)(2\omega_{(i,j)}-1)\,.
$$
Independence and the bounded support give $\mathbb E X^2\leq C(\lambda) TN$. By (V10) of 02-variance and horizontal translation of the path from $Ne_1$,
$$
\mathbb E[S_N X]=
\mathbb E\sum_{(i,j)\in P,\ T\leq j\leq 2T}
\phi(\omega_{(i,j)})\big\{\psi((i-a_j)/N)-\psi((i-a_j)/N+1)\big\}\,.
$$
The expression in braces equals $-1$ at the entrances with $|K_j-a_j|<N$ and is everywhere at most $\lambda$. The expected number of those entrances with $\phi\geq\eta$ is at least $(T+1)/2$. Thus $\mathbb E[S_N X]\leq-\eta T/2+\lambda C_3 T/4$. Fix $\lambda$ small enough that the right side is at most $-\eta T/4$. By Cauchy–Schwarz, $v(N)\geq c T/N$.

Take $N=\lfloor c_4 T^{1/(1+\beta)}\rfloor$ with $c_4>0$ small enough to contradict (P4) under the concentration assumption. Therefore at least one row $m$ has one of its two tails at distance at least $N$ from $a_m$ of probability greater than $1/16$. Use $a_m$ and the threshold $a_m+N$ or $a_m-N$ of this tail as the ordered pair $b_-,b_+$. This proves (P16).


**Step 5. Crossing gives a whole interval of ordinary passage estimates, proved.** For the height $m$ and the interval in (P16), now use the definitions of Step 1 with height $m$ in place of $T$. For every sufficiently small $\epsilon>0$, for all large $T$ and every integer $b_-\leq y\leq b_+$,
$$
\mathbb P\{R_0(y)\geq-C_\epsilon T^{h/(2-h)+\epsilon}\}\geq c_5
\tag{P18}
$$
with $c_5>0$ independent of $T,y,\epsilon$. The event here uses only the slab.

![Two crossing paths in the slab](crossing.svg)

A path from zero to column $k$ crosses one from column $y-l$ to column $y$. Exchanging the parts after the intersection gives paths from zero to $y$ and from $y-l$ to $k$.

Use (P13) and (P17) with an exponent $\epsilon_1>0$ smaller than $\epsilon$. Let $w=C_{\epsilon_1}T^{1/(2-h)+\epsilon_1}$ and $d_0=C_{\epsilon_1}T^{h/(2-h)+\epsilon_1}$, with constants large enough for what follows. By (P16), (P13), $\mathbb E|R(K_m)|\leq D$ and Markov's inequality, each range
$$
\mathcal I_+=[b_+,\infty)\cap[\rho m-w,\rho m+w],\qquad
\mathcal I_-=[0,b_-]\cap[\rho m-w,\rho m+w]
$$
has probability at least $1/32$ of containing some integer $k$ with $R_0(k)\geq-d_0$. Take $\epsilon_1$ small enough that $w=o(T)$. By rotation of the slab through $(y/2,(m-1)/2)$ by a half turn, the probability that there is an integer $l\in\mathcal I_-$ with $R_{y-l}(l)\geq-d_0$ is also at least $1/32$. Both endpoints of the paths on the rows $0$ and $m-1$ are counted in the reward. Thus this rotation preserves the weight convention. The event for $k$ in $\mathcal I_+$ and the rotated event for $l$ are increasing events of independent weights, so by Harris's inequality their intersection has probability at least $1/1024$.

On this intersection choose the least such $k,l$. Since $0\leq y-l$ and $k\geq y$, the two paths intersect. Indeed at any common row the paths each visit an interval, and disjoint intervals would have to keep the same order up to the top. Exchanging the parts after an intersection and using maximality gives
$$
R_0(y)+R_{y-l}(k-y+l)\geq R_0(k)+R_{y-l}(l)\geq-2d_0\,.
$$
To bound the second term from above use domination and additivity,
$$
R_{y-l}(k-y+l)\leq H+F_0(k)-S_{y-l}\,.
$$
The choice of $k$ uses the slab alone. Consequently the integral of $|F_0(k)|$ over the intersection is at most $C (w+1)^{\beta/2}$ by independence of the top profile and (P4). Also $0\leq y-l\leq2w$ and $\mathbb E M_{2w}\leq C (2w)^h$ by (P12). Finally $\mathbb E|H|\leq 2D$ by (P8). The integral of the positive part of the upper bound is at most $C(d_0+(w+1)^h)$. Markov's inequality leaves probability at least $1/2048$ with both paths and with this term at most $2048 C(d_0+(w+1)^h)$. This proves (P18).

**Step 6. A conditional reference value, proved.** Continue with the height $m$ of Step 5. Let
$$
F^*(y)=B((0,m),(y,m))-\mu_1 y,\quad
M_l^*=\max_{|y|\leq l}(-F^*(y)),\quad
V_x=B((x,0),(0,m))+\mu_1 x-\mu_2 m\,.
$$
Then $V_x=\max_{k\geq0}\{R_x(k)-F^*(x+k)\}$ and $V_{x_*}=H_{x_*}$ for $x_*=-\lfloor\rho m\rfloor$. Write $D_m,Y_m$ for $D,Y$ at height $m$. There is a constant $C_6$ such that, for $u\geq1$, $R=\max(\sqrt{mu},u)$ and
$$
D_m/u+(Y_m+\sqrt{mD_m})/R\leq 1/C_6\,,
\tag{P19}
$$
we have
$$
\mathbb P\big\{\mathbb P_s(V_{x_*}>u/2)\geq c_5/2\big\}
\leq
\begin{cases}
C R^{hp}u^{-p} & u\leq m,\\
C u^{-2(1-a)} & u>m\,.
\end{cases}
\tag{P20}
$$
Here $\mathbb P_s$ again holds the top profile fixed.

Fix a small $\delta>0$. Consider a profile with
$$
M^*_{2l}\leq\delta u l/R\qquad\text{for each }l=2^jR,\quad j\geq0\,.
\tag{P21}
$$
We show that the conditional probability in (P20) is less than $c_5/2$. The event $U_{x_*}>u/4$ has conditional probability at most $4D_m/u$. If $U_{x_*}\leq u/4$ and $V_{x_*}>u/2$, then the optimal terminal column $y$ has $|y|>R$ for $\delta<1/4$ by the case $l=R$ in (P21).

Fix an annulus $l<|y|\leq2l$ and one sign of $y$. Let $E$ be the event just considered with this restriction, and put $r=\mathbb P_s(E)$. On $E$ the chosen path has ordinary reward at least $-\delta u l/R$. Choose that path on $E$ and the ordinary maximizer from $x_*$ otherwise. Its conditional expected reward is at least $-2D_m-r\delta u l/R$, since the integral of $U_{x_*}^+$ is at most $D_m$. The absolute displacement of its conditional mean from $\rho m$ is at least $r(l-1)-Y_m$, since the anchor differs from $\rho m$ by at most one. Apply (P7) at this start and height. Since $u/R\leq1$, for a sufficiently small $\delta$ we can absorb the linear term $C r\delta u l/R$ into the left side of
$$
r l\leq C\big(Y_m+\sqrt{mD_m}+D_m+\sqrt{m r\delta u l/R}+r\delta u l/R\big)\,.
$$
Using $C\sqrt{m r\delta u l/R}\leq r l/4+C'\delta m u/R$ and $mu\leq R^2$ gives
$$
r\leq C\{Y_m+\sqrt{mD_m}+D_m+\delta R\}/l\,.
$$
Sum over both signs and the dyadic annuli. Choose $\delta$ sufficiently small in terms of $c_5$ and the constants just obtained, then choose $C_6$ sufficiently large. By (P19) and $R\geq u$, the sum with $4D_m/u$ is less than $c_5/2$.

For $u\leq m$ the probability of a failure in (P21) is at most
$$
C\sum_{j\geq0}(R^h/u)^p 2^{-jp(1-h)}
$$
by (P12) and stationarity. For $u>m$ use (P11) in place of (P12), with $R=u$, to get the other bound of (P20).

**Step 7. Improving the maximal bound, proved.** Let $h_*$ be the infimum of $h\in[\beta/2,1/2)$ for which (P12) holds. By (P11), $h_*\leq a$. If $h_*<1-\beta$, then choose an admissible $h<1-\beta$. By (P17) the separation $b_+-b_-$ is at most $C_\epsilon T^{1/(2-h)+\epsilon}$. This contradicts (P16) since $1/(2-h)<1/(1+\beta)$.

It remains to exclude $h_*\geq1-\beta$. In this case $h_*>\beta/2$. Fix $d$ and an admissible $h$ such that
$$
(2+3\beta)/4<d<1,\qquad dh<h_*\,.
$$
This is possible by the definition of the infimum. Fix $\tau$ with $\max(dh,\beta/2)<\tau<h_*$. In particular
$$
\frac{(1+\beta)^2-2d}{1+2\beta}<\beta/2<\tau\,.
\tag{P22}
$$
We will prove (P12) with $\tau$ in place of $h$.

For integers $L$ large and $L^\tau\leq u\leq L^{11/10}$ apply Steps 4 to 6 with
$$
T=\lfloor L^{2d}/u\rfloor,\qquad m\in[T,2T]
$$
as chosen in Step 4. This tends to infinity uniformly since $d>19/20$. Since $\tau>dh$,
$$
\frac{(2d-\tau)h}{2-h}<\tau,\qquad \frac{2d-\tau}{2-h}<d\,.
$$
Hence for fixed sufficiently small $\epsilon>0$, the bound on $D_m$ in (P13) and the error in (P18) are $o(u)$, and the bounds on $Y_m+\sqrt{mD_m}$ and $|b_\pm-\rho m|$ are $o(L^d)$. These statements hold uniformly in the displayed range of $u$. In particular $R\geq\sqrt{mu}\geq L^d/2$, so (P19) holds.

On $\{M_L^*\geq u\}$ choose the least $y\in[-L,L]\cap\mathbb Z$ with $-F^*(y)\geq u$. For each integer $x\in[y-b_+,y-b_-]$, the ordinary passage estimate (P18) for displacement $y-x$ gives
$$
\mathbb P_s(V_x\geq 3u/4)\geq c_5
$$
by independence of the slab from the profile. This uses the full interval in (P18), and only a separate probability for each start. Outside the exceptional profiles in (P20) it follows that $\mathbb P_s(V_x-V_{x_*}\geq u/4)\geq c_5/2$ for all these $x$. Each such $x$ lies within $2L$ of $x_*$ for all large $L$ by (P17). There are at least $c T^{1/(1+\beta)}$ such starts by (P16). By additivity and (P4),
$$
\sum_{|x-x_*|\leq2L}\mathbb E(V_x-V_{x_*})^2
=\sum_{|x-x_*|\leq2L}v(x-x_*)\leq C L^{1+\beta}\,.
$$
Taking conditional expectations of the same sum on the indicated profiles and using (P20) proves
$$
\mathbb P(M_L\geq u)
\leq C\left\{
\frac{L^{1+\beta-2d/(1+\beta)}}{u^{2-1/(1+\beta)}}
+\frac{L^{dhp}}{u^p}
+u^{-2(1-a)}
\right\}\,.
\tag{P23}
$$
Indeed when $u\leq m$, $R=\sqrt{mu}\leq\sqrt2 L^d$. When $u>m$ the second case of (P20) applies.

Integrate against $p u^{p-1}$ in this range. The first exponent $2-1/(1+\beta)$ exceeds $p=4/3$ since $\beta>1/2$. The first integral is at most $C L^{\tau p}$ by (P22), which gives $1+\beta-2d/(1+\beta)<\tau(2-1/(1+\beta))$. The second is at most $C L^{dhp}\log L\leq C' L^{\tau p}$. The third is at most $C L^{(11/10)(p-2+2a)}\leq C L^{\tau p}$ since $(11/10)(p-2+2a)=11/48< p\beta/2$. Below $L^\tau$ use the bound one. Above $L^{11/10}$ use $\mathbb E M_L^{20}\leq C L^{20}$ by 01-moments and the triangle inequality over $2L$ increments. The resulting integral is at most $C L^{20+(11/10)(p-20)}\leq C$. This gives (P12) with $\tau<h_*$, a contradiction.

## Proof of Corollary 2

Conditional on (P3). For $q,L\geq1$, the merging argument in [02-variance, proof of Corollary 2](../02-variance/proof.md) gives
$$
v(qL)\geq q\left(v(L)-4AL^\gamma\sum_{j\geq1}2^{-j(1-\gamma)}\right)\,.
$$
By (P2) fix $L$ making the parentheses positive. For $n=qL+r$ with $0<r<L$ use $v(n)\geq v(qL)-2An^\gamma$. This proves a positive lower bound on $v(n)/n$ for large $n$. Each remaining variance is at least $1/12$ by the independent contribution of $\omega_0$.

## What remains

The result does not give an all-length estimate with exponent close to $2/3$. In (P23) the first term and the threshold $\tau=\beta/2$ meet at $\beta=2/3$ as $d$ tends to one, and the strict gain used in Step 7 disappears. The hypothesis (P3) remains open even for the relaxed range $\gamma<2/3$, including the original target $\gamma<1/4$ in [R37, §9](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md). Neither a linear upper bound nor the Brownian functional limit follows.

