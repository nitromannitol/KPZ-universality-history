# A single tilted slope on an antidiagonal

Let $B$ be the directional Busemann cocycle for i.i.d. uniform $[0,1]$ vertex weights, with $t$ the smallest maximizer of $g(t,1-t)+(t-1/2)^2$ and direction $(t,1-t)$. Write $H=B(0,e_1)$, $\mu=\mathbb EH$ and $C(m,n)=\operatorname{Cov}(B(-me_1,0),B(0,ne_1))$. Let $L(x,y)$ omit its terminal weight. Set $x_j=(1-j,j)$ for $j\in\mathbb Z$, $U_j=\omega_{x_j}$, and define the **slope** and its potential by
$$
 z_j=B(x_{j+1},x_j)-U_{j+1}+U_j,\qquad
 Z_j=\sum_{i=0}^{j-1}z_i\quad (j\geq0)\,.
$$
Write $r(s)=1/2+s^++(1-|s|)_+^3/6$. For integers $b\geq0$ and $0\leq a\leq b+1$ let
$$
 M_b^a(z)=\max_{a\leq j\leq b+1}\{L(-be_1,x_j)+U_j+Z_j\},\qquad
 F_b^a(z)=\mathbb E_{\mathrm{fresh}} M_b^a(z)\,.
$$
The fresh weights are all weights on levels $x_1+x_2\leq1$, including the $U_j$. In the notation for a generic vertex here the subscripts indicate coordinates. Write $M_b,F_b$ for $a=0$. Constants in the estimates below may depend on the law and direction.

**Theorem 1.** Proved at author level using [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). There are $c,C>0$ and a sequence $0\leq e_b\leq C\exp(-cb^{1/6})$, $b\geq0$, such that for all positive integers $m,n$,
$$
 C(m,n)=\sum_{d=0}^{n-1}\operatorname{Cov}\big(r(z_0),F_{m+d}(z)-F_d(z)\big)
 +\sum_{d=0}^{n-1}(e_{m+d}-e_d)\,.
\tag{DY1}
$$
Here $\mathbb E r(z_0)=\mu$. Both functions in each covariance are nondecreasing in every slope. For $0<\varepsilon<1$, integers $d\geq1$, $1\leq m\leq d$ and $a=\lfloor d^{1-\varepsilon}\rfloor$, the corresponding summand with $F^a$ in place of $F$ differs from the one in (DY1) by at most $C_\varepsilon\exp(-c_\varepsilon d^{\varepsilon/6})$. The second function in this modified covariance depends only on $z_a,\ldots,z_{2d}$.

Give a second profile $z^*$ the law of $z$ multiplied by $r(z_0)/\mu$. For integers $1\leq a\leq D$ define the cost
$$
 \mathcal D_{a,D}(z,z^*)=\max_{a\leq k\leq l\leq D+1}\sum_{i=k}^{l-1}(z_i-z_i^*)\,.
$$

**Corollary 2.** Conditional on the following estimate. Suppose that for some $0<\varepsilon<1$, $\alpha>3/4$ and finite $A$, for each sufficiently large $d$ there is a coupling of the two marginal laws on $[\lfloor d^{1-\varepsilon}\rfloor,2d]$ with
$$
 \mathbb E\mathcal D_{\lfloor d^{1-\varepsilon}\rfloor,2d}(z,z^*)\leq A d^{-\alpha}\,.
\tag{DY2}
$$
Then for every $\max(0,1-\alpha)<\gamma<1/4$ there is $A_\gamma<\infty$ giving $C(m,n)\geq-A_\gamma(m+n)^\gamma$ for all positive integers $m,n$.

The input from 01 includes the point-to-point limit, recovery and the stretched exponential initial run bound (M1), with differentiability from Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of the version 1 preprint as used there. The comparison is the path exchange in [07, Step 1](../../main/results/07-variation/proof.md). The cost and the grouping of lengths adapt the [corner report, (DC4) and Corollary 5](../../main/notes/corner/REPORT.md). The innovation here is that the tilted density depends on a single real slope by an explicit function. The single weighted variable remains fixed for every test window. The signed correction in (DY1) controls the loss from the fresh weights only after averaging, as in [08, Theorem 1](../../main/results/08-sign/proof.md) for the one-row correction. The bounded second sum in (DY1) gives an equivalent all-length estimate for the first sum. This is another formulation of [05, (B4)](../../main/results/05-slab/proof.md).

## Proof of Theorem 1

**Step 1. The fresh weights, proved.** Differences between the potentials $B(x_j,x_0)-U_j$ depend only on levels at least two. Indeed after subtracting the starting weight a finite point-to-point passage value from $x_j$ depends only on those levels. Thus $z$ is independent of all the fresh weights. By recovery,
$$
 H=W+(U_1+z_0-U_0)^+= W-U_0+R,\qquad
 W=\omega_0,\qquad R=\max(U_0,U_1+z_0)\,.
\tag{DY3}
$$
Integrating the triangular density of $U_1-U_0$ gives $\mathbb E[H\mid z]=\mathbb E[R\mid z]=r(z_0)$. In detail, if $s\geq0$, then the excess of $\mathbb E\max(U_0,U_1+s)$ over $1/2+s$ is $\int_s^1 (v-s)(1-v)\,dv$ for $s\leq1$ and zero for $s>1$. Swapping the uniforms gives the formula at $s<0$.

Dominance of passage values by $B$ and recovery to level one give
$$
 M_b(z)=B(-be_1,e_1)+U_0\,.
\tag{DY4}
$$
In fact $B(x_j,e_1)=Z_j+U_j-U_0$. Every maximizing path of $M_b$ is recovering since all edge excesses are nonnegative and sum to zero. All these variables are square integrable by 01. The fourth norm of $M_b^a$ is at most $C(b+1)$ uniformly in $a$, since every path uses $b+1$ weights before the terminal one and $|Z_j|\leq\sum_{i=0}^{b}|z_i|$. The slopes have bounded fourth norms by 01 and additivity.

![The first two exits and the incoming paths](cut.svg)

Two starts on the horizontal axis send paths to level one. A path ending at $x_0$ passes through the origin. A path passing through the origin must end at $x_0$ or $x_1$.

**Step 2. The signed correction, proved.** Define
$$
 e_b=\mathbb E\operatorname{Cov}(H,M_b\mid z)\,.
$$
Fix $z$. The summand $R$ in (DY3) is increasing in $U_0,U_1$, and $M_b$ is increasing in these independent uniforms, so $\operatorname{Cov}(R,M_b\mid z)\geq0$. This follows by conditioning successively on the two coordinates and using the nonnegative covariance of two increasing functions of a scalar. For the other summand $W-U_0$, fix every other fresh weight and write the last-passage maximum as $M_b(w,u)$ when $W=w$, $U_0=u$. A path counted at $x_0$ uses both weights. All other paths use $w$ alone or neither. Consequently $M_b(w,u)\geq M_b(u,w)$ for $w\geq u$. Exchangeability gives
$$
 \mathbb E[(W-U_0)M_b\mid z]
 =\tfrac12\mathbb E[(W-U_0)\{M_b(W,U_0)-M_b(U_0,W)\}\mid z]\geq0\,.
$$

For $b\geq1$, $M_b^2$ is independent of $H$ given $z$ because no admissible path to a terminal index at least two can visit the origin. Also $M_b=M_b^2$ unless a recovering path can end at index at most one. Every such path has at least $b$ horizontal steps on at most two rows and hence a run of length at least $b/2$. By [01, (M1)](../../main/results/01-moments/proof.md) at exponent $1/6$ and a union bound over $O(b+1)$ possible starts, the exceptional probability is at most $C\exp(-c b^{1/6})$. Hölder's inequality and the fourth norms in Step 1 yield
$$
 \|M_b-M_b^2\|_2\leq C\exp(-c' b^{1/6})\,.
$$
Cauchy–Schwarz applied to $\mathbb E[(H-r(z_0))(M_b-M_b^2)]$ proves the desired bound for $e_b$, enlarging the constant at $b=0$.

By stationarity, the covariance with the $d$th right edge, starting with $d=0$, is $\operatorname{Cov}(H,B(-(m+d)e_1,-de_1))$. Use (DY4) to write its second argument as $M_{m+d}-M_d$. Conditioning on $z$ gives (DY1).

**Step 3. The one-sided comparison, proved.** Suppose $b>d\geq0$ and $0\leq a\leq d+1$. For deterministic $z,z^*$ use common fresh weights. Let $l$ maximize $M_b^a(z)$ and $k$ maximize $M_d^a(z^*)$. If $l\geq k$, then testing the same exits in the opposite profiles gives
$$
 [M_b^a(z^*)-M_d^a(z^*)]-[M_b^a(z)-M_d^a(z)]
 \geq \sum_{i=k}^{l-1}(z_i^*-z_i)\,.
$$
If $l<k$, then the chosen paths intersect. Indeed, at the level of $-de_1$ the farther path already has vertical coordinate at least zero, and at level one its vertical coordinate is smaller. The integer difference changes by at most one per step. Exchange tails at a common vertex, keeping both terminal rewards, to see that the difference on the left is nonnegative. Thus for $a\geq1$ the difference is at least $-\mathcal D_{a,b}(z,z^*)$. The argument also proves monotonicity for all $a$ including zero. Averaging the fresh weights preserves these inequalities.

**Step 4. Restricting the lower exit, proved.** Let $d\geq1$, $a=\lfloor d^{1-\varepsilon}\rfloor$ and $d\leq b\leq2d$. A path to terminal index less than $a$ has at least $b+2-a$ horizontal steps among at most $a$ rows. For large $d$ some horizontal run has length at least $d^\varepsilon/2$. The same tail estimate (M1), now with $O(d^2)$ starts, and the fourth norm bound give $\|M_b-M_b^a\|_2\leq C_\varepsilon\exp(-c_\varepsilon d^{\varepsilon/6})$. Conditional Jensen and Cauchy–Schwarz yield the claimed covariance error. The common term $Z_a$ cancels in $F_{m+d}^a-F_d^a$.

## Proof of Corollary 2

**Step 1. The window estimate, proved under (DY2).** Let $d$ be sufficiently large and $1\leq m\leq d$. Write $f=F_{m+d}^a-F_d^a$, where $a=\lfloor d^{1-\varepsilon}\rfloor$. By the definition of the tilted law,
$$
 \operatorname{Cov}(r(z_0),f(z))
 =\mu\mathbb E[f(z^*)-f(z)]\geq-\mu A d^{-\alpha}
$$
by Step 3 of Theorem 1. Joint coupling is required only in the indicated window since the functions depend only on that window. By the two error bounds in Theorem 1,
$$
 \operatorname{Cov}(H,B(-(m+d)e_1,-de_1))\geq-C' d^{-\alpha}\,.
$$
This holds for smaller positive $d$ by enlarging $C'$, because $m\leq d$ there.

**Step 2. All lengths, proved under (DY2).** For each positive $d$ split a longer left block into successive pieces with distances $d,2d,4d,\ldots$ from the origin. Each length equals its distance except possibly the last, which can be shorter. Summing the geometric series gives the last lower bound with constant $C'/(1-2^{-\alpha})$ for all $m\geq1$. At distance zero handle the closest edge by its finite second moment and any remainder by distance one. Summing over $0\leq d<n$ proves the conclusion since $\sum_{d=1}^{n-1}d^{-\alpha}\leq C_\gamma n^\gamma$ for the stated $\gamma$.

## What remains

Open. An estimate of the form (DY2) for the stationary slopes is missing. The exponential bounds above remove the fresh-weight terms in (DY1). They do not control dependence across the stationary slope profile.
