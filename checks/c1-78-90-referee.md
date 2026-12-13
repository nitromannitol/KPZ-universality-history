# C1 referee note on axis covariance in uniform LPP

At a fixed deterministic interior direction $(v,1-v)$ let $B$ be the point-to-point Busemann limit in vertex LPP with independent uniform $[0,1]$ weights and the terminal vertex omitted. Write $a=\mathbb E B(0,e_1)$, $X_i=B(ie_1,(i+1)e_1)-a$, $c(k)=\mathbb E X_0 X_k$ and $V_1(n)=\operatorname{Var}\sum_{i=0}^{n-1} X_i$. The diagonal has $v=1/2$ and $d=\mu_1-\mu_2=0$. The audit concerns commit `72843d5e`. References below are to the [C1 results](../work/numerics-busemann-brownian/camp-c1/results/).

**Verdict.** I accept the proof of $V_1(n)\leq a^2 n$ in 78, including on the diagonal. I accept the deduction of $|c(k)|\leq C k^{-1-\theta}$ for some $\theta>0$ in 90 §4 conditional on the input estimates specified below. The centering at line 183 needs a precise order of conditioning. Section 3 below gives it. Section 4 gives a second proof that dispenses with strong approximation and total variation mixing. The most substantial remaining dependency for an end-to-end certification is the uniform power estimate for the displaced mass in 81 §2. I did not identify a counterexample or an unrepairable step. This is a targeted review of axis covariance, with no change to the status of the full papers.

## 1. What follows before the long comparison argument

**Proved in 78, checked.** In [rows.tex, lines 20–133](../work/numerics-busemann-brownian/camp-c1/results/78-uniform/tex/rows.tex#L20) take horizontal label $p>1/2$. For the affine start, a fixed finite number of row updates has exponential localization on the left. A path entering $L$ columns earlier must overcome the drift gap $p-1/2$, and the count of possible paths is polynomial in $L$ at fixed height. This justifies working edge by edge. The correction at column $r$ either dies by half the distance to $j$ or needs an atypical sum of weights. The remaining rows would otherwise have to select a distant input. These bounds remove the left boundary term.

The exchange of a fresh uniform and the next weight is made separately on each edge. The inserted vertical segment has zero expected integral by antisymmetry. After the exchange the signed area at $x=b+u$, $z=x+w$, for $0<u,w<1$, is
$$
 (1-u)(1-w)-(1-u-w)^+=\min\{uw,(1-u)(1-w)\}\geq0.
$$
There is no contribution off this square in the $(u,w)$ coordinates. The determinant for an output to the left of $j$ is nonnegative, and the one for an output to the right is nonpositive. Swapping tails at a crossing rules out the reverse order of two distinct derivative classes. The partial derivatives of a nondecreasing test of the oriented distances have the opposite signs. This gives $M_{j,s}(y;F)\leq M_{j,s+1}(h;F)$. The affine starting path changes the output at $j$ by $p$ in total and its intermediate gains are nonincreasing in the station. For $F(h)=h_j-h_{j-k}-pk$ the resulting bound reads
$$
 \tfrac12\{V_1(k)-V_1(k-1)-p^2\}\leq0.
$$
Here the finite-time variances are used first. The exponential smoothing identity $\psi-p\psi'=\phi$ at lines 129–133 gives the gamma convex order, with $p$ the mean of each exponential.

**Passage to the canonical field, checked.** The time average in rows.tex lines 145–169 yields a stationary recovering field. Uniform integrability passes the variance bound to that field. For identification, [slabs.tex](../work/numerics-busemann-brownian/camp-c1/results/78-uniform/tex/slabs.tex#L109) gives $m\leq C A_m^2w_m$ and [paths.tex](../work/numerics-busemann-brownian/camp-c1/results/78-uniform/tex/paths.tex#L141) gives $\ell_p(A_m/m)\asymp w_m/m$. The comparison of free maxima in [match.tex, lines 61–97](../work/numerics-busemann-brownian/camp-c1/results/78-uniform/tex/match.tex#L61) forces $A_m\leq C\sqrt{w_m}$. If their scale dominated $\sqrt{w_m}$, two starts a large fixed multiple of $w_m$ apart would have almost equal normalized scores by the stationary bound. A common suffix has small probability at that separation. Disjoint occurrence then bounds the simultaneous upper tail by the product, forcing a constant subsequential limit, zero by the mean comparison. The separate median argument at lines 71–75 then forces both terms of $A_m$ to be $o(A_m)$, a contradiction. With $s=A_m/m$, one gets $1/s\leq Cw_m^{3/2}$ and $\ell_p(s)\geq c s\sqrt{w_m}\geq c s^{2/3}$. Dyadic comparison fills the intermediate scales. This rules out a corner in the shape.

In [match.tex, lines 105–117](../work/numerics-busemann-brownian/camp-c1/results/78-uniform/tex/match.tex#L105), bracket a fixed label by countably many pairs of nearby labels. Crossing traps the point-to-point differences and the recovering increment in the same intervals. The infimum of the nonnegative interval lengths is zero almost surely since their expectations tend to zero. Nesting is unnecessary. This identifies $p=a$ for the chosen direction. Neither a strictly positive variance rate nor an invariance principle enters this argument.

**Consequence, proved.** For fixed $\epsilon>0$ the $(1-\epsilon)$ quantile of the absolute centered block sum is at most $a\sqrt{n/\epsilon}$. Thus the separate diagonal quantile criterion in the parent workspace, if used, gives $O(\log^P(2+k)/k)$, hence $O(k^{-0.99})$. Linear variance alone does not imply absolute summability.

## 2. Which covariance does 89 bound?

**Scope, checked.** [89, lines 14–45 and 63–71](../work/numerics-busemann-brownian/camp-c1/results/89-split/proof.md#L14) distinguishes the antidiagonal field $J$ from the axis sequence $X$. For the antidiagonal the covariance is $A_k^- - A_k^+$. For the horizontal sequence the sign reverses. The decay in (SP4) uses 75 at the selected $t_*$. The all-direction assertion for the horizontal sequence occurs in [90, lines 174–185](../work/numerics-busemann-brownian/camp-c1/results/90-insertion/proof.md#L174).

**Proved conditional on [77, (R17)](../work/numerics-busemann-brownian/camp-c1/results/77-row/proof.md#L187).** The ordered winning origins pull back two consecutive intervals to consecutive intervals whenever both survive. Positive drift $a-1/2$ ensures finite preimages at each fixed row depth. For the horizontal insertion,
$$
 Q_k=\frac{a^2-V_1(k)+V_1(k-1)}{2}
     =\int\min\{k,r,s,(r+s-k)^+\}\,d\lambda_1 .
$$
The forward difference of the integrand is $+1$ for $k<\min(r,s)$ and $-1$ for $\max(r,s)\leq k<r+s$, zero elsewhere. Consequently $c(k)=Q_k-Q_{k+1}=A_{1,k}^+-A_{1,k}^-$. As a separate check,
$$
 \frac{k(k+1)}2 A_{1,k}^- \leq \sum_{j=1}^k Q_j
      =\frac{ka^2-V_1(k)}2\leq\frac{ka^2}2 .
$$
This already gives $c(k)\geq-a^2/(k+1)$ and $\sum_{j\leq k}|c(j)|\leq Q_1+2a^2\log(k+1)$ by telescoping. Bounding both counts separately by $C/k$ would still leave the cancellation unresolved.

## 3. The pointwise step in 90

**Proved conditional on the scale and ray estimates of 81, (CY8) of 85 and (PR4) of 84.** Use the centered potential $Z(j,t)=B((-j,j-t),0)-dj-bt$ of [85, lines 3–12](../work/numerics-busemann-brownian/camp-c1/results/85-current/proof.md#L3), where $b=\mu_2$. Write $F(j,t)=Z(j+1,t+1)-Z(j,t)$. Stationarity and symmetry of covariance give
$$
 c(k)=\operatorname{Cov}(F(0,T),F(k,T+k)).
$$
For a vertical step use station displacement zero in place of one throughout.

Take the first dyadic $T$ with $W=w_T\geq R/\log^{P_0}(2+k)$, where $R=(1-v)k$ for horizontal steps. Width comparison gives $W\asymp R/\log^{P_0}(2+k)$. From $c\sqrt T\leq W\leq C T^{1-\lambda}$ one has $T/k$ growing at least as a positive power and $T\leq Ck^2$. Thus the widths for durations from $T$ through $T+2k$ are comparable. Denote conditional expectation given the past through layer zero by $U$. Pin the profile separately in each cut interval. Only differences at the cut are needed.

The two moving strips of radius $R/5$ are deterministic and disjoint. By [78, the prescribed ray estimate](../work/numerics-busemann-brownian/camp-c1/results/78-uniform/tex/kernel.tex#L74) extended in 81, choosing $P_0$ sufficiently large confines all four winning paths up to errors smaller than every inverse power of $k$. The unit offset at an endpoint costs at most one in the transverse coordinate. Restricted scores have polynomial moments by bounded weights and [78, (5.9)](../work/numerics-busemann-brownian/camp-c1/results/78-uniform/tex/match.tex#L120). Conditional independence of the restricted variables $F_i^*$ comes from the product law of the fresh layers. No conditioning on successful localization is admissible or needed.

**Clarification at [90, line 183](../work/numerics-busemann-brownian/camp-c1/results/90-insertion/proof.md#L183).** First take the full stationary $F_i$ and a full copy $F_i'$ with independent stationary input and common fresh layers. Then $U F_i'=0$ after averaging both the new input and the fresh layers. Conditioning on both inputs would not justify this equality. Exact centering is also unnecessary for the restricted copy. With $\mathcal H$ the original past enlarged by the new input, conditional Jensen gives
$$
 \|U F_i^*\|_4
 \leq \|F_i^*-F_i\|_4+
      \|\mathbb E[|F_i-F_i'|\mid\mathcal H]\|_4 .
$$
Use [85, (CY8), lines 85–112](../work/numerics-busemann-brownian/camp-c1/results/85-current/proof.md#L85) with $h=1$ and $e=1$ or $0$. The two inputs pinned at a common station have maximum discrepancy of fourth norm at most $C\sqrt W\log^P(2+k)$ on the specified interval by (5.9). Hence each predictor has fourth norm at most $C k^{-1/2}\log^P(2+k)$. The additional hypothesis (CY2) for long characteristic currents never enters.

The signed difference $\Delta$ of the joint law of the two cut profiles and the product of its marginals has total mass in variation at most $2C k^{-\epsilon}$ by [84, (PR4)](../work/numerics-busemann-brownian/camp-c1/results/84-prediction/proof.md#L37). The gap between the intervals is at least $3R/5-O(1)$ and their total span at most $7R/5+O(1)$. For the restricted predictors $f,g$, Cauchy–Schwarz against $|\Delta|$, then domination by the sum of the two probabilities, gives
$$
 \left|\int fg\,d\Delta\right|
 \leq 2\sqrt C\, k^{-\epsilon/2}\|f\|_4\|g\|_4 .
$$
This proves the claimed decay with $\theta=\epsilon/4$ after absorbing log factors. No estimate of the law at a meeting in 90 §§1–3 enters the covariance bound.

## 4. Independent deduction from variance and changes of input

**Proved conditional on the uniform scales, ray confinement, (5.9), (CY8) at one step and the axis variance estimate of [81, (Z3)](../work/numerics-busemann-brownian/camp-c1/results/81-diagonal/proof.md#L21).** This proof only needs the preliminary density estimate in [83, lines 38–40](../work/numerics-busemann-brownian/camp-c1/results/83-smoothing/proof.md#L38) through the proof of (CY8). It avoids (SA1), (TS1), (PR4), both interval formulas and the functional limit. Let $0<\eta<1$ satisfy $V_1(n)=\sigma_1^2 n+O(n^{1-\eta})$.

Keep the same $T$ for all $0\leq r\leq k/2$. The strips in Section 3 can still have radius $R/5$ since the transverse separation only increases. By conditional independence followed by contraction back to the full predictors,
$$
 c(k+r)=\mathbb E\big[(UF(0,T))(UF(k+r,T+k+r))\big]+O(k^{-10}).
$$
The full predictors have mean zero. By [78, lines 3–8 of shift.tex](../work/numerics-busemann-brownian/camp-c1/results/78-uniform/tex/shift.tex#L3), the cut profile modulo constants depends only on the past, and its difference law is invariant under space and time shifts. Write $p_i=Z(i,0)$ with the pin at zero. To compare the second predictor at two lags, first evolve the input for $r$ extra independent layers, obtaining $\widetilde Z$, and put $p_i'=\widetilde Z(i+r,r)$. Both inputs therefore have stationary differences and are jointly independent of the common future slab. Use this slab for $p,p'$. Shifting the slab horizontally by $r$ preserves its law. Averaging over the extra layers gives exactly the second predictor at lag $k+r$, as in the coupling of [85, line 124](../work/numerics-busemann-brownian/camp-c1/results/85-current/proof.md#L124), here with horizontal displacement $r$.

For $r\geq1$, each $p_i'-p_i$ has the law of a centered horizontal block sum of length $r$. Keep these relative pins. For the polynomially many sites of the interval $I$ in (CY8), use (5.9) with moment order $\lceil C\log(2+k)\rceil$ to obtain
$$
 \left\|\max_{i\in I}|p_i'-p_i|\right\|_2\leq C\sqrt r\log(2+k).
$$
Applying (CY8) at duration $T+k$ to the final unit step, then averaging over the extra layers, bounds the second predictor difference in second norm by $C\sqrt r\,W^{-1}\log^P(2+k)+O(k^{-10})$. Cauchy–Schwarz with the first predictor proves
$$
 |c(k+r)-c(k)|\leq C\sqrt r\,k^{-3/2}\log^P(2+k)+O(k^{-10}).
$$
For $1\leq h\leq k/4$, take blocks $[0,h)$ and $[k+h,k+2h)$ of integer indices. The coefficient of $c(t)$ in their covariance counts pairs $t=k+h+j-i$. Expanding the variances gives
$$
 \frac{1}{h^2}\sum_{i,j=0}^{h-1} c(k+h+j-i)
 =\frac{V_1(k+2h)-2V_1(k+h)+V_1(k)}{2h^2}
 =O(k^{1-\eta}/h^2).
$$
The linear term cancels. The lags in the sum range from $k+1$ to $k+2h-1$, so every comparison above is applicable. Take $h=\lfloor k^{1-2\eta/5}\rfloor$ at sufficiently large $k$. The average and the price of replacing it by $c(k)$ are both at most $C k^{-1-\eta/5}\log^P(2+k)$. In particular $\theta=\eta/6$ works. This gives $\sum_{k\geq1}|c(k)|<\infty$ for each fixed interior direction covered by the inputs.

## 5. What was checked upstream

**Conditional review of [81, lines 39–126](../work/numerics-busemann-brownian/camp-c1/results/81-diagonal/proof.md#L39).** The following are checks of the changes needed at zero slope and of the deduction from the cited estimates. They leave the underlying profile and multiscale lemmas as inputs.

* In [80, lines 36–129](../work/numerics-busemann-brownian/camp-c1/results/80-contraction/proof.md#L36) the lifted area uses the signed identity underlying [64, (L4)](../work/numerics-busemann-brownian/camp-c1/results/64-lift/proof.md#L28). The extra width at height $Y=q+\beta$ is $q+B-\max(p+B,Y)$ for $q>p$ in the indicated range. The bounded lift only adds $B$ to the envelope in the remote boundary estimate. The local contraction moves $O(R^2)$ coordinates with perturbation Lipschitz constant $O(\theta R^2)$, so $\theta=b_0R^{-4}$ keeps the Jacobian bounded below. The resulting logarithmic lower bound precedes the power convergence argument. No positive diagonal limiting variance is assumed there.
* In [65, (E5)–(E8)](../work/numerics-busemann-brownian/camp-c1/results/65-records/scales.md#L47) growth applies forward from the earlier record $u$. In 81 this gives $2^{\eta_0(m-u)}\leq C W_m/W_u$ while $(W_m/W_u)^{1/2-\lambda}\leq C(1+m)^4$. Thus $m-u=O(\log(2+m))$. Counting bounded increases of the running maximum gives a positive fraction of records in each fixed band. The earlier-height inequality at $u$ gives the sublinear power bound on widths. The comparison for (E8) uses the compact-label part of [26, lines 26–31](../work/numerics-busemann-brownian/camp-c1/results/26-records/smooth.md#L26).
* For 81, lines 78–98, the slope lower bound $c n^{-\gamma/2}$ dominates the distant error $32 n^{-\gamma}$. The bound (Z7) vanishes for $\gamma<\omega/8$. In the strict deficit calculation at [68, lines 106–121](../work/numerics-busemann-brownian/camp-c1/results/68-counts/proof.md#L106), the error relative to $A_T$ is $O(W^{-\omega/2}\log^4(2+W))$ after fixing the small separation fraction. The separation comparison in 69 uses two independent arrays at the same label at each size, which allows the label to vary along a deterministic subsequence.
* In 81, lines 105–107, irregular spacing of records requires care. The cap in [71, lines 71–86](../work/numerics-busemann-brownian/camp-c1/results/71-history/boundary.md#L71) loses at most $C m_0 N/\log_2 D_{\max}$ levels by telescoping log widths. One can choose the cap before the fixed lag. The auxiliary smaller record for routing is chosen inside each parent by (E13). It need not be the next reporting level. The larger common region in [78, lines 62–65](../work/numerics-busemann-brownian/camp-c1/results/78-uniform/tex/hidden.tex#L62) is needed in applying [70, lines 47–62](../work/numerics-busemann-brownian/camp-c1/results/70-routing/meeting.md#L47). The lower competitors stay in the smaller region while the upper path bounds hold on the product realization. The overlap integral in [72, lines 137–180](../work/numerics-busemann-brownian/camp-c1/results/72-overlap/comparison.md#L137) sums over descendants under one common prefix law. Exactly one cell contains the meeting.
* In [73, lines 40–123](../work/numerics-busemann-brownian/camp-c1/results/73-martingale/proof.md#L40) the density of the retained mass is the martingale. Clipping alone would not give the martingale property. The first acceptable fine report is a stopping rule, so the retained density at every principal level is at most $n^{6\zeta}$. The loss in the squared difference is $O(n^{12\zeta-\eta_1}+(\log n)n^{6\zeta-10})$. The principal comparison fixes $\eta_1$ before choosing $\zeta<\eta_1/48$. For Section 4 of this note, convergence of the mass at the constant test suffices. The estimates for general test functions are unnecessary.
* Once $|V(k)-V(k-1)-D|\leq C k^{-\eta_0'}$ on the antidiagonal is established, the logarithmic lower bound at one sufficiently large common $k$ gives $D>0$ uniformly. The scale match then improves to $A_m\asymp\sqrt{w_m}$. The projection in (Z9) has second norm error $O(k^{(1-\omega)/2})$. Its variance cost by Cauchy–Schwarz is $O(k^{1-\omega/2})$, sufficient for Section 4.

**Conditional review of 82–85.** The vector estimate [82, (SA3)](../work/numerics-busemann-brownian/camp-c1/results/82-approximation/proof.md#L20) uses the proof of (Z6) and the per-station bound in (M14). The scalar statement alone does not state this extension. In 84 the two disjoint Brownian intervals must be pinned separately before disintegrating. For the shorter proof the needed density bound comes from the negative event in [78, lines 29–43](../work/numerics-busemann-brownian/camp-c1/results/78-uniform/tex/density.tex#L29). After freezing a winning path the remaining constraints are convex and decreasing. Positive association preserves the lower bound for the negative event. Log concavity and a left secant give the conditional density bound with no factor inverse in the probability of selecting the path. In [85, lines 60–81](../work/numerics-busemann-brownian/camp-c1/results/85-current/proof.md#L60) the bracket length is measurable on the later layers. Its expected size follows from the outer secants of the concave mean kernel. These observations allow summation over the frozen paths. The maximum of the two input profiles shifted by a scalar in lines 104–110 then yields (CY8).

**Limit of this audit.** I checked the indicated interfaces and power calculations, including the zero-slope changes. This does not constitute a full verification of all the older estimates in 19, 20 and 26, the entire simultaneous event construction in 65–72, or the separate integrated manuscript 92. For a review confined to absolute summability the main remaining target is the constant-test case of (Z6), including the uniform frequency and overlap inputs to (M4) and (M10). The variance remainder in (Z3) and the one-step predictor argument suffice after that.

## Appendix. A check below the summability threshold

**Proved conditional on (Z4), (E1)–(E5), (5.9) and the ordinary record estimates [67, (K1)–(K2)](../work/numerics-busemann-brownian/camp-c1/results/67-kernels/regularity.md#L15) and [67, (K13)](../work/numerics-busemann-brownian/camp-c1/results/67-kernels/density.md#L36) at the direction under consideration.** One can obtain $|c(k)|\leq C k^{-1}\log^P(2+k)$ without the limiting variance or the report comparison. Here is how to avoid using all-height estimates that might depend on them.

Let $L=\log(2+k)$. Take the first dyadic index $m$ for which $W_m\geq k/L^M$ for a sufficiently large fixed $M$. By (E1) and (Z4), $W_m\asymp k/L^M$ and $m=O(L)$. Take a running maximum index $u\leq m$ of $F_j/\bar W_j^\lambda$ as in 81, with $0<\lambda<1/3$. By (Z4) and maximality,
$$
 k/L^{M+C}\lesssim W_u\lesssim k/L^M,\qquad C=4/(1/2-\lambda).
$$
At the record $T=2^u$, (E5) gives $W_u\lesssim T^{1-\kappa}$. Hence $T\gg k$ and $T\leq C'k^2$. Both durations of Section 3 lie within a fixed factor of this record and are themselves records with adjusted constants by [65, line 77](../work/numerics-busemann-brownian/camp-c1/results/65-records/scales.md#L77).

Write $W=W_u$ and $A=F_u$. For each output place the transverse origin on its characteristic line. Uniformly over feasible input sites at scaled distance $y$ from that line, the centered input relative to the nearest pin is bounded by $C L^2\sqrt{W(1+y)}$ outside errors smaller than every power of $k^{-1}$. Use (5.9) at moment order $\lceil L^2\rceil$ and a polynomial union. The score from the pin is at least $-L^{P_1} A$ and the score of every path of scaled diameter $z$ is at most $(L^{P_1}-cz)A$ by (K1)–(K2), for a large fixed $P_1$. Since $y\leq z$ and $\sqrt W/A\leq C L^4$, a winning path has $z\leq C L^{P_2}$ for a fixed $P_2$. Choose $M>P_2+2$. This proves the needed localization at the record with only logarithmic losses.

For the one-step predictor, the conditional density argument above uses (K13) instead of the all-height negative event. The fixed-pair and confinement bounds in the proof of (CY6) use (K1)–(K2) at this same record. The profile oscillation bound in (CY8) can be enlarged by $C L^4$ in units of $A$. For $h=1$ the later endpoint has just two possible parents. Thus the order comparison uses adjacent stations. All radius enlargements cost fixed powers of $L$ and the required polynomial lower thresholds on $T$ hold. The second norm of each predictor is at most $C L^P/\sqrt W$. Conditional independence in the disjoint strips and Cauchy–Schwarz alone now give the claimed bound. The power improvement past $1/k$ in Section 4 needs the extra variance information.
