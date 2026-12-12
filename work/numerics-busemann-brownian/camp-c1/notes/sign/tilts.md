# Comparing ordinary costs at two supporting planes

Work with [the uniform ordinary estimates (UN1)–(UN3)](uniform.md) for independent uniform weights. In particular $p,q$ are horizontal coefficients of supporting planes in a fixed compact subinterval $I$ of $(1/2,\infty)$, $b(p)$ is the vertical coefficient, $G(x)=g(x,1)$ and $\psi_p(x)=p x+b(p)-G(x)$. Put
$$
 H_m^p(d)=m\psi_p(d/m),\qquad
 \mathcal D(p,q)=b(p)+b(q)-2 b((p+q)/2)
     =\inf_{x\geq0}\{\psi_p(x)+\psi_q(x)\}.
$$
The identity follows directly from the definition of $b$. We use the centered reward $R^p_{m,i}(d)$ for displacement $d$ from column $i$, its mean cost $a_m^p(d)$, ordinary maximum $U^p_{m,i}$ and running cost scale $C_m^p$ of that note.

**Theorem 1.** Proved at author level, pending check. There exist $C<\infty$ and $0<\epsilon<1$ depending only on $I$ and the law such that for all $m\geq1$ and $p,q\in I$,
$$
 C_m^q\leq C C_m^p\left(1+\frac{m\mathcal D(p,q)}{C_m^p}\right)^{1-\epsilon}.
\tag{TI1}
$$
In particular $C_m^q\asymp C_m^p$ whenever $m\mathcal D(p,q)\leq C_m^p$.

**Theorem 2.** Proved at author level, pending check. For some $c,C>0$ and $0<\epsilon<1$, uniformly over $p\in I$, $m\geq1$, $z\geq0$ and deterministic starting columns $i$,
$$
 \mathbb P\left\{\sup_{d\geq0}\left(R^p_{m,i}(d)+\tfrac12 H_m^p(d)\right)>z C_m^p\right\}
       \leq C\exp(-c z^\epsilon).
\tag{TI2}
$$
In addition, for every nonnegative integer $d$,
$$
 \begin{aligned}
 \mathbb P\left\{|R^p_{m,i}(d)+H^p_m(d)|>
      z C_m^p(1+H^p_m(d)/C_m^p)^{1-\epsilon}\right\}
      &\leq C e^{-c z},\\
 0\leq a^p_m(d)-H^p_m(d)
      &\leq C C_m^p(1+H^p_m(d)/C_m^p)^{1-\epsilon}.
 \end{aligned}
\tag{TI3}
$$
For an optimizer $J_m$ of $U^p_{m,0}$, $\mathbb P\{H_m^p(J_m)>z C_m^p\}\leq C\exp(-c z^\epsilon)$. In particular the shape cost of the ordinary maximizing displacement admits moments of all orders at scale $C_m^p$.

For (TI1) first compare the two costs by using a displacement on a common supporting plane at the midpoint of the two labels. This additive comparison is useful at heights so short that the discrepancy between the two planes fits into the central cost scale. Growth across heights in (UN1) lets us return to the desired height with a sublinear power of that discrepancy. For (TI2) one new supporting plane controls all endpoints on one side of a level set of the original shape deficit.

## Proof

**Step 1. Change of label, proved.** Choose a contact ratio $x$ of the plane with horizontal coefficient $(p+q)/2$. Thus $\psi_p(x)+\psi_q(x)=\mathcal D(p,q)$. For $l\geq1$ put $j=\lfloor lx\rfloor$. On the compact range of these ratios the shape is locally Lipschitz. Incorporating the bounded heights for which $j/l$ might approach zero, we have
$$
 l(\psi_p(j/l)+\psi_q(j/l))\leq l\mathcal D(p,q)+O(1).
$$
Changing plane adds a deterministic affine term to each score. Since $R^q_{l,0}(j)=R^p_{l,0}(j)+H^p_l(j)-H^q_l(j)$, [the mean bound (UN1)](uniform.md) implies
$$
 \mathbb E|R^q_{l,0}(j)|\leq C(C_l^p+l\mathcal D(p,q)).
$$
Here $\mathbb E|R^p_{l,0}(j)|\leq a_l^p(j)+2 C_l^p$ by comparison of its positive part with the ordinary maximum. Nonpositive mean of $U^q_{l,0}$ gives $\mathbb E|U^q_{l,0}|\leq2\mathbb E(R^q_{l,0}(j))^-$, and the least mean cost is at most $a_l^q(j)$. Consequently for each $h\geq1$,
$$
 C_h^q\leq C(C_h^p+h\mathcal D(p,q)).
\tag{TI4}
$$

Put $r=1+m\mathcal D(p,q)/C_m^p$. If $m/r\geq1$, take $h=\lfloor m/r\rfloor$. Then $h\mathcal D(p,q)\leq C_m^p$, so (TI4) and the uniform growth bound of (UN1) give $C_m^q\leq C r^{1-\epsilon} C_m^p$. If $m/r<1$ use the same growth bound from height one with the uniform bounds $C_1^q\leq C$, $C_m^p\geq1/4$. This proves (TI1). For comparability in the indicated range apply it in reverse. Writing $u=C_m^q/C_m^p$ we get $1\leq C u^\epsilon(1+u)^{1-\epsilon}$ when $m\mathcal D(p,q)\leq C_m^p$. Hence $u$ is bounded away from zero.

**Step 2. A fixed endpoint, proved.** Choose a compact interval $J\subset(0,\infty)$ containing every contact ratio for $p\in I$ in its interior, such that $\psi_p(x)\geq c(1+x)$ for $x\notin J$, as in [the uniformity proof, Step 4](uniform.md). For $d/m\in J$ choose $q=G'(d/m)$ and enlarge the compact interval of labels once to contain all these $q$. This is possible by the axis gaps and continuity of $G'$ in the interior, with differentiability by [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf) as in [01](../../results/01-moments/proof.md). Then
$$
 R^p_{m,i}(d)+H^p_m(d)=R^q_{m,i}(d),\qquad
 m\mathcal D(p,q)\leq H^p_m(d).
$$
The latter follows by testing $x=d/m$ in the infimum. By the uniform version of (AE12) in [Step 4 of the same proof](uniform.md), $|R^q_{m,i}(d)|$ has an exponential upper tail at scale $C_m^q$. Apply (TI1), then integrate for the cost bound. Its lower bound follows from nonpositive mean in the new plane.

For $d/m\notin J$, write $N=d+m$, so $H_m^p(d)\geq c N$. Here $R^p_{m,i}(d)+H^p_m(d)$ is the uncentered passage including the last weight on row $m-1$, minus $g(d,m)$. Its mean in absolute value is at most $C\sqrt{N\log(2N)}$ by [01, (M3)](../../results/01-moments/proof.md) and the bound
$$
 0\leq g(d,m)-g(d,m-1)\leq g(d,1)-g(d,0)\leq C(1+\sqrt d).
$$
Indeed the middle inequality is concavity, and the last follows from homogeneity, symmetry and the axis estimate [01, (M5)](../../results/01-moments/proof.md). The uncentered passage is concentrated about its mean with tail at most $2\exp(-2u^2/N)$ at deviation $u$ by the same bounded differences on the $N$ antidiagonals including the last one. The cost lower bound is (UN1). Reduce $\epsilon$ to at most $1/4$ in (TI1) if necessary. Then $C_m^p(1+H_m^p(d)/C_m^p)^{1-\epsilon}\geq c' N^{3/4}$, since $C_m^p\geq1/4$. This proves (TI3) in this range as well.

**Step 3. All endpoints from one start, proved.** Write $A=C_m^p$ and take $z\geq1$. For $d/m\notin J$, the uncentered passage including the last weight has expectation at most $g(d,m)$ by (UN1). Thus the contribution of this range to the probability in (TI2) is at most
$$
 \sum_{d\geq0}2\exp\left(-2(z A+c(d+m)/2)^2/(d+m)\right)\leq C\exp(-c' z)
$$
by the bounded differences just used. Among the remaining endpoints with $H^p_m(d)<z A$, the event requires $U^p_{m,i}>z A/2$, of probability at most $C e^{-c z}$ by [the all-height bound of (AB4)](uniform.md).

For the other endpoints, consider $u=(3/2)^k z$ with $k\geq0$ an integer and the range
$$
 d/m\in J,\qquad u A\leq H^p_m(d)<(3/2)u A.
$$
Treat each side of a contact ratio $\rho$ separately. For instance on the right take $x\in J$ with $x>\rho$ and $m\psi_p(x)=u A$, if that side of the range is nonempty. Such a point exists by continuity and is at most each ratio under consideration by convexity. Let $q=G'(x)$. For all these displacements,
$$
 H^p_m(d)-H^q_m(d)
 =u A+(p-q)(d-m x)\geq u A,
$$
since $q\leq p$. On the left take the corresponding point with $x<\rho$ and use $q\geq p$, $d\leq m x$. In either case the event in (TI2) on this side implies
$$
 U^q_{m,i}>(z+u/4)A .
$$
But $m\mathcal D(p,q)\leq u A$ by testing $x$, so (TI1) gives $C_m^q\leq C A(1+u)^{1-\epsilon}$. The uniform upper tail of the ordinary maximum makes this event have probability at most $C\exp(-c u^\epsilon)$. Summation over $k$ and both sides proves (TI2).

For the final assertion, if $H_m^p(J_m)>z A$ and $U^p_{m,0}\geq-z A/4$, then the supremum in (TI2) exceeds $z A/4$. The omitted event is bounded by (AT5) in [15](../../results/15-all-lengths/proof.md) with $\mathbb E|U^p_{m,0}|\leq A$.

## What remains

Open. In (TI2) the start is fixed. For all starts in an interval the union bound inserts its length in front of the right side. An estimate uniform on intervals of length $w_m^p$ would follow from a bound on the ratios $w_m^p/w_m^q$ by a power of $1+m\mathcal D(p,q)/C_m^p$, by covering the starts at each new label and using (AB4). That comparison does not follow immediately from (TI1) since the cost scales and widths have different dependence on the label.
