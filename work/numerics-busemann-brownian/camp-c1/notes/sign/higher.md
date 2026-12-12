# Higher moments of the ordinary maximum from its mean

Use independent uniform weights and the direction and centering in [the mean cost of a terminal column](intrinsic.md). Write $U_m=U_0^m$ for the maximum of the centered rewards in a slab of $m$ rows from column zero, $b_m=-\mathbb E U_m$, $D_m=\mathbb E|U_m|$ and $r_m=\|U_m\|_2$. In particular $0\leq b_m\leq D_m$. For $0<\alpha<1/2$ put
$$
 B_m(\alpha)=\sup_{i\geq0}2^{-\alpha i} b_{2^i m}\,.
$$

**Theorem 1.** Proved at author level, pending check. For every $0<\alpha<1/2$ and $1\leq p<1/\alpha$ there is a finite $C(\alpha,p)$ depending also on the law and direction such that for all $m\geq1$ with $B_m(\alpha)<\infty$,
$$
 \|U_m\|_p\leq C(\alpha,p)B_m(\alpha)\,.
\tag{HM1}
$$
The same bound holds with $\sup_{i\geq0}2^{-\alpha i}\|U_{2^i m}\|_p$ on the left.

**Corollary 2.** Conditional on $v(n)\leq C_0 n^\beta$ for every integer $n\geq1$ with $2/3\leq\beta<1$ and $C_0<\infty$. Let $a_\beta<a<1/2$ and $\omega=a/(2-a)$ be as in [Corollary 2 of the finite slab comparison](clipping.md). For every $1\leq p<1/\omega$,
$$
 \|U_m\|_p\leq C(\beta,C_0,a,p) m^\omega\qquad(m\geq1)\,.
\tag{HM2}
$$
Under the linear bound $v(n)\leq C_0 n$ one has
$$
 \|U_m\|_p\leq C(C_0,p)m^{1/3}\log^{10/3}(2m)
 \qquad(m\geq1,\ 1\leq p<3)\,.
\tag{HM3}
$$

The proof uses the ordinary concatenation and second moment comparisons [Steps 4, 10 and 11 of the mean cost bounds](intrinsic.md). In particular the lower tail is exponential on scale $D_m$. The negative part of each copy therefore contributes a controlled error to a lower bound for the positive moment of the sum of two independent copies. A preliminary bound whose $p$th power grows more slowly than the height suffices for summing these errors over dyadic multiples.

## Proof of Theorem 1

**Step 1. The second moment, proved.** Fix $m$ with $B_m(\alpha)<\infty$. For heights $l=2^i m$ we first allow constants to depend on $m,B_m(\alpha)$, so $b_l\leq C l^\alpha$. The bounded differences and truncation proof in [Step 10 of the mean cost bounds](intrinsic.md) gives $\|U_l\|_q\leq C_q\sqrt l$ for each finite $q\geq1$, using moments of the same Gaussian tail. It also gives $r_l=o(\sqrt l)$ as $i\to\infty$. To see the latter in the present range, the only change needed there is in the estimate on the difference of the translates,
$$
 \|F_0-\overline F\|_2^2
 \leq C(l^{1/4}+l^\alpha)^{2/3}l^{2/3}=o(l)\,.
$$
The Walsh bound on the average itself was independent of the mean.

As in [Step 12 of the mean cost bounds](intrinsic.md), first iterate (IN14) with $r_l\leq C\sqrt l$ on its right. The last term is $O(l^\alpha(1+\log l))$ by $b_l\leq C l^\alpha$ and boundedness above of $x\log(1/x)$ on $x>0$. The remainder tends to zero by $r_l=o(\sqrt l)$, yielding $r_l\leq C l^\alpha(1+\log l)$. Now choose $\delta>0$ depending only on $\alpha$ so that $\theta=2^{\alpha-1/2}/(1-\delta)<1$. Absorb $\delta r_l$ from the bound $C b_l(1+\log(r_l/b_l))\leq\delta r_l+C_\delta b_l$ in (IN14). Iterating this time gives
$$
 r_m\leq C_\delta' \sum_{i\geq0}(\theta 2^{-\alpha})^i b_{2^i m}
 \leq \frac{C_\delta'}{1-\theta}B_m(\alpha)\,.
\tag{HM4}
$$
The remainder tends to zero by the logarithmic bound just proved. The constants in (HM4) are uniform in $m,B_m(\alpha)$. This proves (HM1) up to $p=2$. In particular $B_m(\alpha)>0$ because $r_m\geq 1/\sqrt{12}$ by the independent contribution of the first weight.

**Step 2. An estimate at a higher power, proved.** For $q>2$ let $M_l(q)=\mathbb E(U_l^+)^q$. For real $x,y$, convexity on the positive half-line and a tangent at the positive argument in the case of opposite signs give
$$
 ((x+y)^+)^q\geq (x^+)^q+(y^+)^q
  -q(x^+)^{q-1}y^--q(y^+)^{q-1}x^-\,.
$$
By the independent copies in [Step 4 of the mean cost bounds](intrinsic.md),
$$
 M_{2l}(q)\geq 2M_l(q)-2q M_l(q)^{1-1/q}D_l\,.
$$
For every $\epsilon>0$ Young's inequality therefore gives
$$
 M_l(q)\leq (1/2+\epsilon)M_{2l}(q)+C(q,\epsilon)D_l^q\,.
\tag{HM5}
$$

Suppose $q\alpha<1$ and, with constants allowed to depend on $m,B_m(\alpha)$, we already have $M_{2^i m}(q)\leq C 2^{i\tau}$ for some $\tau=\tau(q,\alpha)<1$. Choose $\epsilon=\epsilon(q,\alpha)>0$ such that $(1/2+\epsilon)2^{\max(\tau,q\alpha)}<1$. In the iteration of (HM5) the remainder then goes to zero. Since $B_{2^i m}(\alpha)\leq2^{i\alpha} B_m(\alpha)$, (HM4) gives
$$
 M_m(q)\leq C(q,\alpha) B_m(\alpha)^q
       \sum_{i\geq0}\big((1/2+\epsilon)2^{q\alpha}\big)^i\,.
$$
The lower tail in [Step 11 of the mean cost bounds](intrinsic.md) gives $\mathbb E(U_m^-)^q\leq C(q)D_m^q$. Thus (HM1) holds at $q$.

**Step 3. The preliminary exponents, proved.** Suppose (HM1) holds for $p\geq2$ with $p\alpha<1$. For each $q$ satisfying
$$
 p<q<2+(1-2\alpha)p
$$
one has $q\alpha<1$ and $p\alpha+(q-p)/2<1$. At $l=2^i m$ interpolate $\mathbb E |U_l|^q$ between the $p$th and $s$th moments for some $s>q$. By (HM1) at $p$ and the preliminary moment bound of Step 1 this gives
$$
 \mathbb E |U_l|^q\leq C(m,B_m(\alpha),s,p,q)\,
 l^{\alpha p(s-q)/(s-p)+(s/2)(q-p)/(s-p)}\,.
$$
As $s$ grows the exponent tends to $p\alpha+(q-p)/2$. Choose $s$ large enough that it is below one. Step 2 applies. Starting from $p=2$ and taking $q$ to be the midpoint of the displayed interval at each iteration makes the powers increase to $1/\alpha$. Lower powers follow from monotonicity of norms, and one may choose all intermediate powers as functions of the final power and $\alpha$. Applying (HM1) at $2^i m$ gives the assertion about the supremum.

## Proof of Corollary 2

**Step 4. Applying the variance hypotheses, proved conditionally.** For (HM2), use $b_m\leq D_m\leq C m^\omega$ from [the mean cost bound, (IN5)](intrinsic.md) and then (HM1) at $\alpha=\omega$. Under the linear hypothesis the estimate [in the conditional proof, Step 1](conditional.md) gives the displacement parameter $Y\leq C m^{2/3}\log^{5/3}(2m)$ of [the diffusivity inequalities, (AD4) and (AD5)](../../checks/helper-01/diffusivity.md). The latter inequality bounds $D_m$ by $C\sqrt Y\log^{5/2}(2m)$. Hence $b_m\leq C m^{1/3}\log^{10/3}(2m)$. Choose $1/3<\alpha<\min(1/p,1/2)$, so that the factor $2^{-i(\alpha-1/3)}$ in $B_m(\alpha)$ absorbs $(1+i)^{10/3}$. This proves (HM3).
