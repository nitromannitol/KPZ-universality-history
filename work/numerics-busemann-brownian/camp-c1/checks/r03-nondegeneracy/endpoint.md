# The exponent two thirds for the variance

Let the vertex weights on $\mathbb Z^2$ be independent and uniform on $[0,1]$. Let $L(x,y)$ omit the final vertex in a last-passage path from $x$ to $y$, let $g$ be the shape and set $f(t)=g(t,1-t)$. Fix $0<t<1$ at which $f$ is differentiable and fix $\kappa>0$ such that
$$
 f(t)+f'(t)(v-t)-f(v)\geq\kappa(v-t)^2\qquad(0\leq v\leq1)\,.
\tag{EN1}
$$
Write $\mu=\nabla g(t,1-t)$ and $\rho=t/(1-t)$. Let $B(x,y)$ be the point-to-point limit of $L(x,z)-L(y,z)$ in the direction $(t,1-t)$. For $j\in\mathbb Z$ write $S_j=B(0,je_1)-j\mu_1$ and $v(j)=\mathbb E S_j^2$. For $l\geq1$ put $M_l=\max_{|j|\leq l}(-S_j)$ over integer $j$.

**Theorem 1.** Proved at author level, pending checks. For each $t,\kappa$ as in (EN1),
$$
 \limsup_{n\to\infty} n^{-2/3}v(n)>0\,.
\tag{EN2}
$$
More precisely, if $v(n)\leq C_0 n^{2/3}$ for all integers $n\geq1$ and some $C_0<\infty$, then there are $0<c\leq C<\infty$ depending only on $t,\kappa,C_0$ such that for every integer $n\geq1$,
$$
 v(n)\geq c n^{2/3},\qquad \|M_n\|_{4/3}\leq C n^{1/3}\,.
\tag{EN3}
$$
The proof of the lower bound at every length in (EN3) uses the indicated upper bound. The unconditional conclusion is (EN2).

By [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md), the cocycle exists with all moments. The smallest maximizer $t_*$ of $f(t)+(t-1/2)^2$ is admissible with $\kappa=1$, using [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf) for differentiability. The construction uses [03, Steps 1 and 2](../../results/03-exits/proof.md), [04, Steps 2 through 7](../../results/04-spread/proof.md) and [the tilted estimate (AD4)](../../checks/helper-01/diffusivity.md). These have author status in [the check of 01–04](../../checks/whole-proofs-01-04.md) and [the parallel check](../../checks/helper-01/README.md).

The changes to 04 are to compare two different thresholds in disjoint occurrence, and to fix a radius before varying the height of a slab. The first removes the logarithmic cost on $Z$ in (P9). The second lets the actual exceptional probabilities from (P21) be integrated before estimating their moments. The resulting estimate bounds each selected record of the normalized maxima by a fixed fraction of itself plus a constant.

## Proof of Theorem 1

**Step 1. Slab estimates, proved under the upper bound preceding (EN3).** Assume $v(n)\leq C_0 n^{2/3}$ for every $n\geq1$. Constants $c,C$ may change at each occurrence and depend at most on $t,\kappa,C_0$ unless further dependencies are indicated. For a slab of height $m$ put $k_0=\lfloor\rho m\rfloor$, and for $x\in\mathbb Z$ and integer $k\geq0$ set
$$
\begin{aligned}
 R_x(k)&=L((x,0),(x+k,m-1))+\omega_{(x+k,m-1)}-\mu_1 k-\mu_2m,\\
 U_x&=\max_{k\geq0}R_x(k),\\
 F_x(k)&=B((x+k_0,m),(x+k,m))-\mu_1(k-k_0),\\
 H_x&=B((x,0),(x+k_0,m))-\mu_1 k_0-\mu_2 m
     =\max_{k\geq0}\{R_x(k)-F_x(k)\}\,.
\end{aligned}
$$
Write $J_x,K_x$ for the two maximizing displacements and drop $x$ when $x=0$. Let
$$
 Z=\mathbb E|F(K)|,\quad D=1+Z+\mathbb E|U|,\quad
 Y=1+\mathbb E|K-\rho m|+\mathbb E|J-\rho m|,\quad W=\sqrt{mD}\,.
$$
A subscript $m$ on $Y,D,W$ specifies the slab height.

The top profile is independent of the slab. The equalities for $H_x$, the tails and the following inequalities are from [03, (E4)–(E8)](../../results/03-exits/proof.md), as restated in [04, (P5)–(P8)](../../results/04-spread/proof.md). Every nonnegative integer rule $Q$ of finite mean using the slab and independent additional randomness satisfies
$$
 \mathbb E R(Q)\leq -c\frac{(\mathbb E Q-\rho m)^2}{\mathbb E Q+m}\,.
\tag{EN4}
$$
This applies for almost every fixed profile with expectation over the slab. Also
$$
 |\mathbb E U|\leq Z,\quad \mathbb E|U-H|\leq 2Z,\quad
 0\leq\mathbb E[U-R(K)]\leq Z,\quad \mathbb E|R(K)|\leq D\,.
\tag{EN5}
$$

We first prove the bound
$$
 D\leq C(1+Z+Y^{1/3})\,.
\tag{EN6}
$$
For integer $d\geq1$ and arbitrary real $s,b$, uniqueness of the ordinary maximizing paths implies that they are disjoint if their final columns differ. Two disjoint paths of scores strictly above $s,b$ give disjoint witnesses for the two increasing events. The fair-bit proof of [04, (P10)](../../results/04-spread/proof.md) applies to two different thresholds. The probability of a shared final column is at most $2Y/d$ by Markov's inequality. Consequently
$$
 \mathbb P(U>s,U_d>b)\leq \mathbb P(U>s)\mathbb P(U>b)+2Y/d\,.
$$
Let $q$ be a median of $U$. The law of $U$ is continuous because $\omega_0$ enters additively and independently. For $x>0$ the two events $\{U>q+x,U_d\leq q\}$ and $\{U\leq q-x,U_d>q\}$ together have probability at least $\tfrac12\mathbb P(|U-q|>x)-4Y/d$. On either event $|U-U_d|\geq x$. Since $H-H_d$ is a difference of centered row sums of length $d$,
$$
 \mathbb P(|U-q|>x)
 \leq C\{\mathbb P(|U-H|\geq x/3)+d^{2/3}x^{-2}+Y/d\}\,.
$$
For $x\geq Y^{1/3}$ take $d=\lceil (Yx^2)^{3/5}\rceil$. The last two terms are at most $C Y^{2/5}x^{-6/5}$, with integral at most $C Y^{1/3}$ in this range. Use the bound one below $Y^{1/3}$, (EN5) and $\mathbb E|U|\leq |\mathbb E U|+2\mathbb E|U-q|$ to get (EN6).

**Step 2. A bound for the mean displacement, proved under the same hypothesis.** Put $p=4/3$, $a_0=7/16$ and $\eta=1/8$. The dyadic bound [03, proof of (E13)](../../results/03-exits/proof.md) yields
$$
 \left\|\max_{|j|\leq l}|S_j|\right\|_2\leq C l^{a_0}\qquad(l\geq1)\,,
\tag{EN7}
$$
since $a_0>1/(3-2/3)=3/7$. For the negative side a terminal interval is the full interval minus a prefix. In particular $Z\leq C m^{2a_0}$ by (EN7) out to radius $C m^2$ and then Cauchy–Schwarz on the dyadic annuli with the tail [03, (E7)](../../results/03-exits/proof.md). Above that radius the stretched exponential in $(l/m)^{1/6}\geq c l^{1/12}$ absorbs all powers of $l$. Since $Y\leq C m^2$ by the same tails, (EN6) gives $D=o(m)$.

For large $m$ we have
$$
 Y\leq C W\,.
\tag{EN8}
$$
Here is the argument of [the tilted comparison, (AD4)](../../checks/helper-01/diffusivity.md). For $\lambda>0$ small, the two maxima
$$
 A_\pm=\sup_k\{R(k)\pm\lambda(k-\rho m)\}
$$
have finite moments and integrable maximizing columns by the far exponential tail in [04, (P5)](../../results/04-spread/proof.md). Apply (EN4) to those two rules to get $\mathbb E A_\pm\leq C m\lambda^2$. Indeed for $\mathbb E Q\leq 2(\rho+1)m$ complete the square and above this range use the linear lower bound on the cost. Also $A_++A_-\geq2U$, whence $\mathbb E|A_++A_-|\leq C(m\lambda^2+D)$ and $|\mathbb E A_\pm|\leq C(m\lambda^2+D)$. Both variables are increasing in the independent slab weights. Harris's inequality on $A_-$ and $\operatorname{sgn}(A_+-\mathbb E A_+)$ bounds $\mathbb E|A_+-\mathbb E A_+|$ by $\mathbb E|A_++A_--\mathbb E(A_++A_-)|$. This also holds with signs exchanged. For each $Q\in\{J,K\}$ we have $\lambda|Q-\rho m|\leq\max(A_+,A_-)-R(Q)$. Use $\lambda=\sqrt{D/m}$, small for large $m$, together with (EN5).

**Step 3. Dependence on a bound for maxima, proved under the same hypothesis.** Let $L\geq1$ be an integer and $A\geq1$ such that
$$
 \|M_l\|_p\leq A l^{1/3}\max(1,(l/L)^\eta)\qquad(l\geq1)\,.
\tag{EN9}
$$
For now this can have a large constant depending on $L$. It follows from (EN7) for some finite $A$, since $a_0<1/3+\eta$. We prove, uniformly in $A,L$ for all sufficiently large $m$,
$$
 D\leq C A W^{1/3}\max(1,(W/L)^\eta)\,.
\tag{EN10}
$$

For completeness, write $\mathbb P_s$ and $\mathbb E_s$ for probability and expectation over the slab with the top profile fixed. Let $q_l=\mathbb P_s(|K-\rho m|\geq l)$ and $z=\mathbb E_s[U-R(K)]$. We have $z\geq0$ and $\mathbb E z\leq Z$. As in [04, Step 3, (P15)](../../results/04-spread/proof.md), use $K$ on one specified tail and $J$ otherwise. The mean reward conditional on the profile is at least $-D-z$. For the right tail the mean displacement minus $\rho m$ is at least $l\mathbb P_s(K-\rho m\geq l)-Y$, and the opposite tail gives the corresponding estimate on the other side. Inverting (EN4) gives
$$
 l q_l\leq C(Y+\sqrt{m(D+z)}+D+z)\,.
$$
For $l\leq C_1m$ the final $D+z$ may be dropped at cost of a constant depending on $C_1$. Indeed it is at most the square root if $D+z\leq m$, and otherwise $l q_l\leq C_1 m$. Thus $\|q_l\|_2\leq C W/l$ by (EN8), giving $\|q_l\|_4\leq C (W/l)^{1/2}$. For $l\geq C_1 m$ with $C_1$ sufficiently large, $\mathbb P(|K-\rho m|\geq l)\leq C D/l$ by (P5) of 04 and (EN5).

Since $\mathbb E F(K)\leq0$, we have $Z\leq2\mathbb E(-F(K))^+$. For distances up to $W$ use the one-sided maximum around $k_0$ of radius $W+1$. For each annulus $l<|K-\rho m|\leq2l$ with $l=2^jW$, $j\geq0$, and $l\leq C_1m$, use the maximum to radius $2l+1$ against $q_l$. By (EN9) and Hölder's inequality the cost is at most
$$
 C A l^{1/3}\max(1,(l/L)^\eta) (W/l)^{1/2}\,.
$$
These terms sum to at most $C A W^{1/3}\max(1,(W/L)^\eta)$ since $1/3+\eta<1/2$. For $l>C_1m$ use (EN7) and Cauchy–Schwarz for total cost $C m^{a_0-1/2}\sqrt D$. In (EN6) this last term can be absorbed by $D/2$ since $a_0<1/2$ and $D\geq1$. This and (EN8) prove (EN10).

**Step 4. A record and the two lengths, proved under the same hypothesis.** Suppose to the contrary that $a_l=\|M_l\|_p/l^{1/3}$ for integers $l\geq1$ is unbounded. Choose record integers $n$ with $a_n\to\infty$ and $a_n\geq a_l$ for $l\leq n$. Let $L\geq n$ maximize $a_l/l^\eta$ over $l\geq n$. Such an integer exists by (EN7) and $a_0<1/3+\eta$. Then (EN9) holds with $A=a_L\to\infty$ on this sequence. For $l\leq n$ use $a_l\leq a_n\leq a_L$, and for $l\geq n$ use the maximizing property. Real radii follow by rounding down.

Let $0<a<1/8$ be a small fixed constant and put $R=aL$. For a large fixed constant $K_0$ independent of $a$, to be chosen first, consider
$$
 u_0=K_0 A R^{1/3},\qquad u_0\leq u\leq R/2,\qquad T=\lfloor R^2/u\rfloor\,.
\tag{EN11}
$$
Since $A\leq C L^{a_0-1/3}$, one has $u_0=o(R)$ at fixed $a$. At every integer $m\in[T,2T]$, one has $R^2/2\leq mu\leq 2R^2$ for large $L$. From (EN10),
$$
 (W_m/R)^{5/3}\leq (2C/K_0)\max(1,(W_m/R)^\eta)\,.
$$
Thus for large $K_0$ one has $W_m/R\leq(2C/K_0)^{3/5}$ and $D_m/u\leq 2(W_m/R)^2$. By (EN8),
$$
 (Y_m+W_m)/R + D_m/u\leq C K_0^{-3/5}\,.
\tag{EN12}
$$

At some integer $m\in[T,2T]$ there are nonnegative integers $b_-<b_+$ with
$$
 b_+-b_-\geq c T^{3/5},\qquad
 \mathbb P(\mathcal K_m\leq b_-)\geq1/16,\qquad
 \mathbb P(\mathcal K_m\geq b_+)\geq1/16\,.
\tag{EN13}
$$
Here $\mathcal K_m$ denotes the displacement from zero at height $m$. This is the argument of [04, Step 4, (P16)](../../results/04-spread/proof.md). It uses the derivative test [02, (V10)](../../results/02-variance/proof.md) and an expected path length at most $C T$ to entrance at row $2T+1$, supplied by (EN8) and $D=o(m)$. In detail, if all first entrances for the tested rows are within $N$ of their respective medians with probability at least $7/8$ separately, the ramp test there gives $v(N)\geq c T/N$, with $c$ independent of $N,T$. Taking $N=\lfloor c' T^{3/5}\rfloor$ for small $c'$ contradicts $v(N)\leq C_0 N^{2/3}$. The median and the threshold of the larger tail then give (EN13).

**Step 5. Passage to an interval of columns, proved under the same hypothesis.** At the height $m$ of (EN13), for $K_0$ sufficiently large, every integer $b_-\leq y\leq b_+$ satisfies
$$
 \mathbb P(R_0(y)\geq -u/4)\geq c_1
\tag{EN14}
$$
for a fixed $c_1>0$ independent of $K_0,a$. We give the quantitative use of [the crossing in 04, Step 5 and its figure](../../results/04-spread/proof.md).

Take $w=C_2 W_m$ and $d_0=C_2 D_m$ for a large fixed $C_2$. By (EN5), (EN8), (EN13) and Markov's inequality, each of
$$
 \mathcal I_-=[0,b_-]\cap[\rho m-w,\rho m+w],\qquad
 \mathcal I_+=[b_+,\infty)\cap[\rho m-w,\rho m+w]
$$
contains some integer $k$ with $R_0(k)\geq-d_0$ with probability at least $1/32$. In particular $|b_\pm-\rho m|\leq w$. A half turn of the slab and path reversal gives the same probability for $R_{y-l}(l)\geq-d_0$ at some $l\in\mathcal I_-$. This event and the one for $k\in\mathcal I_+$ are increasing in the independent slab weights, so both hold with probability at least $1/1024$. Choose the least witnesses $k,l$. Exchanging the tails of the crossing paths gives
$$
 R_0(y)+R_{y-l}(k-y+l)\geq-2d_0\,.
$$
By domination, $R_{y-l}(k-y+l)\leq H+F_0(k)-S_{y-l}$. The positive part of this upper bound integrated over the joint event is at most
$$
 C\{D_m+(w+1)^{1/3}+A(2w+1)^{1/3}\}
 \leq C'\{D_m+A W_m^{1/3}\}\,.
$$
Indeed $\mathbb E|H|\leq2D_m$ by (EN5), $k$ is selected using only the slab, and $0\leq y-l\leq2w$. Apply (EN9) to the bottom maximum, using $2w+1\leq L$ from (EN12) for sufficiently large $K_0$. Since $A W_m^{1/3}/u\leq K_0^{-1}(W_m/R)^{1/3}$, Markov's inequality proves (EN14) with $c_1=1/2048$ for large $K_0$.

**Step 6. Exceptional profiles at a fixed radius, proved under the same hypothesis.** Set
$$
 F^*(y)=B((0,m),(y,m))-\mu_1 y,\quad M^*_l=\max_{|y|\leq l}(-F^*(y)),\quad
 V_x=B((x,0),(0,m))+\mu_1 x-\mu_2 m\,.
$$
Then $V_x=\max_{k\geq0}(R_x(k)-F^*(x+k))$. Put $x_*=-k_0$. We show that for a small fixed $\delta>0$ outside the event
$$
 \mathcal E_u=\bigcup_{j\geq0}\{M^*_{2^{j+1}R}>\delta 2^j u\}
\tag{EN15}
$$
one has $\mathbb P_s(V_{x_*}>u/2)<c_1/2$. This argument follows [04, Step 6](../../results/04-spread/proof.md), now with $R$ fixed for all $u$ in (EN11).

The event $U_{x_*}>u/4$ has conditional probability at most $4D_m/u$. On its complement, if $V_{x_*}>u/2$ and (EN15) fails, then the chosen terminal column $y$ has $|y|>R$ for $\delta<1/4$. Restrict this event to $l<|y|\leq2l$ for $l=2^j R$ and one specified sign. Let $r$ be its conditional probability. Choose this exit there and the ordinary maximizer elsewhere. This rule has conditional mean displacement differing from $\rho m$ by at least $r(l-1)-Y_m$ in absolute value. Its conditional expected reward is at least $-2D_m-r\delta u l/R$, since the reward on the event is at least $-\delta u l/R$ outside (EN15). Inverting (EN4) yields
$$
 rl\leq C\{Y_m+W_m+D_m+\sqrt{m r\delta u l/R}+r\delta u l/R\}\,.
$$
Absorb the last term by choosing $\delta$ small, using $u/R\leq1$. The square root with its coefficient is at most $rl/4+C'\delta m u/R\leq rl/4+2C'\delta R$. Dividing by $l$ and summing both signs and the geometric series over $j$ bounds the conditional probability by
$$
 4D_m/u+C\{(Y_m+W_m+D_m)/R+\delta\}\,.
$$
Choose $\delta$ small in terms of $c_1$ and the displayed constants, then $K_0$ large by (EN12). Both choices are independent of $a$.

**Step 7. Integrating the exceptional probabilities, proved under the same hypothesis.** If $M^*_L\geq u$, fix the least integer $y\in[-L,L]$ with $-F^*(y)\geq u$. For every integer $x\in[y-b_+,y-b_-]$ one has $\mathbb P_s(V_x\geq3u/4)\geq c_1$ by (EN14). The starts are within $2L$ of $x_*$ by (EN12) and Step 5. Outside (EN15) each such start therefore gives $\mathbb P_s(V_x-V_{x_*}\geq u/4)\geq c_1/2$. There are at least $c T^{3/5}$ starts. Integrating the sum of squares and using
$$
 \sum_{|x-x_*|\leq2L}\mathbb E[(V_x-V_{x_*})^2]
 =\sum_{|x-x_*|\leq2L} v(x-x_*)\leq C L^{5/3}
$$
gives for $u$ in (EN11)
$$
 \mathbb P(M_L\geq u)\leq C L^{5/3}R^{-6/5}u^{-7/5}
 +\sum_{j\geq0}\mathbb P(M_{2^{j+1}R}>\delta 2^j u)\,.
\tag{EN16}
$$
Here $m$ can be chosen separately for each $u$. The laws of the maxima on the right do not depend on $m$ by stationarity. In particular their radii are the same throughout the integration.

Integrate (EN16) against $p u^{p-1}$ from $u_0$ to $R/2$. Since $p=4/3<7/5$ and $u_0\geq R^{1/3}$, the first term has integral at most
$$
 C L^{5/3} R^{-6/5} R^{(p-7/5)/3}
 \leq C(a) L^{p/3}\,.
$$
The second term has integral at most
$$
 \delta^{-p}\sum_{j\geq0} 2^{-jp}\|M_{2^{j+1}R}\|_p^p
 \leq C A^p R^{p/3}\sum_{j\geq0} 2^{-jp(1-1/3-\eta)}
 \leq C' A^p R^{p/3}\,,
$$
by (EN9), with constants independent of $a$. Below $u_0$ the cost is at most $K_0^p A^p R^{p/3}$. Above $R/2$ use (EN7), at cost $C(a)L^{7/8+p-2}=C(a)L^{5/24}$. Combining the bounds and dividing by $L^{p/3}$ gives
$$
 A^p\leq C(a)+C' a^{p/3} A^p\,.
$$
Choose $a>0$ sufficiently small that $C'a^{p/3}<1/2$. This contradicts $A\to\infty$. Hence $\|M_l\|_p\leq C l^{1/3}$ for all $l\geq1$.

**Step 8. Testing any fixed length, proved under the same hypothesis.** Now (EN9) holds for a fixed finite $A$ and every $L$. Letting $L\to\infty$ in (EN10) gives $D_m\leq C W_m^{1/3}$, hence $Y_m\leq C m^{3/5}$ by (EN8). For any large integer $N$ set $T=\lfloor c_2 N^{5/3}\rfloor$ with $c_2>0$ sufficiently small. For each $m\in[T,2T]$ an integer median of $\mathcal K_m$ is within $2Y_m$ of $\rho m$. By Markov's inequality each row thus has probability at least $7/8$ of entrance at distance less than $N$ from its median. The ramp test of Step 4 gives $v(N)\geq c T/N\geq c'N^{2/3}$. At the remaining lengths the independent contribution of $\omega_0$ gives variance at least $1/12$. This proves (EN3). Failure of (EN2) would imply a global finite upper bound by $C_0 n^{2/3}$, contradicting (EN3).
