# A marked score for terminal perturbations

Use the same signed antidiagonal heights and indices $p_s(i),K_{s,r}(i)$ as in [the seam calculation](seams.md). The selected uniform direction has $t=t_*$ and $\rho=t/(1-t)$. Throughout this note assume
$$
 v_H(n)=\mathbb E\big[B^c(0,ne_1)^2\big]\leq C n\quad(n\geq1).
 \tag{M10}
$$
This upper bound is open. We use [the path mark in 17, (ET1)–(ET2)](../../results/17-variance-power/tests.md), [15, Step 1](../../results/15-all-lengths/proof.md), [09, (L1)](../../results/09-labels/proof.md) and [Theorem 28](quadratic.md) at its conditional scope. All conclusions here are author claims. Powers of logarithms are absorbed by decreasing the gain in the exponent.

The mark in 17 activates a positive fraction of weights on many relevant paths while being rare in product measure. For a derivative of an arbitrary test of the bottom profile, the sum of the velocities along each path must give the assigned terminal perturbation exactly. We therefore stop accumulating the marked velocities when this sum reaches the target. A separate lower strip supplies any remaining part if there are too few marks along a path.

## Theorem 34. Averaged gradient with an improved power

There are constants $C<\infty$ and $0<\gamma<1/10$ such that the following holds at every dyadic $r\geq8$. Condition on all weights at levels at least $r$, denoting this sigma algebra by $\mathcal F_r$. Given this field, the terminal profile at level $r$ and all deterministic real tags $(g_i)$ of finite support specify a perturbation of the form in [Theorem 7, (D1)](scores.md). For a test $F$ of finitely many heights at level zero with bounded first derivatives, let $P_r F$ denote the transition from level $r$ to zero evaluated at the terminal profile. Normalize the unperturbed terminal profile by setting its height at column zero equal to zero. Then
$$
 \mathbb E\left[
   \frac{|\partial_g P_r F|^2}{\operatorname{Var}(F\mid\mathcal F_r)}
 \right]\leq C r^{-1-\gamma}\sum_i |g_i|^2,
 \tag{M11}
$$
with zero for the ratio if the denominator vanishes. There is a score for $\partial_g P_r F$ supported on levels at least $r/2$ and centered given $\mathcal F_r$. This score also works for $\mathcal F_r$-measurable random tags of deterministic bounded support with finite second moments. For such tags the bound in (M11) is replaced by the weighted sum (M14) below.

### Step 1. The marking event on the selected paths, proved under (M10)

Fix large $r$ and $s_0=3r/4$. Choose a sufficiently small constant $c_0>0$ depending on $t$ and put $T=\lfloor c_0 r\rfloor$. The event $E_T$ of [17](../../results/17-variance-power/tests.md) can be chosen measurable with respect to sites with positive row and nonnegative column. Indeed its delayed tests use heights $m$ increasing through at least $c\log T$ indices, and start intervals with $w_{m/K}$ columns centered to within one half at $j_{m/L}$, with fixed $K,L$. By [15, Step 1](../../results/15-all-lengths/proof.md),
$$
 w_l+|j_l-\rho l|\leq C l^{3/4}\log^{1/4}(2l).
$$
For the second term use the deterministic quadratic lower bound on $a_l(j_l)$ and its $O(\sqrt{l\log(2l)})$ upper bound there. Thus these start intervals lie to the right of zero after discarding only bounded heights, permitted in Step 2 of the mark proof. All paths used in the tests go right or up from these starts. Consequently $\mathbf1_{E_T}(\theta_x\omega)$ depends only on levels strictly above $x$, where $\theta_x$ brings $x$ to zero.

For $s_0\leq s<r$ and $x=p_s(i)$ write $e_x=\mathbf1_{E_T}(\theta_x\omega)$, $W_x=\omega_x$, $\phi(u)=u(1-u)$ and $p(x)$ for the chosen parent of $x$ on the recovering path. Set $t_x=0$ on level $r$, then recursively set
$$
 t_x=\min(1,t_{p(x)}+C_0 r^{-1}\phi(W_x)e_x)
       \qquad (s_0\le s<r).
 \tag{M12}
$$
For $x=p_s(i)$ on levels $r/2\le s<s_0$, let $y_x$ be its ancestor on level $s_0$, meaning the vertex reached by following its recovering path. Define
$$
 P_x=\begin{cases}
 \mathbf1_{\{t_{y_x}<1\}},&r/2\leq s<s_0,\\
 e_x,&s_0\leq s<r.
 \end{cases}
$$
With $C_0$ sufficiently large we claim
$$
 \sup_{r/2\leq s<r,\,i\in\mathbb Z}\mathbb E P_{p_s(i)}
   \leq C r^{-\gamma_0},\qquad
 \gamma_0=\min(1/4,\gamma_*)>0
 \tag{M13}
$$
where $\gamma_*$ is from (ET2). In the upper strip this follows immediately from the product bound in 17.

For a fixed start $x$ in the lower strip, translate $x$ to zero and consider the entire recovering segment to first entrance on row $r$. Its displacement is at most $C_1r$ except on probability smaller than every fixed inverse power by (L1). The centered score to this entrance is $H_r+F_r(K_r)$ in the *horizontal row* notation of [Theorem 27](segments.md). By (Q1) in Theorem 28 its absolute value exceeds $T^{2/3}/4$ with probability at most
$$
 C\left(r^{1/3}\log^4(2+r)/T^{2/3}\right)^{3/2}\leq C r^{-1/4}.
$$
Here use $p=2$ in (Q1). The choice of the row $r$ leaves at least $3r/4$ rows after the visit to $y_x$ since $s_0-s\leq r/4$.

Except on probability $C e^{-c r^{1/3}}$, every centered path score between comparable sites in $[0,C_1r]\times[0,r]$ is bounded above by $T^{2/3}/4$. Use the supporting plane and the ordinary concentration (M3) in [01](../../results/01-moments/proof.md) with a polynomial union. Hence every centered segment score along the path to this row is at least $-3T^{2/3}/4$ and at most $T^{2/3}/4$, subtracting the two complementary pieces. On this event the continuation from $y_x$ satisfies (ET1), provided $6T\leq3r/4$ and $C_1r\leq T^2$. For all large $r$ these inequalities hold with $c_0$ small and fixed.

Moreover the first entrance on row $6T$ relative to $y_x$ occurs within $r/4$ steps, except on probability smaller than any fixed inverse power. Indeed choose $c_0$ so that $6T< (1-t)\lfloor r/4\rfloor/2$. Apply (L1) at that many steps, using the step count $\lfloor r/4\rfloor$, to all possible starts $y_x$ on the level, of which there are at most $r+1$. Apply (ET2) to the same possible starts by a union bound. Thus along the continuation in levels $s_0,\ldots,r-1$ there are at least $c_*T$ marked vertices, with the constants of 17. At least half of those have $\phi(W_z)\geq\epsilon$ for some fixed $\epsilon>0$, except on an exponentially small event. Indeed count at most $(r+1)2^r$ paths of the required length and at most $2^r$ subsets on each, and use $P(\phi(W)<\epsilon)\leq4\epsilon$ independently on the vertices of a fixed path. Choose $\epsilon$ so small that $(r+1)4^r(4\epsilon)^{c_*T/2}$ is exponentially small. Taking $C_0$ large in (M12) forces $t_{y_x}=1$. This proves (M13), uniformly in the originally fixed $x$. The estimates allow the selected $y_x$ to have a biased law.

### Step 2. A score with exact total displacement, proved

There is an $\mathcal F_{r/2}$-measurable score $Z_r(g)$, centered given $\mathcal F_r$, such that
$$
 \begin{split}
 \mathbb E[Z_r(g)F\mid\mathcal F_r]&=\partial_g P_r F,\\
 \mathbb E|Z_r(g)|^2
 &\leq C r^{-2}\log^4(2r)
 \sum_{r/2\leq s<r}\sum_{i\in\mathbb Z}
  \mathbb E\big[(P_x+r^{-10})|g_{K_{s,r}(i)}|^2\big],\qquad x=p_s(i).
 \end{split}
 \tag{M14}
$$
Only finite sums occur, since the support of $g$ is bounded and the displacement lies in $[0,r-s]$. In the upper strip define a velocity at $x$ by
$$
 v_x=(t_x-t_{p(x)})g_{K_{s,r}(i)} .
$$
All quantities in this expression except $\phi(W_x)$ in (M12) are fixed on varying $W_x$ alone when the formula for $t_x$ is expanded. The difference vanishes at both endpoints and is absolutely continuous with derivative bounded by $C_0 e_x/r$. Thus the negative sum of the derivatives $\partial_{W_x} v_x$ is a centered score given $\mathcal F_r$. Its terms are orthogonal, by conditioning on the earliest site of each pair with the other weights fixed. For equal levels each derivative uses no other weight on that level. This gives the upper-strip part of the second bound.

For the lower strip, conditional on $\mathcal F_{s_0}$, take terminal tags
$$
 h_j=(1-t_{p_{s_0}(j)})\,g_{K_{s_0,r}(j)} .
$$
Here $p_{s_0}(j)$ means the site, distinct from the parent map $p(\cdot)$. Apply the score construction in Theorem 7 on $[r/2,s_0)$ with these tags, using the sign in (D10). Average its auxiliary marks out given the field, which only reduces its second moment. The result is centered given $\mathcal F_{s_0}$, hence orthogonal to the upper-strip term. The conditional score bound established in Step 4 of Theorem 7, with parameter $A=12$ there, gives
$$
 C r^{-2}\log^4(2r)
 \sum_{r/2\leq s<s_0}\sum_{i\in\mathbb Z}
 \mathbb E\big[ |h_{K_{s,s_0}(i)}|^2\big]
 + C r^{-13}\log^4(2r)\sum_j\mathbb E |h_j|^2 .
$$
In the first sum the squared tag is bounded by $P_x |g_{K_{s,r}(i)}|^2$. For the last sum we use $\sum_j |h_j|^2\leq\sum_j |g_{K_{s_0,r}(j)}|^2$, so this part is bounded by the remainder in (M14) at the single level $s_0$.

Apply one-coordinate integration by parts to the test $F$ including the layers below $r/2$. As in [Theorem 7, (D10)](scores.md), its derivative in a weight uses the visit indicators for the paths starting at the tested sites. Almost sure differentiability and boundedness of the coordinate derivative follow from the maximum formula, no ties, and the derivative assumption. The contributions along each such path telescope in the upper strip to $t_y g_k$ at its level-$s_0$ vertex $y$ and level-$r$ terminal $k$. The lower-strip score contributes $(1-t_y)g_k$ by Theorem 7. Their sum is the exact terminal tag, giving the first line of (M14). The argument holds for random tags known given $\mathcal F_r$, with the identities justified first at bounded tags and then by truncation using the finite bound. Boundedly many small $r$ where a strip is too short or (M13) was not proved may use a single score on $[r/2,r)$ by Theorem 7, with $P_x=1$ there and enlarged constants.

### Step 3. The averaged bound, proved under (M10)

For deterministic $g$, translation of $i$ to zero gives
$$
 \sum_i\mathbb E[(P_{p_s(i)}+r^{-10})|g_{K_{s,r}(i)}|^2]
  =\big(\mathbb E P_{p_s(0)}+r^{-10}\big)\sum_j|g_j|^2
$$
on each layer. This identity needs no independence of the mark and the displacement. Now apply (M13) and (M14), absorbing the logarithm by taking any fixed $0<\gamma<\min(1/10,\gamma_0)$. Conditional Cauchy–Schwarz in (M14) proves (M11). $\square$

## Scope of the improvement

The power saving applies to terminal tags fixed in advance after averaging the squared conditional derivative normalized by the conditional variance. A tag chosen according to the observed upper profile can preferentially select terminals with many ancestors. For such tags (M14) still involves the marked ancestor mass. No bound replacing it uniformly by $C r^{1-\gamma}$ has been proved.
