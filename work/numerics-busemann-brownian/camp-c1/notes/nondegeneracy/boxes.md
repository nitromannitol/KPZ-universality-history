# Exponential tails at every height

Take independent uniform weights on $[0,1]$ on $\mathbb Z^2$, let $L$ omit the final vertex, write $g$ for the shape and $f(t)=g(t,1-t)$. Fix $t\in(0,1)$ with $f$ differentiable there and some $\kappa>0$ satisfying
$$
 f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2
 \qquad (0\leq u\leq1).
\tag{AB1}
$$
This includes the smallest maximizer $t_*$ of $f(u)+(u-1/2)^2$ by [01, Corollary 2](../../results/01-moments/proof.md), using [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf). Put $\mu=\nabla g(t,1-t)$ and $\rho=t/(1-t)$.

For a nonempty finite up-right path $P$ from $(x,r)$ to $(y,s-1)$ set
$$
 R(P)=\sum_{z\in P}\omega_z-\mu_1(y-x)-\mu_2(s-r).
$$
For integers $m\geq1$, $x\leq y$ write $R_x^m(y)$ for the maximum of $R(P)$ from $(x,0)$ to $(y,m-1)$. The centering thus charges the final vertical step to first entrance on row $m$. Write
$$
 U_x^m=\max_{y\geq x}R_x^m(y),\quad a_m(j)=-\mathbb E R_0^m(j),\quad
 j_m=\min\arg\min_{j\geq0} a_m(j),\quad D_m=\mathbb E|U_0^m|.
$$
Put
$$
 A_m=D_m+a_m(j_m),\qquad C_m=\max_{1\leq l\leq m} A_l,\qquad
 w_m=|\{j\geq0:a_m(j)\leq 2C_m\}|.
\tag{AB2}
$$
All constants below depend at most on the direction, the law and $\kappa$ unless stated otherwise.

**Theorem 1.** Proved at author level, pending checks. For every integer $m\geq1$, set $A=C_m$, $w=w_m$, $v=j_m/m$ and $u(x,r)=x-vr$. For $D\geq1$, $b\in\mathbb R$ let
$$
 \mathcal T(b,D)=\{(x,r)\in\mathbb Z^2:0\leq r<2m,\ |u(x,r)-b|\leq D w\}.
$$
There are $c,C>0$ such that for every $z\geq0$
$$
 \mathbb P\{\sup_{P\subseteq\mathcal T(b,D)}R(P)>z\sqrt D A\}
 \leq C e^{-c z}.
\tag{AB3}
$$
For paths in rows $[0,2m)$ starting at any vertex with $|u-b|\leq w$,
$$
 \mathbb P\left\{\sup_P\left(\frac{R(P)}A+
           c\max_{y\in P}\frac{|u(y)-b|}w\right)>z\right\}
 \leq C e^{-c z}.
\tag{AB4}
$$
In particular, for every $1\leq h\leq2m$,
$$
 \mathbb P\{|U_0^h|>z A\}\leq C e^{-c z}.
\tag{AB5}
$$

The proof uses the [two connections and path decomposition, Steps 2–5 of (BX2)–(BX3)](../sign/boxes.md), including the [stopping argument, (ST1)](../sign/stopping.md) and the [mean cost estimates, (IN2)–(IN4)](../sign/intrinsic.md). The new observation is that when the cost scale is the largest through the tested height, one can obtain all the connections in (BX6) by averaging over a finite cyclic group. Neither the dyadic restriction nor (BX1) is needed for this version. The cited arguments use (AB1) only through the supporting plane bounds and the stated stationary moment and shape inputs. These hold at every direction in (AB1) by the proofs of [01, Theorem 1](../../results/01-moments/proof.md) and [04, (P5)–(P6)](../../results/04-spread/proof.md).

## Proof

**Step 1. Costs and displacements, proved.** Put $j_0=0$, assigning displacement and cost zero at height zero. By the mean cost estimates, $a_m$ is convex on the nonnegative integers, $A\geq1/4$, $w\geq c A$ and $0\leq v\leq C$. In particular for $R\geq1$,
$$
 a_m(y)\leq R A\quad\Longrightarrow\quad |y-j_m|\leq C R w .
\tag{AB6}
$$
For this, outside the interval of cost at most $2A$ continue the secant from $j_m$ to the first column outside on that side. This uses $a_m(j_m)\leq A$. Concatenation gives $a_{l+h}(i+j)\leq a_l(i)+a_h(j)$ for nonnegative displacements. The positive part of the ordinary reward for a prescribed displacement at any height $1\leq l\leq m$ has mean at most $D_l\leq A$.

For $0\leq r,s,r+s\leq m$, both $j_r+j_s+j_{m-r-s}$ and $j_{r+s}+j_{m-r-s}$ have cost at most $3A$ at height $m$. Thus
$$
 |j_r+j_s-j_{r+s}|\leq Cw .
$$
When $r,s\in[0,m]$ and $r+s>m$, use this inequality on $m-s,r+s-m$ and also on $m-s,s$. We obtain
$$
 |j_r+j_s-j_{r+s-m}-j_m|\leq Cw .
$$
Consequently $F(r)=j_r-rv$ on the residues $0,\ldots,m-1$ satisfies
$$
 |F(r)+F(s)-F(r+s\bmod m)|\leq C w .
$$
For fixed $r$, average in $s$. This proves $|j_r-rv|\leq C w$ for every $0\leq r\leq m$, including $m$ by definition.

For $0\leq r\leq m$ take $k_r=j_r$ and for $m<r\leq 2m$ take $k_r=j_m+j_{r-m}$. For all $0\leq r\leq 2m$ we have
$$
 |k_r-rv|\leq C w,\qquad a_r(k_r)\leq2A .
\tag{AB7}
$$
For positive $r$ the expected negative part at this displacement is at most $4A$, by concatenating the one or two prescribed pieces. The same construction gives $D_h\leq 4A$ for $1\leq h\leq 2m$ by concatenating ordinary maxima and using $D_h\leq2\mathbb E(U_0^h)^-$ from (P6).

**Step 2. The two connections, proved.** Let $a$ be the left endpoint of the interval in (AB2) of width $w$, and put $d_0=a+w/2$. Each integer in $[a,a+w]$ has cost at most $2A+\mu_1\leq C A$, by appending one step if needed. Its ordinary reward has negative part of expectation at most $C A$ by the positive part bound. Choose a fixed $C_1$ larger than $10(1+\sup v)$, and then an integer $K$ sufficiently large in terms of $C_1$ and (AB7), with $2K+2$ a power of two.

For any real $\alpha$ put $x_0(\alpha)=\lfloor\alpha-Kd_0\rfloor$. Then every $(x,r)$ with $0\leq r<2m$ and $|u(x,r)-\alpha|\leq C_1 w$ can be reached from $(x_0(\alpha),-Km)$ by first entrance on row $r$ with expected negative part of the centered reward at most $C A$. Indeed $x-x_0(\alpha)-k_r$ lies in $[K a,K(a+w)]$, so take $K$ prescribed displacements from the preceding paragraph, then use $k_r$. A similar connection from $(y,s)$ immediately above a last vertex $(y,s-1)$ with $|u(y,s-1)-\beta|\leq C_1 w$, $1\leq s\leq2m$, goes to $(y_0(\beta),(K+2)m)$ at the same bound. Here $y_0(\beta)=\lfloor\beta+2m v+K d_0\rfloor$ and one uses $k_{2m-s}$ and then $K$ prescribed displacements. The unit rounding errors are absorbed since $w\geq1$.

Put $M=(2K+2)m$, $A'=C_2 A$ for a sufficiently large fixed $C_2$ and $w'=|\{j:a_M(j)\leq 2A'\}|$. We have
$$
 D_M+a_M(j_M)\leq A',\qquad w\leq w'\leq Cw,\qquad
 |j_M-(2K+2)j_m|\leq C w .
\tag{AB8}
$$
The first bound and $w'\geq w$ follow by concatenation of $2K+2$ pieces as in Step 1, varying the displacement in one piece for the width. The upper bound on $w'$ is [the doubling estimate (IN4)](../sign/intrinsic.md) iterated a fixed number of times, taking parameters $2\cdot2^l A$ at height $2^l m$ for the intermediate heights. The last bound follows since $(2K+2)j_m$ belongs to the interval defining $w'$.

**Step 3. Application of the exponential estimates, proved.** We verify the inputs to [Steps 2–5 of the exponential estimates](../sign/boxes.md). The only conclusions used there from their Step 1 are the two connections with uniform mean cost for negative parts and (BX7), supplied here by Step 2 and (AB8). In particular the stopping bound (ST1) applies at $M,A'$ above to any interval of at most $C D w$ starts. It has no dyadic or growth condition. The displacement estimate (IN3) applies at the same $M,A'$ since the chosen parameter bounds $D_M+a_M(j_M)$.

In detail, (BX8) for the largest score $Z$ of a path in $\mathcal T(b,D)$ uses only splitting and disjoint occurrence. For an upper quantile, the latest start and earliest end selected in their Steps 2 and 3 use only rows weakly above the starting row and weakly below the ending row respectively. The two bounds on the negative parts in Step 2 here therefore apply to their chosen connections. The intersection and exchange in (BX8) and the paragraphs that follow it give a fixed lower probability of an ordinary reward of order that quantile minus $O(A)$ among $O(D w)$ starts at height $M$. Applying (ST1) gives an upper quantile at $O(\sqrt D A)$. Iteration of (BX8) proves (AB3).

For the crossing estimate (BX9) both connections can have fixed outer endpoints by Step 2 here since the required endpoint bands have radius at most $C_1 w$. The displacements of the concatenated paths differ from $j_M$ by at least $D w/2$ for large $D$ by (AB8) and $|d_0-j_m|\leq w$. Thus (IN3) gives precisely the vanishing probability used in (BX9). With (AB3), the same Cauchy–Schwarz bound yields (BX10) for a fixed sufficiently large $D$ uniformly over $m$. The decomposition into disjoint traversals and summation over signs in their Step 5 now give (AB4), including the interval of initial vertices of radius $w$ by the wider endpoint bands. No parameter in these steps depends on any ratio between the cost scale and the earlier costs.

The positive tail in (AB5) follows from (AB4). For the negative tail one can test the one or two prescribed pieces at minimizing displacements in (AB7), or use the argument of [Step 11 of the mean cost estimates](../sign/intrinsic.md) since $D_h\leq4A$ by Step 1. In the latter argument the distribution function is log-concave by approximation with finite maxima. Its values at $\pm16A$ lie in $[0,1/4]$ and $[3/4,1]$ respectively by the bound on the first absolute moment. Extrapolating the logarithm to the left gives (AB5).
