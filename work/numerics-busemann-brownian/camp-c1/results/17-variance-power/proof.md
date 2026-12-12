# A fixed power above two thirds at every length

Take independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$. Let the last-passage time omit the final vertex, let $g$ be the shape and write $f(t)=g(t,1-t)$. Fix an interior $t$ with $f$ differentiable at $t$ and
$$
 f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2\qquad(0\leq u\leq1)
\tag{PA1}
$$
for some $\kappa>0$. Let $B$ be the point-to-point Busemann limit in direction $(t,1-t)$, $\mu=\nabla g(t,1-t)$, $\rho=t/(1-t)$, $S_n=B(0,ne_1)-\mu_1 n$ for integers $n$, and $v(n)=\mathbb E S_n^2$.

**Theorem 1.** Proved, author claim. For every such direction there are $c,\eta>0$ depending on the direction and $\kappa$ with
$$
 v(n)\geq c n^{2/3+\eta}\qquad(n\geq1).
\tag{PA2}
$$
This includes the smallest maximizer $t_*$ of $f(u)+(u-1/2)^2$, with $\kappa=1$, by [01, Corollary 2](../../results/01-moments/proof.md), using [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of version 1](../../sources/2611.33433v1.pdf).

The proof uses [15, (AT3)–(AT28)](../15-all-lengths/proof.md). We first improve (AT29) there by a fixed power using [a terminal score with an additional mark, (OT1)](ordinary.md). This uses the [rare event test, (ET2)](tests.md), based on [a negative mean at many heights, (SE2)](separation.md), [the tube estimates (BX3) and Corollary 2](boxes.md) and [the stopping argument (ST1)](stopping.md). These five arguments are part of the proof.

The new mark depends on rows strictly above the site. Under product measure it is rare. On a path of nearly maximal reward, short delayed segments detect that the environment ahead is favorable. Tests on a fixed fraction of dyadic scales then make this mark frequent along that path. Testing the ordinary maximum against the centered sum of marked weights saves a power in the lower bound for the product of the squared reward scale and the width. This makes the choice of scales in 15 possible even at an exponent above two thirds.

## Proof

**Step 1. A bound at the right endpoint of the scale interval, proved.** Write $A_m,w_m$ for the ordinary cost and width of [15, Step 1](../15-all-lengths/proof.md). Take $\gamma\in(0,1/10]$ from (OT2), put $\chi=(1+2\gamma)/5$, and fix
$$
 2/3<\beta<4\chi/(1+\chi).
\tag{PA3}
$$
Suppose on an unbounded sequence $N$ we have $v(N)\le N^\beta$. Use the subsequential limits of the logarithms to base $N$ of $A_m,w_m/A_m,w_m$ for dyadic $m=N^{s+o(1)}$ in [15, Step 3, (AT10)](../15-all-lengths/proof.md), denoted by $a(s),b(s),x(s)$. The construction up to (AT10) uses only the ordinary estimates. By (OT2) and $D_m\le A_m$ we have in addition
$$
 a(s)\ge\chi s,\qquad x(s)+2a(s)\ge(1+\gamma)s .
\tag{PA4}
$$
Since $1+\gamma=(1+5\chi)/2$, (PA3) gives both
$$
 \frac{\chi(2-\beta)}{1-\chi}>\beta/2,\qquad
 \frac{(1+\gamma)(2-\beta)}{1-\chi}>1+\beta .
$$
Choose $d_*\in(0,2-\beta)$ so close to $2-\beta$ that these inequalities still hold with $d_*$ in the numerators in place of $2-\beta$. The nondecreasing continuous function $d(s)=s-a(s)$ is between $s/2$ and $(1-\chi)s$. Thus the first $s_R$ at which $d(s_R)=d_*$ satisfies $s_R\ge d_* /(1-\chi)$. We obtain
$$
 a(s_R)>\beta/2,\qquad x(s_R)+2a(s_R)>1+\beta,\qquad
 b(s)\le d_*/2<1-\beta/2\quad(0\le s\le s_R).
\tag{PA5}
$$

**Step 2. The comparison at a single bad length, proved under the contrary assumption.** We explain the scope of [15, Steps 4–10](../15-all-lengths/proof.md) needed here. Step 4 begins with a last $s_L<s_R$ such that $a(s_L)=\beta/2$. The maximization with two linear penalties uses $d(s_C)<d(s_R)$ for $s_C<s_R$ chosen with $a(s_C)>a(s_L)$, valid by the first hitting property. It gives (AT11) at an exponent $s$ with $a(s)>\beta/2$. If $x(s)+2a(s)\le1+\beta$, then $x(s)<1$. At the first subsequent $x=1$, if reached before $s_R$, the strict reverse inequality holds since $a>\beta/2$. At $s_R$ it holds by (PA5). This replaces the use there of $s_R>1+\beta$. The same choice of two later exponents with increasing $b$ and $x<1$, or the second maximization on a region with $x+2a>1+\beta$, therefore gives the two alternatives of that step.

Steps 5–7 are independent of the upper exponent on $v(N)$. In the first alternative of Step 8 write $a,b,x$ for the values at the selected exponent. The upper exponents for the square root in (AT20) are $x-1+\beta/2+O(\epsilon)$ for $x\ge1$ and $(1+\beta-x)/2+O(\epsilon)$ for $x<1$, where $\epsilon$ is the small exponent for choosing a rank. Both are strictly below $a$ for small enough $\epsilon$, by $b<1-\beta/2$ or $x+2a>1+\beta$, respectively. The period argument only needs this strict margin, with multiples controlled by $\sqrt{v(kN)}\le k\sqrt{v(N)}$. In the second alternative, the terms involving $v(N)$ in (AT24), in the rank comparison before (AT27), and in Step 10 have the strict margin $\sqrt{v(N)}/A_m\le N^{\beta/2-a+o(1)}$ with $a>\beta/2$. The other inputs (AT11) and (AT23) are unchanged. Thus in either case (AT17) and the last-row estimate for (AT19) follow, contradicting [15, Step 7](../15-all-lengths/proof.md).

Consequently $v(N)>N^\beta$ for all sufficiently large $N$. The independent initial weight gives the lower bound $1/12$ at all positive lengths. This proves (PA2) for any $\eta>0$ with $2/3+\eta<4\chi/(1+\chi)$.

## A consequence for the covariance problem

**Corollary 2.** Conditional on an equal-length comparison. Let $\beta$ satisfy (PA3). If some $A\ge0$ and $0\le\alpha<\beta$ satisfy
$$
 v(2n)\ge 2v(n)-A n^\alpha\qquad(n\ge1),
\tag{PA6}
$$
then $\inf_{n\ge1} v(n)/n>0$.

**Proof.** Put $u_n=\sqrt{v(n)}$. The triangle inequality gives $u_{2n+1}\ge u_{2n}-u_1$. Thus (PA6) implies, for $j=0,1$,
$$
 u_{2n+j}\ge \sqrt2\,u_n-(\sqrt A+u_1)n^{\alpha/2}.
$$
On a binary expansion starting at $r$ and appending $k$ digits, the integer after $l$ digits is at most $2^l(r+1)$. Dividing by $2^{k/2}$ after the last digit, the errors sum to at most $C(A,u_1,\alpha)r^{\alpha/2}$ since $\alpha<1$. By Step 2 choose $n_0$ so large that this cost is at most $u_r/2$ for all $r\ge n_0$. Every $n\ge n_0$ has a prefix $r$ in $[n_0,2n_0)$ and $n<2^k(r+1)$, so $v(n)/n\ge v(r)/(4(r+1))$. The finite set of prefixes and shorter lengths have positive variance.

The required [one-sided estimate (B4)](../05-slab/proof.md) is open. Theorem 1 and (PA6) do not give a positive linear lower bound without the comparison hypothesis. Diffusivity convergence and the Brownian functional limit also remain open.
