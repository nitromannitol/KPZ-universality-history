# Conditional densities for separated values of the horizontal profile

Use [(MV120)](disjoint.md), a two-sided stationary first moment bound at **one** horizontal mean $a$ with exponent $0<\alpha<1$ in the uniform model. Write $H_i=B_a(i e_1,0)+a i$ for signed centered heights, and use $H_0=0$. For integers $m\ge1$ and $n\ge1$ choose $m$ columns $x_1,\ldots,x_m$ separated from one another and from zero by distances at least $n$. Set
$$
 X=n^{-\alpha}(H_{x_1},\ldots,H_{x_m}),\qquad
 Y=(H_i:\min_j |i-x_j|\ge n).
$$
Total variation has the convention of [Theorem 40](replacement.md).

**Theorem 41. Conditional author proof pending check.** Uniformly over these choices, for $0<\epsilon<1$,
$$
 \big\|\mathcal L(X+u,Y)-\mathcal L(X,Y)\big\|_{\rm TV}
 \le C_{m,\epsilon}|u|^{1-\epsilon}
 \qquad (u\in\mathbb R^m).
 \tag{MV134}
$$
The marginal law of $X$ has a density $f$ with $\|f\|_p\le C_{m,p}$ for every $1\le p<\infty$. For any measurable set $E$ in the product of the two value spaces,
$$
 \mathbb P((X,Y)\in E)\le C_{m,\epsilon}
 \big(({\rm Leb}_m\otimes\mathcal L(Y))(E)\big)^{1-\epsilon}
 +C_{m,A}\, n^{-A}\qquad(A>0).
 \tag{MV135}
$$
Here $\mathrm{Leb}_m$ denotes Lebesgue measure on $\mathbb R^m$.

Let $P$ be any locally uniform subsequential limit in law of the continuous interpolation of $(H_i/N^\alpha)$ at points $i/N$. For real $t_1,\ldots,t_m$ separated from each other and zero by at least $h>0$, let
$$
 X_\infty=h^{-\alpha}(P(t_1),\ldots,P(t_m)),\qquad
 Y_\infty=(P(t):\min_j |t-t_j|\ge h).
$$
Then $\mathcal L(X_\infty,Y_\infty)$ has a density with respect to $\mathrm{Leb}_m\otimes\mathcal L(Y_\infty)$ with norm at most $C_{m,p}$ in every $L^p$ for $1\le p<\infty$, uniformly in $h$ and the positions. In particular, for $m=1$ and $r>0$,
$$
 \mathbb E\left[\left(\frac{\operatorname{Var}(P(t_1)\mid Y_\infty)}
                                      {h^{2\alpha}}\right)^{-r}\right]\le C_r.
 \tag{MV136}
$$
For any fixed list of distinct nonzero times, convergence along the subsequence of the values at the nearest mesh points holds in total variation and in $L^p$ of their densities for all finite $p\ge1$.

## Proof

**Step 1. Microscopic changes of heights.** Write $h_i=B_a((i,0),z)$ for any fixed reference $z$ on row one and $v_i=B_a((i,1),z)$. Then
$$
 h_i=\omega_{(i,0)}+\max(v_i,h_{i+1}).
$$
On a finite interval of indices $[l,r]$ condition on all higher rows and row-zero weights strictly to its right. Then $h_{r+1}$ is fixed, since a path representation for this cocycle uses no weight of row zero on its left. The conditional law of $(h_i)_{l\le i\le r}$ has Lebesgue density one on the domain
$$
 0\le h_i-\max(v_i,h_{i+1})\le1\quad(l\le i\le r)
$$
and zero outside by successive uniform translations from right to left. Translating just $h_i$ by $d$ can violate only its own and the preceding constraints. Each corresponding original uniform value must be within $|d|$ of a boundary for this to happen. The overlap of the two unit-density laws therefore gives total variation at most $8|d|$. This bound passes to the full sequence, first using finite intervals covering the translated index and any desired finite tests, then approximation of arbitrary measurable tests by cylinder tests in the sum of the two laws. By successive translations at the $m$ indices, leaving $h_0$ fixed,
$$
 \|\mathcal L(X+u,Y)-\mathcal L(X,Y)\|_{\rm TV}\le C_m n^\alpha |u|.
 \tag{MV137}
$$

Also the joint marginal density of the uncentered differences $h_{x_j}-h_0$ is bounded by one. Indeed condition on the upper rows and all row-zero weights outside the $m+1$ prescribed columns including the origin. The heights at these columns in order from right to left are given by successive translations of the corresponding fresh uniforms depending on previously computed heights and the conditioned data. Their joint density is one on a domain where the height of the rightmost column lies in a fixed interval of length one. Changing coordinates to the $m$ differences and the height at the rightmost column preserves volume. Integrating that last height gives the bound. Thus
$$
 \mathbb P(X\in E_0)\le n^{m\alpha}\,{\rm Leb}_m(E_0)
 \tag{MV138}
$$
for all Borel $E_0$.

**Step 2. Independent tubes.** Fix $R\ge R_0$ large. We claim there are $C,b>0$ independent of $R,n$ such that when $n\ge C R^b$, $X,Y$ can be coupled to another pair $\widetilde X,\widetilde Y$ with
$$
 \mathbb P((X,Y)\ne(\widetilde X,\widetilde Y))\le C_{m,A} R^{-A}
 \quad(A>0),
 \tag{MV139}
$$
and with the following properties. There is conditioning data $\mathcal G$ determining $\widetilde Y$. Conditional on $\mathcal G$ the coordinates of $\widetilde X$ are independent real variables. After deleting an event of total probability at most $C_{m,A}R^{-A}$ for every $A>0$, their joint conditional subprobability law has Lebesgue density bounded by $C_m R^{b_m}$ and the integral of the absolute change of this density under translation by $u$ is at most $C_m R^{b_m}|u|$. Deletion is by restricting each conditional factor, without normalizing by the probability retained.

Take $T=m(\lceil n/R\rceil,a)$ in [(PF1)](../../results/20-profile/proof.md), using $m(\cdot,a)$ for the first height and $m$ alone for the number of starts. Thus $W=w_T\asymp n/R$ and $A_T\asymp W^\alpha$ by [(WC2)](../../results/21-counts/growth.md). For each start $x_j$ take the deterministic tube
$$
 |x-x_j-\rho t|\le n/4,\qquad 0\le t<T,
$$
and the analogous first entrance interval on row $T$. The tubes are disjoint. For sufficiently large $n$ there are confined paths by following a rounded line of bounded slope. Use for the interior values the restricted maxima to row $T$ inside the corresponding tubes, with terminal Busemann heights on that row. For all exterior sites, including zero, use heights in a single modified environment where all the tube weights strictly below row $T$ have been replaced by independent uniforms. Use a common reference on row $T$, subtract the height at zero in this modified environment, and center and normalize as in $X,Y$. The data $\mathcal G$ consist of the original weights outside the tubes and the independent replacement weights. They determine the modified exterior heights, upper terminal profiles and reference translations.

By [(PF16)](../../results/20-profile/exits.md), the probability that any given interior path misses its tube or its terminal interval is at most $C e^{-c R^\nu}$. The exterior paths never touch the altered sites, before and after replacement, except for the same type of error. To see this it suffices to test the paths from $x_j\pm n$ for each $j$ in each environment against the corresponding tube, since all starts outside that neighborhood have ordered paths. By (PF16) each test fails with probability at most $C e^{-c R^\nu}$. On success, comparison to row $T$ with the common upper boundary gives equality of all the exterior heights. This proves (MV139).

**Step 3. Conditional densities.** For the path from each $x_j$, use the horizontal pin $x_j+d_T$ on row $T$ with $d_T=\lfloor\rho T\rfloor$. Its restricted maximum $M$ in centered coordinates uses the terminal function $V$ of [(MV122)](disjoint.md), translated by $x_j$ and with $T$ replacing $2h$. The corresponding coordinate of $\widetilde X$ is $M/n^\alpha$ plus a $\mathcal G$-measurable translation. Given $\mathcal G$, the maxima are independent over the tubes. By (PF3), except on an exterior event of probability at most $C_{m,A}R^{-A}$ for each $A$, all their terminal functions have upper bound $C R A_T$ on the required intervals. This uses $\alpha<1$ and the bound $C_q n^\alpha$ for the maximal $q$th norm of the centered profile there, taking $q$ arbitrarily large. On this exterior event of large probability, the conditional distribution function $F$ of each $M$ satisfies
$$
 F(-(R+1)A_T)\ge e^{-C R^{b_1}}
 \tag{MV140}
$$
for a fixed $b_1$. Indeed apply the proof of [(MV125)](disjoint.md) to the entire tube of height $T$ and radius bounded by $C R W$. Require every confined centered score to be at most $-(R+1+C R)A_T$. Taking larger constants in that proof suffices. The required height bound $T\ge C' R^{b'}$ follows by taking $b$ sufficiently large in $n\ge C R^b$ since $W\le C T$.

Brunn–Minkowski as in Lemma 39 gives log concavity of $F$ on the independent cube. It is absolutely continuous by the fresh additive first weight. On $[-R A_T,\infty)$ the nonnegative right derivative of $\log F$ is nonincreasing and bounded above by $C R^{b_1}/A_T$ by (MV140) and the secant estimate. The density on that half-line can therefore be represented almost everywhere as the product of $F$ and this bounded monotone derivative. With zero extension to the left its absolute supremum and total variation as a function on the line are at most $C R^{b_1}/A_T$. The conditional density after retaining only $M\ge -R A_T$ and scaling and translating is thus bounded in both respects by $C R^{b_1+\alpha}$, since $n^\alpha/A_T\le C R^\alpha$. The probability removed by this cutoff, averaged over $\mathcal G$, is at most $C_A R^{-A}$ for every $A$ by (PF16) for the unrestricted height and the confinement estimate in Step 2. Discard also the exceptional exterior event. For the conditional product density, multiply the suprema for an upper bound and sum the one-coordinate translation estimates using that each factor has mass at most one. The translation estimate for a one-dimensional bounded-variation density is its variation times the absolute shift, by integration against its derivative measure. This proves the claim following (MV139).

**Step 4. Uniform bounds.** For (MV134), if $n\ge C R^b$ the triangle inequality and Steps 2–3 give the bound $C_m R^{b_m}|u|+C_{m,A}R^{-A}$ for every $A$. If $n<C R^b$, (MV137) gives the same bound after increasing $b_m$. For $0<|u|\le1$ choose $R=R_0 |u|^{-\epsilon/b_m}$ with $b_m\ge1$, then $A$ large. This proves (MV134), using the trivial bound for larger shifts.

For a Borel set $E_0\subset\mathbb R^m$ we have
$$
 \mathbb P(X\in E_0)\le C_m R^{b_m}{\rm Leb}_m(E_0)+C_{m,A}R^{-A}
$$
for every $R\ge R_0$ by (MV138) or Steps 2–3. As above this gives the bound $C_{m,\epsilon}{\rm Leb}_m(E_0)^{1-\epsilon}$. In particular the density exists. Testing on its level sets $\{f>t\}$ yields $\mathrm{Leb}_m\{f>t\}\le(C_{m,\epsilon}/t)^{1/\epsilon}$, giving all the asserted finite norms by taking $\epsilon<1/p$ for the high levels and using integrability for the low levels.

For (MV135) put $\delta=({\rm Leb}_m\otimes\mathcal L(Y))(E)$. In the range $n\ge C R^b$ Steps 2–3 give
$$
 \mathbb P((X,Y)\in E)\le C_m R^{b_m}\delta+C_{m,A}R^{-A}
 \tag{MV141}
$$
for every $A>0$. Indeed when integrating the conditional probability for $(\widetilde X,\widetilde Y)$ use the smaller of one and the density bound times the volume of the relevant section at $\widetilde Y$. The resulting bounded function of the exterior variable can be tested at $Y$ instead, at cost at most the error (MV139). Take $R$ equal to the smaller of $R_0\delta^{-\epsilon/b_m}$ and $(n/C)^{1/b}$ when $\delta\le1$, permitting the first to be infinite at $\delta=0$. The last term with an arbitrarily large exponent in (MV141) gives the error in (MV135), after enlargement for bounded $n$. For $\delta>1$ use the trivial bound.

**Step 5. Passage to the limit.** For any finite set of exterior times take the nearest mesh columns, and take $n=\lfloor N h/2\rfloor$ for large $N$. These satisfy the required separations. Rescale the first argument of (MV135) by the bounded factor $(n/(N h))^\alpha$ and exterior heights by $N^{-\alpha}$. The scaling factor of the first argument is bounded away from zero, so the same estimate holds with a constant independent of $h$. By convergence along the subsequence the corresponding laws for these finite lists converge weakly. The product of Lebesgue measure with the exterior law converges against continuous compactly supported tests. For a continuous test $g$ of compact support taking values in $[0,1]$ the set estimate (MV135) extends to the estimate for its integral by integrating over level sets and using concavity of $x^{1-\epsilon}$. Thus the estimate passes to the limiting laws with no $n^{-A}$ error. Regularity of finite-dimensional measures gives the estimate for all Borel sets.

The resulting inequality extends to all exterior times by taking a countable dense set on the stated closed exterior, including any isolated points and endpoints, and using continuity. More explicitly restrict the first variable to bounded cubes, so both measures are finite there. Sets in the product sigma algebra are approximable in the sum of the measures by finite-coordinate tests and the bound passes to the limit. Exhausting the cubes gives the assertion for all sets. The level-set argument of Step 4 now proves the $L^p$ claim for the joint density relative to the product with the exterior law.

For $m=1$ let $f_y$ denote this conditional density and $v_y$ the conditional variance of $h^{-\alpha}P(t_1)$. It is finite almost surely by the moment bounds and positive by absolute continuity. At least $3/4$ of the conditional mass lies in an interval of length $4\sqrt{v_y}$ by Chebyshev. Hence
$$
 \int f_y^p\ge (3/4)^p(4\sqrt{v_y})^{1-p}
$$
for each $p>1$. Taking $p=2r+1$ and averaging proves (MV136).

Finally for a fixed list of distinct nonzero times, the finite-dimensional densities of the nearest mesh values have uniformly small translation errors by (MV134) and uniformly bounded higher norms by Step 4, using $n$ proportional to $N$ with a fixed small constant. They converge in $L^1$ to the limiting density. Indeed for any fixed smooth probability mollifier their convolutions converge pointwise by weak convergence and hence in $L^1$ by equality of total masses and dominated convergence applied to the minima with the limiting convolution. For mollifiers supported on a small radius the approximation error in $L^1$ is uniformly small by (MV134), and likewise for the limiting density by $L^1$ translation continuity. Interpolation with the higher norms proves the other $L^p$ convergences.

## Scope

The exterior observations are the profile values outside the specified neighborhoods. The argument does not state such density regularity after conditioning on the optimizing paths inside the tubes. Local conditional randomness and finite-dimensional convergence in total variation do not identify the limit as Brownian.
