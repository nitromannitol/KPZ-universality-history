# Directions, ties and the two marked sites

For independent real weights $Y$ set $m=\mathbb EY$ and $b_*=\operatorname{ess\,sup}Y$. Use the arrival convention and notation of §1 of the [bounded argument](../manuscript/round-05/candidate.pdf). Define
$$
 \mathcal V=\{v\in(0,1): f(v)<b_*\},\qquad
 \mathcal D=\{d:\text{every contact of }d\text{ lies in }\mathcal V\}.
$$
Use exponential tails on both sides and the two inequalities (HR1) in the [horizontal estimate](05-rows.md), after a fixed translation. The variant after (HR1) is also sufficient. For bounded weights the horizontal estimate in §2 of the bounded argument applies directly after a change of units.

**Theorem, conditional on the scale, path, comparison and identification arguments specified below.** For every nonconstant such law the conclusions of the bounded argument hold on $\mathcal V$, with uniform constants on compact subsets. In particular for each fixed $v$ in this set the whole rescaled field has the directed landscape as its proposed limit, the two stationary gradient components have the derivatives of the shape as means and the layer variance rate exceeds the squared slope. No assumption is made that different velocities share a common event of probability one for the directional limits. The following are the changes needed when joining the proofs. This is a working proof, with the status of each of its inputs recorded separately.

## Where the hypotheses change

**Proved.** Every nonconstant bounded law satisfies the tail conditions. Translate so that $0<m$, $0<F(0)<1$. For bounded support take $a$ larger than the upper endpoint in the first bound in (HR1). The lower ratio is at most one and vanishes once the decrement exceeds the distance from zero to the lower endpoint. If an independent bounded variable $Z$ is added to a Gaussian $G$, then $\mathbb P(G+Z>x)$ lies between the Gaussian tails at $x\pm\|Z\|_\infty$. With $M=\|Z\|_\infty$ use $a=3M$ in (HR1), since the Gaussian survival function obeys $S_G(u+v)\leq S_G(u)S_G(v)/S_G(0)$ for $u,v\geq0$. This follows by concavity of its logarithm. For the lower ratio, condition on $Z$ and use the Gaussian residual bound to the left of $M$, then integrate. Deterministic translations or means can be included in $Z$. For the exponential plus an independent bounded variable the upper tail comparison in [the two-sided argument](05-unbounded.md) applies and the lower endpoint is finite. For an exponential plus an independent Gaussian the upper comparison still holds. On the left condition on the exponential and use the Gaussian lower ratio uniformly at arguments bounded above. Every example in this paragraph with unbounded upper tail has $\mathcal V=(0,1)$. For continuous bounded laws this follows from the low-weight count as well.

For laws with an absolutely continuous part of mass greater than $1/2$, use the [small interval argument](05-density.md) with the lower-tail and positive-score arguments of the scale proof. The same shorter argument includes laws with smaller absolutely continuous mass if it extends above the mean shape or if the finite test at the end of that argument holds. For general distributions use the [comparison with a fixed resolution](05-comparison.md), including its count of possible sources. Both choices use the same stationary field. A lower bound on the density of one priced maximum is available in the shorter proof for continuous log-concave $F$, as in §12 of the bounded argument.

## The changes in the lattice proof

**Scale and directional identities, proved under the cited lemmas.** Start with [the general scale argument](05-scales.md), using (HR2) or its bounded version, and the [insertion proof](03-insertion.md). Use $T^{1/8}+\max_{h\leq T}\mathbb E K_h(c_h)^-$ as in (SA2), allowing the bounded convention for bounded weights. The covariance estimate there needs only a uniform gap below $b_*$ at contacts. Compactness gives this gap. The half-line calculation in (SA6) ensures that every support at a point of $\mathcal V$ belongs to $\mathcal D$, so a small enlargement inside $\mathcal D$ is possible. The stationary comparison at $d\pm1/n$, the perturbed slopes in the age estimate, and the directions in the spatial comparison can all be restricted to this enlargement by increasing the lower cutoff on the relevant lengths. Use compact intervals in one component of $\mathcal D$ and a finite cover for a general compact set. For reflection use also the reflected compact intervals. In particular there is no need to cross a gap around zero slope.

With ties take the rightmost optimal choices on ordinary layers, including for stationary paths. Every subpath with fixed endpoints is the rightmost maximizer between them. Indeed one can splice a better ordered path between these endpoints, and the backward choice of the largest maximizing predecessor precludes such an improvement. This also follows inductively from monotonicity of predecessors. Reversal of both axes interchanges leftmost and rightmost, and one may take the leftmost choice in the rotated problem. The spatial brackets following (LC11) use order and agreement upon meeting for the stationary paths at each of the two labels. The two paths being compared at different labels need only cross. For starting-point comparisons use the half-turn with the endpoint cost estimated after (SA19). The deterministic trials and the neighboring slopes in (SA17) give the displaced means needed independently of that spatial bracket.

**The lower tail and path counts, proved under the scale estimates.** Use the same disjoint-occurrence argument twice, first in (SA7) to control low scores, then in the proof of the disjoint-path counts of §7 of the bounded argument. In the second application fix each of the remaining layers and sum over path lists with disjoint counted arrivals. Each individual test increases with each of its own counted arrivals. Occurrence of a listed rightmost path, when tested against changes outside that path, is preserved by lowering all competing weights. This is exactly the order needed in (MA2). The count of middle segments uses consistency of the chosen paths between any two meetings. The rectangular decomposition in §5 of the general comparison needs only strictly positive rectangular increments. All these uses permit atoms. The prescribed high intervals in §9 of the bounded proof use (SA4) and the simultaneous path estimates. The elementary partition of one interval of possible heights to match two independent realizations does not require a density.

**Local comparison of directions, proved.** Here one must keep the slopes in the tangent argument of [the frequency estimate](03-frequency.md) inside $\mathcal D$. Fix $q_*>0$ so that changing a velocity in the compact set by at most $2q_*$ stays in a fixed compact subset of $\mathcal V$. In the proof of (FC3) use only $0<q\leq q_*$ and the corresponding compact slope set. In the application, impose in addition the estimate
$$
 |Y(t)|\leq C_D W_t(\log P)^2,\qquad
 P^{\zeta/4}\leq t\leq \tau ,
 \tag{JN1}
$$
on each of the three arms. This estimate costs $O(P^{-D})$ for each fixed $D$, with the fine band exponent $\zeta$ fixed. To see this, repeat the proof of (FC4) on each prefix with one endpoint at the meeting or marked child. Such a subpath uses the stationary optimum of the original or modified evolution between its own endpoints. Every height error relative to the ordinary stationary evolution is at most $C_D\log P$ on the deterministic polynomial list of sites and marks, with arbitrarily high polynomial accuracy as in [the two-site argument](05-unbounded.md). At length $t$ this is $o(A_t)$ by (SA2). Use (SA10), the stationary characteristic estimate following (LC11) and the stationary spatial bound (SA14) simultaneously for all pairs and durations on the lists. For distance $U$ in units $W_t$, this gives
$$
 -C_D\big((\log P)^2+\log P\sqrt{1+U}\big)\leq R/A_t\leq C_D\log P-cU .
$$
Thus $U\leq C'_D(\log P)^2$ as required. This proof uses no independence after a path has been selected.

For a level $T\geq cP^\zeta$ violating (FC5), the maximizing time $t$ satisfies $t\geq Y(t)>B_T(t)\geq cT^{(1-\kappa)/2}$, since $W_T\geq c\sqrt T$ and $t\geq1$. Hence $t\geq P^{\zeta/4}$ for large $P$. The derivative of the tangent there is at most $Y(t)/t\leq C_D(\log P)^2 t^{-\kappa}=o(1)$. Rounding its slope down keeps it below $q_*$. All other tests can be deleted from the deterministic lists. This proves applicability of the tangent argument, including for velocities close to the boundary of a region of saturation. Its constants and the principal loss fraction are fixed before the fine exponent is chosen. The minimum size of $P$ may depend on that exponent.

**A comparison with fixed endpoints, proved.** For each retained test use the ordinary rightmost geodesic between the two rounded endpoints of its line on $[h/2,4h]$, measured in increasing chronological time even when the arm is traced backward. Its station displacement is $(7h/2)(v+\sigma q')+O(1)$. At the label $d'=f'(v+\sigma q')$ use (SA17) and (SA9) for its lower tail and (SA10) for its diameter. The probability of leaving the prescribed tube of radius $\delta q'h$ is at most $C_\delta\exp(-c_\delta q'h/W_{4h}(d'))$. Thus one may take $\nu=\kappa_1$ in the path lemma by (FC3). This construction uses only the actual interval layers. It needs no stationary extension or change in the rule at ties.

## Comparison and recovery

**Proved under (TB1)–(TB8).** Use the auxiliary marked pair sampled with density $K_F/\operatorname{Var}Y$ in [the signed calculation](05-unbounded.md) for every law. In the source count, gap test and transfer from modified to ordinary paths the simultaneous error is $C_D\log P$, including the marks themselves. Explicitly, restrict to all marks of modulus at most $C_D\log P$ before using the count of sources with successful marks. The cost of the discarded part is at most the polynomial number of sources times $Ce^{-c C_D\log P}$, which can be made smaller than every required power. Restrict the original arrivals in the same way by a polynomial union over the cones. The uniform count concerns these restricted marks. An unbounded distribution would not justify counting arbitrary real mark values without restriction. For each fixed shifted pair the same restriction on the original arrivals suffices. These restrictions are used to estimate exceptional masses of old samples only. In the hidden integrals in (TB8) retain the entire mark law and all possible fillings. The local comparison on ordinary unchanged layers uses only (SA10), (SA17), (SA4) and the previous estimates. For the one use of boundedness on the short redrawn slabs in (TB5) use the $O(\log R)$ estimate in [the Fourier argument](05-density.md). Here the short slab condition ensures that $T$ is polynomial in $R$, even when $R$ grows very slowly.

For the fine retention inequality integrate in the unnormalized marks $u,w$ as in (TR4). When $u-w$ is restricted to an interval $J$, use
$$
 \int_{\mathbb R^2}\mathbf1_{\{u-w\in J\}} K_F(u,w)\,du\,dw
 \leq |J|\int_{\mathbb R} F(w)S(w)\,dw
 =\tfrac12 |J|\,\mathbb E|Y-Y'|,
$$
where $Y'$ is independent of $Y$. Indeed $K_F(u,w)\leq F(w)S(w)$, and the last integral is the mean length between two draws in increasing order. Thus the cost $C T_i^2 A_i$ relative to the ordinary law is unchanged. The comparison at exponent $p>1$ in §7 of the general argument gives the stated positive power even when the exceptional exponent on the fine band is small. For strict excess use (TB3). For the conclusion near slope zero use (INS1) only on the compact parts of $\mathcal D$ under consideration. On a compact set omitting zero it suffices to use (TB3) alone.

**A bound for the masses, proved.** For the last step of the comparison one can also omit the source count from the moment estimate itself. The increment identity and $V(n)\leq Cn$ give $\sum_{P\leq j\leq 2P}q_j\leq CP$. Choose $j$ there with $q_j\leq C$. The discounted martingale bound gives $|q_k-q_j|^p\leq C P^{-b}(1+q_k+q_j)$ for some $b>0$ after choosing the fine-band exponent and then $p>1$, without any prior bound on the two masses. If $q_k>2(q_j+1)$, then the left side is at least $(q_k/2)^p$, impossible for large $P$. Thus all the masses are bounded and one obtains a power error. This observation does not replace the count used to prove (TB1).

For the profile on every grid, use (R3) with the logarithmic restoration cost from [the two-sided argument](05-unbounded.md). Apply (E4)–(E6) and the derivative calculation for two tilts. All labels used to obtain the limit and the local regularity now belong to $\mathcal D$. At a fixed velocity in $\mathcal V$, all rescaled pairs in a compact set with positive time gap have velocities in a compact enlargement in $\mathcal V$ for large sizes. For reversal at scale $N$, an endpoint cost of $O_{\mathbb P}(\log N)$ suffices. The direct identification of the limit then uses the same three lattice estimates as the bounded argument. Equivalently one can use the one-point and stationary input hypotheses of [the tightness argument](05-tails.md), since the negative tail condition follows at once here.

# Horizontal increments with two-sided weights

Let $Y$ be a nonconstant real weight with an exponential moment of $|Y|$. Write $F(t)=\mathbb P(Y\leq t)$ and $S=1-F$. Translate by a constant so that $\mathbb EY>0$, $F(0)S(0)>0$. Suppose for some $c,C>0$, $a\geq0$ that
$$
 S(u+v+a)\leq C S(u)S(v)\quad(u,v\geq0),
 \qquad F(t-l)\leq Ce^{-cl}F(t)\quad(t\leq0,\ l\geq0).
 \tag{HR1}
$$
Choose $b>0$ with $C S(b)\leq 1/2$. Iterating the first bound at $v=b$ gives $S(x+y)\leq C'e^{-c'y}S(x)$ for $x,y\geq0$. Thus $S(u+v+l)\leq C''e^{-c'l}S(u)S(v)$ for $l\geq a$, the only form needed at large shifts. One may replace the second bound of (HR1) by $S(y-b)\leq C e^{\lambda b} S(y)$ for $y,b\geq0$ and $\mathbb E e^{-rY}<\infty$ for some $r>\lambda>0$.

Take $p>\mathbb EY$. From $h_i^0=pi$ make successive independent row updates with i.i.d. copies $Y_i$ by
$$
 y_i=(\Psi_Y h)_i=\max_{r\leq i}\left(h_r+\sum_{k=r}^iY_k\right)
 =Y_i+\max(h_i,y_{i-1}).
$$

**Proposition, proved.** For $p$ in a compact subinterval of $(\mathbb EY,\infty)$ there are $c_0,C_0>0$ depending only on the compact interval and the law such that at every depth $m\geq0$, for all integers $k\geq1$ and $|\theta|\leq c_0$,
$$
 \mathbb E\exp\{\theta(h_k^m-h_0^m-pk)\}\leq e^{C_0 k\theta^2}.
 \tag{HR2}
$$
The conclusion is unchanged on undoing the translation of the weights and slope.

This is the zero-temperature argument for [signed averages of translations](../../../unified/kpz-unified-short.tex#L14074-L14308). For maxima the derivative of each output chooses one input. This makes the averaged sign a direct comparison of two regions. For bounded $Y$ one fixed large translation suffices by [the two-graph proof](03-translation.md). We give the version for both tails.

## The signed area

**Translation, proved.** Add $l\geq0$ to every weight and to $p$. At site $i$ on row $m$ the height then increases by $(i+m)l$. In shifted coordinates change profile entries to their next values one at a time, in increasing order of site. At edge $r$ all earlier entries are already translated. Let $Q$ be the remaining rows. At fixed $i<j$ integrate
$$
 \psi'(Q_j-Q_i-(j-i)l)\,dQ_j,\qquad \psi(x)=e^{\theta x},
$$
over this path and take expectation. We compare translating after a row and translating before it, followed by that row and $Q$. The averages over $l$ below use a signed measure with exponential decay. We justify summation at the end of this section.

Write $C=y_r$, $H=h_{r+1}$, $B=\max(C,H)$ in unshifted heights. In a shifted drawing at edge $r$ subtract $(r+m+1)l$ from all heights, where $h$ is row $m$. Take $w=Y_{r+1}$ and an independent copy $U$. The two entries at $r,r+1$ supplied to the remaining rows are denoted by $X,Z$. At sites left of $r$ pass the translated $y$ and to the right of $r+1$ continue the row recursion from $Z$. The resulting map from $X,Z$ is independent of $w,U$.

On the direct path $X$ runs from $C$ to $B+w+l$ at $Z=B+w+l$. On the image of the other path use the next weight at each site left of $r$, $U$ at $r$, and the original weights to its right, before adding $l$. This has the correct marginal row law on each edge. The image has $Z=\max(H,X)+w+l$ with $X$ running from $\max(C,h_r-l)+U+l$ to $B+U+l$. Prepend a segment on this graph starting at $C$. Append the next such correction to the direct path, moving $Z$ from $B+w+l$ to $\max(B+w+l,H)+U+l$ at $X=B+w+l$. The two corrections agree in expectation between consecutive edges by the indicated relabeling. At $r=j$ the final correction cannot change $Q_j$.

Exchange $w,U$ on the extended image. The paths now end together and the vertical segment between their starting points has zero mean integral by exchangeability. Put
$$
 t=X-B,\quad z=Z-B-l,\quad c_*=C-B,\quad h(t)=\max(H-B,t),
 \qquad u=t-l,\quad v=z-t.
$$
By Green's formula the expected difference of direct and image integrals at this edge is minus the integral of $K_l J_l$ in $dt\,dz$, after averaging over the other data. Here $J_l$ is $\psi''$ at the tested difference times the determinant of the derivatives of $(Q_i,Q_j)$ in $(X,Z)$. It is nonnegative by exchanging tails of paths, and the signed multiplicity is
$$
 K_l=\begin{cases}
 S(u)S(z-h(t))-S(\max(u,z)),&t\geq c_*,\\
 -F(u)S(z-h(t))+(F(u)-F(z))_+,&t<c_* .
 \end{cases}
 \tag{HR3}
$$
Indeed the horizontal orientation and the signed vertical interval between the graphs give the product
$$
 (\mathbf1_{\{u<w\}}-\mathbf1_{\{t<c_*\}})
 (\mathbf1_{\{z<U+h(t)\}}-\mathbf1_{\{z<w\}}).
$$
Take expectations. Segments with reversed orientation have already been counted with their signs. The use of Green's formula is justified on the finitely many affine regions, with internal edges canceling because the two restrictions agree. Equalities at random thresholds have zero area even for atoms.

**Order, proved.** After undoing the deterministic linear shift the two entries are $B+t,B+z$, the exterior to the left gains $l$ and the other input terms are unchanged. Each output is a maximum over terms from the two entries and the exterior. The determinant is one if $X,Z$ respectively win at $i,j$ and zero otherwise, outside finitely many lines on compact sets. At fixed $u,v$ both entries gain exactly the change of $l$, as much as every competitor can gain. Once both win their difference is unchanged. Hence $J_l$ is nondecreasing at fixed $u,v$. At fixed $t,z$ only the left competitors increase, so $J_l$ is nonincreasing.

**Integrability, proved.** At a fixed depth the excess over the initial plane at any site has absolute tail at most $C_m e^{-c_1 x}$ above $x\geq0$, with $c_1$ independent of depth. For a horizontal displacement $k$ there are at most $(1+k+m)^m$ paths, each with $k+m$ weights. Use $\mathbb E e^{s(Y-p)}<1$ uniformly for some small $s>0$ and sum the polynomial times the exponential in $k$. For the opposite tail use the vertical trial. This also gives attainment and finitely many relevant origins on each compact disturbance of a translated row.

For clarity, all edge lengths and side lengths of the regions just integrated are bounded by a fixed multiple of $1+l+|w|+|U|+|h_r-C|+|H-C|$. After undoing the plane, the two marked entries differ from the ordinary entries by at most this bound up to a constant factor. The part further right differs by no more by the maximum recursion. For the entries to the left bound by the maximum of the ordinary row and its translate plus $l$. Propagating these two ordinary rows to each tested output gives two variables with the same exponential estimate after recentering. Lower bounds follow by the vertical trials at the tested sites. Consequently the lengths, squared lengths and exponential tests have bounded second moments for small $|\theta|$ at fixed total depth and fixed $i,j$, with a bound $C(1+l)^C e^{C|\theta|l}$ where the exponential coefficient can be chosen independent of depth.

At distance $k=j-r$ a nonzero differential in $Q_j$ on one of the drawn edges, or a nonzero determinant on its interior, requires an optimal continuation from $r$ or $r+1$, possibly first through the rest of this row. Its initial level is at most $pr+C(1+l)$ plus an exponentially bounded variable in unshifted coordinates. A vertical trial at $j$ is at least $pj-C(1+l)$ minus such a variable. Beyond $k>C'(1+l)$, the positive gap $p-\mathbb EY$ and the same path count thus give probability at most $C_m e^{-c_2 k}$ with exponent uniform in total depth, allowing the prefactor to depend on that depth. The same bound applies to the first correction left after summing over $r$ from $-N$ to $j$. Cauchy–Schwarz gives absolute summability and removes this correction as $N\to\infty$. The estimates hold for each fixed total depth, also after integration against the measure below by decreasing the common bound on $|\theta|$. Thus we can telescope the expected integrals one row at a time.

## Averaging over shifts

**Sign, proved.** Let $\mu$ have the law $L+\operatorname{Exp}(\alpha)$ and put $\nu=\mu-\epsilon\delta_0$. We choose $\alpha>0$ small, $\epsilon>0$ small and $L$ large, in that order, depending only on the law. For each edge we claim
$$
 \int \!\!\int_{\mathbb R^2} K_l J_l\,du\,dv\,d\nu(l)\geq0 .
 \tag{HR4}
$$
Put $M=\max(0,-u,-v)$, $R=S(u)S(v)$. We use three bounds, with possibly smaller $c$ than in (HR1).

1. At $l\geq L$ and $4M\leq l$, $K_l\geq R/2$. In fact $t>0$, $h(t)=t$, $z\geq u$, so $K_l=R-S(u+v+l)$. For nonnegative arguments use (HR1). For one negative argument apply the upper residual bound from (HR1) over at least $3l/4$, using $S(0)>0$ for the other factor. If both are negative use $u+v+l\geq l/2$.
2. Outside $t<0,v\geq0$, for $l\geq L$ the negative part is bounded by $Ce^{-cM}R$ and vanishes if $4M\leq l$. For $t\geq0$ the loss is at most $F(u)S(v)$ if $u<0$, or $S(u)F(v)$ if $v<0$. Use the more negative argument if both are negative. When $t<0,v<0$, in either line of (HR3) the loss is at most $\min(F(u),F(z))$, with $u\leq t$ and $z\leq v$. This proves the bound. For $l=0$, $K_0^+\leq Ce^{-cM}R$ as well. Indeed in the first line of (HR3) a positive contribution requires $t>0,v\geq0$, where it is at most $R$. In the second it requires $v<0$ and is at most $F(t)F(v)$ since $h(t)\geq t$.
3. For $t<0,v\geq0$ keep $t,z$ fixed. Then $K_l=-F(t-l)S(z-h(t))$ since $z\geq t$ and if $t\geq c_*$ then $h(t)=0$. By (HR1) and the second monotonicity of $J_l$, the negative contribution is at most $Ce^{-cl}K_0^- J_0$.

For the second bound compare at fixed $u,v$ to all shifts $l'\geq\max(L,4M)$ using the first monotonicity. Their $\mu$-mass is $\exp(-\alpha(4M-L)_+)$. For $4\alpha<c$ the ratio of the total ordinary loss to this positive contribution tends to zero uniformly as $L$ grows, since $M>L/4$ on this loss. The cost of $K_0^+$ is at most $C\epsilon$ times the same positive contribution. In the third bound the negative atom supplies $\epsilon K_0^-J_0$, enough for all large $L$. Both coordinate changes have Jacobian one. These estimates prove (HR4).

**Alternative lower-tail assumption, proved.** Under the stated replacement the third region is covered by the second bound. There $v\geq0$, $u=t-l\leq-l$, $M=-u$ and $t-h(t)\geq t$. Hence
$$
 F(t-l)S(z-h(t))\leq C e^{r(t-l)-\lambda t}S(v)
 \leq C' e^{-(r-\lambda)M}R.
$$
The same positive part therefore controls every negative contribution. In this case one can take $\epsilon=0$.

## Returning to the affine row

**Conclusion, proved.** At the initial row the translation has increment $P=p+l>0$. For a fixed realization of all subsequent rows its integrated value is at most $P\psi'$ evaluated at the original gap. Moreover the deficit is nondecreasing in $P$. Indeed subtract $P$ from all inputs along the path and undo the deterministic plane shift. When the current site lacks $w\in[0,P]$ of its total increase, the changes from the original inputs on its left, at it and on its right are $0,-w,-P$. The resulting gap of the two outputs is no larger than the original gap by ordered maximizing origins. It decreases with $P$ at fixed $w$, and the indicator that the current site supplies $Q_j$ increases with $P$ there. Integrate this indicator times the decrease in $\psi'$ over $0\leq w\leq P$ and sum over sites, using that the total change of $Q_j$ is $P$. Thus averaging the deficit with $\nu$ still gives a nonnegative number.

Let $D_k$ have the unshifted horizontal difference law over $k=j-i$ sites on the final row. At the last translation only site $j$ contributes, and site $i$ has already advanced. Thus the integral has expectation $\mathbb E\psi(D_k)-\mathbb E\psi(D_{k-1}-l)$. The sign (HR4) and the affine inequality give
$$
 \mathbb E e^{\theta D_k}\leq
 \frac{\int e^{-\theta l}\,d\mu(l)-\epsilon}
 {(1-\epsilon)(1-\theta\bar P)}
 \mathbb E e^{\theta D_{k-1}},\qquad
 \bar P=p+\frac{\int l\,d\mu(l)}{1-\epsilon}.
$$
The logarithm of the fraction is $p\theta+O(\theta^2)$ on a common interval around zero. Iterate from $D_0=0$.

# A sufficient hypothesis on two-sided weights

**Theorem, conditional on the indicated lattice and limit arguments.** Take a nonconstant, continuous distribution function $F$ on the line, with $\log F$ concave where finite. Write $S=1-F$. After subtracting an interior point of the support below the mean, assume
$$
 S(u+v+a)\leq C S(u)S(v),\qquad u,v\geq0,\quad a\geq0\ \text{fixed}.
 \tag{U1}
$$
Then the changes below extend the arguments of the bounded argument to this law. They require no bound on a density. In particular they give a route to the same statement for Gaussian LPP and for exponential LPP with an independent Gaussian or uniform perturbation of arbitrary fixed size. The present note proves the changes to the proof. The underlying results of the bounded argument are still working proofs. Necessity of these sufficient hypotheses is not claimed.

## The distribution

**Proved.** The support is an interval. On its interior below the upper endpoint $\log F$ is strictly increasing by concavity and its limiting value at the upper endpoint. It is locally Lipschitz there. Continuity at finite endpoints therefore implies absolute continuity of the whole law. Secant slopes of $\log F$ from zero to a fixed positive point give the second inequality of (HR1), and iterating (U1) as in (HR1) gives the upper exponential tail. Thus (HR2) applies. Adding a constant to the weights adds it to the shape on the simplex, leaves all centered quantities unchanged and preserves maximizers.

For a finite upper endpoint $b$ one of $u,v$ is at most $b/2$ whenever the left side of (U1) is positive. Monotonicity gives (U1) with $a=0$ and $C=1/S(b/2)$. For a log-concave survival function the ratio $S(u+v)/S(u)$ is bounded by $S(v)/S(0)$ and the extra shift gives an exponential factor by the same secant argument. A Gaussian or uniform density has log-concave integrals over both half-lines. More generally a sum of independent variables with log-concave distribution functions has a log-concave distribution function. Indeed its sublevel event is convex in the threshold and the independent coordinates $z<0$ with densities $e^z$ after using the increasing convex inverses $F^{-1}(e^z)$. The same argument proves the assertion for every maximum of finitely many sums of such variables with deterministic prices. Marginalization of a log-concave function used here follows by integrating one variable at a time. For two positive finite slices with integrals $A,B$, let $x(p),y(p)$ be their quantiles after normalization. At fraction $t\in(0,1)$ integrate the third slice along $(1-t)x(p)+ty(p)$ for $0<p<1$. Its value is at least $(A/x'(p))^{1-t}(B/y'(p))^t$ almost everywhere, and the derivative of the argument is at least $x'(p)^{1-t}y'(p)^t$. The change of variables on closed interior probability intervals and exhaustion give the bound $A^{1-t}B^t$. The quantiles there are absolutely continuous since positive log-concave densities are continuous in the interiors of their interval supports. Zero integrals need no argument.

If $E$ is exponential of rate one, independent of $Z$ with $\mathbb E e^Z<\infty$, then $\mathbb P(E+Z>x)$ is comparable to $e^{-x}$ for $x\geq0$. For the upper bound condition on $Z$. For the lower bound use its positive mass in a fixed bounded interval. This comparison persists under any fixed translation and gives (U1). Thus $E+Z$ works here if $Z$ has a continuous log-concave distribution function. For an arbitrary bounded noise the tail estimate remains true but concavity need not hold. For example let $Z$ be uniform on the two points $0,1$. At one the derivative of the distribution function of $E+Z$ jumps upwards while its value is positive. The logarithm has the same upward jump in derivative.

Even on $[0,1]$ the class is larger than that in the released statement. For $F(x)=(1-\log x)^{-1}$ on $(0,1]$, extended by zero and one, the second derivative of $\log F$ in $(0,1)$ is $\log x/[x^2(1-\log x)^2]\leq0$, and the derivative drops at one. Its density $1/[x(1-\log x)^2]$ belongs to no $L^{1+\eta}$ for $\eta>0$ by substituting $x=e^{-s}$.

## Height differences and shape

**One layer, proved.** If $X=\max_j(Y_j+a_j)$ for a nonempty finite list of independent weights with deterministic prices, then for a median $m$ and $t>0$,
$$
 \mathbb P(|X-m|>t)\leq Ce^{-ct}
 \tag{U2}
$$
uniformly in the list. For $b_j=m-a_j$ one has $F(b_j)\geq1/2$, $\sum_j S(b_j)\leq\log 2$ and $\sum_j\mathbb P(Y\geq b_j)\geq1/2$ by the two median inequalities and the product formula. The upper residual bound $S(x+t)\leq Ce^{-ct}S(x)$ from (U1) extends down to the median of the weight by changing constants. A union bound gives the upper estimate. If some $b_j\leq t/2$ the lower probability is bounded by $F(-t/2)$. Otherwise $\sum_j S(b_j-t/2)\geq c e^{ct/2}$ by the same residual bound applied to $S(b_j-\epsilon)$ and then letting $\epsilon\downarrow0$, and the product formula gives the result. The estimate holds also for a maximum with an extra deterministic alternative by clipping at this alternative. In this proof of (U2), the upper residual and two absolute exponential tails alone suffice. The two median inequalities allow atoms.

A maximum of paths in $n$ independent time layers, using at most one weight of each, hence has centered exponential moment at most $e^{Cn\theta^2}$ for $|\theta|\leq c$. Expose the layers in order. Freeze the past and future at a given step. Subtracting the expectation in the current layer gives a centered variable with (U2) up to constants. Its exponential moment is at most $e^{C\theta^2}$ by Taylor's formula. Average over the future and apply Jensen to get the same conditional bound on the martingale increment. Iteration proves the claim and gives centered $L^p$ norms at most $Cp\sqrt n$ for $p\geq1$.

**Shape and vertical bound, proved.** For the argument in §1 of the layer proof use this estimate along rational rays. For the endpoint directions a fixed path has centered exponential moment at most $e^{Cn\theta^2}$. Optimizing over small $\theta$ after the binomial count bounds the excess mean per step near the axes by $C\sqrt{-v\log v-(1-v)\log(1-v)}$. Uniform integrability on the whole simplex follows from the exponential bound for sums of absolute weights over $2^n$ paths. In rounding displacements to multiples of $\lfloor n/K\rfloor$ above and below, each extension uses at most $2n/K$ steps. For each fixed $K$ all such path costs have modulus at most $C n/K$ eventually almost surely, by exponential moments, the path count and a polynomial number of initial sites. Concatenating in both directions gives the uniform shape limit. For a half-turn the arrival and departure difference is bounded by two endpoint magnitudes whose maximum over the relevant polynomial set has mean $O(\log(2+n))$.

In the vertical formula take $a=(p-\mathbb EY)/8$ with $p$ now the horizontal slope. For $l>Dk$ let $L$ denote the value for displacement $(l,k)$ and $V$ the vertical trial. For $D$ sufficiently large,
$$
 \mathbb P(B_l+L-pl-V>z)\leq Ce^{-c(l+z)}\qquad(z\geq0).
$$
Indeed use the three exceptions $B_l>al+z/3$, $L-pl>-2al+z/3$, $-V>al+z/3$. For the first use (HR2), for the second the path moment and $\binom{l+k}k\leq e^{o_D(1)l}$, for the last the positive mean and exponential moment. Sum over $l$. The truncated maximum with affine prices uses at most $(D+1)k+1$ layers, so the preceding centered moment applies. This proves the same vertical estimate, tightness and stationary bounds (LC3).

## Bounds on paths and the two scales

**Proved under the layer argument.** Throughout the proof of (LC1)–(LC11) replace the definition of $A_T$ by
$$
 A_T=\max\{C_0\log(2+T),\,1+\max_{h\leq T}\mathbb E K_h(c_h)^-\}.
$$
It is nondecreasing and subadditive. For (LC5) the union of the cones of all considered paths from or to one moving window has at most $C(T+1)^2$ sites. With $B$ a uniform bound for the deterministic plane increments, put
$$
 U=\sum_z (|\omega_z|+B-A_T)_+
$$
on this union including both ends. For $C_0$ sufficiently large $\mathbb E e^{cU}\leq C$ by independence, since the factor at a site is at most $1+C e^{-c'A_T}$. In the path decomposition each completed piece costs at most $2HA_T$ plus the excess at its last step. The sum of these excesses is bounded by $U$. A half-turn costs at most $2(A_T+U)$. The proof of (LC5) therefore loses only an extra exponential tail.

Before using the low event (LC7), prove $T\leq CA_T^2W_T$ as in §3 of the layer proof. Choose fixed $b_1<b_2$ with $\mathbb P(Y>b_1)<1/16$, $\mathbb P(Y>b_2)>0$. This is possible by continuity. The union argument gives $T/2$ sites of weight at most $b_1$ on every path to the terminal with exponentially small error, and replacing one by a draw above $b_2$ gives the covariance lower bound. It uses only (LC4) for the preferred trial and (LC5) for the free value and its path. Now $A_T^2/W_T\leq C A_T^4/T$. The logarithm in the definition cannot achieve the maximum along a sequence with diverging ratio. Thus the low-event argument at a maximizing time still uses an actual maximizing negative mean. The resulting upper bound on $A_T^2/W_T$ yields $W_T\geq c\sqrt T$. For the insertion estimate the same path count, with uniform integrability, bounds $f$ strictly below the essential supremum if finite. If it is infinite use the finite upper bound on $f$ from the path moment. This suffices for a uniform positive lower bound in (INS1). In the proof of first mean convergence subtract the common integrable lower bound $\omega_U$ from $D_i(Z)$ before applying the nonnegative argument. After the reverse bound $W_T\leq CA_T^2$ we have $A_T\geq cT^{1/4}$, so the logarithm is inactive for all large $T$.

In the spatial comparison a half-turn on any fixed polynomial set costs $O(\log(2+T)+z)$ outside probability $Ce^{-cz}$. On the range $T\geq CR^P$ take $z=\sqrt R$ and absorb this cost in $CR^P A_T W_T^{-\kappa/4}$ for a nonzero spatial step. For $T<C(R+z)^P$ bound the relevant maximum absolute single weight by $C_R(\log(2+T)+z)$ with the same tail. The crude multiplier $CT W_T^{\kappa/4}$ times this bound is at most $C_R(1+z)^{2P}$ for $P=\lceil10/\kappa\rceil$. For bounded dyadic lengths in (LC11) and the frequency argument use the exponential bound for the finitely many feasible paths per window. These estimates preserve the stated stretched exponential powers.
## The two-site measure

**Proved.** Use (TR1) with $e=0$ and oriented edges for either sign of each variable. Its coefficient at $(u,v)\in\mathbb R^2$ is
$$
 \mathbb E[(\mathbf1_{\{u<w\}}-\mathbf1_{\{u<0\}})
 (\mathbf1_{\{v<U\}}-\mathbf1_{\{v<w\}})]
 =-K_F(u,v),\quad
 K_F(u,v)=F(\min(u,v))S(\max(u,v)).
$$
The closing vertical integral still cancels by exchangeability. The area is at most $(|w|+|U|)^2$, so integration is justified. For (TR4)–(TR7) integrate over $\mathbb R^2$. All comparisons of the two maxima, including the triangle for the shifted pair, are unchanged. In particular their proof orders heights, with no positivity restriction.

For an independent copy $Y'$ use the identity
$$
 \int_{\mathbb R^2} f(u,v)K_F(u,v)\,du\,dv
 =\tfrac12\mathbb E\int_{Y\wedge Y'}^{Y\vee Y'}\int_{Y\wedge Y'}^{Y\vee Y'} f(u,v)\,du\,dv
$$
for nonnegative $f$, by Fubini. The mass is $\operatorname{Var}Y$. Include an independent pair of this normalized law at each possible source, stored at the first marked site. Its absolute maximum has an exponential moment by the last identity. At this source replace the two ordinary arrivals by the pair and give the success event constant weight $\operatorname{Var}Y$ in (R1). This gives exactly the required measure. This construction also works for bounded laws, including vanishing densities. The ordinary and shifted experiments keep their original arrays. Include the auxiliary pairs in the exterior and the concealed product law according to their storage sites. Their independence preserves (R2) and all disintegrations. Both marked sites lie inside the hidden set in the comparison of the two interiors.

**Proved under the frequency and comparison arguments.** All candidate and source counts before the cutoff are polynomial in $P$. Over any such list the maximum absolute ordinary weight, mark, and neighboring stationary increment is $O_E(\log P)$ outside probability $O(P^{-E})$ for any prescribed $E$ by the exponential tails and (LC3). Take $E$ larger by the exponents of all lists and the raw source count when summing exceptional masses. The extra constant $\operatorname{Var}Y$ has no effect on the powers. For tests on the infinite line use the bound $C_E(\log P+\log(2+|X|))$ on a step at location $X$. The sum of $(2+|X|)^{-2}$ over any cut is $O(1+W_T)$, so the same union bound works. Apply conditional Markov to the failure of each required fresh test before imposing any event.

Specifically the difference of the old ordinary profile from any old option after the changed layer is bounded by the sum of the relevant neighboring stationary increment and the absolute old and new weights. Its propagation is a contraction in supremum norm. For (PX2) apply the one-step bound at its actual position between the two ordinary pieces. Its extra cost in the normalized score is at most
$$
 \frac{C_E}{A_T}\big(\log P+\log(2+|X_{\rm start}|+\operatorname{diam}X)\big).
$$
Since $T\geq cP^\zeta$, the first term tends to zero. The logarithmic growth in the second fits inside the spare fractions of the two spatial coefficients in (PX2), starting if necessary with one quarter of the desired positive coefficient. Apply this argument for old options and for visible paths avoiding the hidden set in the fresh experiment. For a stay on a wall outside that set its cost is $o(1)$. No bound is imposed on a hidden weight or mark. The proof of (PX4) uses the maximum of zero and the free central crossing value, and a wall as a trial. It therefore holds for arbitrary real fillings. The lower and upper exterior prices, the selection of one side and the cancellation of that common crossing use exactly the same bounds. The unbounded density argument in (EX1) uses only absolute continuity of a single original arrival and independence. 

Finally, in (R3) changing the weights of the missing initial box to zero costs at most $4T_0$ times their maximum absolute value. After integration this is $O(T_0\log(2+n))$ under either of the two measures. Indeed the tail for the maximum at $u$ is bounded by $\min(C,C n^C e^{-cu})$ using the mass bound for the first term and the polynomial list of sources and sites for the second. The single changed layer adds $O(\log(2+n))$ by the same argument. Since $T_0\leq n^{9\gamma/20}$ and $9\gamma/20<1/16$, division by $\sqrt n$ still gives the error $O(n^{-7/16})$. For reversal in the continuum argument the maximum endpoint cost in a fixed compact set after scaling is $O_{\mathbb P}(N^{-1/3}\log(2+N))$. All subsequent probability bounds use the stationary and path estimates already discussed.

# Scales and large scores in vertex last passage

Let $[i,t]=(i,t-i)$. A path takes steps $0,1$ in $i$ as $t$ increases by one. Let $L_{s,t}(i,j)$ be the maximum arrival sum among paths from $[i,s]$ to $[j,t]$, counting $(s,t]$, with independent copies of a nonconstant real weight $Y$ such that $\mathbb E e^{c_*|Y|}<\infty$ for some $c_*>0$. Write $m=\mathbb EY$ and $M_*=\operatorname{ess\,sup}Y$, allowing $M_*=\infty$. Write $L(x,z)$ for the maximum departure sum from $x$ to $z$, including $x$ and omitting $z$. In the notation of [the bounded argument](../manuscript/round-05/candidate.pdf), let
$$
 f(x)=\lim_{n\to\infty} n^{-1}\mathbb E L_{0,n}(0,\lfloor nx\rfloor),\qquad
 b(d)=\max_{0\le x\le1}(f(x)-dx),\qquad
 \psi_d(x)=b(d)+dx-f(x).
$$
A **contact** of $d$ is a zero of $\psi_d$. Let $\mathcal V=\{x\in(0,1):f(x)<M_*\}$ and $\mathcal D$ be the labels $d$ with all contacts in $\mathcal V$. The score $R(\pi)$ is the arrival sum minus $d(j-i)+b(d)(t-s)$. Write $K_{s,t}(i,j)$ for its maximum, $K_h(y)=K_{0,h}(0,y)$, with impossible scores $-\infty$ and empty scores zero. Put $a_h(y)=-\mathbb E K_h(y)$ and let $c_h$ minimize $\mathbb E K_h(y)^-$, choosing the leftmost minimizer. Use
$$
 A_T=T^{1/8}+\max_{0\le h\le T}\mathbb E K_h(c_h)^-,\qquad
 I_T=\{0\le y\le T:a_T(y)\le M A_T\},\qquad W_T=\#I_T,
$$
over integer displacements, with $M$ a sufficiently large constant depending on the law and the compact label range below. For bounded weights one may keep the original $1$ in place of $T^{1/8}$ throughout.

**Horizontal input.** For each $p>m$, start a horizontal row at $h_i^0=pi$ and iterate $h_i^{n+1}=\max_{r\le i}(h_r^n+\sum_{j=r}^i Y_j)$ with independent rows. Assume
$$
 \mathbb E e^{\theta(h_{i+k}^n-h_i^n-pk)}\le e^{C k\theta^2}
 \quad(n\ge0,\ i\in\mathbb Z,\ k\ge1,\ |\theta|\le c)
 \tag{SA1}
$$
locally uniformly in $p$. For bounded weights this follows from [the two-graph calculation, §2, (TR2)](03-translation.md#2-a-horizontal-row) after translating and scaling. For weights satisfying (HR1) it follows from [the signed row calculation, (HR2)](05-rows.md). The scale proof uses no density or log-concavity hypothesis. Section 9 proves the same scale conclusions under a single moment estimate in place of (SA1).

**Theorem, conditional on (SA1) and the insertion step specified in §5.** Every supporting line at a velocity in $\mathcal V$ has label in the open set $\mathcal D$. On $\mathcal V$ the derivative $f'$ exists and is locally $1/2$-Hölder. Each $d\in\mathcal D$ has a single contact $v=v(d)$. For fixed $d$, almost surely all departure differences converge for all lattice pairs along every sequence tending to this direction.

For every compact subset of $\mathcal D$ there are $c,C>0$ and $0<\kappa<1/4$ such that for all $d$ in this set and $1\le h\le T$,
$$
 W_T\asymp A_T^2,\qquad W_T\ge c\sqrt T,\qquad
 c(T/h)^\kappa\le W_T/W_h\le C(T/h)^{1-\kappa}.
 \tag{SA2}
$$
The path, width, slope and low-score estimates (LC5), (LC6), (LC10), (LC9) of the bounded argument hold in these units. In particular, for $R\ge2$, $T\ge C R^4$, integer $t\in[T/R,T]$ and every prescribed starting interval of length at most $RW_T$,
$$
 \mathbb P\{\text{all paths of duration }t\text{ from this interval score at most }-RA_T\}
 \ge e^{-C R^{13}}.
 \tag{SA3}
$$
For every fixed $D,L\ge1$ there are $p_0>0$, $R_0,T_0<\infty$ such that for $T\ge T_0$ and $|j-i-vT|\le D W_T$,
$$
 \mathbb P\{\text{some path from }[i,0]\text{ to }[j,T]\text{ scores above }LA_T
             \text{ and stays in }|k-i-vt|\le R_0W_T\}\ge p_0.
 \tag{SA4}
$$
Here $[k,t]$ ranges over vertices of the path. At such displacements $|K_{0,T}(i,j)|/A_T$ has a uniform exponential tail. Constants can depend on the law, the fixed compact set enlarged slightly in $\mathcal D$, the bounds in (SA1), and on $D,L$ in the last assertions.

The main change is proved before the stationary input is used. When a score is low, the negative forward maxima give disjoint sets of sites, each certifying that every path has a bad segment. This is the band argument of [the unified manuscript, lines 11296–11329](../../../unified/kpz-unified-short.tex#L11296-L11329). Stopping at both ends first gives exactly (LC4) with the original width defined from means. Using the same inequality in reverse then proves (SA4) from one long path. This replaces the density argument (H3), even for a two-point law. We also give a direct check that saturated contacts have zero slope, so no classification by the percolation threshold enters the theorem.

## 1. Concentration, the shape and its contacts

**Concentration, proved.** Let $X$ be the maximum of a finite nonempty family of up-right path sums with deterministic additive prices in a lattice square of side $n\ge1$. Then
$$
 \|X-\mathbb EX\|_u\le C u\sqrt n\qquad (u\ge1).
 \tag{SA5}
$$
The bound is independent of the prices and family. For small $|t|$ tilt the product measure by $e^{tX}/\mathbb E e^{tX}$. Under this law every conditional one-site probability of $|Y|>z$ given the other sites is at most $C e^{-c z}$. Indeed replacing the site by zero changes $X$ by at most $|Y|$, so the ratio is bounded by $\mathbb E[\mathbf1_{\{|Y|>z\}}e^{|t||Y|}]/\mathbb E e^{-|t||Y|}$.

A chain of $k$ distinct sites in path order has two nondecreasing coordinate lists. For $1\le k\le2n+1$ there are at most $\binom{n+k}{k}^2\le(Cn/k)^{2k}$ choices. Successive conditioning bounds the probability that a prescribed list is above $z$ in absolute value by $(Ce^{-cz})^k$. Thus the expected maximum count over paths is at most $C n e^{-c'z}$, by summing $\min(1,(C n e^{-cz/2}/k)^{2k})$ over $k$. For a numerator below $1/2$ sum a geometric series, otherwise split at twice the numerator. Integration, decreasing the range of $t$ if needed, gives
$$
 \mathbb E_t\max_\pi\sum_{i\in\pi}(1+Y_i^2)e^{|t||Y_i|}\le C n .
$$

Apply the variance inequality for independent coordinates to $e^{tX/2}$, resampling site $i$ to get $X^{(i)}$. By symmetry retain $X>X^{(i)}$ in each squared difference, canceling the factor $1/2$. On this event a chosen original optimizer uses $i$, and $X-X^{(i)}\le |Y_i|+|Y_i'|$. The mean value bound, integration of the fresh draw and the preceding estimate give
$$
 \operatorname{Var}(e^{tX/2})
 \le C t^2\mathbb E\left[e^{tX}\max_\pi\sum_{i\in\pi}(1+Y_i^2)e^{|t||Y_i|}\right]
 \le C n t^2\mathbb E e^{tX}.
$$
For $|t|\le c/\sqrt n$ the centered log moment at $t$ is at most twice its value at $t/2$ plus $C'nt^2$. Iteration gives an upper bound $2C'nt^2$ since the derivative at zero vanishes. Exponential Markov gives (SA5).

**Shape, proved.** Superadditivity gives a homogeneous concave shape on rational rays and bounds every mean by its shape. For $\lambda>0$ small the path count gives the upper bound
$$
 f(x)\le\frac{\log\mathbb E e^{\lambda Y}-x\log x-(1-x)\log(1-x)}{\lambda}.
$$
Sending $x$ to either endpoint and then $\lambda$ to zero gives continuity there, since $f\ge m$. For the uniform lower approximation to means round both displacement coordinates down to multiples of $\lfloor n/K\rfloor$ for fixed large $K$. This uses finitely many rational rays, and the remaining deterministic continuation costs mean $m$ per step with at most $2n/K$ steps. Uniform continuity and then $K\to\infty$ give uniform convergence of the normalized means. By (SA5) it also holds almost surely and in first mean for all pairs in boxes of side $O(n)$ at duration $n$, using polynomially many pairs. These statements cover arrivals and departures separately. The two opposite boundary paths of displacement $(n,1)$ give independent sums of $n$ terms after canceling the common endpoint. The central limit theorem gives expected gain at least $c\sqrt n$ over the mean. Reflection gives the other axis. Thus for $p=b(d)+d$ both $p$ and $b(d)$ exceed $m$ uniformly on compact label sets, and contacts stay uniformly interior.

**No nonhorizontal support at saturation, proved.** Suppose $f(w)=M_*<\infty$. For $a<M_*$ call sites above $a$ open. For each fixed $h\ge1$ let $R_h(a)$ be the rightmost station reached in $h$ steps from the full half-line $i\le0$ using only open arrivals. This variable is bounded above by $h$ and has a geometric lower tail by independent vertical trials. We claim
$$
 \mathbb E R_h(a)\ge hw .
 \tag{SA6}
$$
Indeed a maximizing path from zero to $\lfloor nhw\rfloor$ in $nh$ steps has $o(n)$ nonopen arrivals in probability by the shape limit. For a fixed list of at most $\delta n$ blocks of $h$ steps update an upper bound on the position from zero, advancing by $h$ on the list and otherwise by the ordinary right edge from the entire half-line up to that bound. This dominates every path with only open arrivals outside the list. Its increments off the list are independent copies of $R_h(a)$ by fresh layers and translation. If (SA6) failed, then for small fixed $\lambda>0$,
$\log\mathbb E e^{\lambda R_h(a)}-\lambda hw<0$.
Exponential Markov therefore gives an exponentially small probability of reaching $\lfloor nhw\rfloor$, uniformly for small $\delta$, with exponent bounded away from zero. The list count is at most $\exp(n[-\delta\log\delta-(1-\delta)\log(1-\delta)])$ for $\delta<1/2$. Sending $\delta$ down contradicts the shape limit.

For $h=1$ the right edge is one minus the number of failed trials before the first open site scanning leftwards from one. Thus (SA6) forces a positive atom at $M_*$. Passing $a\uparrow M_*$ for each fixed $h$ gives (SA6) for paths of top weights alone by the geometric bound and finiteness of the relevant cones.

Suppose a supporting slope at $w$ is $-d_0<0$. Choose $B<\infty$ with $\mathbb P(M_*-B\le Y<M_*)>0$, and an integer $l>\max(1,B/d_0)$. Use $n$ blocks of $l$ steps from the half-line, updating the set of reached sites using top arrivals. At each block, with $x$ the current right edge, test whether column $x+1$ throughout the block has weights in $[M_*-B,M_*)$ and the other columns from $x$ to $x+l$ have only top weights. This has fixed conditional probability $\rho>0$. On success the ordinary new edge is $x$. Add the stations $x+1,\ldots,x+l$ to the reached set, each accessible from $x$ by waiting then moving right with loss at most $B$.

Allow this modification on the first $k$ blocks and compare to allowing it on the first $k-1$. On a success in block $k$ the ordinary set $A$ is contained in $H=(-\infty,x]\cap\mathbb Z$. For $D=\{x+1,\ldots,x+l\}$ and remaining ordinary evolution with final edge $r(\cdot)$,
$$
 r(A\cup D)-r(A)\ge r(H\cup D)-r(H).
$$
Indeed $r$ takes unions to maxima, with empty edge $-\infty$. The sets descended from the half-line have infinitely many sites almost surely by the vertical trials. The conditional mean of the right side is $l$ by translation. Thus the fully modified edge $R$ satisfies $\mathbb ER\ge nlw+nl\rho$ by (SA6). It is attainable at loss at most $B N$ where $N$ counts successes, $\mathbb EN=n\rho$. When $R\ge0$ the realizing start lies in $[-nl,0]$. The support inequality gives $d_0(R-nlw)\le BN+E_{nl}$ where $E_{nl}$ is the maximum positive deviation above the mean over these starts and feasible endpoints. This inequality also holds at $R<0$. By (SA5), $\mathbb E E_{nl}=o(n)$ at fixed $l$, a contradiction. Reflection excludes positive slopes.

This last modification is the half-line comparison of [the unified manuscript, lines 6368–6421](../../../unified/kpz-unified-short.tex#L6368-L6421). The block count yielding (SA6) needs only saturation. A support touching saturation must now be horizontal, and hence cannot touch a nonsaturated point. Closedness of the contact graph and compactness give the assertion about $\mathcal D$ and the uniform gap on its compact subsets.


## 2. A lower tail from disjoint sets of arrivals

**Segment estimate, proved.** In a finite layered subgraph with prescribed sets of starts and terminals on its outer cuts let $K$ be the largest score over all connecting paths. Let $G_s$ be the event that some such path has every segment of score strictly above $-s$. If each centered step is at least $-s$, then for every $k\ge1$,
$$
 \mathbb P(K\le-2ks)\le(1-\mathbb P(G_s))^k .
 \tag{SA7}
$$
This uses only independent site weights and deterministic step prices. At each reachable vertex let $D$ be minus the best score from the starting set. On each edge $D$ increases by at most minus its score, thus by at most $s$. On the left event, every path goes from $D=0$ to $D\ge2ks$. For $0\le j<k$ consider the first visit to $D\ge(2j+1)s$ and the last preceding visit to $D\le2js$. The intervening segment scores at most $-s$, and all its counted arrivals lie in
$$
 B_j=\{z:2js<D(z)\le(2j+2)s\}.
$$
For a fixed set $B$ the event that every connecting path has such a low segment counted entirely in $B$ decreases in the weights in $B$ and uses no others. It implies $G_s^c$. The $k$ observed sets are disjoint.

~~~
     D / s
  4     |                          o
  3     |                     o----'      second set
  2     |                o----'
  1     |          o----'                 first set
  0     |     o----'
        +----------------------------------> time
~~~

The drawing shows two successive crossings. A counted weight belongs to the set of its arrival, including at a boundary of two intervals.

For a finite union of simultaneous tests on disjoint sets, giving each test position its own independent array can only increase the probability. Split one coordinate at a time, conditioning on all others. Each candidate list either fails, succeeds automatically or imposes a lower set condition on that coordinate at a single position. With a shared coordinate the union of these nested conditions has probability equal to the largest position probability. Independent copies give at least this probability. Iterate and drop disjointness in the independent arrays. This proves (SA7) and is the same calculation as [the path count in §2 of the path argument](03-paths.md#2-counting-paths-by-splitting-one-weight-at-a-time), with sets of arrivals in place of paths.

**Clipping, proved.** On at most $CT^2$ sites put $E_s^\pm=\sum_i(\pm Y_i-s/2)_+$. For $s\ge a T^{1/8}$, each fixed $a>0$ and $z\ge0$,
$$
 \mathbb E e^{c E_s^\pm}\le\exp(C T^2 e^{-c's})\le C_a,\qquad
 \mathbb P(E_s^\pm>z)\le C_a e^{-cz}.
 \tag{SA8}
$$
This follows from independence and the exponential moment. For the lower bound on steps replace $Y$ by $\max(Y,-s/2)$, taking $s/2$ above the absolute deterministic step price. This only helps $G_s$ and raises the maximum by at most $E_s^-$. For bounded weights all uses below take $s$ larger than a deterministic constant or a fixed positive multiple of a diverging scale.

**The fixed-pair estimate, proved.** For each $h\le T$ let $U_h(i)$ and $V_h(j)$ be the free maxima from one start and to one terminal. Both have nonpositive mean. Indeed concatenating independent slabs, choosing the optimizing endpoint successively in forward or reverse time, gives superadditivity of the means. Their limiting rate is zero by §1. Testing $c_h$ shows $\mathbb E U_h(i)^+\le A$ and $\mathbb E V_h(j)^+\le A$ with $A:=A_T$. For $u\ge0$, $0<r\le1$ and a feasible pair with score $K$ of duration $h$,
$$
 \mathbb P(K\ge-u)\ge r
 \quad\Longrightarrow\quad
 \mathbb P(K<-z)\le C\exp\left(-\frac{c z}{u/r+A/r^2}\right)\quad(z\ge0).
 \tag{SA9}
$$
Indeed, for $b>2$, the probability of a prefix score above $bA$ from the prescribed start is at most $2/(b-2)$. Stop at the earliest such end and append the preferred displacement in the unused layers. With conditional probability at least $1/2$ it costs at most $2A$. Apply the bound on $\mathbb E U_h^+$. Stop backwards for suffixes using $V_h$. Each stop leaves the uncounted layers independent.

Take $b=2+8/r$. Except on probability at most $r/2$ all prefixes and suffixes obey these upper bounds. Thus $G_s$ holds with probability at least $r/2$ for $s=u+C A/r$ with $C$ sufficiently large. Apply (SA7) after the lower clipping and (SA8) to obtain $\mathbb P(K\le-3ks)\le (1-r/2)^k+C e^{-c k s}$ for $k\ge1$. This gives (SA9). Integration gives (LC4), including its dependence on $r$, before we know the width or a path estimate.

## 3. The upper bound on every segment

**A moving interval, proved.** Put $q=c_T/T$ and $W=W_T$. In each fixed time interval of $T$ steps let $\operatorname{diam}_q(\pi)$ be the diameter in the coordinate $i-qt$. For a fixed interval of width $W$ in that coordinate,
$$
 \mathbb P\left\{\sup_{\pi}\left(\frac{R(\pi)}A+
          c\frac{\operatorname{diam}_q(\pi)}W\right)>z\right\}
 \le C e^{-cz}\qquad(z\ge1),
 \tag{SA10}
$$
over every segment with either endpoint in the interval. Here and below constants may change at each occurrence.

First $A$ is nondecreasing in $T$ and subadditive by concatenation. By exchanging tails of paths from $0,1$ to $y+1,y$ on the same two cuts, $a_T$ is convex on integers. Hence $I_T$ is an interval. Sums of up to three preferred displacements of combined duration $T$ lie in $I_T$ for $M\ge3$. Subtract sums with the same remainder to obtain $|c_{r+s}-c_r-c_s|\le W$ for $r+s\le T$. Thus $c_r-qr$ is additive to error $2W$ modulo $T$, splitting at $T$ for a wrap. Average in the other argument to get $|c_r-qr|\le2W$ for $0\le r\le T$.

From $W$ consecutive starts the probability of a free score above $zA$ at duration $T$ is at most $8/z$ for $z\ge4(M+1)$. Prepend an independent $T$-slab whose translate of $I_T$ covers the starts. Conditional on the best start, the loss on the incoming connection has mean at most $(M+1)A$ by the free positive-part estimate. Use Markov twice, including $\mathbb E U_{2T}^+\le2A$.

Use a cell of width $DW$, a large integer $D$, and put $H=\epsilon DM$. We claim that the probability of a segment starting in this cell with either score at least $HA$, or absolute moving displacement at least $DW$ and score at least $-HA$, is at most $10^{-12}$. Stop at the earliest possible end and append a preferred link, then on the relaxed event ending at the last cut stop at the latest possible start and prepend a preferred link. Each extension costs at most $2A$ with conditional probability at least $1/2$. Each changes the moving displacement by at most $2W$. Thus at factor four in probability it suffices to test full paths with starting cell enlarged by $2W$ on each side and thresholds relaxed by $4A$ and $4W$.

The free maximum there exceeds $HA/2$ with probability at most $CD/H$ if $\epsilon D$ is sufficiently large. For a large right displacement round the start up to the next grid point $i'$ of mesh $\lfloor DW/8\rfloor$. All the boundedly many preferred grid scores are at least $-HA$ except with probability $C/H$. The terminal lies at or beyond $i'+c_T+DW/2$. Switch with the preferred path from $i'$ and subtract the free upper bound at the original start. Thus the score from $i'$ to this terminal is at least $-4HA$.

Put $y=c_T+\lfloor DW/2\rfloor$ and discard $y>T$. Let $r$ be the probability of some score at least $-4HA$ from $i'$ to a terminal at or beyond $i'+y$. A preferred path ending at $i'+y$ scores at least $-2A$ with probability at least $1/2$. The two increasing events have intersection probability at least $r/2$ by positive association. If $r>0$, then exclude a free score above $4A/r$ from the second start, at cost at most $r/4$. Switching and translation give $\mathbb P(K_T(y)\ge-(4H+2+4/r)A)\ge r/4$. Hence by (SA9)
$$
 c D M A\le a_T(y)\le C(H/r+1/r^2)A.
$$
The lower bound follows by convexity from $c_T$ through the first point outside $I_T$. Thus $r\le C(\epsilon+(DM)^{-1/2})$. Round down and reverse left and right for the other displacement. Choose $\epsilon$ small, then $D$ large, then $M$ large to obtain the claim.

Clip the weights above at $HA/2$ so each step scores at most $HA$, increasing $M$ if necessary. The tests for this array imply the original tests. Cut each path when its score since the preceding cut first reaches $HA$ or its absolute moving displacement first reaches $DW$. Completed pieces score at most $2HA$ and below $-HA$ unless the test occurs. The final incomplete piece scores at most $HA$. For $l$ completed pieces at most $2\cdot5^l$ lists of starting cells are possible, partitioning space into cells of width $DW$. For a fixed list, $k$ specified tests with ordered disjoint counted layers cost at most $10^{-12k}$ by stopping successively at the earliest possible end of each. Therefore existence of a path with $l\ge1$ completed pieces and at least $l/4$ successes costs at most $2\cdot10^l10^{-3l}$. Otherwise the score is at most $(1-l/4)HA$. The diameter is at most $2(l+1)(DW+1)$. With $c\le H/[16(D+1)]$ the penalized quantity is at most $2H$ off the exceptional event and at most $4H(l+1)$ always. Sum over $l$ and restore weights by (SA8) on the $O(T^2)$ possible sites. Running the proof backwards using departures, with the same fixed-pair laws and free bounds, gives the terminal assertion.

**Width from the shape, proved.** Let $\ell_d(s)$ be the length of $\{\psi_d\le s\}$ in $[0,1]$. Then
$$
 |Tx-c_T|\le C W(1+T\psi_d(x)/A),\qquad W\asymp T\ell_d(A/T).
 \tag{SA11}
$$
Group stations at time $rT$ in cells of width $W$ shifted by $rc_T$. By (SA10), the maximum $Y_{ij}$ between cells $i,j$ of consecutive cuts in units $A$ satisfies $\mathbb E e^{\theta Y_{ij}}\le C e^{-2\delta |i-j|}$ for some $\theta,\delta>0$. Sum products over cell sequences across $n$ independent slabs, retaining half the decay for net displacement. This gives $\mathbb E e^{\theta K_{nT}(y)/A}\le C^n e^{-\delta|y-nc_T|/W}$. Jensen with $y=\lfloor nTx\rfloor$ and the mean shape limit prove the first bound. For the reverse width inequality use $a_T(y)\ge T\psi_d(y/T)$ and dilation towards a contact, which gives $\ell_d(Ms)\le M\ell_d(s)$. The extra lattice unit is absorbed since the shape is uniformly Lipschitz near contacts and $A\ge1$. Each contact $v$ satisfies $|vT-c_T|\le CW$, so (SA10) holds also with $v$ as speed by a bounded cover.


## 4. Two scale comparisons before insertion

**The projection, proved.** We have $T\le C W A^2$. Fix the terminal at zero. A maximizing path for $V_T(0)$ lies in a deterministic tube of radius $C W$ with probability at least $3/4$ by (SA10) and the preferred trial. Also $\|V_T(0)\|_2\le C A$ by (SA9) and (SA10). Uniform shape convergence at rounded contacts gives $A_T=o(T)$ uniformly on compact label sets, splitting the maximum in its definition at a fixed large duration. Uniform convergence at all endpoints implies that the maximizing displacement divided by $T$ has $\psi_d$ tending to zero in probability. Hence the raw sum along the path is at most $(a-\delta)T$ with probability tending to one, where $\delta>0$ and $a$ are fixed with
$$
 \sup_{d,\ v:\psi_d(v)=0} f(v)<a-\delta<a<a+\delta<M_* .
$$
Here the supremum is over the chosen compact label set.

With probability at least $7/8$ all paths to zero have $\sum (a-Y_i)_+\mathbf1_{\{a-Y_i>B\}}\le\delta T/2$ for some fixed $B$. Indeed the counting estimate of §1 at $t=0$ bounds the expected maximum of this sum by $C T e^{-cB}$ after decreasing $c$. Consequently with probability bounded below the selected optimum stays in the tube and uses at least $\delta T/(2B)$ weights at most $a$. Let $S$ sum the centered weights in the tube. In the two-copy formula for covariance with each weight, every product of differences is nonnegative. At such a visited site retain the fresh draw above $a+\delta$, which raises the score by at least $\delta$. Thus $cT\le\operatorname{Cov}(V_T(0),S)\le C A\sqrt{TW}$.

**Low connections, proved.** Suppose $A$ is large, $\max_{h\le T}\mathbb E K_h(c_h)^-\ge A/2$ and, for some $a_0>0$,
$$
 W_h/W_T\ge a_0(A_h/A_T)^2\qquad (1\le h\le T).
 \tag{SA12}
$$
There is a deterministic $b_T\in[1,T]$ such that between every two prescribed intervals of length at most $RW_T$ on cuts $b_T$ steps apart every connection scores at most $-A/8$ with probability at least $\exp(-C_{a_0}(1+R)^2)$, for $R\ge1$.

Take $t$ attaining the maximum in this hypothesis. Every pair at duration $t$ has probability at least $p>0$ of scoring below $-A/4$. Indeed if this probability is below $1/2$, then (SA9) bounds the second norm of the negative part by $C A$. Its mean is at least $A/2$, so Cauchy–Schwarz gives the claim. Let $u$ be the first height with $A_u\ge\epsilon A$. For sufficiently large $A$ subadditivity gives $A_u\le2\epsilon A$ and $4u<t$ for $\epsilon<1/16$, since $A_t\ge A/2$. On the middle $b_T=t-2u$ steps choose the best connection between windows of $W_u$ sites. Fix outer endpoints so the two attachments use displacements in $I_u$. Conditional on the middle, the mean negative cost of both attachments is at most $2(M+1)A_u$ by independence. Choose $\epsilon$ with $32(M+1)\epsilon<p/2$. A middle score above $-A/8$ then gives an outer score above $-A/4$ except with probability at most $p/2$. This leaves probability at least $p/2$ for the desired middle upper bound, including unreachable windows. Cover both intervals using $W_u\ge a_0\epsilon^2 W_T$ and intersect the decreasing events by positive association.

~~~
          outer endpoint
                *
               / \
           [-------]      cut t-u
           |       |
           [-------]      cut u
               \ /
                *
          outer endpoint
~~~

Each end of the best middle connection can be attached by a displacement in $I_u$. The two attachments use fresh layers.

**Stationary construction, proved given (SA1).** Use the horizontal update at $p=b(d)+d$ and write $H_i(t)=h_i^{t-i}$ for $t\ge i$. Each fixed-depth launch is finite with integrable excess over $pi$ by a Chernoff bound over a polynomial number of paths at horizontal displacement $l$ using $p>m$, and by the vertical trial. At depth $r\ge1$,
$$
 H_0(r+k)-H_0(r)
 =\max_{l\ge0}\{B_l+L_{r-l,r+k}(-l,0)-pl\},
 \qquad B_l=H_{-l}(r-l)-H_0(r)+pl.
$$
The formula allows horizontal steps on the starting row since $r\ge1$. For $l>Dk$ with $D$ large, the path count $\binom{k+l}{k}\le e^{\epsilon l}$ with small $\epsilon$, and the mean gap imply
$\mathbb P(L_{r-l,r+k}(-l,0)-pl>-a l+z)\le Ce^{-c(l+z)}$
for small fixed $a>0$, $z\ge0$. Testing (SA1) at a small negative coefficient gives
$$
 \mathbb P(B_l>a l/2+z)\le C e^{-c(l+z)},\qquad l\ge1,\quad z\ge0.
 \tag{SA13}
$$
For each $l>Dk$ the vertical trial has probability at most $Ce^{-c(l+z)}$ of scoring below $-a l/4-z$ by increasing $D$ and using the exponential moment. Comparing each distant term with this trial and summing over $l$ shows that truncation to $l\le Dk$ costs $O(u)$ in $L^u$.

Replacing $B_l$ by zero on the truncated range costs $Cu\sqrt k$ in $L^u$ by (SA1). Indeed testing (SA1) at both signs of $c/\sqrt l$ gives the norm bound $Cu\sqrt l$ for each $B_l$. Dyadic subdivision of an interval of length at most $2Dk+2$ gives at level $j$ a largest increment of norm at most $Cu\sqrt k\,2^{-j(1/2-1/u)}$ for $u\ge4$ by summing moments. Use order four for smaller $u$. The remaining maximum has centered norm $Cu\sqrt k$ by (SA5) and mean $m_k$ independent of $r$. The shape limit gives $m_k/k\to b(d)$ since
$\sup_{z\ge0}((1+z)f(z/(1+z))-pz)=b(d)$
and $D$ may include all maximizing ratios.

Translate the depth origin to a uniform depth among $1,\ldots,N$ independent of the array and pin the field at the new origin. Fixed unit increments are tight by the preceding bounds. Extend to negative depths arbitrarily for this limit, since each fixed neighborhood visits the extension with probability tending to zero. A subsequential joint weak limit on the countable product has stationary differences by horizontal stationarity and telescoping the depth average. Recursion passes by continuity. Each layer of differences is independent of strictly later weights on finite cylinders. Uniform integrability gives horizontal mean $p$. If the vertical mean is $q_0$, then $|kq_0-m_k|\le C\sqrt k$ for all $k$, so $q_0=b(d)$. Thus centered increments on both axes have $L^u$ norms at most $Cu\sqrt k$. Splitting same-layer increments along these axes and repeating dyadic subdivision gives
$$
 \left\|\max_{|i|\le l}|H_i(t)-H_0(t)-di|\right\|_u\le C u\sqrt l.
 \tag{SA14}
$$

**The upper comparison, proved given the stationary construction.** Suppose $A_T^2/W_T$ is unbounded. Replace each selected height by the maximizing index up to that height for this ratio at the same label. Then (SA12) holds with $a_0=1$, $W=o(A^2)$ and $T^{1/8}=o(A)$ by the projection. The low connection estimate applies. Take $h=b_T$, a fixed terminal $j$, $i_0=j-c_h$ and $Z_i=H_i(0)-H_0(0)-di$. The free and stationary scores are
$$
 V_j=\max_i K_{0,h}(i,j),\qquad
 J_j=\max_i\{K_{0,h}(i,j)+Z_i-Z_{i_0}\}
     =H_j(h)-H_{i_0}(0)-d c_h-hb(d).
$$
In particular $\mathbb E J_j=0$. On shells of radius $lW$ for $l=1,2,4,\ldots$, (SA14) bounds the probability of a spatial error exceeding $(z+\delta l)A$ by $Ce^{-c(z+\delta l)/\sqrt l}$. Summing and taking $\delta$ small in (SA10), using $|qh-c_h|\le2W$, shows that $\|J_j\|_2+\|V_j\|_2\le CA$ and both optima stay in the tube of radius $LW$ about the line through $j$ of speed $q$ except on probability $Ce^{-c\sqrt L}$. For the lower tail use the trial at $i_0$ and (SA9).

On confinement $|V_j-J_j|$ is at most the profile oscillation on radius $(L+2)W$. By (SA14) and Cauchy–Schwarz,
$$
 \|V_j-J_j\|_1\le C_L\sqrt W+C A e^{-c\sqrt L}.
$$
In the same tube let $\widehat V_j$ be the restricted free maximum floored at $-LA$. Then $\|V_j-\widehat V_j\|_1\le C A e^{-c\sqrt L}$ by confinement and (SA9). Translate the terminal by $\lceil3LW\rceil+2$ to $j'$. The restricted variables are independent copies, whereas $\|J_j-J_{j'}\|_1\le C_L\sqrt W$ by (SA14) on the two cuts. Conditional Jensen bounds $\|\widehat V_j-\mathbb E\widehat V_j\|_1$ by $\|\widehat V_j-\widehat V_{j'}\|_1$. Since $\mathbb EJ_j=0$, sending the sequence to infinity and then $L$ to infinity proves $\mathbb E|V_j|=o(A)$.

But all paths from the starting interval of radius $RW$ on this line score at most $-A/8$ with probability bounded below by the low connection estimate with the other interval a singleton. The same event for the remaining starts has probability at least $1/2$ for large fixed $R$ by (SA10). Both decrease. Their intersection contradicts $\mathbb E|V_j|=o(A)$. Thus $A_T^2\le C W_T$.


## 5. Differentiability, insertion and the two powers

**Differentiability, proved under §4.** The two comparisons imply $W\ge c\sqrt T$ and $W^3\ge cTA^2$. By (SA11) this gives $\ell_d(s_T)\ge c s_T^{2/3}$ at $s_T=A/T$. Since $A\le C\sqrt T$, take the first dyadic $T$ with $s_T\le s$. Then $s_T>s/2$ for small $s$ by monotonicity of $A_T$. Thus $\ell_d(s)\ge c s^{2/3}$ for all small $s$. For supports of slopes $d_1>d_2$ at $x\le y$, the two tangents bound the middle label's sublevel length by $y-x+4s/(d_1-d_2)$. Locally these middle labels stay in a compact subset of $\mathcal D$ since the interval of supporting slopes at each nonsaturated point lies there by §1, and the support graph is closed with locally bounded slopes. Taking $s$ small at $x=y$ excludes corners. For $y>x$ choose $c s^{2/3}=2(y-x)$ to get $d_1-d_2\le C\sqrt{y-x}$.

**Identification, proved under §4.** Write $H([i,t])=H_i(t)$. Reverse both axes of the stationary field to obtain a departure cocycle $B(x,y)=H(-x)-H(-y)$ on the reversed weights. It dominates departure sums and attains equality on paths that choose a maximizing predecessor at each step. The increment bounds of §4 give sublinear centered errors simultaneously on every forward cone by a union bound and summability. Thus every accumulation velocity of every such path is a contact by the shape limit.

Fix $d$ and sample fields also at $d\pm1/n$ for all sufficiently large integers $n$ on the same array by conditional sampling. Their contact intervals are strictly ordered by concavity and differentiability. For $y=x+e_1$ the departure difference $L(x,z)-L(y,z)$ is nonincreasing in terminal station on a common layer by exchanging tails. At targets on a recovering path from $x$ it dominates the corresponding field difference, and along one from $y$ it is bounded above by that difference. Thus the path from $x$ at $d-1/n$ supplies a lower bound, the path from $y$ at $d+1/n$ an upper bound, uniformly in a neighborhood of the middle contact interval on sufficiently late layers. The same bounds contain the middle field difference by testing its two paths. For vertical edges monotonicity reverses and the labels exchange roles. The nonnegative bracket widths have means tending to zero by continuity of $p,b$. Their infimum is zero almost surely for every edge simultaneously. Telescoping gives convergence along every sequence approaching the contact interval, and one deterministic sequence gives the weight-measurable version. The event of vanishing oscillation is measurable by countability of targets and a countable sequence of neighborhoods.

**Insertion, conditional on [the two-source argument, (INS1)](03-insertion.md).** For the stationary centered layer increments $Z_l$ this gives
$$
 \mathbb E Z_{l+1}^2-\mathbb E Z_l^2
 \ge\mathbb E(Y-p)_+^2+\mathbb E(Y-b(d))_+^2\ge c>0\qquad(l\ge1).
$$
Here $\min(p,b(d))\le f(v)$ at a contact, and §1 gives the uniform gap. The hypotheses just verified are differentiability at the chosen contact, integrable squared increments and convergence along every sequence there. For signed weights in the first-mean argument of that note replace the nonnegative difference $D_i(Z)$ by $D_i(Z)-Y_U\ge0$ since a first step to $U+e_i$ is available. The mean comparison is unchanged after subtracting the same variable from the limit. The departure reversal includes the two integrable endpoint terms already written there. For exceptional prices approach from below, using the bound $\Psi(q-s-X)\le\Psi(q)$ on $s+X\le0$. The missing weight is sampled before exposing further unused weights, and the two-source comparison uses no lower bound on its realized value. These are the only law adjustments to that input.

By (SA14), fourth-moment interpolation and centering give $\mathbb E(Z_l)_+\ge c\sqrt l$ for $l\ge2$. Test the stationary maximum with the two extreme displacements of $I_T$, pinning the input at one of them. The mean zero maximum is at least in expectation $\mathbb E(Z_{W-1})_+-2(M+1)A$ since each trial has negative cost at most $(M+1)A$ in mean. This proves $W\le CA^2$. Thus $A\ge c T^{1/4}$, (SA12) holds at all heights with a uniform $a_0>0$, and the low connection estimate now applies at every large height.

**Large losses, proved under the preceding bounds.** For $r=T/h$, $X=W_T/W_h$, (SA11) and dilation give
$$
 c\le X\le C r\max(1,A_T/(r A_h))\le C(r+\sqrt X),\qquad X\le C' r.
 \tag{SA15}
$$
For the event (SA3) use (SA10) in the contact frame. With probability at least $1/2$ all paths from the starting interval leaving a window of radius $C_1 R W_T$ score at most $-RA_T$, by covering the starts by $O(R)$ cells. With probability at least $1/2$ every segment starting in this wider window scores at most $C_2 RA_T$ by the same bound. Both events decrease.

Take $m=\lfloor T/(K R^4)\rfloor$ for a large fixed integer $K$, increasing the threshold on $T/R^4$ to ensure $m$ is sufficiently large. Use $B=\lfloor T/(Rm)\rfloor$ consecutive blocks of duration $b_m$, which fit since $B b_m\le T/R$. Require the low connection estimate across the entire wider window at each block. The joint probability including the two previous events is at least
$$
 \tfrac14 \exp\{-C B(1+R W_T/W_m)^2\}
 \ge \exp(-C_K R^{13})
$$
by positive association, $B\asymp K R^3$ and (SA15). Inside the window the loss is at least $B A_m/8-C_2 R A_T$. Since $A_m/A_T\ge c/(\sqrt K R^2)$, choosing $K$ large proves (SA3).

**Lower power, proved.** If $W_T\le2W_h$, then $A_T\le C A_h$. With probability at least $1/2$ a preferred path of duration $T$ stays within $C W_T$ of the contact line and has every segment scoring at least $-C A_T$. Indeed use Markov on its full negative part, then (SA10) for diameter, prefixes and suffixes. Each of the first $\lfloor T/h\rfloor$ disjoint $h$-slabs must therefore allow a path from its deterministic window scoring at least $-C' A_h$. By (SA3) at fixed large radius the probability of this simultaneous requirement is at most $(1-p)^{\lfloor T/h\rfloor}$ for some $p>0$ when $h$ is large. Hence $T/h$ is bounded, also for bounded $h$ by $W_T\ge c\sqrt T$. At an integer factor $B$ above this bound the width more than doubles. Iterate, using (SA15) for the remainder, to obtain the lower power $\log_B 2$. This is the independent-interval argument of [the unified manuscript, lines 11471–11502](../../../unified/kpz-unified-short.tex#L11471-L11502).

**Upper power, proved.** Write $s=A/T$. For all large $T$,
$$
 \psi_d(x)\le2s\quad\Longrightarrow\quad |f'(x)-d|\le C A/W.
 \tag{SA16}
$$
These points stay uniformly inside $\mathcal V$ by compactness. Let $e=(d+f'(x))/2$, $\delta=|e-d|>0$ and $z$ a contact at $e$. For large $T$ the new label stays in a compact enlargement of the original label set since the derivatives approach $d$ uniformly there. The point $z$ lies between the contacts at $d$ and $x$. Using the tangent at $z$ and then bounding $\psi_d$ by zero from below on the side away from $x$, and by its tangent at $x$ on the other side, gives
$$
 \psi_d(z)+\delta|x-z|\le2s,\qquad
 \psi_e(y)\ge\delta|y-z|-6s.
$$
With $V=A_T(e)$, (SA11) gives $V^2\le C(V+6A)/\delta$. If $\delta W/A$ diverges along a sequence, then $V=o(A)$. At $y=c_T(e)/T$, $T\psi_e(y)\le V$ and changing back to label $d$ costs at most $T(\psi_d(z)+\delta |y-z|)\le V+8A$. The original negative part at $e$ has mean at most $V$, contradicting (SA3) at $R=10$ by Markov. This proves (SA16).

As the sublevel rises from $s$ to $2s$ both ends move by at least $cW/T$ by (SA16). Hence $\ell_d(2s)\ge(1+c_0)\ell_d(s)$ by (SA11). Choose an integer $B'$ large enough that $s_{B'h}\le s_h/2$ by (SA15). Iterating the resulting contraction for lengths, comparing widths only at the two ends and using (SA15) on the remainder, gives upper power $1-\log_{B'}(1+c_0)$. Choose $\kappa$ half the minimum of $1/4,\log_B 2,\log_{B'}(1+c_0)$. Bounded heights change only the multiplicative constants. This proves (SA2), so $\ell_d(s_T)\to0$ and the contact is unique. The first dyadic choice with $s_T\le s$ has $T\ge1/s$, giving $\ell_d(s)\le C s^\kappa$ by dilation. The inequality $\psi_d(v(e))\le |e-d|\,|v(e)-v(d)|$ gives local Hölder continuity of $v$.

## 6. Fixed pairs by two neighboring slopes

**Displaced means, proved under (SA2), (SA11), (SA16).** For every $R\ge1$, all $T\ge1$ and feasible $|y-vT|\le R W_T$,
$$
 \mathbb E K_T(y)^-\le C R^{1/\kappa} A_T .
 \tag{SA17}
$$
In particular (SA9) gives an exponential lower tail in those units. This step uses no simultaneous spatial estimate.

At height $U$ the interval of radius $2a W_U/U$ around $v$ is in the sublevel $\psi_d\le A_U/U$ for a small fixed $a>0$ by (SA16). Take $v'=v\pm a W_U/U$ and $e=f'(v')$. Then $|e-d|\le C A_U/W_U$ and $W_U(e)\asymp W_U$. To check the comparison, write $s=A_U/U$, $s'=A_U(e)/U$. The old interval has new deficit at most $Cs$ by subtracting the affine difference vanishing between the contacts. Hence $W_U(e)\ge c W_U\min(1,s'/s)$ by (SA11) and dilation. Since $W_U(e)/W_U\asymp(s'/s)^2$, this gives the lower bound. If $W_U(e)\ge W_U$, then the old contact is within $a W_U(e)/U$ of the new one, so the same argument with labels interchanged gives the upper bound.

Set $N=(C_0R)^{1/\kappa}$ and $U=\lfloor T/N\rfloor$. If $U$ is below a fixed threshold, then use the deterministic trial of expected negative part at most $CT$. Otherwise (SA2) gives
$$
 a W_U T/U\ge c N^\kappa \max(W_T,W_T(e)).
$$
For $C_0$ large the two displacements $c_T(e)$ thus straddle the entire required window by (SA11). At either displacement the cost in label $d$ is at most
$$
 A_T(e)+C(A_U/W_U)(T W_U/U+W_T(e))\le C N A_T
$$
by the affine difference, (SA15) and monotonicity of $A_T$. Interpolate $a_T$ by convexity and add the bound $\mathbb E K_T^+\le A_T$. This proves (SA17).


## 7. High scores from the same segment estimate

**An unlikely path, proved.** Fix a sufficiently large $H$, let $w=W_H$, $F=A_H$ and use arbitrary intervals of $w$ consecutive starts at a fixed cut. Let $G$ be the event that some path from this interval across $H$ steps has all segments scoring strictly above $-\epsilon F$. For $0<\epsilon\le1/8$ and $H\ge H_0(\epsilon)$,
$$
 \mathbb P(G)\le C\epsilon .
 \tag{SA18}
$$
By (SA3) every path scores at most $-2F$ with probability at least $p>0$ independent of $\epsilon$. After clipping from below at $-\epsilon F/2$, (SA8) shows every path still scores at most $-F$ with probability at least $p/2$ for large $H$. Apply (SA7) with $s=\epsilon F$, $k=\lfloor1/(2\epsilon)\rfloor$. Clipping only helps $G$, so $p/2\le(1-\mathbb P(G))^k$. This proves (SA18) without an interval probability estimate for the value of a maximum.

**A positive prefix or suffix, proved.** At cut $rH$ partition stations into cells of $w$ sites shifted by $r\lfloor vH\rfloor$, with cell zero at time zero containing station zero. Write $Y_{r,ij}$ for the maximum from cell $i$ to cell $j$ of the next cut in units $F$. Let $G_{r,i}$ be the event of (SA18) at its starting cell. For small fixed $\theta>0$, (SA10) gives $\mathbb E e^{2\theta Y_{r,ij}}\le C e^{-c|i-j|}$. By Cauchy–Schwarz and (SA18), for each $\lambda\ge1$,
$$
 \sup_{r,i}\sum_j \mathbb E\!\left[e^{\theta Y_{r,ij}}\lambda^{\mathbf1_{G_{r,i}}}\right]
 \le C(1+\lambda\sqrt\epsilon).
$$
Take $\lambda=\epsilon^{-1/2}$. Across $n$ independent slabs, the probability of a path from zero with score at least $-C_0\sqrt n F$ and $G_{r,i}$ true in at least $n/2$ of its starting cells is at most
$$
 e^{\theta C_0\sqrt n}\big(2C\epsilon^{1/4}\big)^n .
$$
Indeed sum the products of the preceding weights over cell lists and use Markov's inequality. There is no independence assumption inside a slab.

By (SA15) the preferred path at $nH$ has score at least $-C_0\sqrt n F$ with probability at least $3/4$ for a fixed $C_0$. Choose $\epsilon$ small and then $n$ a large fixed integer so the last probability bound is below $1/8$ and $n\epsilon/8>C_0\sqrt n$. Also require confinement of the preferred path to radius $C_1W_{nH}$ about its contact line, losing probability at most $1/8$ on this score event by (SA10). Thus with probability at least $1/2$ more than half the slabs have a segment of this path of score at most $-\epsilon F$. If all prefixes and suffixes of all these slabs scored at most $\epsilon F/4$, and the same upper bound held on whole slabs of the other type, then the full score would be at most $-n\epsilon F/8$. Consequently with probability at least $1/2$ there is a prefix or suffix of some slab, possibly the whole slab, scoring above $\epsilon F/4$, with endpoints in a deterministic moving window of radius $C_n w$ by (SA15).

**Deterministic endpoints, proved.** By a union bound fix one such slab and one of the two orientations with probability at least $1/(4n)$. Write $\eta=\epsilon/4$. Choose $l=\lfloor aH\rfloor$ for small fixed $a>0$ so that $8(M+2)A_l\le\eta F$ by (SA2), reducing $a$ further below if necessary. For a prefix stop at the first successful end in the deterministic window. Append the preferred displacement up to the next multiple of $l$ measured from the beginning of the slab, allowing zero steps and using fresh layers beyond the slab if needed. For a suffix stop backwards and prepend to the previous such cut measured back from the end. The conditional expected negative cost is at most $A_l$ and the extra moving displacement at most $Cw$ by the center bound of §3. Thus with probability at least $1/(8n)$ some score of one of the resulting durations exceeds $\eta F/2$. Its endpoints are in moving intervals of radius $C_n' w$.

There are at most $\lceil H/l\rceil$ possible durations, with fixed cuts for each. Cover each endpoint interval by intervals of $W_l$ sites. Their number is bounded independently of $H$ by (SA2). For some deterministic pair of cuts and intervals, a connection scoring above $\eta F/2$ has probability bounded below. Select its best connection using just the intervening layers. Attach two links of duration $l$ to fixed outer endpoints using displacements in $I_l$. These links are fresh because the event now concerns only the fixed middle layers. The mean total loss conditionally on the middle is at most $2(M+1)A_l$. Take $a$ small enough for this to be at most $\eta F/8$. Markov and (SA11) give constants $c_2,C_2>0$ and deterministic $h,y$ such that
$$
 c_2 H\le h\le 2H,\qquad |y-vh|\le C_2 W_H,\qquad
 \mathbb P(K_h(y)>c_2 A_H)\ge c_2 .
 \tag{SA19}
$$
The extension at a random cut uses the stopping property. For the subsequent attachments only the fixed middle event is retained.

**Prescribing the pair, proved.** Given $D,L$ take $C_D$ such that each prescribed connection of duration in $[T/2,T]$ with displacement within $(D+1)W_T$ of its contact line has score at least $-C_D A_T$ with probability at least $1/2$. This follows from (SA17) and (SA15). Use (SA19) at $H=\lfloor T/N\rfloor$ and put
$$
 J=\left\lceil\frac{(L+C_D+1) A_T}{c_2 A_H}\right\rceil .
$$
By (SA2) and (SA15),
$$
 J\le C_{D,L}\sqrt N,\qquad
 Jh/T\le C_{D,L}/\sqrt N,\qquad
 J|y-vh|/W_T\le C_{D,L}\sqrt{W_H/W_T}\le C'_{D,L}N^{-\kappa/2}.
$$
Fix $N$ large enough that the last two bounds are at most $1/2$ and one. Concatenate $J$ fresh translated links with displacement $y$, then the remaining prescribed connection. All endpoints are feasible for large $T$ since $W_T=o(T)$ and $v$ stays uniformly interior. Independence gives probability at least $c_2^J/2$ of exceeding $LA_T$. By (SA10) the probability of an excursion from a sufficiently large fixed tube by a path of such score is less than half this lower bound. This proves (SA4).

## 8. Dependencies and scope

**Proved reductions.** Sections 1–3, the projection and the low connection estimate in §4 use only the weight hypothesis, independently of the row construction. In particular the projection precedes insertion. The comparison of stationary and free scores needs just the upper bound on stationary increments and the recursion with the indicated means. The lower bound on stationary fluctuations is first used in §5 after differentiability and directional identification. Section 6 needs no stationary path comparison. Section 7 uses the segment inequality a second time, together with the low-score and scale estimates. It replaces (H3) in [the high-score argument](03-high.md) and the limiting many-slab argument of [the unified manuscript, lines 15656–15708](../../../unified/kpz-unified-short.tex#L15656-L15708).

**Conditional scope.** For bounded laws the only imported proofs are [the affine estimate (TR2)](03-translation.md#2-a-horizontal-row) and [the insertion estimate (INS1)](03-insertion.md). For two-sided exponential tails the same statement uses (SA1), available subject to [the signed horizontal proof](05-rows.md) under (HR1). The argument here does not establish (SA1) from an exponential moment alone.

**Testbeds, proved for the hypotheses of (HR1).** Translate by a constant to ensure $\mathbb E Y>0$ and $0<\mathbb P(Y\le0)<1$. Write $S(x)=\mathbb P(Y>x)$ and $F=1-S$. In the examples below one has the stronger bounds
$$
 S(u+v+l)\le C e^{-cl} S(u)S(v),\qquad
 F(-u-l)\le C e^{-cl}F(-u)\qquad (u,v,l\ge0).
$$
For a Gaussian, the density ratio at $x+a$ and $x$ is decreasing in $x$ for each $a\ge0$. Consequently $S(x+a)/S(x)$, its average over the tail beyond $x$, decreases as well. Taking $x=u$ and then $x=v$ bounds the first ratio by $S(l)/S(0)^2$. Reflect for the second bound. For $Y=E+V$ with $E$ independent rate-one exponential and $V$ a translated bounded or Gaussian variable, $S(x)\asymp e^{-x}$ on $x\ge0$. Indeed condition on $V$ for the upper bound $e^{-x}\mathbb E e^V$, and retain $V\ge-B$ for a fixed large $B$ for the lower one. The left bound follows by conditioning on $E$ and applying the reflected Gaussian estimate uniformly at $u+E$, or directly from a finite lower endpoint. This includes every fixed positive perturbation size.

**Use for spatial bounds, conditional on the simultaneous comparison in [the layer proof, §5](02-layers.md#5-uniform-spatial-estimates-without-a-mean-cost-lemma).** In the bounded argument, the subsequent simultaneous spatial comparison can use a single fixed rule choosing the rightmost maximizing predecessor at every site for each stationary field. The resulting paths preserve order by coalescing whenever they meet. This suffices for both switching inequalities. For unbounded weights, reversal adds at most twice the maximum absolute endpoint weight. In a moving window of radius $R W_T$ and $T$ layers this exceeds $z R A_T W_T^{-\kappa/4}$ with probability at most $C e^{-c z}$ for $z,R\ge1$ by (SA2) and a union over $O(RT^2)$ sites. The minimum nonzero spatial distance is $1/W_T$, so this error is absorbed in the Hölder estimate. These changes concern the scale and support arguments only. In particular (SA18) says nothing about a density of a priced maximum or the later comparison of terminal choices.

## 9. A weaker horizontal hypothesis

**Variant, proved as a reduction.** In the theorem replace (SA1) by the single estimate
$$
 \|h_{i+k}^n-h_i^n-pk\|_\gamma\le C\sqrt k
 \quad(n\ge0,\ i\in\mathbb Z,\ k\ge1)
 \tag{SA20}
$$
for some $\gamma>2$, uniformly on compact slope intervals. Keep the two-sided exponential moment of the site law and the same insertion input. Then all conclusions of the theorem hold. The stationary bounds after identification hold at order $\gamma$. This variant makes no assertion about exponential tails for the stationary field.

**Vertical increments, proved under (SA20).** Use ordinary lattice coordinates $(x,y)$ in this section. The truncated maximum of §4 over $l\le Dk$ now has $L^\gamma$ error at most $C\sqrt k$ relative to the deterministic mean $m_k$ for the corresponding maximum with $B_l=0$. Indeed use the same dyadic sum at order $\gamma$ and (SA5). Restoring the omitted terms adds a nonnegative error with tail
$$
 \mathbb P(\text{error}>z)\le C(k+z)^{-\gamma/2}\qquad(z\ge0).
$$
For the contribution of the path sums and the vertical trial the earlier exponential estimates still apply. For the profile bound $\sup_{l>Dk}(B_l-a l/2)$ on doubled intervals $L\le l\le2L$ by dyadic subdivision and Markov. The sum of $C L^{\gamma/2}/(L+z)^\gamma$ over these $L$ is bounded by $C(k+z)^{-\gamma/2}$. Thus the vertical construction and passage of means work at each order $1<q<\gamma/2$. In particular $|m_k-kb(d)|\le C\sqrt k$. Write $\bar H(x,y)=H(x,y)-px-b(d)y$ for the centered stationary field, now indexed by ordinary coordinates. The upper tail of a centered vertical increment at $z\ge C\sqrt k$ is at most
$$
 C k^{\gamma/2}z^{-\gamma}+C(k+z)^{-\gamma/2}.
 \tag{SA21}
$$
The negative part has $\gamma$-norm at most $C\sqrt k$ since restoration only raises the score. These estimates pass by weak convergence using open tail events and truncation of moments. All differences at or below a horizontal row remain independent of strictly higher weights by the same finite-cylinder argument.

**Uniformity on a layer, proved.** Let $X_i=\bar H(-i,i)-\bar H(0,0)$ for $i\ge0$. The maximum of $X_i^-$ over $0\le i\le k$ has $\gamma$-norm at most $C\sqrt k$ by dyadic subdivision, using the negative vertical increment bound and the horizontal estimate on every link. For the positive maximum the corresponding sum $\sum_j 2^{-j(1/2-1/q)}$ diverges when $q\le2$. Stop at the first $i\le k$ with $X_i>z$. Append a path up to row $k+1$ with horizontal displacement between zero and $Dk$, requiring a vertical first step. With conditional probability at least $1/2$ its best centered score is at least $-C\sqrt k$.

To see this, after the first step there are $r=k-i$ vertical steps left. If $r>0$, then optimize over displacement $0\le l\le Dr$. After reversal the resulting maximum has the law of the affine maximum of mean $m_r$ with departure sums instead of arrival sums, after subtracting $rb(d)$. Changing endpoints costs the maximum of $O(k)$ absolute weights times two, of mean $O(\log(2k))$. The centered error in first norm is therefore $O(\sqrt k)$ by (SA5), the bound on $m_r$ and the first step. For $r=0$ use only that step. All involved rows are fresh since the test stops in increasing order of the second coordinate.

By domination this gives
$$
 \mathbb P\left(\max_{i\le k} X_i>z\right)
 \le 2\,\mathbb P\left(
 \max_{-k\le j\le Dk}\bar H(j,k+1)-\bar H(0,0)>z-C\sqrt k\right).
$$
On the right use (SA21) once vertically and (SA20) with dyadic subdivision horizontally. Thus the bound (SA21), up to constants, holds for $\max_{0\le i\le k}|X_i|$ as well. By translating the interval the maximum of the absolute increments in the opposite orientation is bounded in law by twice this maximum. In particular both have $q$-norm at most $C_q\sqrt k$.

**Comparison before differentiability, proved.** On the sequence $W=o(A^2)$ from §4, use (SA21) in shells of radii $lW$, $l=1,2,4,\ldots$. The expected excess of the maximum absolute row difference there over $\delta lA$, for fixed small $\delta>0$, is at most
$$
 C_\delta\big((lW)^{\gamma/2}(lA)^{1-\gamma}+(lW)^{1-\gamma/2}\big)
 \le C_\delta A l^{1-\gamma/2}.
$$
Here the lower limit of integration exceeds $C\sqrt{lW}$ for large indices in the sequence. For $J_j-V_j$ on these shells, (SA10) and (SA9) bound the expectation of $\sup_i(K_{0,h}(i,j)-V_j+\delta l A)_+$ over the shell by $CAe^{-cl}$ for large $l$. This follows by absorbing the $2W$ centering error in the displacement penalty. Summing for $l\ge L$ and using the local first norm inside gives
$$
 \mathbb E(J_j-V_j)_+\le C_L\sqrt W+C A L^{1-\gamma/2}.
$$
For $(V_j-J_j)_+$ evaluate at the free maximizer. Its location in the same shell costs probability at most $Ce^{-cl}$ by (SA10) and (SA9). Hölder with the $q$-norm bound on the profile gives a total at most $C\sqrt W$ after summing. Thus the independent-copy argument for the upper comparison is unchanged. Only the restricted free scores are needed there, so no second moment of $J_j$ is required.

**Identification and reflection, proved.** To obtain sublinear errors in every cone before reflection, take boxes of dyadic side $n$ in the positive quadrant of the departure field. On a fixed grid of mesh $\lfloor n/K\rfloor$ including one extra row and column, the centered cocycle is $o(n)$ almost surely by the $q$-moment bound and summability in dyadic $n$. For every intermediate site take coordinatewise lower and upper grid neighbors. Domination bounds the two errors of interpolation by the plane cost plus the absolute sums on deterministic connecting paths of length at most $2n/K$. These sums are at most $Cn/K$ eventually for each fixed $K$, by exponential Markov and a polynomial union bound. Take $K$ through the positive integers and intersect over all lattice origins. This suffices for identification in §5.

Only now interchange the two axes. The reflected construction at label $-d$ has horizontal estimate (SA20) and converges to the same departure differences in the reflected direction because both fields are identified on the same weights. Thus both axes have order $\gamma$ in the identified field. The insertion argument has its second moments. Interpolation between orders one and $\gamma$ replaces interpolation with order four in §5, and the remaining proofs are unchanged.

# Terminal choices for arbitrary bounded vertex weights

Use the arrival convention of the [bounded argument](../manuscript/round-05/candidate.pdf). Let the weights have any nonconstant law on $[0,1]$. Fix a compact set of slopes with uniformly interior velocities and with the estimates below. Take sufficiently large integers $P$, a fixed integer $K_0>4$ and terminals $F,G$ at stations $0,k$ at time zero for each integer $P\le k\le P^2$. Truncate at age $P^{K_0}$. For a cut at time $t$, let $D_t(i)$ be the raw continuation value to $F$ minus that to $G$, omitting the starting weight. Use the rightmost geodesic at ties. Use a stationary profile pinned on a layer strictly before the cutoff and independent subsequent arrivals. All path maxima include the initial height. At a split record the two children at their common time $t_0$. The ordinary split is the first meeting traced backwards. The other choices are successes at a marked pair in (TR4) with $a=0$, allowing arbitrary values in $[0,9/8]$ at the marks. On this layer the arrival at station $j\le x$ uses parents $j,j+1$, and the one at $j>x$ uses $j-1,j$. A source at $(x,t_0)$ succeeds if $F,G$ choose children $x,x+1$ respectively. The displaced measure integrates these successes against $K_F(u,w)\,du\,dw$ on $[0,1]^2$ and sums over sources, as specified in §7. Denote the arms from the children by $p_1,p_2$. Put
$$
 B_t=D_t(p_1(t))-D_t(p_2(t)),\qquad t_0\le t\le0,
$$
with value $+\infty$ if a cross continuation is impossible. For example the cross loss to $F$ is its optimal value less the height reached along $p_2$ up to $t$ and the best continuation to $F$ from there. The two cross losses are nonnegative by optimality. Each is nondecreasing by following the arm one further step. Their sum is $B_t$.

## Results and inputs

**Theorem, conditional on the lattice estimates specified here.** For every fixed $0<\sigma<1/2$ there are $c,\delta>0$ such that, outside ordinary probability $CP^{-c}$, simultaneously for every split in the truncated array,
$$
 B_t>P^\delta\qquad(t\ge t_0+P^\sigma).
 \tag{TB1}
$$
This is for each fixed terminal pair, with constants uniform in $k$. The same exceptional set has displaced mass $O(P^{-c'})$ for some $c'>0$. For every $a,M>0$ the number of sources having at least one successful mark pair is at most $C_a P^a$ except with probability $C_{a,M}P^{-M}$. Constants may also depend on $K_0$, the law and compact set.

With the frequency and prefix estimates of §§10–13 of the bounded argument, (MA3) holds with a polynomially small exceptional mass, and (MA4) has an additional error bounded by $C g d_0 P^{-\delta_p}$ for some $\delta_p>0$, with $d_0$ its test number. For the rate take $K_0$ large enough for the age errors to be $O(P^{-10})$. Under the age and translation identities the variance increment converges at a power rate to $D(d)>d^2$ uniformly on this compact set. No condition on the closed additive group generated by the weight differences is used.

**Inputs, conditional.** All the following estimates are used before identifying any limit. Use their uniform versions on the chosen slopes, on their reflections and on the larger intervals required for the velocity comparisons. Their extension to a specified class of laws is separate. No density, local interval bound or log-concavity is imported.

| Input from the bounded argument | Use |
|---|---|
| [Layer estimates](../manuscript/round-05/candidate.pdf), (LC1), (LC3), (LC5), (LC11) and the bounds following it | Scale powers, spatial and characteristic stationary increments, upper scores, lower scores, confinement and spatial oscillation on fixed windows |
| [High scores](../manuscript/round-05/candidate.pdf), (H1) | Fixed endpoints can gain a prescribed multiple of their height scale with probability bounded below |
| [Counts and separation](../manuscript/round-05/candidate.pdf), including (7.12) | Disjoint counts, additivity on small windows and separation with arbitrarily high fixed probability for disjoint exact geodesics |
| [Reward intervals](../manuscript/round-05/candidate.pdf) and [frequency](../manuscript/round-05/candidate.pdf) | High paired rewards, nested cells, the frequency of the exterior and ordinary tests under the ordinary and displaced measures |
| [Prefix](../manuscript/round-05/candidate.pdf), (PX2)–(PX5) and the ordinary meeting test | Two controlled outlets, common paths for all hidden fillings, exit control for descendant changes, and positive probability of the reference meeting |
| [Translation](../manuscript/round-05/candidate.pdf), (TR4), (TR5), (TR7), and [insertion](../manuscript/round-05/candidate.pdf) | Age truncation, variance increment and lift inequality, strict positivity for small slopes |

The last two comparison sections use the geometry of [the suffix](../manuscript/round-05/candidate.pdf), but neither its probability estimate nor the previous density lemma. Under these inputs the comparison may be joined to [profile reconstruction](../manuscript/round-05/candidate.pdf) with a decreased exponent.

The strip resampling, frequency cancellation, matrix decomposition, interval and counting arguments adapt [the unified text, lines 6690–6950](../../../unified/kpz-unified-short.tex#L6690-L6950), [7110–7360](../../../unified/kpz-unified-short.tex#L7110-L7360), [12242–12331](../../../unified/kpz-unified-short.tex#L12242-L12331) and [5810–5850](../../../unified/kpz-unified-short.tex#L5810-L5850).

The key simplification is to count cells where two near maximizers can start disjoint arms. Resample just after a cell. A small $B_t$ then requires two disjoint near maximizers to one terminal. This avoids locating a later increase of the gap. The same count controls the triangle of shifted marks. The proof of the count below only needs separation of exact geodesics. The two other uses of short intervals require only a fixed raw resolution. They use the same estimates for unrestricted priced maxima.

## 1. A test on a strip

**Scale consequences, proved under the inputs.** Write $A_s,W_s$ for height and width. Decrease $\kappa$ if necessary so
$$
 c(T/s)^\kappa\le W_T/W_s\le C(T/s)^{1-\kappa},\qquad
 A_T^2\asymp W_T\ge c\sqrt T .
$$
Moving distance means distance after subtraction of velocity times time. In a box of polynomial size in $P$, write $N$ for a power of $1+\log P$, which may increase at each occurrence. The following simultaneous estimates have error $O(P^{-M})$ for each prescribed $M$. On every piece of duration $s$ the centered score is at most $A_s(N-cD)$ for moving diameter $DW_s$ by (LC11) with the line through its start and a polynomial union. All fixed-endpoint connections of duration $s\ge P^{\sigma'}$, for fixed $\sigma'>0$, with moving displacement at most $N W_s$ have score at least $-N' A_s$. Indeed for displacement $L W_s$ split into $m=\lceil(C_0(1+L))^{1/\kappa}\rceil$ nearly equal parts along the chord. Rounding the joints costs one station and each step has bounded displacement in local widths. Use the stretched exponential lower bound and sum the losses. The same argument at arbitrary $L\ge1$ gives a cost $C(1+L)^p A_s$ times a stretched exponential variable for $s\ge C(1+L)^p$, with fixed $p$, also simultaneously over the windows by covering in local widths.

On a path losing at most $u$ from the stationary input to a terminal, each piece loses at most $u$ relative to the stationary height difference. That difference is bounded below by $-N(1+\sqrt D)A_s$ by the characteristic estimate and the spatial bound (LC3). Apply the latter at each pair by Markov with moment proportional to $\log P$. Thus for $u\le A_s$ the piece has diameter at most $N W_s$ and absolute centered score at most $N A_s$. All estimates precede path selection. A near path can be extended to an earlier stationary input by a maximizing prefix, retaining exactly its loss. Thus a diameter bound at duration $s$ also bounds shorter segments by extending them to $s$ steps. This observation is used only for unconditional path estimates, never to fix a conditional strip exterior. The cost of returning from the modified to the ordinary profile is $O(\log P)$ uniformly over marks. Indeed (TR4) compares two parent maxima with both indices shifted by at most one. Each difference costs at most the largest adjacent increment in the relevant polynomial cones plus two at the changed arrivals. Use (LC3) at moment proportional to $\log P$ and nonexpansion thereafter. In particular replacing both prefixes through the children by ordinary maximizing prefixes gives two ordinary paths losing at most $C\log P$.

**Counting tests on slabs, proved.** Divide a deterministic interval into $l$ slabs of $s$ layers. Bin positions at cuts in moving widths $W_s$. For every path scoring at least $-lA_s$ in these slabs with one of $N_0$ initial bins, the total variation of its bin list is at most $C_*l$ except with probability $CN_0e^{-cl}$. Indeed on a slab with prescribed starting bin and bin jump $j$ the normalized score is at most $Z-c|j|$ for a variable with a uniform exponential upper tail by (LC5). Along fixed lists these variables are independent. Apply exponential Markov with a fixed small parameter, retaining half the negative term to sum over $j\in\mathbb Z$, and use the other half against $C_*l$. There are at most $N_0 C_1^l$ remaining lists by summing the same geometric weights. Thus on all such lists, tests on the individual slabs at the indicated bins with sufficiently small fixed failure have at most a prescribed small fraction of failures, with an additional error $CN_0 e^{-cl}$ by the binomial bound. This holds for pairs by squaring the list count. Large jumps occur on an arbitrarily small fraction by the variation bound. For strips one may use only paths contained there and tests in fixed enlargements of their starting bins inside the strip, by independent extension.

**Conditional probability bound, proved.** Fix a deterministic moving strip on these layers with at most $N_0$ bins per slab. Freeze everything else, including an arbitrary input, endpoint prices and additional exclusions off the strip. Let $X$ be the best full score with those data and $y$ a fixed target. The probability of $|X-y|\le A_s/8$ together with a path within $A_s/8$ of $X$ staying inside the strip with clearance $C_2 W_s$ and scoring at least $-lA_s$ there is at most
$$
 C\sqrt{N_0/l}+C N_0e^{-cl}.
 \tag{TB2}
$$
Here $s$ is sufficiently large. Only ordinary steps are used in the strip and rerouting between the same cuts there must be allowed.

To prove it, take the allowed jump bound large. Require an old upper bound $C_3 A_s$ for the segment at bounded jump, and old links of score at least $-C_3 A_s$ from and to the specified end bins at prescribed sites on the middle third cuts on the characteristic of the starting bin. Take $C_3$ and the confinement constant $C_2$ large for the slab tests. Require on the middle third a fresh confined link of score at least $(3C_3+2)A_s$. This increasing event has probability bounded below by (H1) and confinement, increasing $C_2$ again. For slab $i$ and bin $j$ write $Z_{ij}=\mathbf1_{E_{ij}}/\mathbb P(E_{ij})-1$ for the centered indicator of this event. The sum over eligible bins and slabs has variance $O(lN_0)$ by bounded overlap. Conditioning on one link event can only increase the score in stochastic order, by coupling with successive common quantiles since its conditional probability is increasing in each weight. Moreover in this coupling each qualifying old segment permits gain at least $A_s$ by the two unchanged outer links. For $U$ equal to $(X-y)/A_s$ clipped to $[-2,2]$, each covariance $\mathbb E[UZ_{ij}]$ therefore dominates a fixed positive multiple of the probability of the indicated event with that slab and bin qualifying on a selected witness. Take $U=0$ if the family is empty. The family and prices are fixed given the exterior, so emptiness does not depend on the weights being changed. At least half the slabs qualify outside the counting error. Sum and use Cauchy–Schwarz to obtain (TB2).

**Separation on a long interval, proved.** If two disjoint rightmost geodesics traverse $l$ such slabs with respective scores at least $-lA_s$, then at some time their separation exceeds $\delta_0 W_s$, except on probability $C N_0^2e^{-cl}$. Indeed on a pair staying closer, most slab jumps are bounded. The two paths there are in a fixed enlarged window except on slabs failing the fixed-endpoint lower and confinement tests. Apply fixed-accuracy separation there with arbitrarily small fixed error. The preceding list count applies. The rightmost path between fixed ends is consistent on subintervals. In the proof of (MA2) use occurrence of the rightmost path, preserved on lowering off-path weights. The deterministic count uses only consistency between two meetings. Thus the same assertion holds with atoms.

## 2. Counting possible sources

**Lemma, proved under §1.** Fix $\sigma_0,\epsilon,a,M>0$, let $R\ge P^{\sigma_0}$ be polynomially bounded, and let $u\le A_R P^{-\epsilon}$. Use a common stationary input cut earlier than all records. Record $(t,x)$ if two paths losing at most $u$ to the respective terminals are at $x$ and within $C_0 W_R$ of $x$ at time $t$, and from $t+5R$ to their own ends are disjoint rightmost geodesics whenever that duration is available. They may intersect earlier. The records occupy at most $C P^a$ cells of a deterministic grid of time mesh $R$ and moving spatial mesh $W_R$ outside an event of probability $C P^{-M}$. The same bound holds for a polynomial list of choices by increasing $M$.

**Proof, proved.** All powers below are fixed before $P$ grows. Floors in durations and station meshes at least one do not change constant factors. Work on the simultaneous estimates of §1, including separation for all deterministic intervals used below. Consider a rectangle of time size $S$ and moving width $W_S$, where $S\ge R P^\tau$ and $0<\tau<\min(a/4,1/8)$. Start with one polynomially large rectangle containing all possible records. Set
$$
 B=\lceil 20/\kappa\rceil,\qquad
 \rho=\kappa\tau/(1000B),\qquad b=\kappa\rho/(1000B).
$$
We prove that only a bounded number of time children of size $S P^{-b}$ can contain records. If many do, choose one record in each of a large fixed number of nonadjacent occupied children. Choose the witnesses too. Put $D=\lfloor S P^{-\rho}\rfloor$. For each earlier and later record, color the pair by $F$ or $G$ if the earlier witness to that terminal is at moving distance at least $W_D$ from the later record at its time, using $F$ first. Give it a third color if neither occurs. By taking sufficiently many children one can retain $m+1$ records of a single color, for any fixed $m$. Indeed keep the earliest and at least a third of its successors of one color, iterating for $3m+1$ steps, then keep a most frequent color among the retained first indices.

In either terminal color, take at each retained record after the first a time mesh interval of length $J=\lfloor S P^{-B\rho}\rfloor$ just before the record within $2J$ of it, still after all preceding records. The selected terminal's own witness stays in a moving strip of radius $W_D/4$ with clearance $W_D/8$ there. Every earlier witness to that terminal misses this strip. Indeed round the center to mesh $W_D/64$ and use $N W_J+ C_0 W_R=o(W_D)$ by (LC1). All these intervals come after the first record, hence after the input cut. Each strip has at most $P^{3B\rho}$ possible descriptions for large $P$ given the rectangle.

Freeze the exterior of the $m$ strips. The maximum $y$ for the selected terminal avoiding all strips is within $u$ of its unrestricted value by the first witness. Reveal the strips in order. After each revelation the maximum allowing only revealed strips is in $[y,y+u]$ and a path within $u$ of it uses the newest strip with clearance. These are necessary tests of the data revealed so far. Use (TB2) with $s=\lfloor S P^{-\tau/2}\rfloor$, $l=\lfloor J/s\rfloor$, retaining whole slabs only. The needed portion scores at least $-N A_J\ge-lA_s$ by §1 and $l\to\infty$ as a power. Also $u=o(A_s)$ and
$$
 N_0/l\le C(1+W_S/W_s)/l\le CP^{B\rho-\kappa\tau/2}.
$$
Thus each test costs at most $P^{-\kappa\tau/6}$, uniformly conditionally. The product of these bounds absorbs the strip choices and for large $m$ every fixed polynomial union. The simultaneous estimates are used to deduce the necessary tests and are never conditioned on.

In the third color the first pair is within $2W_D$ at every subsequent time chosen. Between consecutive such times its first path can be replaced by the second on the middle part, connecting at both ends in $D$ steps, at total loss at most $N A_D$. Indeed at the two times the centered ordinary height differences cost $N A_D$ by (LC3). The replacement links have the lower bound of §1 by the displacement estimates over duration $D$. The removed end pieces cost at most $N A_D$ each. Each unmodified piece differs from the corresponding stationary height increment by at most $u$. The two paths are disjoint rightmost geodesics there since the second record comes more than $5R$ after the first.

In each intervening gap take a time block of length $\lfloor S P^{-b}/10\rfloor$ in its middle, then slabs of length $H=\lfloor S P^{-2b}\rfloor$ on that block. Use a deterministic mesh or integer interval so the simultaneous tests apply. There are order $P^b$ whole slabs and their total local height scale exceeds $N A_S$ by (LC1). Thus §1 supplies a separation of $\delta_0 W_H$. As $N W_{\lfloor S P^{-Bb}\rfloor}=o(W_H)$, a time mesh interval of length $J=\lfloor S P^{-Bb}\rfloor$ containing the separation fits between the links. A moving strip of radius $\delta_0 W_H/4$ contains the second path with clearance $\delta_0 W_H/8$ there and misses the first. Round its center to mesh $\delta_0 W_H/64$. The positions are within $N W_S$ of the rectangle by §1, so this costs at most $P^{3Bb}$ choices per gap.

Freeze the exterior of these strips. The maximum to $F$ avoiding all is within $u$ of the unrestricted value. Allowing each strip separately gives a test as above with tolerance $N A_D$ by the replacement in just its gap. Apply (TB2) with $s=\lfloor S P^{-\rho/2}\rfloor$ and $l=\lfloor J/s\rfloor$. Then $N A_D=o(A_s)$, the score requirement holds and $N_0/l\le CP^{Bb-\kappa\rho/2}$. Each test costs at most $P^{-\kappa\rho/6}$ and they are independent conditionally. This absorbs the descriptions and any polynomial union by taking $m$ large.

~~~
   F    ───────\_______________________/────────  F
                \                     /
   G    ─────────\=======[strip]=====/──────────  G
            close   link           link   close
~~~

Figure 1. In the third color a path to $F$ can use the other path across one strip. The connecting pieces are made within the chosen gap.

It remains to count spatial children inside a time child of length $L\asymp S P^{-b}$. At the first record time in this child, all the witnesses to $F$ have positions within $N W_L$ of their own record centers in moving coordinates. For displacements over a shorter interval use the diameter on an enclosing interval of length $L$, extending the stationary input earlier if necessary. If many such positions are separated by $W_L$, choose $m+1$ and use simultaneous disjoint strips of radius $W_L/4$ for the following $\lfloor S P^{-Bb}\rfloor$ steps. If this duration is unavailable, then all positions are within $o(W_L)$ of one another by the same enclosing-interval estimate ending at the terminal. The first witness avoids the other strips, and each remaining witness stays inside its own strip with clearance $W_L/8$. The single-terminal argument with $s=\lfloor S P^{-\tau/2}\rfloor$ gives the same bound, allowing a polynomial union over the first record time and at most $P^{3Bb}$ choices per center. The strips may extend beyond the rectangle. Thus there are only $O(N)$ occupied spatial children of width $W_L$ for each occupied time child.

Use nested subdivisions with rounded time lengths and cover each spatial interval by consecutive children, allowing the last child to extend past the parent. All possible rectangles form a polynomial list and there are boundedly many generations depending only on the initial polynomial and $b$. Stop once $S<R P^\tau$. There are at most a power of $1+\log P$ such occupied rectangles, each meeting $O(P^{2\tau})$ cells of the required grid. This proves the lemma.

**Source count and strict excess, proved conditional on the variance rate.** Apply the lemma with $R=\lceil P^{a/8}\rceil$, counting exponent $a/4$ and $\epsilon=a/100$, decreasing $a$ first if necessary. Each success gives a record at its children by the $C\log P$ profile bound and $A_R\ge cR^{1/4}$. Each cell contains at most $C R^2$ possible sources. This argument allows all marks simultaneously because the ordinary near paths retain the actual suffixes. Distinct selected children force their two arms to be disjoint thereafter. If they met, the common backward predecessor rule there would give the same child at both terminals. The deterministic number of candidates on the exceptional set is polynomial. The event of a possible success is measurable, since the tie rule gives finitely many linear inequalities in the two marks for each specified pair of paths. Equivalently the counting bound can use all sources lying in occupied record cells. In particular for each fixed shifted experiment
$$
 \sup_{0\le\beta\le\alpha\le1/8}\sum_{s<P^{K_0}}\sum_{x=-s}^0 P_{sx}(\alpha,\beta)\le C_a P^a.
 \tag{TB3}
$$
For strict excess use $P=k$, $0<a<r<1$ where $|q_k-q|\le C k^{-r}$ is the rate obtained below. Use lift $B=k^{-(a+r)/2}$ and choose the age cutoff large enough in (TR5), (TR7). By reflection and (TB3),
$$
 q\ge |d|B+ B^2/2-C(k^{-r}+k^{1-K_0/8}+k^a B^2).
$$
The errors are $o(B)$, so a fixed large $k$ gives uniform positivity away from zero slope. At small slopes use the insertion bound as in §15. This replaces all shifted frequency, exterior and density estimates. It needs no power modulus of the weight distribution.

## 3. A lower bound on the gap

**Proof of (TB1), proved under §1.** Let $R=\lceil P^{\sigma/2}\rceil$, $\rho=\kappa\sigma/100$, $h=\lfloor R P^{-\rho}\rfloor$ and $\epsilon=\kappa\rho/8$. For each deterministic $R$-cell with time interval $[b,b+R)$ and sufficient time remaining, redraw the $h$ layers immediately after $b+2R$, independently, as a reference. Keep the old slab fresh when conditioning on the reference and the exterior. The reference law is ordinary. The following argument uses only polynomially many arrays, so impose the simultaneous estimates of §1 on each with any desired polynomial accuracy.

If an actual split in the cell violates (TB1), then the cell contains a reference record as in §2 with $u=A_R P^{-\epsilon}$. Indeed keep the two ordinary near paths from §1 but optimize their segments through the redrawn slab between the same endpoints. The two new paths may intersect on the redrawn slab. This is why §2 imposes disjointness only after $5R$ steps. Each costs at most $N A_h$ by §1 applied at $h$. The reference terminal values rise by at most $N A_h$ by transferring their own winning paths back to the old array. Since $N A_h+C\log P=o(u)$, the reference record follows. The sum over cells of the probabilities of this reference test is at most $C_a P^a$ for every $a>0$ by the count and equality in law. Different reference arrays for different cells do not affect this sum.

**Two nearly optimal paths, proved.** On the old array, optimize to $F$ from the position of the second arm at the time witnessing the violation. This costs at most $P^\delta$ by the definition of $B_t$. Keep the second arm up to that time. Together with the first arm this gives two paths to $F$ losing at most $P^\delta+C\log P$ in the ordinary array, disjoint and rightmost between their respective ends on the fresh slab. Their positions there are within $N W_R$ of the given cell by the ordinary near-path bounds. All these statements are necessary conditions, without conditioning on the split.

Let $B=\lceil20/\kappa\rceil$ and choose $0<\lambda<\kappa\sigma/(10000 B)$. Use the middle half of the slab with blocks of duration $H=\lfloor hP^{-\lambda}\rfloor$. As in §2, separation supplies a strip of radius $\delta_0 W_H/4$ fitting inside the fresh slab over a mesh interval of duration $J=\lfloor hP^{-B\lambda}\rfloor$. It contains one path with clearance $\delta_0 W_H/8$ and misses the other. The description count is at most
$$
 C N P^{B\lambda}(1+W_R/W_H)\le C N P^{(B+1)\lambda+\rho(1-\kappa)}.
$$
Choose $s=\lfloor P^{\sigma/8}\rfloor$, $l=\lfloor J/s\rfloor$ and $0<\delta<\sigma/64$. With the strip exterior fixed, the maximum to $F$ avoiding the strip is a target for (TB2). The tolerance $P^\delta+C\log P=o(A_s)$ and the score condition hold, and $N_0/l\le C P^{B\lambda}(h/s)^{-\kappa}$. Thus (TB2) summed over descriptions costs at most $P^{-\kappa\sigma/10}$ for large $P$. This bound is conditional on the reference. The simultaneous estimates used to produce the necessary tests cost only their unconditional error after the polynomial union. Multiply by the reference probabilities and sum with $a<\kappa\sigma/40$. This proves the ordinary assertion. The source count with an arbitrarily small exponent, the polynomial exceptional bound and $\int K_F\le1$ transfer it to displaced mass.

## 4. A fixed resolution for the score of a connection

For duration $T$ let $X$ be the maximum of the centered kernel plus arbitrary deterministic entrance and exit prices, each list nonempty with maximum zero, in fixed windows of radius $C W_T$. Exclusions from the lists are allowed. All pairs communicate for large $T$.

**Lemma, proved under §1.** There exist $c,C',\gamma>0$ such that for all $|z|\le c$,
$$
 |\mathbb E\exp(\mathrm i z X)|\le C'(1+A_T |z|)^{-\gamma}.
 \tag{TB4}
$$

**A local comparison, proved.** Write $A=A_T$ and $W=W_T$. Fix $d=\kappa/4$. For $1\ll R\le T$, consider a prescribed interval in these layers of duration at least $T R^{-\eta}$, for $\eta>0$ sufficiently small. Except with probability $O(R^{-c_0})$ every two paths within $A R^{-d}$ of $X$ which are rightmost geodesics on this interval intersect there.

Here the error power is in $R$, which may be much smaller than $T$. Let $N$ now denote a power of $1+\log R$. The fixed-pair lower bound for the best-priced endpoints and (LC11) give $X\ge-NA$, confinement to $N W$, lower score $-NA$ on every piece and moving oscillation at most $N r^\theta W$ on relative durations $r\le1$, with failure smaller than any prescribed power of $R$. Indeed both prices are nonpositive and one subtracts the two complementary upper scores. Decrease $\theta$ to at most one. Use $0<e<d$, $0<b<e\kappa/100$, $0<a<b\theta/8$ and $0<\eta<a/4$. The middle half contains order $R^{a-\eta}$ whole slabs of length $H=\lfloor T R^{-a}\rfloor$ if one uses just a subinterval of the required length. Their summed height scale dominates $N A$, since $A/A_H\le C R^{a/2}$. Separation in §1 gives distance $\delta_0 W_H$ if the paths are disjoint. The oscillation bound now puts one inside a strip missing the other as before on a mesh interval of length $J=\lfloor T R^{-b}\rfloor$. Its choices number at most $C N R^{a+b}$. Use (TB2) at $s=\lfloor T R^{-e}\rfloor$, $l=\lfloor J/s\rfloor$, against the optimum avoiding the strip. Both paths are near the same maximum. Here $N_0/l\le C R^{b-e\kappa}$, $lA_s\gg NA$ and $A R^{-d}=o(A_s)$. Summing gives the claim. This argument requires exact geodesics only on the unchanged interval.

**Cancellation by independent redraws, proved.** Split into $R=\lfloor T/h\rfloor$ slabs of length $h$ and a remainder. Choose $m=\lfloor R^\zeta\rfloor$ indices independently, one uniformly in each of $m$ deterministic groups of length $\lfloor R/(3m)\rfloor$, leaving gaps at least this long before, between and after. Here $\zeta$ will be fixed sufficiently small. Redraw the selected slabs independently. Write $X_J$ for the value replacing just indices in $J\subseteq[m]$, and $\Delta_j=X_{\{j\}}-X_\varnothing$. Uniformly for each fixed $J$ and $j\notin J$,
$$
 X_{J\cup\{j\}}-X_J=\Delta_j
 \tag{TB5}
$$
except with probability $O(R^{-c_1})$ with $c_1$ independent of sufficiently small $\zeta$.

Indeed each of the four arrays has the original law independently of the chosen indices. Apply the slab count in §1 to its winner with $s=h$ and $l=R$. The remainder upper bound and $X\ge-NA$ supply the required lower bound as $R A_h\gg N A$. With failure $O(m R^{-q})$ plus the counting error every selected jump in local bins has size at most $R^q$, since a position has selection probability at most $C m/R$. For $q$ sufficiently small transferring each such piece between the old and new slab costs at most $C R^{q(p+2)} A_h$ outside power error. For $h\ge C(1+R^q)^p$ use the chord bound of §1 and (LC5) for polynomially many local bins in $R$ with logarithmic multipliers. Otherwise retain the original path at cost $h$ by boundedness. With $q(p+2)+\zeta<\kappa/8$, the total is $o(A R^{-d})$ by $A_h/A\le C R^{-\kappa/2}$. The reverse transfer bounds the change of the optimum too. Use the local comparison on the two gaps immediately bracketing $j$, taking $\zeta<\eta/2$. Take rightmost winners throughout. Their restrictions between fixed ends in the gaps remain rightmost, since the gap weights do not change. Conditional on the indices, the gaps are prescribed and the original array still has product law. The two winners from $J\cup\{j\}$ and $\varnothing$ thus meet on both gaps after transfer to the original array. Exchange the intervening segments to get competitors for $J$ and $\{j\}$. Starting instead from that pair gives the reverse inequality. Both exchanges use the original winners unchanged on the gaps. This proves (TB5).

For at least half the chosen positions the initial winner has bounded jump and bounded upper score in slab units except with probability $O(e^{-cm}+R^{-c_1})$. Use the list estimate with arbitrarily small exceptional fraction and then independence of the choices conditional on the full winner. Indeed their expected bad count is at most $C m$ times that fraction, so exponential Markov applies. The fresh score for the winner's two cuts gains at least $A_h$ with probability at least $p_0>0$ by (H1) for sufficiently large $h$. Thus at least $p_0m/4$ single replacements gain $A_h$, outside the same type of error by conditional independence. In the fully replaced array the same list and sampling argument ensures all but $p_0m/16$ positions have bounded jump and bounded upper score with larger constants. Given that array and the indices, independent restorations at those positions each lose at most $C A_h$ with probability at least $1-p_0/32$ using the fixed pair lower bound. Hence fewer than $3p_0 m/16$ restorations lose more than $C A_h$ except with exponentially small additional error. Applying (TB5) to the single omissions puts at least $p_0m/16$ of the $\Delta_j$ in $[A_h,C A_h]$, up to $O(m R^{-c_1}+e^{-cm})$ failure.

Take a random subset by independent fair coins. Its array has the original law. Telescope (TB5) along that subset, paying $O(m R^{-c_1})$ after averaging, then integrate the coins in the additive sum. The absolute characteristic function is bounded by
$$
 \mathbb E\prod_{j=1}^m|\cos(z\Delta_j/2)|+O(mR^{-c_1}).
$$
For two sufficiently small fixed constants $0<c_2<c_3<1/C$ this gives power decay in $R$ when $c_2\le |z| A_h\le c_3$. Choose $0<\zeta<\min(q/2,c_1/2,\eta/2,\kappa/16)$, decreasing $q$ beforehand to leave the required slack. Monotonicity and doubling permit such a dyadic $h$ for $c_2$ small, $|z|$ small and $A|z|$ large. Since $A|z|\le C\sqrt R$, this proves (TB4).

**A sum of independent differences, proved.** Fix a bound on the windows in the local units. For $m$ independent differences of two independent such maxima at lengths comparable to $h$, write $S$ for their centered sum and $A_0=A_h$. For every fixed sufficiently large $m$ and all large $h$,
$$
 \sup_y\mathbb P(|S-y|\le 1)\le C_m/A_0,\qquad
 \inf_{|y|\le 3A_0}\mathbb P(|S-y|\le R_0)\ge c_m/A_0
 \tag{TB6}
$$
for some fixed $R_0<\infty$. The upper bound holds also for sums of $m$ single variables, with arbitrary signs. One may impose a sufficiently probable condition on each independent pair in the lower estimate.

Indeed each centered difference $U$ has third absolute moment at most $C A_0^3$ by the score bounds. Its variance is at least $cA_0^2$ by (TB4) at a sufficiently large fixed multiple of $1/A_0$, since $1-\Re\mathbb E e^{itU}\le t^2\mathbb E U^2/2$. On $|t|\le c_4/A_0$ Taylor gives modulus at most $e^{-c A_0^2 t^2}$ and error at most $C A_0^3|t|^3$ from the Gaussian with matching variance. Between $c_4/A_0$ and $C_4/A_0$ the modulus is uniformly below one. Otherwise take an integer multiple of the frequency, bounded by $2C_4/c_4+2$, reaching $[C_4/A_0,3C_4/A_0]$. The bound $1-|\phi(jt)|^2\le j^2(1-|\phi(t)|^2)$ follows by taking an independent difference. It contradicts (TB4) for $C_4$ large. At larger frequencies through the fixed cutoff of (TB4) the polynomial estimate gives modulus at most $1/2$ with integrable power after retaining a fixed number of factors. Thus on the fixed band the integral error from the matching Gaussian for $S$ is at most $C/(mA_0)$ by telescoping at small frequencies and bounding the remainder by $C e^{-cm}/A_0$.

Take a nonnegative Schwartz function with transform supported in this band and at least one on $[-1,1]$, by squaring a dilated inverse transform of a smooth even bump. Fourier inversion gives the upper bound and, on $|y|\le3A_0$, an expectation at least $c/(\sqrt m A_0)$ for the function of $S-y$, for $m$ large. Sum its tails by the unit upper bound to choose $R_0$. One failing pair costs at most $C_{m,R_0}/A_0$ times its failure probability by the same upper bound on the other $m-1$ pairs. This proves (TB6).

## 5. The ordinary upper estimate

**An upper bound with cuts, proved.** In a probe of duration comparable with $T$, impose $2m-2$ equally spaced internal cuts, restricting every cut position including the ends to the inner half of the moving tube. Between cuts use unrestricted kernels. Then the priced maximum has probability at most $C(1+r)/A_T$ in every interval of raw length $r$, for $m$ sufficiently large and fixed. The required $m$ can be chosen before the fixed window sizes. Indeed the exponent in (TB4) depends only on the scale and envelope exponents. Enlarging the fixed windows affects the constants and the starting threshold.

Here are details allowing ties. For each even block its kernel on the cut windows is the maximum of at most $1+Z$ additive matrices, where $Z$ is the largest number of disjoint geodesics there. Adjacent mixed differences are nonnegative. Give every strictly positive difference rank equal to the longest chain ending there with both indices increasing strictly. A chain yields disjoint geodesics between its lower-index pairs since switching at a meeting would contradict positivity on the spanned rectangle. At a given rank the total mass strictly southwest of a cut pair $(i,j)$, meaning row below $i$ and column below $j$, is the positive part of the row-prefix mass plus column-prefix mass minus total mass. Indeed positive southwest mass rules out mass in the opposite quadrant at that rank. Ranks contributing positively are an initial segment. Summing is therefore taking the maximum over rank prefixes of the sums without positive parts. Add the first row and column terms from telescoping.

Given the even matrices each choice of one term per matrix yields a sum of $m$ independent priced maxima with constants, because the prices now separate. For this upper bound it suffices to have $m\gamma>1$. Indeed (TB4) gives an integrable bound $C_m(1+A_T|z|)^{-m\gamma}$ for the product of the characteristic functions on a fixed band. Integrate against the Fourier transform of the majorant in (TB6). Thus there is no dependence of the required number of cuts on the radius in the shorter units. Average the sum of these bounds over all terms. The expected number of terms is bounded by the disjoint counts and independence. Subdivision gives the interval bound.

**Use of the probe, proved under the exit and frequency estimates.** For each listed pair of disjoint tubes of the bounded argument §14 upper estimate, one may ensure that every inter-cut full kernel equals the tube kernel on the indicated windows with arbitrarily high probability. Require in every block a geodesic on each side with endpoints at three quarters of the radius and staying within one eighth of the radius from its line. Switching between first and last contacts with these geodesics removes excursions, with no loss. By confinement at duration comparable with $T/m$ the total failure is at most $C m\exp(-c m^{\kappa\theta})$ for a fixed $\theta>0$, so increase $m$ after the list is fixed.

In the actual separated-layer tests require for each tube that conditional on its counted weights this equality has probability at least $1/2$ under independent extension. This condition depends only on the tube and fails with at most twice the preceding error. It survives every descendant change. On occupation of a pair in the inner halves, the actual terminal optima are their tube maxima with cut restrictions. Freeze everything except the first tube. The other value is fixed, and the first is constrained to a raw interval of length $A g$, where $A=A_T$ and
$$
 g=(D_{\rm top}(l_-)-D_{\rm top}(l_+))/A
$$
for the bracket of §13. All input and exit prices are fixed by the frozen layers, without subtracting a selected random normalization. On the added test the tube maximum equals the full maximum with cuts with probability at least half in the independent extension. Thus the ordinary mass with the finer witness is at most $C(g+A^{-1})$, using the preceding bound and summing over the finite list. The auxiliary extension has no role in the report. The conditional probability test alone is imposed on the tube. It uses layers separated from the cell, hence falls under the third frequency test in §11 of the bounded argument.

Whenever the actual top positions are in the bracket one has $A g\ge B_{\rm top}$ by order. At every principal level require $A g>P^{\delta_p}$, where $\delta_p$ is given by (TB1) for a fixed $\sigma$ less than the smallest principal time exponent. This is observable and costs only a power in probability, independent of the fine band. The witness projection and bounded differences in residue classes of [the release, §10.4](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec10.tex#L235-L248) now give $a\le C_a g$ on all but a prescribed small fraction of levels, outside probability $O(P^{-\eta_1})$. In detail, the finer witness event is positivity of conditional probability given the report $l$ levels later. Its actual indicator dominates that of the tested ordinary array almost surely. Each residue class sum of these finer indicators differs from the sum of their conditional means given the parent by a bounded-difference martingale with deviation $o(J)$ in probability and exponential tails at every fixed multiple of $J$. Thus the conditional means exceed $1/2$ at most levels, and the product of such a mean with $a$ is the mass just bounded.

## 6. The suffix at fixed resolution

**Lemma, proved under the prefix, layer and reward estimates and §4.** Keep the suffix geometry of the bounded argument §14. With the visible prefix fixed on its requirements, impose requirements of probability at least $c'>0$ on the rewards and odd connections. For each such draw there is a scalar $x$ in units of $A$ and a restriction of the law of the even connections which assigns each interval of raw length $4R_0$ in $[-10BA,10BA]$ mass at least $c/A$ for the raw scalar $Ax$. On this restriction the two arms choose different routes exactly for
$$
 c_F-m^*<x\le c_G-m^*,\qquad |c_Y|\le7B,\qquad c_G-c_F\ge g .
 \tag{TB7}
$$
Use the notation of (PX5). The time, moving space and height units are $T,W_T,A=A_T$. The constant $B$ exceeds $100$ times the bounds for the exterior prices and prefix estimates. The contrast $m^*$ of reference heights at the last two prefix outlets has modulus at most $2B$. The relative height lists $r_p$ there are visible and independent of the filling and option. Here $c_Y$ uses only visible data fixed before the even draws. The prefix contrast $m^*$ may vary with the hidden filling and option. The constants and restrictions are uniform in those choices. Conditional exterior failures can be made as small as prescribed.

**Construction, proved.** Write $K=100B$ and fix $m$ sufficiently large for (TB6) in windows of radius two in local units. Take $n$ a sufficiently large multiple of $m$, independent of $T$. Place $2n+2$ paired rewards with $2n+1$ intervening connections, moving linearly from the two centers $\pm z_0$ to $\pm(L_*+1)$ as in §14. The connections have lengths $H$ differing by at most one, comparable to $T/n$. Use $A_0$ for their shortest height scale. Use disjoint tubes on the two sides with fixed radius less than $\min(z_0/8,1/32)$ and windows of radius $2\alpha$ in full width units. The center shift per link in local widths is $O(n^{-\kappa})$. Choose $\alpha$ sufficiently small after $n$. Choose the reward gain $F_0>10^5nK$ and the short reward duration last so the rewards occupy less than a quarter of the suffix. Impose the reward tests of §14 with total mismatch at most one.

On each connection require the following tests.

1. Every segment has normalized score at most $1-|\Delta X|+n^{-3}|X_{\rm start}|$. Opposite crossings and excursions outside the corresponding tube between same-side windows cost at least $100K$ in normalized units.
2. The same-side kernels agree with their tube restrictions, with oscillation at most $n^{-3} A$ in raw units on either rectangle. On odd connections they are additive.

For the first test use (LC11) at relative length $O(1/n)$, with a logarithmic power multiplier and $\log(2+y)\le C\log n+n^{-3}y$ for $y\ge0$. The growing diameter coefficient absorbs all fixed penalties. For the second use confinement in units $W_H$, then the spatial modulus and (7.12), taking $\alpha$ small. Thus each failure is at most $n^{-40}$ after increasing $n$ and decreasing $\alpha$. Require each conditional failure given the fixed exterior to be below $n^{-16}$, at total exterior cost $O(n^{-23})$. In addition we may compute both tube kernels by independent full extensions, one per side, with failure at most $n^{-16}$ by the same confinement. Actual and extended tests may be dependent. The bounds allow their union. Different connection intervals remain independent.

**Odd connections, proved.** Require a fixed entry on each side to have absolute value at most $C_0 A_0$ and their difference at most $A_0/(100m)$, in raw units. This costs a fixed positive probability. Use the entries nearest the nominal centers. Indeed the extended entries are independent. Translate the left start to the right start and compare the two endpoint displacements in the same array. They differ by $O(W_T/n+1)=o(W_H)$ uniformly for sufficiently large $T$ depending on $n$, with the ratio tending to zero as $n$ increases, so the spatial estimate gives a coupling with mean error $o(A_0)$. With two independent copies of the first entry, restrict to $[-C_0 A_0/2,C_0 A_0/2]$ of probability at least half and bin in lengths $A_0/(300m)$. Cauchy–Schwarz gives a fixed lower bound for agreeing bins. Couple the second copy to the opposite law, subtract the coupling error probability by Markov and the test failures. This proves the requirement for $n$ large enough. Take $C_0$ also large enough for the individual bounds on even variables below.

**The scalar, proved.** Write $a_{j,L},a_{j,R}$ for the chosen odd entries, in raw units. Subtract these from their respective matrices. Replace every even matrix by zero and compute the normalized route values $D_{L,Y},D_{R,Y}$ with entrance lists $r_p$ and exterior top prices as in §14, excluding the reference heights. Each differs from its side's sum of reward maxima by at most $2B+B_0+(n+1)n^{-3}$. Set $c_Y=D_{R,Y}-D_{L,Y}$. This gives the stated size bound. Testing the optimal $G$ choice on the left for $F$, and the optimal $F$ choice on the right for $G$, bounds $c_G-c_F$ below by the minimum difference of the two top prices on the left minus the maximum on the right. By planarity this is at least $g$. The pins cancel.

An odd additive matrix separates the optimizations before and after it by assigning one price to each adjoining cut. Concretely, maximizing $u(i)+a(i)+b(j)+v(j)$ gives $\max_i(u(i)+a(i))+\max_j(b(j)+v(j))$ over a rectangle. All pairs communicate inside the tube by rounded interpolation for fixed $n$ and large $T$. Thus each even matrix contributes independently of all others and of both terminal prices. Its contribution $Y_{j,\iota}$ is the raw maximum on that side with the two price lists furnished by adjacent rewards and odd matrix parts, less the sum of their maximal prices. The lists are nonempty by the free reward maxima. Consequently the scalar for the route comparison is
$$
 Ax=\sum_{j=1}^{n+1}(a_{j,L}-a_{j,R})
       +\sum_{j=1}^{n}(Y_{j,L}-Y_{j,R}).
$$
Use independent full extensions for the two even scores, retaining the tests of equality. Their means differ by $o(A_0)$ uniformly in the price lists, since each priced score lies between the minimum and maximum entries and those entries are within $o(A_0)$ in mean of corresponding fixed entries by the spatial estimate. Require the absolute scores at most $C_0 A_0$ on each even pair. The upper tail cost can be made small enough for (TB6) by choosing $C_0$ large depending on $m$. The other test failures meet the same tolerance for $n$ large. This application of (TB6) discards the failure of one pair at a time, using independence and the upper bound on the other pairs. No subtraction of a fixed probability from an interval probability of order $1/A_0$ is valid.

**Prescribing the sum, proved.** Form $q=n/m$ consecutive groups, with $m$ even differences per group and the odd differences just preceding them. Include the final odd difference in the last group. The mean of each group before the even tests has modulus below $A_0/4$ by the odd constraints and the bound on even mean differences. For a target $|u|\le10B A$ one has $|u|/q\le A_0/4$ by $A/A_0\le C\sqrt n$ with $m$ fixed. On every group except the last require the cumulative sum through group $j$ within $A_0/4$ of $ju/q$. This has probability at least a fixed positive constant by packing disjoint intervals of radius $R_0$ in that range and applying (TB6) to the next group conditional on earlier ones. On the last group hit within $R_0$ of $u$ at cost at least $c_m/A_0$. The required centers throughout are within $3A_0$ of the individual means. All partial sums through individual links have modulus at most $11B A$ since $C_0(m+1) A_0=o(A)$ as $n$ increases. Require this last bound as part of the restriction independently of the target. For every interval stated in the lemma take $u$ its midpoint. Projecting away the independent extensions leaves a submeasure of the actual even law, common to every target and hidden choice.

**Why the routes suffice, proved.** Each same-side matrix now has modulus at most $C_0 A_0/A+n^{-3}<1$ in normalized units. With this change, the reward omission argument of §14 still applies. A competitor using all left rewards has score at least $P_\Sigma^*+Q-B-B_0-2n-3>1$ where $Q$ is the sum of left reward maxima. For a path meeting the box, (PX3), (PX5) and the segment tests give at most $P_\Sigma^*+\sum_{\rm used} f+B+2B_0+4n+4$ as in §14. Indeed $(4n+3)n^{-3}\le\min(b/4,1/(D+1))$ absorbs previous displacement errors. Omitting any reward loses $F_0-1$. A path missing the box scores at most one.

For the remaining paths compare with the all-left route. Replace each same-side matrix entry by its chosen odd entry or even priced contribution, with total possible error $(2n+1)n^{-3}$ per path. The even score lies in the range of its entries. A path with $j\ge1$ switches or same-side excursions outside the tube gains at most $22B(j+1)$ from right-side runs by the partial sum constraint, one from reward mismatch and $6B+2B_0$ at the ends, plus the two oscillation errors. It loses at least $(100K-1)j$ at the exceptional connections. Thus every winner follows a single side. Its raw contrast divided by $A$ is $x+m^*-c_Y$. At equality the later cut favors the right outlet by the rightmost rule, giving (TB7).

## 7. Reports, ties and a power estimate

**Choice rule, proved.** At every ordinary two-parent maximum choose the larger station at equality. At the modified layer use the same convention for both children with shared parent list. The ordinary predecessors chosen at a layer are nondecreasing in the output station by the step constraint. The modified layer also has this property, since its two exceptional children have the same ordered list and use the same tie rule. For ordinary layers the selected path to a fixed terminal is rightmost among all optimizers at every earlier cut. Indeed it takes the largest optimal immediate predecessor and one iterates by monotonicity, or splices at a meeting. The same conclusion at the modified layer follows by comparing the common optimal parent for the exceptional pair. In a rectangle with kernel $a(i)+b(j)$ the largest maximizing input station is independent of the output. This replaces uniqueness both for the three prefix rectangles and for the meeting test on $I_{\rm in}$. The lower cut maximizers there are the same for the two paths by additivity and the tie rule, since both selected inputs lie in the indicated window and every cross connection in the box is available. The two upper cut positions are separated, giving the required first meeting. In §11 use rightmost finite paths for the tangent test in either orientation. Between two meetings the paths agree by consistency. A half-turn turns rightmost into leftmost, so for a reversed comparison take the leftmost path in the rotated array, equivalently the reflection of the rightmost comparison at the reflected slope. Its localization follows by the same estimate on the reflected compact set.

For the ordinary bracket one always has the closed inequalities from cross trials. Strict positivity of its length on the reports used here follows from (TB1). The rightmost choice handles ties of whole paths within one side of (TB7) by using the common maximizing input and then the same rightmost continuation. A single side forces a common ancestor above the cell and excludes a source success there. The selection from two sides uses the half-open interval exactly. The proof applies to lattice and nonlattice weights, including a dense countable subgroup. For finite atomic support, domination of a nonzero multiple of Lebesgue measure on every Borel subset of a nondegenerate interval is impossible, since a finite sum of maxima of finitely many scores with fixed prices is supported on a finite set. This observation concerns the finite scalar only. No bound below the fixed resolution is needed.

**Marked integration, proved.** In (R1) and (R2) use two fresh Lebesgue variables $u,w$ at each candidate source, integrating with weight
$$
 K_F(u,w)=F(\min(u,w))-F(u)F(w),\qquad (u,w)\in[0,1]^2
$$
where here $F$ inside the formula denotes the weight distribution function. Do not use $F(\omega)$ as a uniform variable when there are atoms. All mark integrals are inside the hidden box at that descendant. The entries at the two marked sites are replaced by $u,w$ exactly as in (TR4). The ordinary reference array still contains their original weights. Projection identities follow by Fubini and the half-open cell partition. The translation identity uses $K_F$ because the covariance of the two nested threshold indicators equals this expression away from the countably many atom levels. At fixed remaining coordinates, ties between marked choices and different origins lie on finitely many lines of zero area. Ties between paths from one origin do not change the height derivatives. Thus the integral calculation needs no density.

**Comparison of the two measures, proved under the stated prefix inputs.** At a principal pass, restrict the scalar submeasure of §6 separately on each complete half-open cell of length $h=4R_0/A$ in $[-10B,10B]$ by constant thinning to mass $c_0 h$ with $c_0>0$ fixed. Use the corresponding scalar restriction in the full law, which depends on the visible data and never on a hidden choice. For every interval (TB7) the mass differs from $c_0 s$ by at most $2 c_0 h$, where $s=c_G-c_F\ge g$. This follows by counting complete and boundary cells. Indeed the intervals lie in $[-9B,9B]$. Since $A g>P^{\delta_p}$ the relative error is at most $\epsilon_P=8R_0 P^{-\delta_p}$. The analogous estimate holds on the fine band with its own positive gap exponent.

Use the notation $a,b$ of (R1), $a',b'$ for the descendant densities and $M_{\mathfrak h}$ for the refinement reference measure. Write $A_*,B_*$ for the ordinary and marked masses of the common visible prefix event and the corresponding reference meeting or success in the parent, integrated before the suffix as in the last paragraph of §13. Thus $A_*\ge p_*>0$ and these masses agree for the two passing reports. For a fixed descendant and fixed visible prefix let $a_0,b_0$ be the analogous integrals over the hidden filling, restricted to that descendant. On the successful first suffix draws integration of the absolute difference against the thinned law is at least
$$
 c_0 s\bigl(|b_0-d_0 a_0|-\epsilon_P(b_0+d_0a_0)\bigr)_+
 \ge c_0 g\bigl((1-\epsilon_P)|b_0-d_0a_0|-2\epsilon_P d_0a_0\bigr)_+
$$
for each $d_0\ge0$, by moving the absolute value outside the integral. The bound only uses lengths for different options. Translate the two parent cells to agree and impose the same visible prefix tests for both exteriors. Integrate the first suffix draws, sum descendants and recombine by (R2). The positive part of a convex function is convex, so with $q=B_*/A_*$,
$$
 a\ge c_*g,\qquad
 g^{-1}\int |b'-d_0a'|\,dM_{\mathfrak h}
 \ge c_*|q-d_0|-C\epsilon_P d_0.
 \tag{TB8}
$$
The first bound uses the ordinary event alone and also holds on a fine pass. The constants $c_*>0,C<\infty$ are independent of the fine band on principal passes. The estimate avoids multiplying $\epsilon_P$ by the number of marked sources.

**Fine retention, proved.** At a fine level require both actual top arms in the bracket and the passing tests, now including $Ag>P^{\delta_f}$ from (TB1) for $\sigma<\zeta$. For one source and all other variables fixed, success places $u-w$ plus a fixed continuation difference in a raw interval of length $Ag$ because the common parent cancels. Integration over $u$ costs at most $Ag$ and $K_F\le1$. Thus the restricted marked density is at most $C T^2 A g\le C T^2 A a$. Sum over the fine levels and project to the last principal level. Retain only samples with at least one such level. This gives a retained measure bounded there by $L=P^{6\zeta}$ times the ordinary law since $T\le P^{9\zeta/5}$ and $A\le C T$. The discarded mass is $O(P^{-c_f})$ with $c_f>0$ by frequency, (TB1) and the age tails. The event need not be measurable at the level used for the bound.

**Rate, proved.** The exponent $c_f$ may be much smaller than $6\zeta$. Use a moment $p$ slightly above one. Let $M_i^j$ be the retained density ratios for two independent ordinary experiments, $D_i=M_i^1-M_i^2$ and $e_i^j$ the densities of the absolutely continuous parts of the discarded projections. The ratios are martingales in $[0,L]$ and $\mathbb E e_i^j\le CP^{-c_f}$. Conditional on a joint pass, put $Y=D_{i+l}-D_i$ and $m=\mathbb E_i|Y|$. Replace the full marked densities in (TB8) by the retained ones with $d_0=M_i^j$. This costs $a e_i^j/g\le C_a e_i^j$ almost surely including singular mass at finer observations. Each conditional absolute increment is at most $m$ by independence and centering. Adding gives
$$
 c_* |D_i|\le 2C_a m+C\sum_j(e_i^j+\epsilon_P M_i^j).
$$
For $1<p\le2$, integration of the second derivative of $|x|^p$ and conditional Cauchy–Schwarz give
$$
 \mathbb E_i|D_i+Y|^p-|D_i|^p\ge
 \frac{(p-1)m^2}{2(|D_i|+m)^{2-p}}
$$
with value zero if both vanish. Indeed bound the second derivative from below along the segment by $p(p-1)(|D_i|+|Y|)^{p-2}$ and use concavity of the power $2-p$. If $m\ge c_* |D_i|/(4C_a)$, then the gain is at least $c_1(p-1)|D_i|^p$ for some $0<c_1\le1$ independent of $p$. Otherwise the error term in the preceding inequality controls $|D_i|$, so this same gain holds at cost $C L^{p-1}\sum_j(e_i^j+\epsilon_P M_i^j)$.

Advance $l$ levels at each joint pass and one otherwise, discounting by $1+c_1(p-1)$ per pass. Jensen suffices at other indices. At least $J/(2l)$ gains occur outside probability $CP^{-\eta_1}$, with $J\ge c_J\log P$. Let $Q=1+\nu_1(1)+\nu_2(1)$ for the two full truncated marked masses. By the source count $Q\le C_a P^a$ for every $a>0$. Jensen or Hölder gives $\mathbb E|D_J|^p\le L^{p-1}Q$. The terminal exceptional event costs $C L^p P^{-\eta_1}$. Therefore
$$
 \mathbb E|D_0|^p\le C\left[
 L^pP^{-\eta_1}
 + L^{p-1} Q P^{-c_2(p-1)}
 + JL^{p-1}(P^{-c_f}+P^{-\delta_p}Q)
 \right],\qquad c_2=c_J c_1/(4l).
$$
Choose $\zeta$ within the grid restrictions with $12\zeta<\min(\eta_1,c_2)$. Then choose $p>1$ so $6\zeta(p-1)<\min(c_f,\delta_p)/4$. Finally use $a<\min(c_2(p-1),\delta_p)/4$. All three terms save a power. Independence and Jensen at the initial reports give (MA5)'s total variation conclusion with a power rate after restoring the discarded masses. In detail, if $\Delta$ denotes the sum of the two discarded masses, then for every test $f$ of the first initial report with $|f|\le1$,
$$
 |\nu_1(f)-\nu_2(1)\mathbb E f|\le
 \Delta+|\mathbb E[f(M^1_0-M^2_0)]|
 \le \Delta+(\mathbb E|D_0|^p)^{1/p}.
$$
Take $f=1$ and restore the age tails. The oscillation of $q_k$ over $[P,P^2]$ is $O(P^{-r})$ for some $r>0$. Summing these oscillations at scales $P,P^2,P^4,\ldots$ gives $|q_k-q|\le C k^{-r}$. This also bounds the total masses uniformly, as required by (R3). With (TR5), (TR7), insertion and (TB3), the increment converges to $D(d)=d^2+2q>d^2$.

**Scope, conditional.** This is a replacement for the distribution-dependent part of the terminal argument, including the lift. For the original distribution assumption the short log-concave secant estimate remains available. The count in §2 alone gives the shifted bound whenever the layer estimates hold. Establishing those estimates without the distribution assumption and proving their uniformity in the intended slope set are separate from this reduction.

# Small intervals from one winning arrival

Let the weight law have an absolutely continuous part of mass greater than $1/2$, with density $f$ for this part and survival function $S$ for the entire law. Assume an exponential moment of the absolute weight. Choose rightmost paths throughout. The constants below may depend on the law and on fixed compact sets of slopes and windows. Let $X$ be the maximum over a slab of duration $T$, with arbitrary deterministic starting and ending prices on windows of size $O(W_T)$. Price lists may exclude sites and both have maximum zero. Center the passage values at the supporting plane. We assume the width and path estimates, positive scores, separation of disjoint geodesics and the conclusions (TB4) and (TB5) in the argument for bounded laws. We also use its local comparison on unchanged intervals. The changes for signed weights are given below.

**Proposition, proved under these assumptions.** There exists an event $G_T$, defined by the weights alone, of probability at least $1-Ce^{-cT}$, such that for all price lists the subprobability $\mathbb P(X\in dx,G_T)$ has a density bounded by $C$. Its Fourier transform $\phi_T$ satisfies
$$
 |\phi_T(t)|\leq C(1+A_T|t|)^{-\gamma}\quad(|t|\leq c_0),
 \qquad |\phi_T(t)|\leq C T^{-\gamma}\quad(|t|>c_0)
 \tag{AC1}
$$
for some $\gamma>0$. In sums of a sufficiently large fixed number of independent such variables the resulting upper and lower bounds hold for arbitrarily short intervals. In particular the count of possible sources and the estimate on the minimum exterior interval are unnecessary for this class of laws.

## One winning vertex per layer

**Proved.** Let $N$ be a null Borel set carrying the singular part. Take $M$ large so a weight lies outside
$$
 E=\{y\notin N: |y|\leq M,\quad f(y)\leq M,\quad S(y)\geq M^{-1}\}
$$
with probability $p<1/2$. Take $\epsilon>0$ sufficiently small that $2\exp(H(\epsilon))p^{1-\epsilon}<1$ with $H(x)=-x\log x-(1-x)\log(1-x)$. With probability at least $1-Ce^{-cT}$ every path from the starting window has at least $\epsilon T$ arrivals in $E$. Use the union bound over $O(T)2^T$ paths and at most $\exp(TH(\epsilon))$ choices of the good positions on an exceptional path. Take this event as $G_T$.

At a deterministic layer in the slab and one of its sites $z$ freeze every weight except $Y_z$. Write $X=\max(a+Y_z,b)$ with $a,b$ fixed and use only sites admitting a path. The conditional probability of a strict win for $z$ is $S(b-a)$. On that event, if also $Y_z\in E$, its density in $X$ is at most $M^2 S(b-a)$ and supported on $a+[-M,M]$. Indeed if $b-a$ is so large that $S(b-a)<1/M$, there are no such contributions. The argument allows $b=-\infty$. A winning arrival in $E$ almost surely wins strictly against paths avoiding it, by absolute continuity there. Integrate and sum over sites. The probabilities of strict wins sum to at most one, even though the conditioning differs at different sites. Thus for a measurable set $D$,
$$
 \mathbb P(X\in D,\ \text{winning arrival in }E)
 \leq M^2\sup_{a\in\mathbb R}|D\cap[a-M,a+M]|.
 \tag{AC2}
$$
Average this inequality over the $T$ choices of layer. On $G_T$ the fraction with a winning arrival in $E$ is at least $\epsilon$. This proves the density bound. For $|t|\geq c_0$ and any real $y$, the set $D=\{x:\operatorname{dist}(t(x-y),2\pi\mathbb Z)<\delta\}$ has intersection length at most $C(M+c_0^{-1})\delta$ with each such interval. Thus (AC2) is uniformly small when $\delta>0$ is small enough.

## Oscillatory integrals at large frequencies

**Proved under the local comparison.** In (TB5) take $h=1$, $R=T$, $m=\lfloor T^\zeta\rfloor$ for sufficiently small $\zeta>0$. Select one independent uniform layer from each of $m$ groups of equal length separated by gaps $\lceil T^{1-\eta}\rceil$ and leave such a gap at either end. Here $\eta$ is sufficiently small for the local comparison and $0<\zeta<\eta$. Take the largest possible group length. The unused proportion tends to zero. Redraw each of the chosen layers independently. For $J\subseteq\{1,\ldots,m\}$ let $X_J$ use the new layers in $J$ only, and put $\Delta_j=X_{\{j\}}-X_\varnothing$. A fixed array has the original law independently of the chosen indices. For each fixed $J,j\notin J$,
$$
 \mathbb P(X_{J\cup\{j\}}-X_J\ne\Delta_j)\leq C T^{-c_1}.
$$
Moreover, when $J$ omits only $j$, the winning arrival of $X_{\{j\}}$ on this layer is the same as for $X_{\{1,\ldots,m\}}$ except on this error. Indeed each changed layer costs $O(\log T)$ on all possible sites outside negligible probability by exponential moments. Choose $\zeta$ so $m\log T=o(A_T T^{-d})$ for the tolerance exponent $d=\kappa/4$ in the local comparison. On each adjacent unchanged gap the two paths for $X_{J\cup\{j\}}$ and $X_\varnothing$ meet with the stated error by that comparison in the original array. Swap the middle parts, giving candidates for $X_{\{j\}}$ and $X_J$. The reverse inequality follows from the other two paths in exactly these gaps. Equality makes both candidates winners. In the forward exchange the singleton rightmost winner lies at least as far right as the full winner at the selected layer. The reverse exchange gives the opposite order, so their arrival sites are equal.

Let $X_{\rm all}$ be the full redraw. With error $Ce^{-cm}+Ce^{-cT}$ at least $\epsilon m/4$ of its chosen arrivals are in $E$. Indeed, conditional on its entire array, including the whole maximizing path, the selected indices are still independent uniforms in their groups. On $G_T$ their conditional expected good count is at least $\epsilon m/2$ since the unused length is $o(T)$. Use exponential Markov. By the last paragraph at least $\epsilon m/4$ of the single redraws then have good winning arrivals too, up to $O(mT^{-c_1})$ error.

On the other hand condition on all old weights and the chosen layers. The single redraws are independent, however many of their competing paths use common vertices. Apply (AC2) on the new layer with $y=X_\varnothing$ to each. For $|t|\geq c_0$ take $\delta$ so the probability of phase within $\delta$ of zero modulo $2\pi$ together with a good winning arrival is at most $\epsilon/16$. Exponential Markov shows that fewer than $\epsilon m/8$ redraws have this property outside error $Ce^{-cm}$. Hence on at least $\epsilon m/8$ indices the cosine factor $|\cos(t\Delta_j/2)|$ is bounded by $\cos(\delta/2)<1$.

For an independent fair subset of the selected layers the maximum still has the original law. Telescope the equalities for its partial subsets, at total cost $O(mT^{-c_1})$ after averaging. Conditional expectation over the subset bounds the modulus by
$$
 \mathbb E\prod_{j=1}^m|\cos(t\Delta_j/2)|+C mT^{-c_1}.
$$
Choosing $\zeta<c_1/2$ proves the second bound in (AC1), since restriction to $G_T$ changes the transform by at most $Ce^{-cT}$. The first follows immediately from (TB4). In applying (TB4) with signed unbounded weights only the transfer on short redrawn slabs requires a change. If $h\leq C(1+R^q)^p$, then $T<(R+1)h$ is polynomial in $R$. Each weight on the relevant polynomial set has modulus $O(\log R)$ outside probability $O(R^{-K})$ for every fixed $K$ after adjusting constants. Keeping the old path therefore costs at most $C h\log R$, permitted by $q(p+2)+\zeta<\kappa/8$. The same modification applies to the reverse transfer.

## Densities of sums

**Proved under (AC1).** Normalize each restriction to $G_T$ to a probability. The change in each first or third moment is exponentially small up to powers of $T$ by the fourth moment bound and Hölder. For $m$ independent variables of either sign and comparable lengths take $A$ at one such length. The Fourier proof of (TB6) up to $c_0$ gives integrated error at most $C/(mA)$ from the matching normal for the centered sum. Beyond $c_0$ retain two factors in $L^2$, bounded by (AC2) and Plancherel. The remaining factors cost $(CT^{-\gamma})^{m-2}=o(A^{-1})$ for fixed large $m$. Thus Fourier inversion gives a density at most $C_m/A$ everywhere and at least $c_m/A$ within $3A$ of the mean for large $m$, since the normal there is bounded below by $c/(\sqrt m A)$. The product of the original masses tends to one. As in (TB6) the lower estimate persists under any sufficiently probable additional test on each independent pair. The probability of one failed test times the upper density bound from all other pairs bounds the lost density.

For the ordinary upper comparison with cuts require $G_T$ at the duration of each independent extended odd block, along with equality of the tube and unrestricted block kernels. Unconditionally the new failure is exponentially small. Require the joint conditional probability of these extension tests given the tube to exceed $1/2$, using Markov for the complement. On this observable test the tube law is bounded by twice the law with the independent extensions passing. Conditional on the even matrices, sum over their additive terms as in the proof of the ordinary upper estimate. The odd blocks are independent under the product restrictions to $G_T$ before imposing agreement. The upper bound on sums now gives $C g$ for every interval of normalized length $g$.

For the lower estimate on the two choices use the same independent extensions and the lower density estimate on the even blocks, grouping differences as in the prescription of the sum. Partition the target range into disjoint subintervals of raw length at most $A_0/4$. Steer the previous groups to the midpoint of one such subinterval. The translated subinterval then lies within $3A_0$ of the mean of the last group. Use its density lower bound on every Borel subset of this subinterval. Summing over the partition proves domination in (PX1), since the actual restriction, including the partial sum bound, is independent of the target. There is no rounding error even for an arbitrarily thin exterior interval. When the two selected top stations $l_F<l_G$ are distinct, the raw difference is strictly above $\Delta(l_G)$. Otherwise using $l_G$ for the first terminal would tie its selected choice, contradicting the rightmost rule. Thus the bracket has positive length. Equality with the other boundary is harmless. The choices at equality at a terminal are made by the rightmost rule, as in the general comparison. The scalar submeasure has a density and therefore assigns zero mass to the boundary for each fixed filling. For the strict variance estimate (EX1), use the first arrival in $E$ on the first arm. A path of $m$ arrivals missing $E$ costs at most $(2p)^m$ after the path count, so take $m$ a sufficiently large multiple of $\log k$. For an arrival in $E$ at position $j$ the cost after summing over prefixes is at most $2^j p^{j-1}M|I|$ since the two selected arms are disjoint. The geometric sum converges. This proves strict excess with the same choice of exponents.


## A finite test allowing more singular mass

**Proved.** Let $\rho$ be the total mass of the singular part. Mark sites independently with probability $p$, and let $\chi_L(p)$ be the expected number of different stations reachable in $L$ steps from one given start with all counted arrivals marked. The arguments above work if for some positive integer $L$ one has $\chi_L(\rho)<1$. Indeed $\chi_L$ is a polynomial, so with $M$ sufficiently large the probability $p$ of falling outside $E$ still satisfies $\chi_L(p)<1$. Mark these bad arrivals.

In $n=\lfloor T/L\rfloor$ independent successive blocks a path with fewer than $\epsilon T$ good arrivals needs at most $\epsilon T$ unrestricted blocks. For each list of $j$ unrestricted blocks the expected number of reachable endpoints is bounded by $\chi_L(p)^{n-j}(L+1)^j$ per initial site by conditioning on successive blocks and summing over reachable sites. Sum over the $\binom nj$ lists for each $j\leq\epsilon T$. For $\epsilon$ small the total is exponentially small by the entropy bound, including the polynomial number of starts.

For (EX1) take the union over sites at depth $j$ with a parent reachable in $j-1$ bad steps. The expected number of these sites is at most $2(L+1)\chi_L(p)^{\lfloor(j-1)/L\rfloor}$. The event of such reachability uses no weight at the new site. At a possible first good site the constraint over the disjoint arms therefore costs at most $M|I|$ times the probability of reachability by the same conditioning as before. The sum converges, and the probability of missing all good arrivals in $m$ steps is exponentially small. For $L=2$ the two extreme stations have probabilities $p^2$ each and the middle one has probability $p(2p-p^2)$. Thus $\chi_2(p)=4p^2-p^3$, covering also $\rho=1/2$.

## An alternative when the continuous part exceeds the mean shape

**Proved under the scale estimates.** Write $f_{\rm sh}$ for the shape in this paragraph. The argument also works on any compact set of directions for which some $a>\sup_v f_{\rm sh}(v)$ has $\mathbb P_{\rm ac}(Y>a)>0$, regardless of the total singular mass. Here $\mathbb P_{\rm ac}$ denotes the absolutely continuous part with its original mass. Choose the set $E$ as above, intersected with $(a,\infty)$, with positive mass.

Take $\delta=(a-\sup_v f_{\rm sh}(v))/4$. At every pair of duration $T$ with velocity in a sufficiently small fixed neighborhood of this set the raw maximum is at most $(a-2\delta)T$ outside probability $Ce^{-c\sqrt T}$ by the upper mean bound and (SA5). For a prescribed path $\pi$ let $H_\pi$ be its selection as the rightmost maximizing path. This event increases in its arrivals. By opposite monotonicities the probability of $H_\pi$ together with $\sum_{z\in\pi}(-L-Y_z)_+>\delta T$ is at most $e^{-cT}\mathbb P(H_\pi)$ for a large fixed $L>|a|+1$, by exponential Markov. Summing over $\pi$ shows that at least $\rho T$ of the winning arrivals are at most $a$ outside the stated exceptional probability, for $\rho=\delta/(a+L)$. Indeed if their number is $N_-$ the sum on this path is at least $aT-(a+L)N_- -\delta T$.

Choose $\theta>0$ with $(e^\theta-1)\mathbb P(Y\leq a)\leq(1-e^{-1})\mathbb P(Y\in E)$. For every upper interval $I$,
$$
 \mathbb E\big[\mathbf1_{\{Y\in I\}}\exp(\theta\mathbf1_{\{Y\leq a\}}-\mathbf1_{\{Y\in E\}})\big]\leq\mathbb P(Y\in I).
$$
Indeed an upper interval meeting $(-\infty,a]$ contains $E$. For the other intervals the exponential is at most one. Integrating successively in each arrival of $\pi$, with $H_\pi$ having such sections, bounds $\mathbb E[\mathbf1_{H_\pi}e^{\theta N_- -N_E}]$ by $\mathbb P(H_\pi)$, where $N_E$ counts arrivals of $\pi$ in $E$. Summation and Markov imply $N_E\geq\theta\rho T/2$ for the winner outside probability $Ce^{-c\sqrt T}$. Apply this simultaneously for all polynomially many endpoint pairs. The event so obtained suffices as $G_T$ since all the priced winners are rightmost between their own endpoints. This proves (AC1) with the same form of constants, replacing the exponentially small error of $G_T$ by $Ce^{-c\sqrt T}$.

For (EX1), apply the bound just proved to prefixes of length $m=\lceil(\log P)^B\rceil$ after each possible marked site. Choose $B>\max(2,3/\kappa)$. The proof of (JN1) applies at this length since $A_m\geq1$ absorbs the $O(\log P)$ error into the logarithmic multiplier there. Hence the selected endpoint speed differs from $v$ by $O(m^{-\kappa}\log^2P)=o(1)$. Each selected prefix after the modified transition is an ordinary rightmost maximizer. The probability cost $Ce^{-c\sqrt m}$ exceeds no prescribed negative power for large $P$, even after all polynomial unions. A first good site on this prefix is in the fresh box. For each possible such site integration in its weight costs $M|I|$ on the disjoint-arm event as before. There are only $O(m^2)$ sites. This logarithmic power loss is absorbed in $P^{6\zeta}$ since $27\zeta/5<6\zeta$. No other use of a density has changed.

# Tightness from one Brownian row and a one-point bound

Let $L_{l,k}(i,j)$ maximize the arrival sum of independent identically distributed finite real weights on paths from $[i,l]$ to $[j,k]$ with station steps zero and one. Fix $0<v<1$, $\alpha,\beta>0$ and $d,b\in\mathbb R$. Use times $l/N$, positions $(i-vl)/W_N$ and centered scores
$$
 W_N=\beta N^{2/3},\qquad S_N=\alpha N^{1/3},\qquad
 K_N=\frac{L_{l,k}(i,j)-d(j-i)-b(k-l)}{S_N}.
$$
Use zero on infeasible pairs and nonpositive time gaps in the multilinear interpolation of the four lattice indices. Use $-\infty$ for them in a maximum. Sites specified in scaled units are rounded to the nearest station on the indicated cut. In $K_N(s,x,t,y)$ the entries are start time, start position, end time and end position. Constants $c,C>0$ may change between displays. They depend on the fixed law, the units, the centering and the constants of (FT1) when assumed. A subscript records additional dependence.

**Theorem 1, proved.** Suppose the following two conditions hold.

1. For every fixed $y\in\mathbb R$ and $z\ge1$,
$$
 \limsup_{N\to\infty}
 \mathbb P\left(\left|K_N(0,0,1,y)+y^2\right|>z\right)
 \le C e^{-cz}
 \tag{FT1}
$$
with the same $C,c>0$.
2. On the unit slab there is an input $B_N$, independent of the slab, with output $Y_N(y)=\max_x(B_N(x)+K_N(0,x,1,y))$. After pinning each at zero, both converge marginally on compact sets in the uniform topology to two-sided Brownian motion of variance rate two.

Then $u^5\mathbb P(\omega>u)\to0$. Tightness on compact subsets of $s<t$ in the uniform topology is equivalent to
$$
 u^5\mathbb P(\omega<-u)\longrightarrow0 .
 \tag{FT2}
$$
With this condition every subsequential limit is invariant under reversing space and time and interchanging the endpoints.

The first condition follows, after rescaling the threshold, from hypothesis 2 of [the identification theorem](04-limits.md) with its quadratic expansion and $\lambda\beta^2=2\alpha$. Its hypothesis 3 follows from the unit-slab input by changing units from $N$ to the actual integer duration and translating the slab. Conversely §1 below supplies its estimate (CL1) directly. Conditional on its identification proof, (FT1), condition 2 and (FT2) therefore suffice for the directed landscape limit in these units. Theorem 3 below recovers the quadratic shape expansion. Identification of the variance rate of a Busemann row requires separate lattice information. This removes the field tightness input. The only tail assumption left to impose separately is on the negative side. No convergence rate in either condition is used.

The positive-tail count and the lower links in §§1 and 3 specialize [the unified manuscript, lines 14410–14554](../../../unified/kpz-unified-short.tex#L14410-L14554). For the spatial estimate we use the second terminal of [the identification argument, (CL3)](04-limits.md). We make a Brownian input high at a single point outside the window. On an event of controlled probability a whole family of kernel increments is then bounded by increments of its output. This provides the modulus needed at a finite grid of times. The same order argument at a short cut keeps the two maximizing positions close to the outer endpoints.

## 1. Deterministic rounding and the two tails

**Moving endpoints, proved.** For deterministic lattice pairs with scaled duration tending to $h>0$ and scaled displacement tending to $a$, the upper limiting tail of
$$
 h^{-1/3}|K_N+a^2/h|
$$
is bounded by $C'e^{-c'z}$ at $z\ge1$, with absolute changes to the constants in (FT1). It suffices by translation and change of units to prove this for duration $N$ and scaled displacement $y_N\to y$. First prove the lower bound. Split into lengths $m=\lfloor N/2\rfloor$ and $N-m$. Vary the intermediate position in $[y_N/2-1/8,y_N/2+1/8]$ in $N$ units. For each length $r$ use the corrected lower-tail test of (FT1) at threshold $z$ in $r$ units. The set of rescaled displacements where its probability exceeds $2Ce^{-cz}$ has measure tending to zero on every fixed bounded interval by pointwise convergence of its indicator to zero. Each actual displacement represents a mesh cell of width $1/W_r$, with a change $o(1)$ in the parabolic correction for bounded positions. In particular using threshold $z+1$ at the mesh points, the bad cells occupy vanishing length. Only a vanishing fraction of intermediate stations is bad on either leg. Choose a deterministic station good for both. The two parabolic costs sum to at most $y^2+1+o(1)$ in $N$ units, by expanding the squares. Concatenation proves the lower estimate after adjusting constants.

For the upper estimate extend to duration $2N$ and fixed scaled endpoint $2^{1/3}y$ in $2N$ units. Its parabolic cost in $N$ units is $2y^2$, and the additional leg has limiting cost $y^2$. Subtract its lower bound from the upper bound of (FT1). This proves the claim. In particular estimates at fixed thresholds on compact sets of displacement and positive duration are uniform over the mesh for all sufficiently large sizes, by subsequence extraction.

**Upper weights, proved using only (FT1).** There are $J_N\asymp N^{5/3}$ sites in the middle third with scaled position in $[-1,1]$. For each site the best centered score through it, omitting its weight, exceeds $-A S_N$ in raw units with probability at least $1/2$, uniformly for all large $N$ with fixed $A$. Indeed apply the preceding bounds to both legs and use $\omega/S_N\to0$ at a single site. The omitted score is independent of that weight. Count successes also requiring $\omega>(z+A)S_N$. With $H=J_N\mathbb P(\omega>(z+A)S_N)$ the first moment is at least $H/2$ and the second at most $H+H^2$ by dropping both score tests. By Cauchy–Schwarz the full central score exceeds $z$ with probability at least $H/(4+4H)$. Thus $\limsup_N H\le C'e^{-cz}$ for large fixed $z$. Successive thresholds have ratio tending to one, so $\limsup_u u^5\mathbb P(\omega>u)\le C''(z+A)^5e^{-cz}$. Send $z$ to infinity.

**Paid endpoint, proved.** Tightness forces $\max|\omega|=o_{\mathbb P}(S_N)$ on $N\le k\le2N$, $|i-vk|\le W_N$. Indeed the arrival recursion recovers each weight by subtracting the larger of the two predecessor scores from the terminal score with fixed start zero. The centering costs $O(1)$ per step. Both predecessor distances tend uniformly to zero, so use equicontinuity in probability. Independence and the count of sites imply (FT2) by taking $N=\lfloor u^3\rfloor$. Conversely under (FT2) the maximum is $o_{\mathbb P}(S_N)$ over each compact space-time window by a union bound and the positive-tail conclusion. Thus reversal changes the field in law by a vanishing compact error, since arrival and departure differ by the endpoint weights. This proves the reversal assertion once tightness is proved.

## 2. Spatial increments on a fixed slab

**An upper estimate, proved.** On a slab of unit duration and for every pair of fixed spatial unit intervals, the upper limiting probability of a score exceeding $z$ somewhere between them is at most $C e^{-cz}$, uniformly in their locations. Extend the chosen maximizing pair one unit earlier and one unit later, to the centers of the two intervals. The two new legs are fresh and each costs at most a fixed constant with probability at least $3/4$ by §1. The enlarged pair has duration three and a nonnegative parabolic cost. This proves the assertion, increasing $C$ for bounded $z$. With one fixed terminal $y$ and starting interval $[j,j+1]$ the same argument, keeping the parabolic cost, bounds the upper limiting probability of a score above $z-c_0 j^2$ by $C_R e^{-c_R z}$ for $|y|\le R$ and a fixed small $c_0>0$. One can replace $c_0$ by $c_0/2$ and sum these bounds over every fixed finite list of integer $j$, paying only a constant since the saved half gives Gaussian decay in $j$.

**Spatial modulus, proved.** For fixed cuts separated by a duration in a compact subinterval of $(0,\infty)$, let $M_N(r)$ be the largest absolute change in $K_N$ on moving either one of its spatial endpoints by at most $r$ within $[-R,R]$, keeping the other fixed there. For $0<r<1/2$, $u>0$ and $z\ge1$,
$$
 \limsup_N\mathbb P(M_N(r)>u)
 \le C_R e^{-c_R z}+ C_R r^{-1}\exp(C_R z^2-c_R u^2/r) .
 \tag{FT3}
$$
The constants also depend on the compact interval of durations, the units and (FT1). We take $R\ge2$. By rescaling and reversal it suffices to treat terminal changes at duration one. Enlarge the window slightly to allow rounding.

Let $a$ be just left of the terminal interval, say $a=-R-1$. First force an optimizer to start to the right of all prescribed starts. Fix $M>R+4$. Set $H=z+C_R$. For some $\gamma>0$, outside an event of upper limiting probability $C_R e^{-c_R z}$, we have
$$
 K_N(x,a)\le H-\gamma x^2\quad(-M\le x\le R+1),\qquad
 K_N(R+2,a)\ge-H .
$$
Use the preceding estimate with the summation and §1 at one trial. Here we suppress the two time coordinates. For the independent input pinned at zero require
$$
 B_N(x)<1+\gamma x^2/2\quad(-M\le x\le R+1),\qquad
 B_N(R+2)>2H+3 .
$$
Its probability has lower limit at least $c_R e^{-C_R z^2}$, independent of fixed $M$. Indeed for Brownian motion the event on the negative half-line has positive probability. The parabola there dominates a line $1/2+c|x|$ for small $c>0$, and the exponential martingale bounds the probability of ever crossing that line strictly below one. On the positive half keep the path in $(-1/2,1/2)$ up to $R+1$ and use a Gaussian increment on the last unit. Use strict inequalities on the compact interval and convergence in law for the lattice event.

A maximizing start below $-M$ at $a$ would imply
$$
 Y_N(a-1)-Y_N(a)\ge K_N(-M,a-1)-K_N(-M,a)
$$
by intersecting paths, with consistent rounding. Its upper limiting probability tends to zero as $M\to\infty$ by the Brownian output and §1, since the deterministic term on the right is $2(M+a)-1$. Outside this exception the two events force a maximizing start strictly above $R$. The rightmost maximizing starts are nondecreasing in the terminal by path switching. Hence for every $x,y,y'$ in the window with $y<y'$,
$$
 K_N(x,y')-K_N(x,y)\le Y_N(y')-Y_N(y).
$$
Indeed use the optimizer at $y$ and switch with the path from $x$ to $y'$. For a lower bound force a start below $-R$ at $R+1$ by reflection of the choices, and use the optimizer at $y'$.

The event that the upper kernel increment exceeds $u$ and the kernel tests hold depends only on the slab. Multiply its probability by the probability of the input event. The result is bounded by the probability of the distant-start exception plus the probability that the output modulus exceeds $u$. The upper limit of the latter is at most $C_R r^{-1}\exp(-c_Ru^2/r)$ by Brownian reflection on overlapping intervals of length $2r$. Divide, take $N\to\infty$ first and then $M\to\infty$. The failure probability of the kernel tests is added after division. This proves (FT3).

~~~
     start cut                 terminal cut
   R+2   *  \                 * y'
             \             /
              \         /
                \    /
                   X
                /     \
       x  *  /           \    * y
                              * a
~~~

The two crossed paths give the upper increment bound. The high trial at $R+2$ forces the optimizer at $a$ to the right of $R$, and order keeps it there at $y$.

## 3. Lower bounds for short links

**Single link, proved under (FT1) and (FT2).** Uniformly over reachable links of duration $m\ge1$ and displacement bounded by $R W_m$ about the characteristic, at every $z\ge1$,
$$
 \mathbb P(K_m<-z)\le C_R e^{-c_R z}+C_R m^{-2/3} z^{-5}.
 \tag{FT4}
$$
At each fixed $m$ the left side is $o(z^{-5})$. The time and space shifts of a link have no effect on its law.

First there is a fixed $A=A(R)$ such that with probability at least $1/2$ some path between the endpoints has every subpath of centered score at least $-A S_m$ in raw units. Translate the start to zero. By §1 the full score exceeds $-C_R S_m$ with probability at least $9/10$ for large $m$. Choose a large fixed $D>2R+2$. Every path leaving the strip $|x|\le D$ hits a wall within $1/W_m$. At this hit either its prefix or its suffix must score at least $-C_R S_m/2$ if the full path attains that bound $-C_R S_m$.

To bound the prefix event, stop at the earliest qualifying end. Extend to time two in $m$ units at the same wall position, rounding to the lattice. With conditional probability at least $1/2$ the loss in $S_m$ units is at most a fixed constant, by §1 for the remaining duration between one and two. The enlarged pair has a parabolic penalty $D^2/2$. The suffix event is treated from the latest qualifying start, prepending from time $-1$. The layers up to and including the starting layer are unused by the suffix. The penalty is at least $(D-R)^2/2$. Thus both events together cost at most $1/10$ for large fixed $D$ and all sufficiently large $m$. The same stops with a large positive score threshold and the nearest integer position in $[-D-1,D+1]$ at the exterior cut give an upper bound $C_{R,D}$ on all prefix and suffix scores in the strip, with probability at least $9/10$. Subtracting these bounds proves the subpath assertion. Increase $A$ for the finitely many small $m$.

Raise the floor of the weights to $-S_m$, preserving this increasing event. Let $U(w)$ be minus the optimal centered score from the start to site $w$, in units $S_m$, on the finite graph between the endpoints. Its increase along an edge is at most $J=1+(|b|+|d|)/\alpha$. If the terminal value exceeds $z$, each complete half-open band of width $B=4(A+J+1)$ between zero and $z$ certifies failure of the subpath assertion. Indeed, on each path take the first vertex reaching the upper boundary minus $J+1$ and the last vertex below the lower boundary before that, starting the retained segment one step after that last vertex. For the first band one may start at the initial vertex if there was no earlier value below zero. All retained vertices lie in the band, and the increase exceeds $A$. The actual score on this segment is at most minus that increase by the definition of the optimizing score. Fixing just the weights in the band preserves this obstruction on every path. Distinct bands give disjoint certificates.

Apply (SA7) of [the segment argument](05-scales.md) directly to the floored weights with $s=2(A+J+1)$ in scaled units. Each crossing just described can also be made using the consecutive bands in that proof. Each counted set certifies failure of the increasing event using only its own arrivals, and splitting these coordinates one at a time gives an exponential lower tail for the floored score.

Restore the original weights along a fixed-order floored optimizer. Conditional on the weights off a prescribed path, its selection is increasing in its weights, while its restoration loss is decreasing in them. The product inequality for opposite monotonicities follows by conditioning one coordinate at a time from the two-copy formula for covariance. Sum over paths. Thus the probability of restoration loss exceeding $zS_m$ is at most the corresponding probability for $m$ independent draws of $(-S_m-\omega)_+$. If their sum exceeds $zS_m$, then for some $k\ge1$ at least $k$ draws exceed $zS_m/(2k^2)$. By (FT2) the probability is bounded by
$$
 \sum_{k=1}^m (em/k)^k
 \mathbb P(-\omega>S_m)^{k-1}
 \mathbb P(-\omega>S_m(1+z/(2k^2)))
 \le C m^{-2/3} z^{-5}.
$$
Indeed $mS_m^{-5}=\alpha^{-5}m^{-2/3}$ and $\sum_{k\ge1}(C/k)^k k^{10}<\infty$. Split the budget in half to obtain (FT4). At fixed $m$ one deterministic path and (FT2) give the little-oh claim.

**All endpoints, proved.** Fix a compact endpoint box $|s|,|t|,|x|,|y|\le R$ with $t-s\ge 1/R$. Take $0<\delta<1/(100R)$ and let $m_*$ be the largest power of two at most $\delta N$. For powers of two $m\le m_*$ put a grid on layers divisible by $m$, with moving positions spaced by $\lceil m^{2/3}\rceil$ stations, rounding the moving origin on each such layer. At $m=1$ this is the full lattice. From every grid site link in both time directions to the nearest position on the next coarser grid at a time gap between $m$ and $2m$. For the bounded number of smallest scales use the full spatial grid and the nearest reachable continuation until the spacing fits in both characteristic margins. This is possible since $\min(v,1-v)m$ eventually dominates $(2m)^{2/3}+2$. On the final grid append one more such grid step of duration $2m_*$ in the same direction at the nearest moving position.

All chains stay in a fixed enlarged box. Each final displacement is $O_R(\delta^{2/3})$ in $N$ units and each total time change is between $\delta$ and $4\delta$. There are at most $C_R(N/m)^{5/3}$ links at each level. Use the raw loss budget
$$
 H S_m\log(2N/m)+\epsilon S_N m^{-1/16}
$$
for fixed $\epsilon>0$. By (FT4) the exponential errors sum to $O_R(\delta)$ for sufficiently large $H=H(R)$. The polynomial errors at level $m$ are bounded by $C_{R,\epsilon} m^{-2/3+5/16}$, summable over dyadic $m$. For each fixed $m$ the total error there tends to zero by the little-oh claim and the count. Equivalently first discard finitely many bottom levels using that claim, then bound the remaining polynomial sum by its tail. The total loss of each chain divided by $S_N$ is at most $C_R(\delta^{1/3}\log(2/\delta)+\epsilon)$. The constant includes the final step.

## 4. Comparing two time grids

**Proof of tightness, proved.** For every lattice pair in the box extend its start backward and end forward along the chains. Also form the inner pair by the opposite choices. By concatenation its score lies between the inner and outer scores up to twice the budget of one chain, outside the preceding error event. For two original pairs at distance at most $\delta/4$ in supremum norm, compare the outer pair of the first with the inner pair of the second. At each end the cuts are separated by $h\in[\delta,9\delta]$ and the corresponding spatial coordinates differ by at most $C_R\delta^{2/3}$. For fixed $\delta$ the number of such comparisons is polynomial in $1/\delta$, uniformly in $N$. All subsequent upper probability limits are taken first in $N$ at this fixed $\delta$. Grid nodes may move with $N$ by the deterministic rounding result and subsequence extraction on a compact box.

Let $X,Y$ be the two outer positions. Write $q=\delta^{1/3}$. With upper limiting failure probability $C_R e^{-c_R\delta^{-1/3}}$ per comparison, the maximizing path at the first inner cut is within $q$ of $X$, and at the second within $q$ of $Y$. Indeed, if it first meets the inner cut to the right of $X+q$, then with $K$ denoting the long kernel and $J$ the first short one, order gives
$$
 K(X+q/2,Y)-K(X,Y)
 \ \ge\ J(X+q/2,X+q)-J(X,X+q).
$$
Use the path's actual position on that cut and then the increasing differences of $J$ from crossing paths. The right side has parabolic main term $3q^2/(4h)$ and the left has bounded main term. Apply §1 to the four pairs. For the other sign replace $q$ by $-q$ in the display. For the last cut transpose and reverse the choices. All perturbed sites used for the tests are feasible for large $N$, and crossing gives feasibility at the actual cut station.

For $h\in[\delta,9\delta]$, the largest short score between positions in the enlarged box is at most $C_R\delta^{1/3}\log(1/\delta)$ with upper limiting failure probability smaller than every prescribed power of $\delta$ by increasing $C_R$. Indeed cover the box at each cut by $O_R(\delta^{-2/3})$ intervals of width $h^{2/3}$ and use the first estimate of §2 in the duration's own units. On the inner slab use (FT3) with $r=3q$, $u=\delta^{1/12}$ and $z=H_R\log(1/\delta)$. For all sufficiently small $\delta$ we have $q+C_R\delta^{2/3}<3q<1/2$. The second term decays faster than every power since $u^2/r=\delta^{-1/6}/3$. The first beats the polynomial size of the lists for large $H_R$.

Cutting the outer optimizer at both inner times now bounds its score above by the chosen inner score plus $2\delta^{1/12}+C_R\delta^{1/3}\log(1/\delta)$. Reverse the roles of the two original pairs. Taking $\epsilon=\delta^{1/12}$ gives equicontinuity in probability on the mesh. Multilinear interpolation preserves it because every vertex of a cell lies within $O(N^{-2/3})$ in scaled coordinates and all relevant pairs are feasible for large $N$. Tightness follows by §1 at fixed points and compact exhaustion.

## 5. Use of the assumptions

**Scope, proved.** Hypothesis 2 uses a single sequence of inputs, with no drift perturbation, no joint convergence of input and output, and no control at points tending to infinity. The second-terminal test excluded distant optimizers by taking $M\to\infty$ at each fixed threshold $z$, where the input probability has a positive lower bound independent of $M$. The proof uses the Brownian probability of a high value just beyond a prescribed interval and a Gaussian modulus for the output.

Besides the reversal for spatial increments, (FT2) is used to restore the floor in (FT4) and sum the bottom levels. In particular one cannot replace the little-oh condition by $O(u^{-5})$ there. For example a negative tail $c u^{-5}$ above one has maximum of order $N^{1/3}$ on $N^{5/3}$ sites with probability bounded below, contrary to the recursion in §1. On the other hand $u^{-5}/\log u$ above $e$ suffices for that step despite its infinite fifth moment by integration. Neither example decides the two one-slab hypotheses.

**What remains conditional.** At a general nonsaturated direction with the vanishing fifth tail, it remains to identify the prescribed normalization and prove the two sufficient estimates
$$
 \text{(FT1)}\qquad\text{and}\qquad
 B_N \ \text{and}\ Y_N-Y_N(0)\ \text{converge marginally on compact sets to Brownian motion.}
$$
Here $B_N$ is pinned and independent of the slab. In particular (FT1) need only hold at fixed thresholds as $N$ tends to infinity. Section 8 explains the distinction between a fixed positive tail exponent above five and a vanishing fifth tail.

# Clipping at the scale being tested

For the same normalization and the same independent array put $\widehat\omega_N=(-L_N)\vee(\omega\wedge M_N)$ and use hats for its scores. Suppose $u^5\mathbb P(|\omega|>u)\to0$. Let $1\le L_N,M_N\le C S_N$ for large $N$, with
$$
 N^{4/3}\mathbb E(\omega-M_N)_+\longrightarrow0,\qquad
 N^{2/3}\mathbb E(-\omega-L_N)_+\longrightarrow0 .
 \tag{FT5}
$$

**Theorem 2, proved.** Take nondecreasing cutoffs. Assume (FT1) at duration $N$ for $\widehat K_N$ and condition 2 of Theorem 1 on that slab with the same fixed units and centering. Then the original field satisfies both hypotheses of Theorem 1. On every compact subset of $s<t$, $\widehat K_N-K_N\to0$ in probability in the uniform norm. These tests concern one duration for each new law. In particular no estimate at a small fraction of that duration for the same law is assumed.

**Centering variant, proved.** Write the centering as $p_N\Delta t+d_N\Delta(i-vt)$ in raw coordinates. Here $\Delta t$ counts steps. Suppose $p_N=\widehat f_N(v)$ and $d_N$ is a supporting slope there for the clipped mean shape, with both bounded. For this variant take (FT1) for the clipped law at $N$ also at durations between $N$ and $3N$, with the same centering for that law. More precisely require the estimate of §1 for sequences of displacements and durations with $h\in[1,3]$ and actual duration at least $N$. Then there is a supporting slope $d$ of the true shape $f$ at $v$ such that
$$
 |p_N-f(v)|=o(N^{-2/3}),\qquad |d_N-d|=o(N^{-1/3}) .
 \tag{FT6}
$$
The conclusions of Theorem 2 hold at the true centering. Section 8 gives a version with just one duration and the clipped centering for the two light-tailed models. This version does not require monotone cutoffs. Both versions allow height and space coefficients converging to positive constants if the tests hold for convergent deterministic positions. Indeed the changes of spatial argument and height scale then tend to the identity on compact sets, so the hypotheses pass to the limiting units by substitution.

The cutoff orders are those of [the unified manuscript, lines 14556–14661](../../../unified/kpz-unified-short.tex#L14556-L14661). The use of a connected set of boxes in the centering estimate comes from [its logarithmic pressure estimate](../../../unified/kpz-unified-short.tex#L28563-L28634). We prove the required counting inequality below. The procedure compares one-point probabilities and one input before identifying a limit. It requires no field convergence or modulus for a family of clipped laws.

## 6. Controlling the cost of restoration

**Changing durations with fixed centering, proved.** For a prescribed pair with $m$ steps in a law clipped at $k$, removing the floor costs at most $m\,\mathbb E(-\omega-L_k)_+$ in mean by the selection argument of §3. Raising the ceiling can only increase the value. Thus for $m\le N$ with $m/N$ bounded below the lower tests for the law clipped at $m$ pass to the law clipped at $N$ with vanishing error in probability. The moving endpoint version follows directly by the good intermediate station argument of §1, using the two halves clipped at their own lengths and removing their floors. For $N<m\le3N$ split into four nearly equal pieces at positions rounding the chord and use those lower bounds. Their parabolic costs sum to the full one up to $o(1)$.

For an upper bound on a link of length $m$ with $m/N\to h\in[1,3]$ and displacement tending to $a$ in $N$ units, extend by $N$ steps so that the enlarged link has limiting displacement $a(h+1)/h$. Choose its endpoint by rounding the fixed matching position in $(m+N)$ units. Subtract the lower estimate on the new leg. The enlarged score for the law clipped at $N$ is bounded above by the score for the law clipped at $m+N$, up to the restoration error for the floor at $N$. The enlarged parabolic cost less the extra leg cost is $a^2/h$. This proves the required tests over $[1,3]$. In the centering variant they are assumed directly.

**Path scores, proved.** In a slab of $N$ layers take all paths on all subintervals starting in one spatial unit interval. In $N$ units denote the individual clipped score by $\widehat R$ and the diameter in moving position by $D$. For some $c,C>0$ and all large $N$,
$$
 \mathbb P\left(\sup_\pi(\widehat R(\pi)+cD(\pi))>z\right)
 \le Ce^{-cz},\qquad z\ge1.
 \tag{FT7}
$$
Here and through the centering comparison all constants are uniform in $N$ and in the location of the unit interval. The argument is the stopped segment proof of [the layer estimate (LC5)](02-layers.md) with the ends of each tested segment restricted to nearby cells.

Partition moving space into cells of width $B$. Test for a subinterval path starting in a given cell with displacement at most $B+1$ in absolute value and either score at least $H$ or absolute displacement at least $B$ and score at least $-H$. Set $H=B^2/100$. Its probability is at most $10^{-12}$ for fixed large $B$ and then large $N$. Indeed stop at the earliest successful end and append to the nearest integer position at time two. For this relaxed test stop backward at the latest qualifying start and prepend from the nearest integer position at time $-1$. Each costs a fixed constant with conditional probability at least $1/2$ by the tests at durations in $[1,2]$. The starting layer is unused by the arrival suffix. There are $O(B^2)$ possible exterior pairs and the displacement changes by at most two. The duration-three tests bound the probability by $C B^2 e^{-c B^2}$. Uniformity under arbitrary spatial translations follows by translating to a nearest lattice station.

Cut at the first score increase of $H$ from the last cut or absolute moving displacement of $B$, and repeat. A completed piece scores at most $2H$ by the upper bound on the clipped step, taking $B$ sufficiently large. Unless its test succeeds it scores below $-H$. The incomplete end scores at most $H$. For $l$ completed pieces there are at most $2\cdot 5^l$ starting-cell lists. For a prescribed sublist of $j$ successes the probability is at most $10^{-12j}$ by stopping at each earliest successful end. Only fresh counted layers are needed for the next test. Thus the probability that some list has at least $l/4$ successes is at most $2\cdot 10^{-2l}$. Otherwise the total is at most $(1-l/4)H$. The diameter is at most $2(l+1)(B+1)$ and the total always at most $(2l+1)H$. Take $c\le H/(16(B+1))$ and sum the geometric tail, decreasing $c$ as needed.

**Positive excess, proved.** Use consecutive $N$-step slabs and columns of width $\lceil W_N\rceil$ stations, rounding the moving origin down on each layer. In each box sum $(\omega-M_N)_+/S_N$ over its sites and call this $Z$. These sums are independent with the same law, and $\|Z\|_3\to0$. Indeed the sum of the means tends to zero by (FT5). For powers two and three, values of a summand below one are bounded after taking powers by the first power. Larger values give a sum of moments $o(N^{5/3}S_N^{-5})$ by integrating the vanishing fifth tail above $S_N$. Expand the cube using independence.

On the box grid, with horizontal, vertical and diagonal adjacency, we have
$$
 \mathbb E\sup_{A\ni 0}\frac{\sum_{a\in A}Z_a}{|A|}
 \le C\int_0^\infty \sqrt{\mathbb P(Z>x)}\,dx
 \le C'\|Z\|_3=o(1),
 \tag{FT8}
$$
where $A$ ranges over finite connected sets. For indicators of mean $p$, a set of size $m$ can be toured from zero in $2m$ steps along a spanning tree. If it contains $k$ marked boxes, their order of first visit gives a list of $k$ distinct positions with summed coordinate variation at most $4m$. Counting the absolute coordinate increments by stars and bars and their signs gives at most $(Cm/k)^{2k}$ lists. The probability is therefore at most $(Cmp^{1/2}/k)^{2k}$. For a density threshold $r\ge C_0\sqrt p$ all sets of size up to $1/r$ require a mark within distance $1/r$, at cost $O(p/r^2)$. At sizes between $2^j/r$ and $2^{j+1}/r$, $j\ge0$, apply the list bound with $k=2^j$ and the larger size in the count. The sum is $O(p/r^2)$ for large $C_0$. Integration in $r$ gives the expectation bound $C\sqrt p$. Integrate the indicators over $x$, then use Markov's inequality with the third moment above $\|Z\|_3$.

In particular, on every path starting at a fixed bounded distance from zero through $k$ such slabs, the total positive excess is at most
$$
 \varepsilon_N\left(C_R+k+\sum_{j=1}^k D_j\right)
 \tag{FT9}
$$
in $N$ units with a common $\varepsilon_N=o_{\mathbb P}(1)$. Indeed the visited boxes are connected, up to adding a bounded number at the start, with size bounded by a constant times the displayed factor. Here $D_j$ is the diameter in slab $j$.

## 7. Mean shape and field comparison

**Mean shape, proved for the centering variant.** The shapes in this argument can be defined by the supremum of the means along multiples of rational vectors and concave extension. Finiteness follows from (FT8) on individual sites for $|\omega|$. Concatenation gives superadditivity. The floor estimate gives $p_N\le f(v)+\mathbb E(-\omega-L_N)_+$.

For fixed large $N$, with probability tending to one in $k$, all paths starting at zero through $k$ slabs have total clipped score plus $c'\sum_j D_j$ at most $C' k$ in $N$ units. To see this, (FT7) bounds the exponential moment at a small positive parameter of the supremum of score plus $cD_j/2$ between two prescribed columns by $C e^{-c'|i-j|}$, since their separation is at most a constant times $1+D_j$. Use independence of consecutive slabs, sum over column lists and apply exponential Markov. Use a smaller $c'$ if needed.

Choose deterministic $e_N\downarrow0$ so that the coefficient in (FT9) is at most $e_N$ with probability at least $3/4$. Combining both estimates bounds every true score by
$$
 (1-e_N/c')\,\widehat R_{\rm total}+C''e_N k
$$
on an event of probability at least $1/2$ for all sufficiently large $k$. At a rational speed $w$ take $k$ along multiples of its denominator. The clipped score divided by $k$ has upper limit at most zero in probability by its supporting line and bounded differences in the independent layers at fixed $N$. The true uncentered score per step is at least $f(w)-\epsilon$ with probability tending to one along suitable multiples, by repeating a fixed rational block with mean within $\epsilon/2$ of the supremum and using the law of large numbers. Consequently
$$
 f(w)\le p_N+d_N(w-v)+C'' e_N S_N/N .
$$
Continuity extends this inequality to interior $w$. At $v$ it gives the first part of (FT6). Every limit of $d_N$ supports $f$ there.

**Overlapping durations, proved.** Still using the centering at $N$, the true and clipped scores differ by $o_{\mathbb P}(1)$ at each deterministic pair of duration $m$ with $N\le m\le 2N$ and bounded scaled displacement. The floor estimate bounds the clipped minus the true score from above. Conversely (FT7) on two slabs and (FT9) bound the true path scores plus $c(D_1+D_2)/2$ from above by a tight variable for paths from the given start, except on an event of vanishing probability. Indeed on the second slab sum (FT7) over all initial unit cells $j$ after increasing its threshold by $C\log(2+|j|)$, with $C$ large enough to give summable tails. Since $|j|\le C_R+D_1$ this increase is absorbed by a quarter of the diameter penalty, up to a constant. Use (FT9) with coefficient at most $c/4$. The lower test at the prescribed pair thus gives tight diameters for true optimizers, and (FT9) bounds the true minus the clipped score by $o_{\mathbb P}(1)$.

For every sequence $N\le m\le 2N$, take a subsequence with $m/N$ convergent. Look at the same true score of duration $m$ and displacement $yW_m+O(1)$ in moving coordinates for fixed $y$. The just proved comparison applies to both centerings at $N$ and at $m$. Their parabolic costs in $m$ units agree in the limit. The two corrected scores each lie in $[-A,A]$ with probability at least $3/4$ for all sufficiently large $N$, with $A$ independent of fixed $y$. Subtracting on the intersection gives
$$
 \limsup_N\left|\frac{m(p_N-p_m)}{S_m}
       +y\frac{W_m(d_N-d_m)}{S_m}\right|\le 2A .
$$
The first term tends to zero. Let $|y|\to\infty$ to get $\sup_{N\le m\le 2N} |d_N-d_m|=o(N^{-1/3})$ by subsequence extraction. Summing over successive doubled intervals shows that $d_N$ converges with the error in (FT6). No differentiability of $f$ has been assumed.

**Transfer, proved.** Use the common fixed centering, permissible by (FT6) in the variant. When a change of centering adds $a_N+b_N(y-x)$ to a unit score, add $b_N x$ to the input. The output gains exactly $a_N+b_N y$ even for a distant optimizer. Both Brownian limits are preserved when $a_N,b_N\to0$. For a unit slab and all positions in a fixed bounded interval, (FT7) and (FT9) give a common tight upper bound on true path scores plus $c D/2$. At each deterministic pair the true score is bounded below by the clipped score up to $o_{\mathbb P}(1)$ by the floor estimate. Thus their difference tends to zero in probability at each such pair. Indeed both optimizers have tight diameter, so (FT9) bounds the positive difference as well. In particular the true model satisfies (FT1).

For all pairs together on this slab the positive difference is still uniformly $o_{\mathbb P}(1)$. To bound all true diameters, the uniform lower bound on true scores follows from the chains of §3 at one sufficiently small fixed $\delta$ and the finitely many inner grid pairs by §1. More precisely choose $\delta$ for a prescribed failure probability first, then the constant in the lower bound. No spatial modulus is used here.

Apply §4 to the true field. Its use of (FT3) only compares an inner kernel at the two random cut positions from above to its value at a prescribed pair. For that comparison take the clipped field at the inner slab's own duration. Its upper bound on true values is uniform, and at the prescribed pair the error in either direction vanishes. Use (FT3) for this clipped slab, which requires only its own unit test, the Brownian input and the moving endpoint bounds from §6. Reversal for the clipped slab costs vanishing endpoint errors by domination by the true absolute weights. There are finitely many choices for fixed $\delta$. This proves true field tightness.

On the unit slab the two fields thus agree up to $o_{\mathbb P}(1)$ uniformly on bounded spatial intervals by (FT3) and a finite mesh. The maximizing starts for the clipped Brownian experiment stay in a tight window for all terminals in a compact interval by the second-terminal test at its two extremes and order. Restrict the independent input to an increasing deterministic compact interval growing sufficiently slowly that kernel differences there tend uniformly to zero in probability on each fixed terminal interval. This is possible by diagonal choice. Outside put $-\infty$, or finite negative constants so large in magnitude that the probability of a competing offer in a growing finite window tends to zero, using finite cones at each $N$. This input for the true model has the required Brownian input and output limits.

Finally the uniform positive difference extends to arbitrary bounded durations separated from zero. Cover the time window by finitely many consecutive slabs. The cut proof of (FT7) bounds all subintervals starting in the test cell. The box count in (FT9) allows partial first and last slabs by the same connected set argument, adding at most a fixed number of boxes to reach the prescribed origin. Within each slab the bound in (FT7) for an arbitrary starting unit cell $j$ costs at most $X+C\log(2+|j|)$ simultaneously by a union bound with $X$ tight. The finitely many logarithms are absorbed by half the linear diameter penalty since $|j|\le C_R+\sum D_i$. True tightness gives a common lower bound in probability, hence tight diameters of all true optimizers in these windows by the remaining penalty. Then (FT9) makes the positive difference uniformly negligible. For the negative difference at arbitrary durations extend both endpoints outward to a fixed fine grid as in §3. For fixed grid size $\delta$ each connector consists of the whole chain, so its duration is between $\delta$ and $4\delta$. Thus the uniform positive difference just proved applies to all these connectors at fixed $\delta$. The clipped score on the extended pair dominates the clipped central score plus the two true connector scores up to a vanishing error. The comparison also needs equality up to vanishing errors at the exterior grid pairs. This holds by the same uniform positive bound and the pointwise floor estimate. Taking the grid finer and using true continuity in probability gives the desired uniform comparison.

## 8. Which cutoffs and which laws

**Cutoffs, proved.** The vanishing fifth tail gives $\mathbb E(\pm\omega-u)_+=o(u^{-4})$ by integration. Thus $L_N=N^{1/6}$ suffices. There is a nondecreasing ceiling $M_N=o(N^{1/3})$ satisfying (FT5). For every integer $j\ge1$ start the ceiling $N^{1/3}/j$ sufficiently late that the first expression in (FT5) is at most $1/j$ thereafter. Take these starting times strictly increasing and large enough for the ceiling to be at least one. At each transition take the running maximum of all earlier chosen values, which can only improve the bound. For each fixed $j$ the running maximum is eventually at most the larger of a fixed constant and $N^{1/3}/j$. This proves the assertion without specifying a decay rate.

If $\mathbb P(\omega>u)\le C u^{-q}$ for $q>5$ then $M_N=N^\gamma$ suffices for $4/[3(q-1)]<\gamma<1/3$. In contrast if the tail is $u^{-5}/\log u$ for $u\ge e$, then integration on $[M_N,2M_N]$ gives $\mathbb E(\omega-M_N)_+\ge c M_N^{-4}/\log M_N$ for large $M_N$. No such ceiling with a fixed $\gamma<1/3$ works for (FT5) in this example. This is a limitation of that aggregate excess estimate. It leaves open more aggressive clipping using information about the optimizing path.

**Light tails, proved.** For $\mathbb E e^{s|\omega|}<\infty$ and $s>0$, use $L_N=M_N=(4/s)\log(2+N)$. With probability tending to one the two media agree on every cone for endpoints in a prescribed compact window, including the union of all feasible starts at a prescribed layer for its terminals. Indeed a box of $O_R(N^2)$ sites suffices, with failure probability $O_R(N^{-2})$. Thus the two unit tests transfer by equality on this event with fixed centering, including for the Brownian output. This holds for standard Gaussian and $\mathrm{Exp}(1)+\varepsilon V$, with $V$ independent bounded or standard Gaussian and every fixed $\varepsilon>0$, taking $s=1/2$ by independence and the exponential moment formula. All these laws are unbounded above. Their shapes are finite by (FT8), so they have no saturated directions. This step does not establish the tests for a changing bounded law.

**One duration with the clipped slope, proved.** In Theorem 2 with nondecreasing cutoffs, let the unit tests use bounded coefficients $p_N,d_N$ as in the centering variant. Suppose only that
$$
 p_N=p+O(N^{-2/3})
$$
for a fixed $p$. Then for some $d$ the slopes satisfy $d_N=d+o(N^{-1/3})$. In particular the tests transfer to the fixed centering with coefficients $p,d$ in moving coordinates. The bounded error in normalized height affects only the constants in (FT1) and cancels when pinning. As above compensate the slope in the input.

To see this take $N\le m\le2N$ and $k=N+m$. Test the two legs of lengths $N,m$ and the direct link of length $k$, all at their own clippings and centerings. For each leg length $l$, prescribe a unit interval for its displacement $z_l$ in $W_l$ units, with all intervals in a fixed bounded set. Choose lattice displacements independently, uniformly over the two intervals. The combined displacement $z_k$ in $W_k$ units is bounded, and each atom has probability $O(1/W_k)$ by conditioning on one choice. As in §1, on all but a vanishing fraction of the mesh in bounded sets the probability that a score differs from its parabolic prediction by more than a fixed $H$ is below $1/10$. The threshold $H$ is independent of the bounded set, although the starting size need not be. Therefore one deterministic pair of displacements passes all three tests. In the common medium remove the two floors at cost $o_{\mathbb P}(S_N)$, then raise the ceilings to that of the combined link. Concatenation bounds the combined score from below. Intersect the tests with this restoration bound. In raw units, with a fixed $C$,
$$
 (d_N-d_k) W_N z_N+(d_m-d_k) W_m z_m
 \le C S_N+ S_N z_N^2+S_m z_m^2-S_k z_k^2 .
$$
Here the deterministic time errors are $O(S_N)$ by the hypothesis on $p_l$.

First take each interval in $[1,2]$ or $[-2,-1]$ to make both left-hand terms nonnegative. This gives $|d_N-d_m|\le C N^{-1/3}$ for all comparable sizes above a common threshold. Next take $m=N$ and both displacement intervals equal to $[A,A+1]$ or $[-A-1,-A]$, using the same sign rule for a fixed $A\ge1$. The last three terms on the right sum to $S_N(z_1-z_2)^2/2$, writing $z_1,z_2$ for the two displacements in $W_N$ units, since $z_k=2^{-2/3}(z_1+z_2)$. Thus $\limsup_N N^{1/3}|d_N-d_{2N}|\le C/A$ with $C$ independent of $A$. Send $A$ to infinity and sum along each doubled sequence. The earlier comparable-size bound makes the limits the same for all such sequences, first for initial lengths within a factor two and hence for all positive lengths. The geometric sum gives the stated rate.

For the logarithmic cutoffs above one may use the actual clipped mean shape and a supporting slope at $v$. The slope is uniformly bounded by concavity and the uniform bound on the shapes from (FT8). By the indicator proof of (FT8) on single sites the mean cost per step of the absolute clipping error along the worst path is at most
$$
 C\int_{L_N}^\infty\sqrt{\mathbb P(|\omega|>t)}\,dt
 \le C_s e^{-sL_N/2}=O(N^{-2}) .
$$
This bounds $|\widehat f_N(v)-f(v)|$ by taking rational limits and continuity. Hence it suffices to test each clipped law at its chosen duration with its own supporting plane. Establishing those tests at the changing cutoff remains necessary for this application.

**The logarithmic moment bound cannot hold at general fifth tails, proved.** In [the signed row estimate (HR2)](05-rows.md) take just depth and horizontal length one. Starting from the slope $p>\mathbb E\omega$ in that recursion, the difference is
$$
 h_1^1-h_0^1=\omega_1+(p-h_0^1)_+ .
$$
The two summands are independent and finite, since the strong law gives a finite past supremum for every integrable law at this slope. Existence of both exponential moments of the difference at a nonzero parameter therefore implies both exponential moments of the weight at that parameter. Even with a bounded core and only one unbounded tail $u^{-5}/\log u$, (HR2) is impossible. Uniform (HR2) across clippings is impossible as well. For a positive heavy tail the positive exponential moment is bounded below by that of the clipped weight. For a negative heavy tail the negative exponential moment has in addition a factor bounded below by a positive constant, since $h_0^1\ge\widehat\omega_0$ and the weight has a fixed positive probability in some bounded interval for all large cutoffs. The obstruction concerns an estimate at all thresholds. It does not rule out a diffusive row bound at fixed moments or the two limiting tests above.

**Dependencies, proved implications and conditional applications.** The theorems here use only the displayed inputs, independence, the lattice recursion, Brownian estimates and elementary probability. The identification of the limiting law uses [the round 4 proof](04-assembly.md) conditionally. For signed laws the present reduction does not invoke (HR2). For a general weight satisfying the tail test and a nonsaturated direction, (FT1) and the Brownian row statement for the original law or the changing laws in Theorem 2 remain open in this argument. In particular the estimates in [the unified theorem on all admissible directions](../../../unified/kpz-unified-short.tex#L14398-L14408) assume a positive exponent strictly above five. The logarithmic example violates every such power bound, since $u^{q-5}/\log u$ diverges for each fixed $q>5$.

# Recovering curvature from the probability bound

**Theorem 3, proved.** Assume only (FT1) and (FT2) for the fixed original law. Let $f$ be the limiting mean shape of §7. Then
$$
 f(v+r)=b+dv+dr-\frac{\alpha}{\beta^2}r^2+o(r^2)
 \qquad(r\to0).
 \tag{FT10}
$$
In particular $f'(v)=d$ and every supporting slope at $v+r$ equals $d-2\alpha r/\beta^2+o(|r|)$. Also for every $0<p<4$ and $R<\infty$, the $p$th powers of the absolute unit-duration scores at displacements $|y|\le R$ are uniformly integrable over all sufficiently large $N$ and all such $y$. This theorem does not assume a Brownian row. The expansion is pointwise. It does not assert differentiability on an interval or a Hölder rate for the curvature.

**Changing the velocity, proved.** For every bounded sequence $a_N\to a$ put
$$
 v_N=v+a_N W_N/N,\qquad d_N=d-2a_N S_N/W_N,\qquad
 p_N=b+dv+d(v_N-v)-a_N^2 S_N/N .
$$
Center at $p_N\Delta t+d_N\Delta(i-v_N t)$, where $t$ counts lattice steps. For duration $hN$ and displacement $xW_N$ relative to $v_N$, this adds $2a_N x+h a_N^2$ to the old scaled score. Its parabolic cost is therefore $x^2/h$ by the identity $(x+ha_N)^2/h=x^2/h+2a_Nx+h a_N^2$. The tests of §1 for the new scores hold for all converging displacements and durations in $[1,3]$ with constants independent of $a$. The starting size can depend on the sequence.

**Comparison with shape, proved.** We have
$$
 |f(v_N)-p_N|\le C S_N/N
 \tag{FT11}
$$
for all sufficiently large $N$, with $C$ independent of the sequence. For the lower bound use the single-link proof of (FT4) for duration $N$ at the stations immediately on either side of $Nv_N$. It uses the tests only on durations from one to two and at fixed bounded positions in the moving frame. All constants are uniform for large $N$ since the two linear coefficients stay in fixed bounded intervals and $v_N$ stays in a fixed interior interval. Integrate the lower tail. At either lattice velocity the mean shape dominates the expected score per step, and concavity interpolates between them.

For the upper bound clip only from above at $S_N$ and repeat (FT7) in the frame $v_N$. The two segment tests there are increasing in the weights, so use the original weights for the probability estimate by extending to earlier and later cuts. Use the clipped steps only for the overshoot bound. The constants are again independent of $a$. The positive excess in (FT9) tends to zero by §1 and (FT8). As in §7, at each fixed large $N$ the total true score over $k$ slabs from zero is bounded by $C k$ in $N$ units with probability at least $1/2$ for all large $k$. Indeed use the exponential moment sum for clipped scores with the diameter penalty, and take the coefficient in (FT9) below half that penalty. The law of large numbers on repeated rational blocks gives $f(w)\le p_N+d_N(w-v_N)+CS_N/N$ for every rational $w$, hence at $v_N$ by continuity. This argument uses no supporting line assumption on the clipped law.

Taking $a_N=0$ gives $f(v)=b+dv$. For every sequence $r\to0$ of one fixed sign and every fixed $A>1$, take $N$ nearest to $(A\beta/|r|)^3$ and set $a_N=rN/W_N$. Along the sequence $a_N$ tends to $A$ or $-A$. The same proof applies along subsequences, or pass to strictly increasing $N$ along one realizing the upper limit. Dividing (FT11) by $r^2$ gives
$$
 \limsup_{r\to0}
 \left|\frac{f(v+r)-f(v)-dr}{r^2}+\frac{\alpha}{\beta^2}\right|
 \le \frac{C\alpha}{\beta^2 A^2}.
$$
Send $A$ to infinity. For a supporting slope at $v+r$ use secants to $v+(1\pm\epsilon)r$ in (FT10) and then send $\epsilon$ to zero. This proves the slope statement.

**Moments, proved.** The negative tails are covered by (FT4). In the original frame with ceiling $S_N$, use (FT7) as in the upper bound just proved. Fix a unit starting cell. The total positive excess on a path of diameter $D$ is at most the sum of the box variables $Z_j$ from §6 over $|j|\le D+3$, after shifting the column origin. The variables are independent with $\mathbb E Z_j\to0$ and for every fixed $q<5$, $q\ge2$, have bounded $q$th moment. Indeed with $J=O(N^{5/3})$ sites in a box the number above $S_N$ is binomial with bounded mean. Use $(\sum x_i)^q\le m^{q-1}\sum x_i^q$ for $m$ positive terms and condition on each designated site. The other-site count has uniformly bounded exponential moment, and
$$
 J\mathbb E(\omega/S_N-1)_+^q\le C_q J S_N^{-5}\le C_q .
$$

Fix $p<4$ and $\max(2,p+1)<q<5$. For each fixed $\lambda>0$, the probability that a sum of $k$ such variables exceeds $\lambda k$ is at most
$$
 C_{\lambda,q} k^{1-q}\log^q(2+k)
$$
uniformly in all large $N$. Indeed remove draws above $k/(A\log(2+k))$ by a union bound at this cost. The remaining variables have means below $\lambda/2$ for large $N$, variances bounded uniformly, and sizes at most that threshold. Bernstein's inequality gives at most $k^{-q}$ for $A=A(\lambda,q)$ large and $k$ sufficiently large. Increase the constant for the remaining $k$.

For $z\ge4$ group diameters first up to $z$, then from $2^j z$ to $2^{j+1}z$ for $j\ge0$. On each range the number of covering columns is at most $C(z+D)$ and comparable to $z+D$. To beat $z$ in true score either the supremum in (FT7) exceeds $z/2$ or the excess in a covering interval exceeds $z/2+cD$. Summing the geometric bounds gives upper tail at most $C_q z^{1-q}\log^q(2+z)$. This is integrable against $z^{p-1}$, uniformly in $N$. A bounded spatial interval costs only finitely many unit cells.

**Use, conditional on the identification proof.** Under the additional Brownian input in Theorem 1 the normalized variances therefore tend to the unit-duration limiting variance at the central pair. Its strict positivity follows from [the variance argument in the sharpness note](04-sharpness.md). In (FT10) the curvature parameter is $2\alpha/\beta^2$. Brownian scaling gives the candidate layer variance rate $2\alpha^2/\beta$. Identifying the latter with the variance rate of an actual Busemann field needs convergence of the Busemann row with the corresponding moment control. The conclusion about passage variances uses no such identification.
