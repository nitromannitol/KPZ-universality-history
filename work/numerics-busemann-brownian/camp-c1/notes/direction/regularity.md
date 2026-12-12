# Conditional regularity at all labels in an interval

Take independent uniform weights, $f(t)=g(t,1-t)$ and $a=f'(t)$ as in [the direction report](REPORT.md). Let $I$ be any compact interval of labels with nonempty interior. Suppose there are constants $c_0>0,C_0<\infty$ such that
$$
 c_0\sqrt n\leq \mathbb E|S_n^a|\leq \sqrt{v_a(n)}\leq C_0\sqrt n
 \qquad (a\in I,\ n\geq1)
 \tag{DR1}
$$
with $S_n^a=B^a(0,ne_1)-\mu_1(a)n$ and $v_a(n)=\mathbb E(S_n^a)^2$. This is the local conclusion (DF10) of [the Baire alternative](flat.md). It does not assume a lower quadratic contact.

**Theorem 11. Author proof conditional on (DR1), pending check.** There are constants $C<\infty$ and $0<\eta<1/100$ depending only on $I,c_0,C_0$ such that
$$
 p_T(a)\leq C T^{-1/2-\eta}\qquad(a\in I,\ T\geq1),
 \tag{DR2}
$$
where $p_T(a)$ is the probability the recovering rays from $0,(1,-1)$ have distinct vertices at step $T$. The [noise estimate (DN1) and Corollary 7](noise.md) hold uniformly on $I$. Also
$$
 |f'(x)-f'(y)|\leq C|x-y|^\alpha\qquad
 (f'(x),f'(y)\in I),\qquad \alpha=\frac{1/2+\eta}{1-2\eta}>\frac12\,.
 \tag{DR3}
$$
In particular if the first alternative of [Corollary 10](flat.md) fails, every compact interval inside the resulting dense open set satisfies these conclusions.

We check the changes in [the single-length coalescence argument](power.md) and its inputs. Its positive scale exponent will now follow from the lower bound of (DR1) in place of a tangent estimate.

## Proof

**Step 1. Ordinary scales, author proof under (DR1).** The directions are in $[\tau,1-\tau]$ for some $\tau>0$. Use the cost, minimizing column, ordinary maximum and width notation $a_m(j),j_m,U_0^m,D_m,A_m,w_m$ of [15, Step 1](../../results/15-all-lengths/proof.md), allowing the label to vary in $I$. We have uniformly
$$
 0\leq j_m\leq C m,\qquad
 c A_m\leq w_m\leq C A_m^2,\qquad
 D_m^2 w_m\geq c m,\qquad
 c m^{1/4}\leq A_m\leq C\sqrt{m\log(2m)}\,.
 \tag{DR4}
$$

In detail, by [the contact estimate, Step 1, (MC2)](../moments/contact.md) we have an exponential tail for the ordinary maximizing displacement beyond $C m$, the estimate on $D_m$ and the same upper bound for $e_m=\min_j a_m(j)$ by taking $j$ within one unit of $\rho(m-1)$ where $\rho=t/(1-t)$. The tangent deficit for $(j,m)$ is at least $c j$ when $j\geq C m$, by the uniform gap close to the axis in the same proof. This bounds $j_m$ by the support estimate for $a_m$. The distribution function argument, the terminal score (AT29), the convexity and extension arguments and the crossing probability (AT3) in Step 1 of 15 now apply uniformly. Indeed they use nonpositive mean and almost sure attainment of the ordinary maximum, $D_m\geq1/4$ and boundedness of $\mu_1(a)$, with no need for a quadratic deficit. Nonpositive mean is [03, (E5)](../../results/03-exits/proof.md) with the integrable maximizing displacement just noted. In particular these arguments give the lower bound on $w_m$ and $D_m^2 w_m\geq c m$.

For its upper bound take the two endpoints $j_-,j_+$ of the low-cost interval defining $w_m$. Write $F(j)=B^a((0,m),(j,m))-\mu_1(a)j$. Since the centered cocycle value from zero to $(0,m)$ dominates $R_0^m(j)-F(j)$ at both points and has expectation zero, choosing the smaller of the two $F$ values gives
$$
 0\geq -2 A_m+\mathbb E\max(-F(j_-),-F(j_+))
      = -2 A_m+\frac12\mathbb E|S_{w_m-1}^a|\,.
$$
Here $F$ uses only the rows at or above $m$, independently of the two ordinary values. By (DR1) and $A_m\geq1/4$ this proves the upper width bound even when $w_m=1$. Combining with the terminal estimate and $A_m\geq D_m$ proves (DR4).

**Step 2. The scales for the disjoint tests, author proof under (DR1).** The [box estimates (BX3), (BX11)](../sign/boxes.md), [negative mean estimate (SP2)](../sign/separation.md) and [consecutive-segment comparison (GS3)](../sign/greedy.md) have uniform constants in this setting. The following gives the dependency checks.

* The inputs [mean cost estimates, Steps 1, 5–7 and the negative tail in Step 11](../sign/intrinsic.md) needed in the box estimates are supplied by Step 1 here and the proof in 15. For parameters $A\geq A_m$ in place of $A_m$ the same arguments give the width lower bound $c A$, crossing and ratio estimates (IN3)–(IN4) by convexity and splitting at half the height. The [stopping bound (ST1)](../sign/stopping.md) uses the same affordable interval, $A\geq1/4$, bounded $\mu_1$ and the nonpositive mean of the ordinary maximum. In the box estimates the tube slope $j_m/m$ is bounded by (DR4). All choices of deterministic outer rows, probability thresholds and tube radii use only these bounds and the constants of the record assumption (BX1).
* In [the proof of (SP1)](../sign/separation.md), for a putative contrary sequence of labels and scales, the needed uniform tightness and integrability follow from (BX3) and (AT5). We have $w_m\to\infty$ by (DR4). The choice of the initial separation, passage to a limiting pair, tube comparison and concatenation are unchanged, since in each instance both paths use the same label. In Step 5 there, the lower bound on $A_m$ in (DR4) suffices in place of (TW2) for counting records. The shifted-height comparison can be taken directly from [15, (AT8)](../../results/15-all-lengths/proof.md), whose proof uses (AT3), (AT28), convexity and concatenation with the uniform constants just found. This proves uniformity of (SP2).
* In the proof of (GS3) the displacement cutoff $K_{3T}\leq C_3 T$ for the selected path has an error smaller than every inverse power uniformly in $a$. The ray from every start is ordered between the two extreme labels by [the argument for (DA10)](windows.md). Apply [09, (L1)](../../results/09-labels/proof.md) at those fixed labels as in that argument. All estimates concerning $j_m$ and $e_m$ in (GS3) use only their linear upper bounds. The remaining inputs for the path counts are the slab moments in (GS2), the foregoing crossing probability, the negative tail (AT5) and independence of the slabs.

**Step 3. The score argument, author proof under (DR1).** Use Step 1 of [the power improvement](power.md), retaining the biased initial law with (DP4). In the definition of $Z_m$ let $w_s=w_s(A_s)$ and take the interval of starts to have length $w_s$ beginning at
$$
 \max\{0,j_l-\lfloor w_s/2\rfloor\}\,.
$$
A nonnegative column outside this interval still has distance at least $w_s/2$ from $j_l$. Thus (PW11) is unchanged. For (PW10) only the length is used because the product law is translation invariant. This guarantees the measurability condition on $E_H$ in (DP5) directly, with no upper bound on $w_s/s$. All other estimates producing (DP5) are uniform by Step 2.

Choose the small ratio $H/T$ in Step 2 of the power improvement using $\tau$ in place of $1-t$ in the upper restriction. Use (BA17) uniformly as in the proof of (DA10). In Step 3 there the estimate on the time to reach row $2H$ uses a fixed angular deviation toward the horizontal axis, controlled uniformly by (L1) at the extreme label as before. For (DP9), (MC2) is uniform, as are the far tails of ordinary and recovering displacements. The axis tails of (L1) and moments of [01, (M1)](../../results/01-moments/proof.md) are uniform on compact direction intervals. Thus every constant and lower threshold for (DP1) is uniform. Step 5 there at $\beta=1$ with the given bound $C_0^2 n$ proves (DR2). The run lengths in [the noise argument](noise.md) use only the same fixed angular deviations and (M1), so that (DR2) makes (DN1) and Corollary 7 uniform as well.

**Step 4. Conversion into the modulus, author proof under (DR1).** Take $x<y$ with $f'(x)>f'(y)$ in $I$, choose these two labels and their midpoint in increasing label order, and put $d=(f'(x)-f'(y))/2$. Use [the crossing count (DA17)–(DA18)](windows.md) with
$$
 N=\lceil C_1 d^{-2}\rceil,\qquad V=C_0^2 N,\qquad
 T=1+\lceil C_2 N^{1/(1/2+\eta)}\rceil\,.
$$
Take $C_1$ large for the first inequality in (DA17), $C_2$ large by (DR2) for its second inequality. The chosen directions for the two extreme labels can be $y,x$ as in Step 5 of the crossing proof. Thus
$$
 y-x\geq c N/T\geq c' d^{2(1/(1/2+\eta)-1)}\,.
$$
This is (DR3). In the remaining case of equal derivatives it is immediate.

## Scope

The estimates here only constrain the situation if no eligible negative direction exists or if (DR1) otherwise holds. The same-field adjacent covariance and the Brownian target remain open.

