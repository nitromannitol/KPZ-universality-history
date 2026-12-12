# Bounds on the stationary profile at the ordinary cost scale

Use independent uniform vertex weights on $[0,1]$ and the [ordinary estimates](../19-tilts/basic.md) at a horizontal mean $a>1/2$. In particular $G(x)=g(x,1)$ and the supporting plane has coefficients $(a,\mathfrak b(a))$, deficit $\psi_a(x)=a x+\mathfrak b(a)-G(x)$, and contact at $\rho$. Let $B_a$ be the point-to-point Busemann limit in direction $(\rho,1)/(1+\rho)$, with the convention of starting value minus shifted value. For fixed $a$ the cocycles from all deterministic choices of $\rho$ agree almost surely for each pair of choices by monotonicity and equality of their means. Put
$$
 S_i^a=B_a(0,i e_1)-a i,\qquad H_i^a=-S_i^a
 \qquad(i\in\mathbb Z).
$$
The ordinary scales are $A_m$, the first absolute moment of the maximum reward over $m$ rows plus the minimum mean cost, and $w_m$, the number of displacements of mean cost at most $2A_m$, with centering by the supporting plane. For positive integers $n$ define
$$
 m(n,a)=\min\{2^j:j\ge0,\ w_{2^j}\ge n\},\qquad
 \Lambda_a(n)= A_{m(n,a)} .
\tag{PF1}
$$
The width goes to infinity since $A_m\le C w_m$ and $A_m^2 w_m\ge c m$ by (TU1).

**Theorem 1. Author claim.** On every compact interval $I\subset(1/2,\infty)$ there are constants $C,c>0$, $0<\beta<1$, $\delta>0$ such that for every $a\in I$, integers $N\ge n\ge1$ and $u\ge1$,
$$
 \begin{gathered}
 c\le \Lambda_a(N)/\Lambda_a(n)\le C(N/n)^\beta,\qquad
 \Lambda_a(n)\le C n^\beta ,\\
 \mathbb P\left\{\max_{|i|\le n} H_i^a>u\Lambda_a(n)\right\}
     +\mathbb P\{|S_n^a|>u\Lambda_a(n)\}\le C e^{-c u^\delta}.
 \end{gathered}
 \tag{PF2}
$$
In particular at every such label
$$
 \|S_n^a\|_p\le C_p\Lambda_a(n),\qquad
 \left\|\max_{|i|\le n}|S_i^a|\right\|_p\le C_p n^\beta
 \quad (1\le p<\infty).
 \tag{PF3}
$$
The maximum in the first probability of (PF2) is one-sided. For each label with $\mathbb E|S_n^a|\le C_0 n^\alpha$ at all lengths for some $0<\alpha<1$, the second bound in (PF3) improves to $C_{p,\alpha,C_0} n^\alpha$ and $\Lambda_a(n)\le C_{\alpha,C_0} n^\alpha$.

For each compact interval $J\subset(0,\infty)$ the derivative $G'$ is Hölder continuous there with a positive exponent. More precisely, if $\beta\in[1/2,1)$ is the exponent in [19, (TU21)](../19-tilts/proof.md) on an interval containing $G'(J)$, one may use $(1-\beta)/(2\beta)$, increasing the exponent in (TU21) to at least $1/2$ if necessary.

We use [19, Propositions 1–2 and Theorem 3](../19-tilts/STATUS.md) on a compact interval $I'$ containing $I$ in its interior. The existence, monotonicity and recovery facts come from [01, Step 1](../01-moments/proof.md), [GRS, Theorems 3.1 and 5.2](../../sources/1510.00859v2.pdf) and [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf) as in [09](../09-labels/proof.md). We use the test of a large slope from [the propagation comparison, Step 4](../../checks/r20/propagation.md) and the count over classes from [the tail comparison, Step 2](../../checks/r20/linear.md). The choice of a shorter interval for a large threshold also occurs in [the first moment comparison](../../checks/r20/moment.md). We give a direct deterministic proof of comparability of the ordinary scales at sufficiently small changes of the plane. This lets us prove (PF2) before any lower estimate on a stationary moment. The final comparison uses the method of [the profile maximum argument](../../checks/r20/equivalence.md).

## Proof

**Step 1. Ordinary scales and small changes of slope.** Fix an exponent $\beta<1$ from (TU21) on $I'$ and suppress $a$ when convenient. The first dyadic height in (PF1) satisfies $n\le w_{m(n,a)}\le C n$ by (TU6) and boundedness of $w_1$. The heights in (PF1) are nondecreasing in the length variable. Thus (TU1) and (TU21) give the first line of (PF2). They show also, for each $F\ge1$, that
$$
 F^{-1}n\le w_h\le F n\quad\Longrightarrow\quad
 C_F^{-1}\Lambda_a(n)\le A_h\le C_F\Lambda_a(n) .
 \tag{PF4}
$$

For $a,b\in I'$ and $m\ge1$, put $W=w_m(b)$ and $A=A_m(b)$. We claim, with a uniform small constant $\epsilon_0>0$,
$$
 |a-b|W\le\epsilon_0 A\quad\Longrightarrow\quad
 A_m(a)\asymp A,\qquad w_m(a)\asymp W .
\tag{PF5}
$$
For contacts $\rho_a,\rho_b$ of the planes, write $L(x)=\psi_a(x)-\psi_b(x)$. This affine function has slope $a-b$, $L(\rho_a)\le0$ and $L(\rho_b)\ge0$. Hence $\psi_b(\rho_a)\le |a-b||\rho_a-\rho_b|$. By [19, (TU13)](../19-tilts/basic.md) and $|j_m(b)-m\rho_b|\le C W$,
$$
 |mx-m\rho_b|\le C W\{1+m\psi_b(x)/A\}\qquad (x\ge0).
$$
At $\rho_a$, absorbing $C\epsilon_0$ gives $m|\rho_a-\rho_b|\le C'W$. Consequently
$$
 m|L(x)|\le C''\epsilon_0(A+m\psi_b(x))\qquad(x\ge0).
 \tag{PF6}
$$
This follows by comparison with a zero of $L$ between the contacts. The case of equal slopes is immediate.

Testing the displacement $j_m(b)$ at label $a$, (TU3) and (PF6) bound the change in centered reward by $C\epsilon_0 A$. Its original first absolute moment is at most $e_m(b)+2D_m(b)$. At any label a fixed displacement bounds the minimum cost by the first absolute moment and bounds the first absolute moment of the free maximum by twice the same quantity by (TU3). Thus $A_m(a)\le C_1 A$.
At $x=j_m(a)/m$, $m\psi_a(x)\le C_1 A$, so (PF6) gives $m\psi_b(x)\le C_2 A$. Reversing the fixed-displacement comparison gives $A\le C_3 A_m(a)+C_4\epsilon_0 A$. Decrease $\epsilon_0$ for absorption. All bounds $C_i$ are fixed for sufficiently small $\epsilon_0$. Equation (PF6) now includes each of the two sublevel intervals at level $A_m(\cdot)/m$ in the other at a constant multiple of its level. Their lengths are comparable by convexity towards the respective contacts. Use (TU1) to get the width assertion.

For all $a,b\in I'$ and $r\ge1$ we deduce
$$
 \Lambda_b(r)\le C\{\Lambda_a(r)+|a-b|r\}.
\tag{PF7}
$$
Take $m=m(r,b)$. If (PF5)'s hypothesis fails, $A\le C|a-b|r$. Otherwise (PF5) gives $w_m(a)\asymp r$ and (PF4) applies.

**Step 2. The comparison in one slab.** For an integer interval $[x,x+k]$ on a given row write $S(x,k)$ for its centered horizontal Busemann increment at label $a$. Use a slab of height $m$ starting at that row. Given another label $b$ write $R_i(y)=R_i^m(y;b)$. On the first row above this slab put
$$
 P(y)=B_a((y,m),(0,m))+b y,\qquad
 F_i=\max_{y\ge i}\{R_i(y)+P(y)\},
$$
using coordinates translated vertically so the slab begins at zero. Domination by the cocycle and recovery show that this maximum is attained by the first entrance column $Y_i$ of the recovering path. Indeed the path enters the specified row almost surely by [09, (L1)](../09-labels/proof.md) and the strict gap at the axes. In particular
$$
 F_x-F_{x+k}=S(x,k)-(b-a)k,\qquad
 P(y)-P(z)=S_{\rm top}(y,z-y)-(b-a)(z-y)\quad(y<z).
\tag{PF8}
$$

Choose two displacements $d_-,d_+$ of cost $\le2A_m(b)$ separated by at least $8r$ for some $r\ge k/2$. The difference $R_x(y)-R_{x+k}(y)$ on $y\ge x+k$ is nonincreasing by exchanging the tails of two crossing paths. We give the two implications for a tolerance $z>0$.

* If $F_x-F_{x+k}>2z$, $\sup_y R_x(y)\le z$ and $R_{x+k}(x+k+d_\pm)\ge-z$ at both choices, then $Y_x<x+k+d_-$. Otherwise testing $Y_x$ from $x+k$ gives $F_x-F_{x+k}\le R_x(x+k+d_-)-R_{x+k}(x+k+d_-)\le2z$. Testing instead at $x+k+d_+$ gives $P(Y_x)>P(x+k+d_+)$. Thus on the upper row there is an interval longer than $8r$ ending at $x+k+d_+$ with Busemann increment per step above $b$.
* If $F_x-F_{x+k}<-2z$, $\sup_y R_{x+k}(y)\le z$ and $R_x(x+d_\pm)\ge-z$, then $Y_{x+k}>x+d_+$. Otherwise testing $Y_{x+k}$ from $x$ and using the same ordering gives a lower bound $-2z$. Testing instead at $x+d_-$ gives $P(x+d_-)<P(Y_{x+k})$. The upper interval starts at $x+d_-$, has length greater than $8r$, and has Busemann increment per step below $b$.

![The positive excess comparison](comparison.svg)

The lower interval has endpoints $x,x+k$. The chosen entrance lies to the left of both comparison columns, so the longer interval above has a prescribed right endpoint.

The endpoint specified in each conclusion depends only on the corresponding endpoint of the tested interval and the chosen comparison. This permits simultaneous tests of different lengths with a common right endpoint for the first sign and a common left endpoint for the second.

**Step 3. Propagation over classes of lengths.** Fix $n\ge1$, $\Lambda=\Lambda_a(n)$ and consider
$$
 u_0\le u\le c_* n/\Lambda,\qquad t=u\Lambda/n ,
$$
with $u_0$ sufficiently large and $c_*$ small enough that all labels within $t$ of $a$ lie in $I'$ and $u\le n$ by $\Lambda\ge1/4$. Let $r_j=2^j n$ for integers $j\ge0$. Class zero consists of lengths $1\le k<2n$ and class $j\ge1$ of lengths $r_j\le k<2r_j$. For every label $b$ within $t$ of $a$, (PF7) at $r=\lceil n/u\rceil$ gives
$\Lambda_b(r)\le C\Lambda$
by the first line of (PF2). Hence for $m_j(b)=m(16r_j,b)$
$$
 A_{m_j(b)}(b)\le C (2^j u)^\beta \Lambda .
\tag{PF9}
$$
Write $\chi=(1-\beta)/2$ and choose
$$
 z_j=C_5 (u^\chi+j)(2^j u)^\beta\Lambda,\qquad
 t_j=t/4+\sum_{p\ge j}4 z_p/r_p.
$$
The sum at zero is at most $C_\beta C_5 u^{\chi+\beta-1}t$. After fixing $C_5$, take $u_0$ sufficiently large so $t_0\le t/2$ and $2z_0<t n/2$.

For sign $\sigma=+1$ or $-1$ and class $j$, choose $b=a+\sigma t_{j+1}$, height $m_j(b)$ and the two extreme columns of the interval defining $w_{m_j(b)}(b)$. Their separation is at least $16 r_j-1\ge8 r_j$. At any deterministic anchor (right endpoint if positive and left if negative), require the ordinary comparisons in Step 2 at tolerance $z_j$ for all lengths of this class at once. The probability of failure is at most
$$
 C\exp(-4(u^\chi+j))
\tag{PF10}
$$
if $C_5$ is sufficiently large, by (PF9), (TU2) and (TU4). Indeed moving starts occupy an interval of at most $2 r_j$ columns, and at the anchor only two fixed comparisons from a single start are required. Each has first absolute moment $\le4 A_{m_j(b)}(b)$ by its mean and domination by the free maximum. The constants for $C_5$ need only the uniform bound (PF9) for all $b$ in the specified range, so the choice precedes $u_0$.

At class zero, if $\sigma S(x,k)>u\Lambda$ for some $k\le n$, then
$\sigma(F_x-F_{x+k})>2z_0$
by (PF8) and $t_1\le t/2$. At every later class, $\sigma S(x,k)>k t_j$ suffices because $k(t_j-t_{j+1})\ge4 z_j$. Thus a successful test at such an excess gives a new interval, in a strictly later class $j'$ with $\sigma S_{\rm top}>k' t_{j+1}\ge k't_{j'}$ for its length $k'$.

Begin with a deterministic anchor in class zero. The anchor at class $j$ depends only on the subset of earlier classes tested, since the classes occur in increasing order and each translates the anchor by a fixed vector. Using (PF10) at the at most $2^j$ such sites gives a total exceptional probability $\le C e^{-4u^\chi}$. Outside this event an initial excess would produce an infinite sequence of intervals of increasing classes with centered slope of absolute value at least $t/4$. There are at most $2^j\cdot 2r_j$ deterministic intervals per class. For the fixed parameters, the sum over $j\ge1$ of their probabilities of such an excess is finite by (L1) at aperture $t/4$, with exponent larger than three. Borel–Cantelli rules out this sequence. No uniform estimate in the shrinking aperture has been used.

Anchoring at 0 with both signs tests $H_i^a$ for all $|i|\le n$, by additivity. Anchoring also at $n$ for the positive sign tests $S_n^a$. Thus the probability in (PF2) has the asserted bound with exponent $\chi$ on $1\le u\le c_* n/\Lambda$ after enlarging the constant for bounded $u$.

**Step 4. Larger thresholds.** Put $L=n/\Lambda$, so $L\ge c n^{1-\beta}$. For $u>c_* L$ the bound at the preceding endpoint is $C e^{-c L^\chi}$ after a further constant change when the range there is empty. Also the uniform unit moment estimate [01, (M1)](../01-moments/proof.md) and a union bound over the $2n$ edges give
$$
 C n\exp(-c (u/L)^{1/4})
$$
for this probability, since an excursion of size $u\Lambda$ requires one centered step of size $>u\Lambda/n$. If $L\ge u^{1/2}$ use the first estimate, and otherwise use the second since the factor $n\le C u^{1/(2(1-\beta))}$ is absorbed. This proves (PF2) with $\delta=\min(\chi/2,1/8)$.

Integration proves the first part of (PF3). Whenever $\|S_n^a\|_p\le C_p n^\gamma$ for every fixed $p$ and all lengths for some $\gamma>0$, the same bound holds for the absolute prefix maximum. Round up to a power of two $N$, and use $p>1/\gamma$. At scale $2^j$ the $p$th norm of the maximum of the $N/2^j$ aligned block sums in absolute value is at most $C_p (N/2^j)^{1/p}2^{j\gamma}$ by stationarity. Sum over scales, using at most one block per scale in each prefix. The geometric sum is $O_p(N^\gamma)$, and smaller moments follow by Jensen. Apply this also to prefixes from 0 towards negative indices. This gives the second part of (PF3) with $\gamma=\beta$.

**Step 5. A matching expected maximum.** We prove
$$
 h_a(n):=\mathbb E\max_{0\le i\le n} H_i^a\asymp\Lambda_a(n).
 \tag{PF11}
$$
The upper bound follows from (PF2). The function $h=h_a$ is nondecreasing and subadditive, and the expected maximum on an interval of $n+1$ consecutive sites is always $h(n)$ by translation and centering. Also $\mathbb E|S_i^a|\le 2h(|i|)$ by centering and stationarity. It is enough to show $h(w_m)\ge c A_m$ since at $m(n,a)$ we have $w_m\le C n$.

Suppose a sequence with $h(w)=o(A)$, $w=w_m,A=A_m$. Since $h(1)\ge1/8$ by the independent initial uniform, $A\to\infty$. Take $b=a$ at height $m$ in (PF8) and subtract $P(j_m)$ from $P$ and each $F_i$. Write $P$ and $F$ for these shifted fields. The new $P$ at columns shifted by $j_m$ has law $(H_i^a)$ and is independent of the slab.

We have
$$
 F_0\le U_0^m+o_{\mathbb P}(A),\qquad
 \max_{|i|\le Rw}U_i^m\le U_0^m+o_{\mathbb P}(A)
 \quad\text{for each fixed }R>0 .
\tag{PF12}
$$
For the first estimate, the maximum of $P$ within $L w$ of $j_m$ is $o_{\mathbb P}(A)$ for each fixed integer $L$ by subadditivity. Outside this interval, for any fixed $\epsilon>0$,
$$
 \mathbb P\{\exists y:\ |y-j_m|>Lw,\ P(y)>\epsilon A|y-j_m|/w\}
 \le \sum_{k\ge0} C\exp[-c\{\epsilon(2^k L)^{1-\beta}\}^\delta] .
\tag{PF13}
$$
This uses (PF2) with radii $2^{k+1} L w$, (PF4) at $w$, and an enlarged constant at bounded thresholds. The right hand side tends to zero with $L$. Choose $\epsilon$ smaller than half the penalty in (TU2) at slope $j_m/m$. By that estimate and (TU4), except with a probability tending to zero as $L\to\infty$, all rewards $R_0^m(y)+P(y)$ outside are at most $U_0^m$. This proves the first inequality by taking the sequence limit first for the interval of fixed $L$.

By (PF8), $\max_{|i|\le R w}F_i\le F_0+o_{\mathbb P}(A)$ from the assumption on $h(w)$ at the bottom. Select $i,Y$ attaining the largest $U_i^m$ on this range, using only slab weights. By comparison with $U_0^m$ and (TU2)–(TU4) the displacement $|Y-j_m|/w$ is tight, covering the starts by $O_R(1)$ intervals.
Conditional on $Y$, the expected absolute value of $P(Y)$ is at most $2 h(|Y-j_m|)$. It follows that $P(Y)=o_{\mathbb P}(A)$. Apply $U_i^m\le F_i-P(Y)$ to complete (PF12).

For fixed large $R$, translating the second part of (PF12) to the starting point $i=\lceil Rw\rceil$ gives $(U_i^m-U_0^m)/A\to0$ in probability, using radius $(R+1)w$ at both points. Restrict the two ordinary maxima to paths whose transverse displacement from their own initial column at slope $j_m/m$ stays at most $Rw/3$ in absolute value. These restrictions depend on disjoint sets of weights, and the probability of a change for either maximum is at most $C e^{-c R}$ by (TU2) and (TU4). Thus two independent copies of $U_0^m/A$ differ by $o_{\mathbb P}(1)$, by making the same restrictions on the independent pair, then letting $R\to\infty$. Uniform exponential tails from those same two estimates imply that $\operatorname{Var}(U_0^m/A)\to0$. Passing to a subsequence we have $U_0^m/A\to-b_0$ in second norm for a constant $b_0\ge0$.

If $b_0>0$, (PF12) contradicts the consequence of [19, (TU17)](../19-tilts/height.md) with $V=A$. If $b_0=0$, the median crossing (TU10) and (PF12) give $e_m=o(A)$ as in [19, Step 4, (TU32)](../19-tilts/proof.md). Explicitly, (TU5) and $D_m=o(A)$ give the half-event probabilities at least $1/4$ for score $-\epsilon A$, so (TU4) bounds $e_m\le C(\epsilon A+D_m)$ after using (PF12) for the second path. This is a contradiction too, proving (PF11).

**Step 6. The estimate from first moments.** For every $0<\alpha<1$,
$$
 \frac{\Lambda_a(n)}{n^\alpha}
 \le C_\alpha\max_{1\le i\le2n}\frac{\mathbb E|S_i^a|}{i^\alpha}.
\tag{PF14}
$$
To see this take a slab of height $m$ and $F,P$ as in Step 5 at $b=a$. We have $\mathbb E F_i=0$ by recovery and the means of $B_a$. Let $q_i=\mathbb E[F_i\mid P]$. For each of the $w=w_m$ displacements $j$ defining the width and any $y$, testing that displacement gives $P(y)\le q_{y-j}+2 A_m$ by independence. Average over these consecutive $j$ and subtract $q_x$ where $x$ is the smallest index $y-j$ for $0\le y\le n$. Take the maximum over $y$ and bound the sum of absolute differences by the sum over all $n+w$ possible indices. By (PF8) and conditional Jensen, $\mathbb E|q_i-q_x|\le\mathbb E|S_{i-x}^a|$. Thus
$$
 h(n)\le2 A_m+\frac{n+w}w\max_{1\le i\le n+w}\mathbb E|S_i^a|.
$$
By (PF4), (PF11), $A_m\le C h(w)$. Choose $\tau\in(0,1)$ small enough that $2 C\tau^\alpha\le1/2$. For $\tau n\ge w_1$ take the last dyadic height with $w\le\tau n$, so $w\ge c\tau n$ by (TU6). Divide by $n^\alpha$. The first term is bounded by $h(w)/(2w^\alpha)$ and the other by a constant times the maximum in (PF14).
Induction on $n$ with $h(n)\le n h(1)$ at the bounded remaining lengths proves (PF14) by (PF11). Under the stated upper bound on first moments, apply (PF2) followed by Step 4 with $\gamma=\alpha$.

**Step 7. A modulus for the derivative of the shape.** Fix $J$ and take the stated $\beta\ge1/2$ for $a\in G'(J)$. By (TU15) increasing $\beta$ in (TU21) is permissible since $w_N/w_H\ge c$ for $N\ge H$ by (TU1) and (TU15). The labels range over a compact interval in $(1/2,\infty)$ by concavity and the axis expansions. At $s_m=A_m/m$ we have
$$
 s_m^{-1}\le C A_m w_m\le C w_m^{1+\beta},\qquad
 \ell(s_m)/s_m\ge c w_m^{1-\beta},
$$
using (TU1) and (TU21). Given small $s>0$ take the first dyadic $m$ with $s_m\le s$, which exists by (TU1). Then $s_m\ge c s$ by the same result at the preceding height. Consequently
$$
 \ell(s)\ge c_1 s^{2\beta/(1+\beta)} .
\tag{PF15}
$$
For $x<y$ in $J$ with $d=G'(x)-G'(y)>0$, use the midpoint slope $a=(G'(x)+G'(y))/2$. The deficit is at least $d/2$ times the distance to $[x,y]$ by the tangents at $x,y$. Thus $\ell(s)\le y-x+4s/d$. For small $y-x$ take $c_1 s^{2\beta/(1+\beta)}=2(y-x)$, proving $d\le C(y-x)^{(1-\beta)/(2\beta)}$. For larger separations boundedness suffices.

**Scope.** For $\alpha=1/2$, the existence of the linear upper variance bound is now equivalent at one slope to $\sup_n\Lambda_a(n)/\sqrt n<\infty$ or to $\sup_n\mathbb E|S_n^a|/\sqrt n<\infty$. We do not prove any of these at that exponent. For the selected direction the covariance in [05, (B4)](../05-slab/proof.md) is still required to be at least $-C (m+n)^\gamma$ with a fixed $\gamma<1/4$ at every pair of positive integers.
