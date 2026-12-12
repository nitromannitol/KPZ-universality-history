# Exact agreement on a block under upper or directional change

Use common uniform weights and the two-sided moment hypothesis [(MV120)](disjoint.md) at a single fixed mean $a$. Thus $c n^\alpha\le\mathbb E|S_n^a|\le C n^\alpha$ with $0<\alpha<1$. Write $I^p(x)$ for the horizontal increments on row zero at mean $p$. Use the estimates in [19](../../results/19-tilts/basic.md), [20](../../results/20-profile/STATUS.md) and [21](../../results/21-counts/STATUS.md) with their recorded assumptions. In particular the proof below uses [(WC7)](../../results/21-counts/counts.md) and the estimates listed in [Lemma 39](disjoint.md).

For total variation write
$$
 b_a(k,D)=\left\|
 \mathcal L\big((I^a(i))_{i<0},(I^a(i))_{D\le i<D+k}\big)
 -\mathcal L\big((I^a(i))_{i<0}\big)\otimes
  \mathcal L\big((I^a(i))_{D\le i<D+k}\big)
             \right\|_{\rm TV},
$$
where $\|\nu\|_{\rm TV}=\sup_{|f|\le1}|\int f\,d\nu|$ over measurable real functions.

**Theorem 40. Conditional author proof pending check.** For each $0<\epsilon<1$ the following hold, with bounds uniform on compact intervals of means with fixed parameters in (MV120).

* If two product environments agree throughout rows $[0,H)$ and $I^a,{I^a}'$ are their increments, then with $D=w_H(a)$,
$$
 \mathbb P\{\exists\,0\le i<k:\ I^a(i)\ne {I^a}'(i)\}
 \le C_\epsilon\min\{1,(k/D)^{(1-\alpha)(1-\epsilon)}\}.
 \tag{MV126}
$$
* For another horizontal mean $b$ sufficiently close to $a$, using the same real weights and $d=|b-a|$,
$$
 \mathbb P\{\exists\,0\le i<k:\ I^a(i)\ne I^b(i)\}
 \le C_\epsilon\min\{1,(d k^{1-\alpha})^{1-\epsilon}\}.
 \tag{MV127}
$$
* The block of increments against the past, or the reflected block against the future, satisfies
$$
 b_a(k,D)\le C_\epsilon\min\{1,(k/D)^{(1-\alpha)(1-\epsilon)}\}
 \qquad(k,D\ge1).
 \tag{MV128}
$$

These bounds require (MV120) only at $a$, including in (MV127). At $\alpha=1/2$ they give any power less than $1/2$ of the ratio $k/D$ in (MV126) and (MV128) for a previously fixed mean. They do not give a small factor for two comparable adjacent blocks.

## Proof

**Step 1. Parameters and the two profiles.** The change to any upper environment in (MV126) reduces to the case of an independent replacement by a triangle inequality. Use a third independent upper field with the common first $H$ rows. It is independent of each original upper field jointly with those common lower rows. We may therefore take both upper fields independent of the common lower rows and of one another. For (MV127) use one full field.

For both estimates compare the original and changed labels or profiles. Put
$$
 \lambda=
 \begin{cases}
  D^{\alpha-1}&\text{in (MV126)},\\
  d&\text{in (MV127)}
 \end{cases},
 \qquad u=\lambda k^{1-\alpha}.
$$
Assume $u>0$ sufficiently small, since otherwise the estimates are trivial or the two labels are equal. Choose scales $L_j=2^j k$ and let $h_j=m(L_j,a)$ be the first dyadic height reaching width $L_j$, for $0\le j\le J$ with $J$ the largest integer satisfying $\lambda L_j^{1-\alpha}\le c_0'$ for a small fixed constant $c_0'>0$. Then
$$
 L_J\asymp\lambda^{-1/(1-\alpha)},\qquad
 w_{h_j}(a)\asymp L_j,\qquad A_{h_j}(a)\asymp L_j^\alpha
 \tag{MV129}
$$
by [(WC2)](../../results/21-counts/growth.md) and bounded initial widths. The sequence of heights is nondecreasing, without requiring monotonicity of the widths. In (MV126), $4h_j\le H$ for all $j$ after decreasing $c_0'$, by (WC2) and $w_H=D$. In (MV127) the widths and costs at $b$ at heights $h_j,2h_j$ are comparable to those at $a$, and the contact ratios satisfy
$$
 |\rho_b-\rho|\, 2h_j\le C L_j .
$$
Indeed $|b-a|w_{2h_j}(a)\le C c_0' A_{2h_j}(a)$ and similarly at $h_j$, so apply [(PF5) and its proof](../../results/20-profile/proof.md). The contact $\rho$ is at $a$.

Fix one $j$ and abbreviate $h=h_j$, $W=w_h(a)$ and $A=A_h(a)$. For each integer $x\in[0,W-1]$ consider the original paths from $x,x+k$ and their changed counterparts. The row-$2h$ centered upper profile $V$ in (MV122) is used for the original. For the changed one use $\widetilde V$ defined exactly as there with the changed cocycle and the **same** centering $a$ and pin $d_{2h}$. Both use only fields on or above row $2h$. Let $R\ge R_0$ be a large parameter, and take a common tube of radius $R W$ centered on $x_{\rm col}=\rho t$, as in Lemma 39. Put
$$
 z=\max_{y,y'}|(\widetilde V-V)(y)-(\widetilde V-V)(y')|,
 \quad |y-\rho\, 2h|,\ |y'-\rho\, 2h|\le R W.
$$
This random number uses only exterior data for the conditioning in Lemma 39. The needed moment estimates are
$$
 \mathbb E z\le C R W\lambda,\qquad \|z\|_2\le C R A .
 \tag{MV130}
$$
For (MV126) the first bound is by summing the absolute changes of the horizontal increments on row $2h$. These profiles agree in the next $H-2h$ rows and the corresponding width is comparable to $D$ by (WC2), so apply (WC7). The second bound follows by the maximal estimate (PF3) at exponent $\alpha$ for both profiles.

For (MV127) the first bound follows because the increments are ordered, so $z$ is exactly the difference of the two uncentered sums in absolute value across the terminal interval. For the second bound it suffices to use this same observation, the single-sum estimates (PF2), (PF7) and $\Lambda_a(n)\le C n^\alpha$. At length $n\le 2 R W+2$ the centered norm at $b$ is at most $C(n^\alpha+d n)\le C' R A$ by (MV129). This proves (MV130).

**Step 2. The first scale of agreement of the original entrances.** Define $E_j(x)$ to be the event that the two original paths from $x,x+k$ have the same first entrance on row $h_j$ and that, if $j>0$, their first entrances on row $h_{j-1}$ differ. Continuation after meeting is unique. Outside the union of the $E_j(x)$ the probability of failure of this test at every height is at most $C k/L_J$ by (WC7). On $E_j(x)$ the entire original profile on $[x,x+k)$ is determined by the ordinary paths to the common entrance, by ordering and recovery. If the two changed paths also have this common entrance, all the increments agree because both fields are identical below $2h$. Therefore
$$
 \{\text{some increment changes on }[x,x+k)\}\cap E_j(x)
$$
requires that the path from at least one of the two tested starts changes its first entrance at row $h$. Up to the first entrance on row $2h$ this changed path cannot meet its original counterpart at any vertex in rows $[h,2h)$. Indeed the two paths from the same start to a common vertex there would be distinct ordinary geodesics through the same lower field. In particular it avoids the **common** original suffix in those rows.

Except on probability $C_s R^{-s}$ for any fixed $s>0$, the four paths through first entrance on row $2h$ are inside the tube, the two original scores $M_l$ of Lemma 39 are each at least $-R A$, $\max V\le R A$ on the allowed terminal interval, and each $U^h_{x_l}\le R A$. For confinement use [(PF16)](../../results/20-profile/exits.md), (MV129), the contact comparison and $0\le x,x+k\le2W$. For $\max V$ use (PF3) at exponent $\alpha<1$ over length $O(R W)$, with an arbitrarily large moment. For the lower bounds on $M_l$, when the path is confined, the unrestricted value is $B_a((x_l,0),(d_{2h},2h))-a(d_{2h}-x_l)-2h\mathfrak b(a)$ by recovery. Apply (PF16) at the origin and (PF3) for the horizontal translation. The two ordinary upper bounds follow from (TU2). All claims are at the specified individual $x$ with constants uniform in $x$.

On this good event the original optimizers are exactly those for the tube problem. The changed optimizer at the indicated start scores at least $M_l-z$ with the **original** terminal reward by the definition of $z$. If $h\ge C R^b$ as in Lemma 39, apply (MV123) at each start, conditioning as there. The event of first agreement $E_j(x)$ has a version determined by the exposed paths on the good event. More precisely use the first agreement test on the two original **restricted** paths, denoted $\widehat E_j(x)$. This is $\mathcal D$-measurable, and its symmetric difference from $E_j(x)$ has probability at most $C_s R^{-s}$. We obtain
$$
 \begin{split}
 &\mathbb P\{\text{change on }[x,x+k),\, E_j(x)\}\\
 &\qquad\le C R^b\,\mathbb E[(z/A)\mathbf1_{E_j(x)}]+C_s R^{-s}.
 \end{split}\tag{MV131}
$$
Here we replace $\widehat E_j$ by $E_j$ on the right using (MV130) and Cauchy–Schwarz, increasing the initial error power. We did not condition on the changed optimizer or on confinement of the true paths when applying (MV123). The exterior sigma algebra includes both upper fields and the original rows below $h$. All remaining middle weights are still independent uniforms.

For $h<C R^b$ instead use (MV124) and the first bound in (MV130). Since $W\le C h\le C' R^b$, after increasing a fixed exponent $b'$ we obtain
$$
 \mathbb P\{\text{change on }[x,x+k),\, E_j(x)\}
 \le C R^{b'}\frac{k}{W}\,\lambda W^{1-\alpha}
       + C_s R^{-s}.
 \tag{MV132}
$$
Indeed the unadjusted cost is $C R^2 W^2\lambda$, and the ratio to $k\lambda W^{-\alpha}$ is bounded by $C R^2 W^{2+\alpha}$.

**Step 3. Averaging over positions.** For $j>0$, the number of $x\in[0,W-1]$ with $E_j(x)$ is at most $k$ times the number $Y$ of distinct first entrances on row $h_{j-1}$ from all starts $0,\ldots,2W$. Each detected change in the ordered sequence of columns belongs to at most $k$ such intervals. The variable $Y$ has all finite norms bounded uniformly by (WC7), since $w_{h_{j-1}}\asymp W$. For $j=0$ use the same bound with $Y=\lceil W/k\rceil$ bounded deterministically by (MV129). The probability on the left of (MV131) does not depend on $x$. Average that inequality over $x$, using the same tube and $z$ throughout. For any $0<\zeta<1$,
$$
 \mathbb E[(z/A)Y]
 \le (\mathbb E[z/A])^{1-\zeta}
       \|z/A\|_2^\zeta\,\|Y\|_{2/\zeta}
 \le C_\zeta R(\lambda W^{1-\alpha})^{1-\zeta}
$$
by Hölder. Together with (MV132) this gives
$$
 \mathbb P\{\text{change on }[0,k),\, E_j(0)\}
 \le C_\zeta R^{b''}\frac{k}{L_j}
       (\lambda L_j^{1-\alpha})^{1-\zeta}+C_s R^{-s},
 \tag{MV133}
$$
where the fixed exponent $b''$ does not depend on $\zeta,s$.

Since $L_j/k=2^j$, the first terms sum to at most $C_\zeta R^{b''}u^{1-\zeta}$ by geometric summation. There are at most $C(1+\log(1/u))$ other terms, and the final probability $C k/L_J$ is at most $C u^{1/(1-\alpha)}$. Take $\zeta=\epsilon/2$, then $R=R_0 u^{-\epsilon/(2b'')}$ with $b''\ge1$, and then take $s$ sufficiently large. This proves (MV126) and (MV127).

**Step 4. Separating the block and half-row.** For (MV128) it suffices to consider $D/k$ sufficiently large. Take a small $\tau>0$ and set
$$
 H=m(\lceil D(k/D)^\tau\rceil,a),\qquad W=w_H\asymp D(k/D)^\tau .
$$
In rows $0\le t<H$ separate the regions by the deterministic line $x=D/2+\rho t$. On the left retain original weights strictly to the left of this line in these rows and all original upper weights. Replace the rest of the first $H$ rows independently. On the right retain original weights strictly to the right of this line in those rows, using an independent field elsewhere, including all upper rows. These two new environments are independent in rows $t\ge0$. Any original or new field has the product law.

For the left half-row the change probability is at most $C e^{-c (D/W)^\nu}$ by (PF16) applied to the original and modified rays from column zero. All other starts for its increments are to their left by order. When all the rays avoid the changes, comparison to row $H$ with unchanged upper boundary gives equality. For the right block first replace the upper field alone and use (MV126) at height $H$. Then make the lower changes. The possible extra failure is bounded by the same exponential using the two rays from column $D$ before and after the lower changes. Thus both simultaneous identifications with the independent copies fail with probability at most
$$
 C_{\epsilon'}(k/W)^{(1-\alpha)(1-\epsilon')}
       +C e^{-c(D/W)^\nu}.
$$
The total variation in the convention of the statement is at most twice this probability. Choose $\tau,\epsilon'$ so that $(1-\tau)(1-\epsilon')>1-\epsilon$. This proves (MV128). Interchanging the two sides of the deterministic line and retaining the original upper field for the half-row proves the reflected estimate.

## Scope

The independent upper replacement in [(WC7)](../../results/21-counts/counts.md) controls the mean absolute change per unit increment. Here it enters the bound on $z$ one row-scale above a potential disagreement. Uniform continuity of a test of the increments is unnecessary because the event in (MV126) requires actual equality on the full block. Even at $\alpha=1/2$ the resulting exponent does not give an estimate for (B4) at comparable scales.
