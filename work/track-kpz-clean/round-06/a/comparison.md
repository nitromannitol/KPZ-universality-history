# Stationary rows, local estimates and the comparison

This comparison concerns [the assembled text](../../manuscript/round-06/lpp.tex), the copy with 1,848 lines read at 22:08 UTC. Line numbers refer to that copy. The equation names below are its LaTeX labels. The additional arguments are my own checks. Claims using the later comparison or the limit argument are conditional on the stated inputs.

**Conclusion for §§1–6, proved under the stated one-site hypotheses.** The two powers enter after the variance insertion. Insertion uses differentiability, the axis moment bounds and convergence of one deterministic sequence of endpoint differences in first mean. None of those inputs requires a power estimate on ratios of widths or strict curvature. Two outer slopes suffice at every age, also with independent stationary inputs on a common interval of fresh layers. In the signed case the oriented area proof works including the atom of negative mass in the averaging measure. The assumption on the distribution function enters the comparison of priced maxima. It also gives the lower-tail residual estimate in the signed appendix, which can instead be imposed directly.

The short version can retain the proof in the current order. I recommend using the one-sided loss below, the stronger formulation of confinement for nearly maximal paths, and the integral over fresh marks of [B, §2](../b/proposal.md#2-reports-and-comparison-of-measures) in all cases. The latter costs one integration sign and removes a distinction between the bounded and signed proofs. For a theorem covering rough laws, keep the row and geometry proofs common, then separate the two comparisons of priced maxima. The hypotheses for the second comparison are stated below.

## 1. The launch and the stationary field

**Checked and proved.** In lines 124 and 213 one needs $p-m$ bounded below on the compact slope interval. From the two independent boundary sums at $(n,1)$ and the supporting inequality $g(n,1)\le np+b(d)$, equality $p=m$ would imply $b(d)\ge m+c\sqrt n$ for every large $n$. Interchange the axes to get $b(d)>m$. Both functions are continuous, so the gap is uniform. Writing $z=v/(1-v)$ at a contact gives $g(z,1)-pz=b(d)$, with all such $z$ uniformly bounded. This proves the equality and the truncation used for the means.

In the bounded launch calculation lines 154–167, the two marks are independent of the map to which Green's formula is applied. In particular the arrival at $r+1$ must be left out of the left environment. The last entry there is $y_r$, as supplied by the given rule. The two graphs may cross and either may give the lower boundary. The oriented integral in line 164 covers both orders. After subtracting $\sup\phi$, removal of the first correction increases the right side and is valid. In line 188 replace “off the finitely many ties” by “at parameters where the two maxima are differentiable.” In fact ties of identical affine offers can persist on an interval, while a finite maximum of affine functions has only finitely many breakpoints. At each differentiability point all maximizing affine offers have the same derivative. Choosing ordered maximizing origins gives a nonpositive derivative for $Q_j-Q_i$. This proves the interpolation argument without an atomlessness requirement. In Figure 1 the second curve in the time-layer drawing should end at $(8.3,0)$, so both curves have the common end of line 618.

**A minor precision at the limit, proved.** Use the following in lines 206–215.

> At depth $r\ge1$ the lower row satisfies the horizontal recursion too, so horizontal use of this row after taking its input price cannot improve the maximum. We may therefore use the arrival kernel with this lower row included for horizontal moves. There is no assumption that $B_l$ is independent of the kernel. After truncating and resetting $B_l$ to zero, all sites are ordinary independent arrivals. The mean $m_k$ is the same at every depth.
>
> Extend the field by $pi$ at sites of nonpositive depth. At each fixed finite list of sites the shifts placing any of them at depth zero or below are a bounded initial set of shifts. They give finite moments by the fixed-depth path bound. All other shifts have the uniform increment bounds. Thus finite differences are uniformly integrable and their means pass to the limit. At each fixed shift the profile differences on a time slice use only weights at or before that time, while the law of the later weights does not depend on the shift. This gives independence first for finite lists after averaging and then in the limit.

An arbitrary extension, without any moment rule, suffices for weak convergence of the bounded continuous tests. It need not preserve uniform integrability. For example assigning the same random variable of infinite first moment at negative depth would invalidate that step for an increment crossing the boundary. Choosing the plane resolves this point.

## 2. The order of the comparisons

**The stopping times and loss bound, proved.** At the earliest end of a passing segment in lines 259 and 273 all layers after that end are fresh. The backward stop is on the new relaxed event ending at the final cut. It uses precisely the arrivals strictly after the prospective start cut, so the arrival on this cut is fresh for the prepended trial. For an ordered list of tests in line 283, take the earliest possible end for the first specified test after the preceding stop. Any witnessing list has its next start at least this late. The remaining tests are then possible in the unused future. This justifies the factor $10^{-12k}$ even though the paths are selected from the array.

In the cell estimate, the second start in line 277 is $i'+y-c_T$. Since $a_T(c_T)\le A$, convexity gives $a_T(y)\ge c D M A$ using the first excluded point at distance at most $W$ from $c_T$. All constants in this step before the choice of $M$ are independent of it. Indeed the tail in the prescribed-pair estimate uses only $U_h,V_h,A$, and the factor $M+1$ in the larger-cell Markov bound is absorbed by requiring $\epsilon D$ large. In line 283, with fewer than $l/4$ successes the total of the completed scores is at most $(2l/4-3l/4)HA=-lHA/4$, and on the exceptional lists the penalized score is at most $4H(l+1)A$ in raw units. This is sufficient to sum the exponential tail.

**One selected path, proved.** Keep the short convexity proof in lines 295–302 and [the selection note](../../synthesis/06-selection.md#a-shorter-estimate-using-convexity). For either sign of the weights, including atoms, one can replace the path count in line 295 by the following.

> For a compact family of slopes whose contact values stay below the upper endpoint $b_*$, fix $a$ strictly between their largest contact value and $b_*$. Let $w$ be the velocity of the chosen free optimizer. Uniform shape convergence over its possible starting points, and a trial at a rounded contact, give $\psi_d(w)=o_{\mathbb P}(1)$ uniformly on this family. The contact graph is compact, so $f(w)<a$ by a fixed margin with probability tending to one. Uniform shape convergence again gives the raw sum at most $aT$ on an event of probability tending to one. For a counted site $z$, resampling it to an independent $Y'$ gives a product of changes bounded below by $\mathbf1_{\{z\in\pi\}}(Y'-Y_z)_+^2$. Sum in the tube and apply Jensen on the confined path with this raw sum. This gives twice the covariance at least $T\mathbb E(Y'-a)_+^2/2$.

For bounded continuous weights the exponential count already printed is shorter. The alternative uses only convergence in probability, including for the random winning station.

**A one-sided low event, proved.** At lines 305–311 take $A$ sufficiently large and $\max_{h\le T}\mathbb E K_h(c_h)^-\ge A/2$. This last assumption is automatic for the bounded definition at large $A$. Replace $A-1$ by $A/2$ in the argument and keep the construction up to the probability $p_0/2$ for one pair of $W_u$-site windows. The following gives the extension.

> Prescribe one interval of $W_T$ starts. By the moving-window estimate the probability of a score above $-A/8$ from here to a station more than $L W_T$ from the moving center on the final cut is below $1/2$ for fixed large $L$. For the nearer stations cover both windows by intervals of $W_u$ sites. Only a bounded number are needed since $W_u\ge a_0\epsilon^2 W_T$. The decreasing events for these pairs and for the distant stations have a joint probability bounded below by positive association. Thus the other end can be left free. The proof with the terminal interval prescribed uses the other endpoint version of the same moving-window estimate. By covering an interval of length $RW_T$ with at most $R+2$ windows and applying positive association again, the probability is at least $\exp[-C_{a_0}(1+R)]$.

At line 354 apply this to just the terminal $j$. At lines 432–436 impose the losses on each successive interval from the entire larger window on its own starting cut, with center moving at velocity $v$. The cost in the exponent is at most $C K R^3(1+R W_T/W_m)\le C_K R^8$. The conditions preventing profitable exits and bounding the score of the unused remainder are decreasing as well. Their probabilities exceed $1/2$ by taking $C_1,C_2$ large before choosing $K$. The accumulated loss is at least $c\sqrt K R A_T$. Thus (low) holds with power $8$ and the same threshold $T\ge C R^4$.

**Confinement, proved.** I suggest the following strengthening at lines 335–345 because it is also what the later age and position arguments use.

> For $1\le h\le T$, put $i_0=j-c_h$. Whenever $\sqrt W\le C_0 A$, the two maxima $V_j,J_j$ have absolute value at most $Cz A$ and every candidate within $zA$ of its respective maximum stays within $CzW$ of the line of speed $q$ through $j$, except with probability $Ce^{-c\sqrt z}$ at $z\ge1$. In fact for some $c_1>0$, simultaneously on all paths to $j$ with moving diameter $D_\pi$,
> both offers divided by $A$ are at most $Cz-c_1D_\pi/W$. Use the moving-window bound and sum the spatial bounds over doubled shells about $i_0$. On $lW\le |i-i_0|\le2lW$ the error probability for the profile threshold $(z+\delta l)A$ is at most $C\exp[-c(z+\delta l)/\sqrt l]$, and $(z+\delta l)/\sqrt l\ge c_\delta(\sqrt z+\sqrt l)$. The term $\delta l$ is absorbed for small fixed $\delta$ since $|i-i_0|\le D_\pi+2W$. The single trial at $i_0$ scores at least $-Cz A$ with exponential error by the prescribed-pair bound, and has zero profile correction. This proves the assertion. Now use $h=b_T$ in the comparison of independent copies.

For the floor at $-LA$ the second norm of the restricted variable is at most $C(1+L)A$. The polynomial factor in the exceptional expectation is absorbed by decreasing $c$ in $e^{-c\sqrt L}$. This yields the contradiction in line 354 with the order of limits as printed.

## 3. Insertion and the powers

**Direction and reflection, proved.** The directional sandwich in lines 362–364 works before uniqueness of the contact. The bracket contains the middle difference because at a recovering target from $x$ that difference is at most the departure difference, whereas at one from $y$ it is at least the departure difference. The exterior brackets apply to both targets. Thus each nonnegative width has mean tending to zero. Its countable infimum is zero almost surely for every edge, which gives the fixed-slope simultaneous claim. For first mean, choose disjoint neighborhoods of the two exterior contact intervals, separated from the middle one. An equality path hitting the wrong side would have either a linear deviation of its stationary increment or a linear excess above the point mean. The first has probability $Ce^{-c\sqrt l}$ by moment order $c\sqrt l$, the second the same bound or better by layer concentration, with a polynomial count of terminals. Cauchy–Schwarz against the crude second norm $Cl$ suffices. This does not require differentiability at any larger order.

For use here and in lines 1213 and 1220 I would add the following two sentences.

> Swapping the two axes sends slope $d$ to $-d$ by symmetry of $f$, and spatial displacement $k$ on a layer to $-k$. Thus for those slopes the same-layer variances agree by stationarity. For $d<e$ the corresponding uncentered row increments are ordered increasingly on the common array, since the reversed departure differences are between ordered starts and decrease in the target station, while the contact intervals are ordered decreasingly.

Use these statements at two fixed slopes at a time. No uncountable simultaneous construction is needed.

**Insertion, proved.** The terminal correction has the indicated sign. At a fixed source $a$,
$L(a,z)=\widehat L(0,z-a)+\omega_a-\omega_z$
and $L(a,z-e_2)=\widehat L(e_2,z-a)+\omega_a-\omega_{z-e_2}$ for the same reversal. The two reversed scores have a first-mean difference approximation with a fixed law, since the sequence of terminal arguments for the reversed calculation is deterministic. For the decoupling use bounded cylinder approximations to the truncated centered term and the limiting test. They are independent for all sufficiently large targets.

The map at lines 385–389 is injective even between the two different source times. Before the later source appears the earlier one either reaches only stations strictly below $r$ or has only right labels. After that the first right station never decreases. A switch on the geodesic from $C_0$ must be vertical, as its right child would remain right. Its decision may use later arrivals of this geodesic. The missing site's weight is still independent because the entire explored set through the last departure layer is chosen predictably, with neither of the two possible preimages exposing the missing weight. This concerns the two paths in array zero, without conditioning on an optimizer of array one. In line 412 one can make the price cancellation explicit.

> After subtraction of the mean of the trial from $A_0$ on both sides, $\mathbb E[M(z)-G]$ tends to $H_{r,u+1}(s)-H_{r,u}(s)$ by first-mean convergence, since the change in $m_0$ is $q_0$. The other indicator has a weight-measurable limit in array one because the entire reachable part of array zero is constructed from that one array. Approaching an exceptional $s$ from below includes all ties on the weak side.

This proves the strictly positive increment for $k\ge1$. The first difference at $k=1$ in (mass) uses the exact translation identity separately. The additional strict inequality $D>d^2$ still depends on the comparison.

**A common two-trial estimate, proved.** Lines 419 and 659–663 can be joined. Move the conditional Jensen inequality from 659–662 to 419. It uses only independence of the pinned profile and fresh layers. With $Z_i=H_i(0)-H_0(0)-di$, pin at $-y$ for endpoint zero. The centered stationary maximum has mean zero, so
$$
  a_T(y)\ge \mathbb E(Z_{-y'}-Z_{-y}-a_T(y')+a_T(y))_+ .
$$
At opposite ends of $I_T$ this implies $c\sqrt{W-1}\le 2MA$ for $W\ge3$ by the moment interpolation. With the minimizer of $a_T$ and a displacement $\lfloor\epsilon W\rfloor$ towards the farther end, it gives $\min a_T\ge c\sqrt{\epsilon W}-3M\epsilon A\ge c'A$. Use the latter only after the first step has given $W\asymp A^2$. In §6 the clipping and spatial oscillation arguments then finish (loss) directly.

**Power audit, proved.** Lines 359 and 419 use no ratio bounds. In particular $W^3\ge c TA^2$ follows from multiplying $A^4\le CW^2$ by $W$ and using $T\le C A^2 W$. The loss event preceding the upper comparison is restricted to a maximizing height for the ratio $A_T^2/W_T$. Once both constant-factor bounds on this ratio are known, (record) holds for every height with fixed $a_0$. Dilation gives (linearwidth) before either power. Line 439 then uses one path and independent low events at a fixed radius, whence doubling and the lower power. There is no conditioning on that selected path when multiplying probabilities.

In lines 446–451 there is a slightly sharper short estimate. Keep $s=A/T$, $e=(d+f'(x))/2$, $\delta=|d-e|>0$ and choose a contact $z$ of $e$. The tangent at $z$ gives $\psi_d(z)+\delta|x-z|\le2s$. On the side opposite $x$, $\psi_d\ge0$ implies $\psi_e(y)\ge\delta|y-z|-2s$. On the other side use the tangent of $\psi_e$ at $x$ with absolute slope $\delta$ and nonnegative value to get the same bound. Thus $V=A_T(e)$ satisfies $V^2\le C(V+2A)/\delta$ by (width). If $\delta W/A\to\infty$, then $\delta A\to\infty$ by $W\asymp A^2$, so $V/A\to0$. At $y=c_T(e)/T$ the cost of reverting to $d$ is at most $V+4A$. Markov now contradicts (low) at fixed radius 10. The original $6s$ and $V+8A$ also suffice. The contraction of lengths gives the upper power because at successive heights $h,B'h$ one has $\ell_d(s_{B'h})\le(1+c_0)^{-1}\ell_d(s_h)$. The constants in (width) occur only at the endpoints. For bounded initial heights one starts at the first sufficiently large height in the same geometric progression.

At lines 458–464 the two tangent lines meet between their contacts. The affine error is bounded by the slope difference times the distance to this crossing. Thus (neighbor) is valid at every smaller velocity offset as well, which is needed for the finite comparison paths in §8. All slope changes used to obtain the powers tend uniformly to zero on the fixed compact set. The powers at changed slopes then use the minimum exponent for one compact enlargement.

## 4. Space, age and positive scores

**A possible deletion, proved.** The proof of (pair) at lines 466–479 is correct, including when $U=0$ since then $T<(C_0R)^{1/\kappa}$. There is a shorter alternative. The proof of Proposition 4.1 uses only (negative), (path), (width), (confined), (neighbor), (linearwidth) and (powers), independently of (pair). Move (pair) to its end with power $P_0$ in place of $1/\kappa$.

> For each feasible displacement within $RW_T$ of its characteristic, the negative part has expectation at most $C(1+R)^{P_0}A_T$ and an exponential tail in these units. Indeed enlarge $R$ by a fixed factor so the error in the simultaneous estimate is below $1/2$ and apply (negative) with $r=1/2$. If $T$ is too small for that estimate, a deterministic trial has expected loss at most $CT$, giving the required initial probability by Markov. Apply (negative) again.

Each subsequent invocation in lines 547, 663, 897, 1282, 1297 and 1349 uses a fixed radius. Even the power $P_0$ can be retained in the rough comparison, by taking a correspondingly smaller exponent for allowed jumps. For the spatial transfer at line 524 use the bound before relaxation to $R^{P_0}$. With $N\le CR^{3/\kappa}$, the multiplier from the two stationary profiles and the linear change of plane is at most $C R^{3/\kappa+3}$. Multiplying by $(CR)^{\kappa/4}$ still fits in $R^{P_0}$. It would be insufficient to apply the already relaxed bound and then multiply by $R^{\kappa/4}$ without this observation.

**The high event and priced maxima, proved.** A positive prefix or suffix in line 541 is sufficient. In fact the moving-window bound at duration $H$ makes each of the two discarded pieces score at most $\epsilon F_0/32$. A segment swallowed entirely by inward rounding would have been covered by at most two such pieces, impossible at the prescribed score. The remaining segment has length at least one mesh gap. All the score estimates are simultaneous before making the choice. Formula (gain), endpoint correction by deterministic concatenation and final confinement follow. The only use of $\log F$ here is for the convex inverse in the priced-maximum lemma. In the interior it is strictly increasing since a flat portion at a negative value forces constancy to its right by concavity and monotonicity. Continuity at finite endpoints and local Lipschitz continuity in the interior give absolute continuity of $F$. The quantile proof of marginalization and both secant bounds require no higher integrability of the density. Empty restricted families contribute no mass to finite intervals. Conditional use in a tube means conditional on prices and family under independent sampling of all counted sites. It does not require independence of prices from the exterior of that tube.

**Two-site formulas and age, proved.** For lines 602–623 define $m_a$ with the initial pin held fixed through its entire translation. The triangle is empty if $q\le p$, even for a decreasing edge, since then $\max(p+a,z)$ is constant. Otherwise, at ordinate $q+\beta$ the width is $q+a-\max(p+a,q+\beta)$ for $0<\beta<a$. The two required ordered wins survive removing the addition on the left because only their competitors are lowered. The area-null affine tie lines can be ignored even for atomic arrival laws. The station of the first mark must be in $[-s,0]$ for terminal zero. The area of the second pair of curves has the opposite sign. In the signed case replace line 622 by
$$
 \mathbb E\big[(\mathbf1_{\{u<w\}}-\mathbf1_{\{u<0\}})
 (\mathbf1_{\{v<U\}}-\mathbf1_{\{v<w\}})\big]=-k_F(u,v),\qquad u,v\in\mathbb R .
$$
The extra term integrates to zero by exchangeability. The area is at most $(|w|+|U|)^2$, so the identity survives with finite second moments. The mark law is recovered by Fubini, as below.

The total variation in line 633 is bounded even though the translation is not monotone. On a positive change, advancing other decreases can only lower the competing maximum. After all such decreases the positive changes telescope between two values each at distance at most $U_j$ from the original maximum. Reversing the curve gives the negative bound. For the age comparison choose independent pinned inputs at the middle slope twice and once at each outer slope, all independent of the common $n$ layers. The two middle profiles are used only to center the integral by the conditional mean. At $U=\lfloor n^{3/4}\rfloor$, (powers) gives $qn/\max(W_n,W_n(e'))\ge c n^{\kappa/4}$. The stronger confinement estimate above and the logarithmic bound for $U_i$ order every intermediate maximizing origin relative to the two outer ones. For the comparison between terminal stations $i$ and $i+1$, the lower bound switches the high-velocity path to $i+1$ with the middle path to $i$. Its exchanged prefix is admissible with the original input price. The other sign gives the upper bound. The width has unrestricted mean $e_--e_+\le C/\sqrt{W_U}\le C n^{-3/16}$ where $e_\pm=f'(v\pm q)$. Restricting to the good event adds at most $Cn^{-6}$ by Cauchy–Schwarz. Multiply by $4U_j$, use fourth moments on the exception, and telescope after pinning the outputs at $j$. This gives (age) as printed. The equality $\mathcal D_{0k}^{\ge n}(1)=-M^0_{k,n}(\varphi_k)$ follows by subtracting the finite identity from its limit. No additional stationary slope or prior variance-rate estimate is used.

## 5. The signed row and a shorter case

**Residual tails and atoms, proved.** For continuous log-concave $F$, the right-hand condition (survival) and a shift with $m>0$, $0<F(0)<1$ give both inequalities of (residual). The secant of $\log F$ from zero to a larger value has strictly positive slope. Every secant to its left has at least that slope. The upper residual inequality follows by iteration at fixed $b$ with $CS(b)<1/2$. These imply an exponential moment of $|Y|$. For a rough signed law impose the left residual inequality explicitly in addition to (survival). The arguments are unchanged with atoms except in line 1751. For the median $M$ use
$$
 \sum_i S(r_i)\le\log 2,\qquad \sum_i\mathbb P(Y\ge r_i)\ge1/2 .
$$
The first follows from the product of the $F(r_i)$ and the second from a union bound. A lower bound on $\sum S(r_i)$ would fail at the upper atom of a Bernoulli law of parameter $3/4$ with one offer, for which $M=1$ and $S(1)=0$. When all $r_i>t/2$, take upper arguments increasing to $r_i$ in the residual bound starting at $r_i-t/2$. This gives $\sum S(r_i-t/2)\ge c e^{c't}$. This repair covers atoms at either endpoint and gaps. The upper bound at a finite upper endpoint in line 1748 uses absence of an atom and has to be replaced by the nonsaturation condition in that case.

**A single shift for a lower bound on the weights, proved.** If the law is bounded below, one can use lines 154–194 instead of lines 1755–1813, even for unbounded upper support. This includes an exponential plus arbitrary independent bounded noise.

> Translate the law to have positive lower endpoint. Condition (survival) persists with changed constants. Indeed for a positive shift $l$, arguments $u,v\ge l$ reduce to the original inequality at $u-l,v-l$ after increasing $a$ if necessary, and for $u<l$ one bounds the first factor below by $S(0)>0$ in the original units. The other small argument is identical. For the translated survival $S_1$, (residual) and (survival) give $S_1(u+v+L)\le S_1(u)S_1(v)$ for a sufficiently large fixed $L$ and every $u,v\ge0$. Add this $L$ to the weights and to the launch slope. The new survival $S_2$ satisfies $S_2(x+y)\le S_2(x)S_2(y)$ for $x,y\ge0$, by taking $u=x-L,v=y-L$ when both are nonnegative, and by monotonicity when one factor is one. Thus the multiplicity at line 167 is nonnegative exactly as required. The fixed-depth path bound uses the exponential moment, and the area integrals for bounded derivative use only the second moments of $w,U$. The positive total variation and the tangent test in the original proof still apply.

**Signed orientations, proved.** I checked lines 1755–1813 also when $q=h_{r+1}<h_r$ or $w<0$. The starting point $\max(c_0,h_r-l)+U+l$ is necessary since the previous row can exceed $c_0$. For fixed $u,v$, the two marked entries after removing the added plane are $B+u+l,B+u+v+l$. Their difference is fixed and any competitor increases by at most the same amount. Thus the determinant times $\psi''$ does increase weakly at fixed $u,v$, including for $\theta<0$. At fixed $t,z$ it decreases weakly. The shifts preserve both Jacobians. The following bound makes explicit the signed integration argument at lines 1794–1800.

> With $M=\max(0,-u,-v)$, $R=S(u)S(v)$ put $p_M=e^{-\gamma(4M-L)_+}$. The integral of the gains at shifts $l'\ge\max(L,4M)$ is at least $p_M R J_l/2$ for each $l<4M$, and also at least $p_M R J_0/2$. Off the region $t<0,v\ge0$ the ratio of the continuous losses to these gains is at most $2C\mathbf1_{\{M>L/4\}}e^{-cM}/p_M$. The loss from the atom has ratio at most $2C\epsilon e^{-cM}/p_M$. These two ratios sum to less than one by $4\gamma<c$, small $\epsilon$ and large $L$. Where the gaining integral is zero the same estimates give zero loss, without using a ratio. On $t<0,v\ge0$ take the integral in $t,z$ instead. Its continuous loss is at most $C e^{-c L} K_0^- J_0$, paid by $\epsilon K_0^-J_0$.

For the bound at zero shift in the second line of (orientation), positivity forces $v<0$ and the expression is at most $F(t)F(v)$ since $h_*(t)\ge t$. In the first line when $t<0$ one has $h_*(t)=0$, so the value is nonpositive. The remaining first-line case $t\ge0,v<0$ gives a nonpositive value as well. These observations justify the loss bound for the negative atom including the change of coordinates.

For summability, for each fixed total row depth the unshifted heights have exponential error tails from the plane with exponent independent of depth by the gap $p-m$. After removing the plane all perturbations away from the two marked entries amount to using one translate of the original row, adding at most $l$. A maximum commutes with taking the maximum of two inputs. The output errors therefore have exponential moments at a small fixed exponent with growth $C_n e^{C|\theta|l}$. A continuation from $r$ or $r+1$ reaching $j$ for some point of the test rectangle must overcome a gap $(p-m)(j-r)-C(1+l)$ up to these errors. For $j-r>C'(1+l)$ the fixed-depth path count leaves a summable $C_n e^{-c(j-r)}$ after halving the exponent. The other indices number $O(1+l)$. These estimates justify Fubini against either part of $\nu$ with $|\theta|$ sufficiently small. At the affine input, with the moving site short by $w$, the profile change $0,-w,-P$ decreases with the site index. The gap therefore decreases by the order argument. Increasing $P$ lowers only the competitors to the right. Hence the deficit from $P\psi'$ is nonnegative and increasing in $P>0$ even for $\theta<0$ because $\psi'$ is increasing. Its signed integral remains nonnegative. At the final translation site $i$ has advanced, so the initial argument on the $j$ segment is $D_{k-1}-l$ and the final one has law $D_k$. Expanding the logarithm of the printed ratio gives derivative $-\int l\,d\mu/(1-\epsilon)+\bar P=p$ at zero. This checks the centering on both sides.

## 6. A concentration estimate using only an exponential moment

**Lemma, proved.** This optional argument avoids the median estimate entirely on the finite cones in §§2–3. It also supplies the initial concentration used for [B's prescribed arrivals](../b/prescribed-arrivals.md). It does not replace the signed horizontal launch. Suppose $\mathbb E e^{c|Y|}<\infty$. Let $M$ be the maximum of path scores with deterministic additive prices over a nonempty deterministic family of directed paths in a square of side at most $C_0 n$, each with at most $n$ counted arrivals. Then $\|M-\mathbb E M\|_r\le C r\sqrt n$ for $r\ge1$, uniformly in the family and prices.

**Proof, proved.** Let $Z_k$ be the largest $k$th ordered absolute weight on a path, in decreasing order, with missing entries zero. A list of $k$ distinct ordered path sites has both coordinates nondecreasing. Thus the number of such lists is at most $\binom{\lceil C_0 n\rceil+1+k}{k}^2\le(Cn/k)^{2k}$. For $x\ge0$ independence and the exponential tail give
$$
 \mathbb P\left(Z_k>C_1\left[\log(en/k)+x/k\right]\right)\le e^{-k-x}
$$
for a large fixed $C_1$. Sum over $k$. Since $\sum_{k\le n}\log^2(en/k)\le Cn$ and $\sum k^{-2}<\infty$, the variable $B=\sup_\pi(\sum_{z\in\pi}Y_z^2)^{1/2}$ satisfies $\|B\|_r\le C(\sqrt n+r)$. Use an independent copy for $B'$.

Let $M^{(z)}$ replace just $Y_z$ by the corresponding weight of that copy, and choose a maximizing path $\pi$ for $M$. On $M\ge M^{(z)}$ the loss is at most $|Y_z-Y'_z|\mathbf1_{\{z\in\pi\}}=:D_z$. Thus $\sum_z D_z^2\le(B+B')^2$. For $U=|M-\mathbb E M|$ and $r\ge1$, tensorization of variance gives
$$
 \operatorname{Var}(U^r)
 \le r^2\mathbb E[(B+B')^2(U+B+B')^{2r-2}].
$$
Indeed the variance of a function of independent coordinates is at most half the sum of the expected squared differences on resampling one coordinate, by revealing the coordinates successively and applying conditional Jensen to each martingale difference. Exchangeability permits restricting to $M\ge M^{(z)}$ and removing the half. On this event the power difference is at most $rD_z(U+D_z)^{r-1}$. The base estimate $\|U\|_2\le C\sqrt n$ follows by the same tensorization for $M$.

Write $u_r=\|U\|_r$. For $r\le\sqrt n$, Hölder yields
$$
 u_{2r}^{2r}\le u_r^{2r}+C r^2 n(u_{2r}+C\sqrt n)^{2r-2}.
$$
If $u_{2r}>K r\sqrt n$, the second term is at most $C K^{-2}e^{2C/K}u_{2r}^{2r}$, at most half for $K$ large. Hence $u_{2r}\le\max(Kr\sqrt n,2^{1/(2r)}u_r)$. Iteration on dyadic orders proves the desired bound through $\sqrt n$ with a fixed enlargement of the constant. Above $\sqrt n$ subtract the largest deterministic price, use the pathwise bound $\sqrt n B$ and center. This finishes the proof.

This argument applies to all priced path families used in the reset of the horizontal row, to either endpoint convention and to every fixed family of monotone lattice paths in the indicated square. It does not assert a bound uniform over arbitrarily many independent parallel paths at a fixed number of layers. I would retain the shorter residual argument in the main signed theorem.

## 7. Passing from signed rows to all the finite estimates

**Proved under (survival) and both residual bounds.** These changes suffice in §§2–6. They require no estimates about prescribed arrivals. For a rough law use here a compact set of slopes whose contacts are all below $\sup\operatorname{supp}Y$, and work on one fixed compact enlargement with this same property. The contact graph is closed. All changes of slope used in §§2–6 eventually fit in this enlargement.

1. Put $A_T=T^{1/8}+\max_{h\le T}\mathbb E K_h(c_h)^-$ for $T\ge1$, and retain all other definitions. This is subadditive. For either sign put
   $$
   E_s^\pm=\sum_z (\pm Y_z-s/2)_+
   $$
   over the at most $C_0T^2$ sites under consideration. For every fixed $a>0$ and $s\ge aT^{1/8}$,
   $\mathbb E e^{cE_s^\pm}\le\exp(C C_0 T^2e^{-cs})\le C_{a,C_0}$
   after adjusting $c>0$. This follows by independence and integrating the exponential tail of one variable. Use these bounds only on the indicated finite cones. At small $T$ enlarge the constants to cover the plane increments.

2. For (negative), first obtain $\mathbb P(G_s)\ge r/2$ in the original array at $s=u+CA/r$, using the two stopping estimates. Raise the weights below $-s/2$ to $-s/2$. Then each centered step is at least $-s$, $G_s$ persists, and
   $$
    \mathbb P(K\le-3ks)\le (1-r/2)^k+C e^{-cks}.
   $$
   Indeed the raise is at most $ks$ along each path unless $E_s^->ks$. This gives (negative) with the same denominator. In (gain) the original low event at $-2F_0$ gives a clipped low event at $-F_0$ of probability at least $p/2$ at $s=\epsilon F_0$ when $H$ is large enough depending on $\epsilon$. Use $k=\lfloor1/(2\epsilon)\rfloor$ and $G_s$ in the clipped array. The original probability is bounded by the clipped one.

3. Up through the estimate of the cell test at line 281, keep the actual weights. For the division into consecutive pieces use the smaller weights $Y\wedge(HA/2)$. Each upper crossing of $HA$ overshoots by at most a further $HA$, and a displacement crossing overshoots by at most one. Every successful piece still witnesses an original cell test, with disjoint counted layers on that list. The deterministic cutting argument applies and adding back $E_{HA}^+$ changes only the constants in the exponential tail. For this sum the cone from one moving interval throughout the given $T$ steps has $O(T^2)$ sites since $W\le T+1$. For terminal intervals reverse the cone, using a possible additional cost $2\max_z|Y_z|\le HA+2E_{HA}^++2E_{HA}^-$. Hence (path) holds with either endpoint.


4. The contradiction at an unbounded sequence of record ratios $A_T^2/W_T$ is unaffected. We already have $T\le C A_T^2 W_T$ from Jensen and localization. Thus along such a sequence $A_T/T^{1/4}\to\infty$, so the required loss at least $A_T/2$ is available. After the ratio bound, $A_T\ge c T^{1/4}$ follows from the same two inequalities, so the loss is available for all large $T$. For the finite cones in insertion all crude fixed-point second norms are $O(T)$ by one deterministic trial, the path count and the exponential moment. The truncated approximation by bounded tests is legitimate by the fixed moments of all errors in (launch) and the vertical counterpart.

5. At line 522 the reversal changes a difference by at most four times the largest absolute weight in a region of $O(RT^2)$ sites. This is at most $C(\log(2+RT)+\sqrt R)$ except with probability $Ce^{-c\sqrt R}$. The smallest nonzero modulus in raw units contains $AW^{-\theta}\ge c T^{1/4-\theta/2}$, absorbing the logarithm in $T$, and the available $R^3$ absorbs the other terms. For small $T<C(R+z)^{P_0}$ with $R$ fixed, a union bound gives a raw bound $C_R(1+z)T$ except with probability $C_Re^{-cz}$, since $\log T=O_R(1+\log(1+z))$ there. The factor $W^\theta/A$ is bounded, so this gives both multipliers $C_R(1+z)^{2P_0}$. This preserves the tail exponent $1/(4P_0)$.

6. For the signed marks at lines 576 and 622 use Lebesgue measure on $\mathbb R^2$. Two useful finite constants are
   $$
    \int_{\mathbb R^2} k_F(u,w)\,du\,dw=\operatorname{Var}(Y),\qquad
    \int_{\mathbb R}\sup_u k_F(u,w)\,dw
        =\int_{\mathbb R}F(w)S(w)\,dw=\tfrac12\mathbb E|Y-Y'|.
   $$
   The first identity follows by integrating the event $Y\le\min(u,w)\le\max(u,w)<Y'$. Its area for fixed $Y,Y'$ is $(Y'-Y)_+^2$. For fixed $w$ the supremum is attained at $u=w$. The product integral in two dimensions has exponential tails in $\max(|u|,|w|)$ by the event representation. The one-dimensional integral has the corresponding tail by the one-site estimate. These identities do not distinguish continuous and atomic laws.

**Possible extra range, proved for these sections.** The alternative to the lower residual bound in [the signed proof](proposal.md#appendix-a-the-horizontal-estimate-for-signed-weights) applies when $S(y-b)\le C e^{\lambda b}S(y)$ for $b,y\ge0$ and $\mathbb E e^{-r Y}<\infty$ for some $r>\lambda>0$. Use §6 for concentration. On $t<0,v\ge0$ the loss is at most $C e^{r(t-l)-\lambda t}S(v)\le C'e^{-(r-\lambda)M}R$ at fixed $u,v$, since $M=l-t$ there. Thus the signed atom can be omitted under these different assumptions.


## 8. A direct comparison for bounded perturbations

**New variant, proved.** In addition to B's comparison for an exponential plus independent bounded noise, there is one for a Gaussian plus independent bounded noise. Neither requires concavity of the final distribution function. For example take a standard Gaussian plus an independent choice between zero and ten with equal probabilities. The resulting distribution function has $F(2)>0.48$, $F(6)<0.51$ and $F(10)>0.74$ by the Gaussian tail bound $\int_x^\infty\phi(y)\,dy\le\phi(x)/x$ for $x>0$. Thus $F(6)^2<F(2)F(10)$, which excludes log-concavity. The second argument below covers also an additional independent exponential.

Suppose each arrival $X$ is sampled using an independent auxiliary variable $V$, with a continuous log-concave conditional distribution function for $X$ given $V$. Given $V$, sample $X'$ independently with the same conditional law. Assume the one-site inequality
$$
 \mathbb E[f(X)g(X')]\ \ge\ (\mathbb E f(X)^p)^{1/p}(\mathbb E g(X)^p)^{1/p}
 \qquad(f,g\ge0)
 \tag{R}
$$
for some fixed $0<p<1$. It holds for products by integrating one coordinate first and using the same inequality on the remaining coordinates with the two $L^p$ quantities as functions. Raising either to the power $p$ restores the ordinary integral, so the exponent stays fixed.

**Prices, proved.** For a prescribed tube take the event $H$ that the unpriced kernel across it is everywhere at most $-B-1$ in normalized units, with $B\ge1$ fixed. By (low) this has probability at least $p_1>0$ uniformly over the required windows. Use a full independent extension if necessary. Set $u=\mathbb P(H\mid V)$ with all auxiliary variables in this tube given. For any fixed finite price lists normalized by their maxima, write $U$ for the distribution function of their normalized priced maximum conditional on $V$. We have $U(-B-1)\ge u$. Log-concavity of $U$ follows by the same convex sublevel proof, allowing different conditional laws at different sites. On $u>0$ the conditional density on $[-B,\infty)$ is at most $-\log u$.

The event
$$
 \mathcal G=\{\mathbb P(H(X')\mid X)\ge\delta\}
$$
depends only on the arrivals of this tube and is independent of the price lists in the conditional argument. It has failure probability at most $(\delta^p/p_1)^{1/(1-p)}$, since (R) applied to its failure and $H$ bounds $(p_1\mathbb P(\mathcal G^c))^{1/p}$ by $\delta\mathbb P(\mathcal G^c)$. Thus on this test the restricted law has density at most $1/(e\delta)$ on $[-B,\infty)$, by taking expectations of the conditional law multiplied by $u$ and using $-u\log u\le1/e$. This suffices for the probes in the ordinary upper bound. Add this test for each member of the finite list to the tests away from the smaller box. No restriction is used in the finer hidden integral.

For the lower density bound suppose the priced maximum exceeds $B$ with probability at least $p_2$ by (gain) in the tube of interest. By (R),
$\mathbb E[u(1-U(B))]\ge (p_1p_2)^{1/p}=p_3$.
Both factors therefore exceed $p_3/2$ with joint probability at least $p_3/2$. Choose $D>B$ so that $\mathbb P(U(D)<1-p_3/4)\le p_3/4$ by (path) and Markov. On the remaining set the secant towards $D$ gives a lower density on $[-B,B]$ of at least
$$
 \frac{p_3}{2(D+B)}
 \log\left(\frac{1-p_3/4}{1-p_3/2}\right).
$$
Integrate over this set. This is precisely the two-sided comparison needed in the lower part of the proof. The upper test is unnecessary there.


**A Gaussian plus bounded noise, proved.** Let $X=Z+V$ where $Z$ is standard Gaussian, independent of $|V|\le b$. Denote the law of $X$ by $\mu$, with distribution function $F$, and the law of $V$ by $\alpha$. Use $\phi,\Phi$ for the standard Gaussian density and distribution function.

The coordinator's representation by modified densities gives the shortest proof for this law. Let $f_v(x)=\phi(x-v)$, $f=\int f_v\,d\alpha(v)$. Choose smooth $0\le w\le1$ increasing from zero to one on $I=[b+1,b+2]$, constant outside, and a smooth probability density $\psi$ supported inside $I$. Use the conditional densities
$$
 h_v=f_v+\epsilon w(f-f_v)-\epsilon\psi\int w(f-f_v).
$$
The integral of each is one, and $\int h_v\,d\alpha(v)=f$. On $I$ both $f_v$ and $-f_v'$ have a strictly positive uniform lower bound over $|v|\le b$, and the coefficient of $\epsilon$ has uniformly bounded first derivative and values. Hence for small fixed $\epsilon>0$ the functions $h_v$ are positive decreasing there. To the right they are convex combinations of positive decreasing functions. To the left they are unchanged. The conditional distribution functions are log-concave, since they are unchanged Gaussian distribution functions up to $b+1$, positive concave to its right, and the logarithmic derivatives agree there. There is a fixed $\delta>0$ with $h_v(x)\ge\delta f(x)$ for all $x\ge-b$ by compactness up to $b+2$ and the explicit mixture beyond. For $x,y<-b$ both densities decrease in $v$. The nonnegative covariance inequality therefore gives
$$
 \int h_v(x)h_v(y)\,d\alpha(v)\ge\min(\delta,1) f(x)f(y)
$$
for all $x,y$. Apply the mixture argument below. This representation samples each weight afresh using the correct marginal law. The auxiliary variable for that sampling need not be the original additive noise.

**Independent proof for the original auxiliary variable, proved.** The following longer argument allows the two Gaussians to share exactly the original noise $V$. We prove the stronger estimate
$$
 \mathbb E_\alpha\log\mathbb E[f(X)\mid V]\ \ge\ \frac1p\log\int f^p\,d\mu
 \tag{G}
$$
for bounded continuous $f$ bounded below by a positive constant. Jensen applied to the product of the conditional means of $f,g$ then gives (R). Approximation in $L^1(\mu)$ by uniformly bounded continuous functions, followed by truncation and monotone convergence, gives (R) for all nonnegative Borel tests.

Write $D(\nu\Vert\mu)=\int\log(d\nu/d\mu)\,d\nu$ for relative entropy. The conditional distribution $\pi_x$ of $V$ given $X=x$ has density $\exp(xv-v^2/2-K(x))$ against $\alpha$, with $K(x)$ the logarithm of the normalizing integral. Since $K''(x)=\operatorname{Var}_{\pi_x}V\le b^2$, Taylor's formula gives
$$
 D(\pi_x\Vert\pi_y)\le b^2(x-y)^2/2 .
$$
The increasing map $R=F^{-1}\circ\Phi$ is Lipschitz with some constant $L_b$. Indeed $|R(z)-z|\le b$. At $z\ge4b+2$,
$$
 F'(R(z))=\mathbb E\phi(R(z)-V)
 \ge (z-2b)(1-\Phi(z))\ge c\phi(z).
$$
The first inequality follows by integration of $t\phi(t)$ on the tail, and the second by integrating $\phi$ from $z$ to $z+1/z$. Reflect for $z<0$, and on the intervening compact interval use a positive lower bound for the density.

Put $d\nu=f^p\,d\mu/\int f^p\,d\mu$ and let $T$ be the increasing transport from $\mu$ to $\nu$. We claim
$$
 \int |x-T(x)|^2\,d\mu(x)\le 2 L_b^2 D(\nu\Vert\mu).
$$
Indeed $Q=R^{-1}\circ T\circ R$ transports a standard Gaussian to a law of continuous density relative to it, bounded above and below by positive constants. Change variables and integrate by parts to obtain
$$
 D(\nu\Vert\mu)=
 \mathbb E\left[\frac{Q(Z)^2-Z^2}2-\log Q'(Z)\right]
 =
 \mathbb E\left[\tfrac12(Q(Z)-Z)^2+Q'(Z)-1-\log Q'(Z)\right].
$$
For justification, comparison of Gaussian tails up to fixed factors gives $Q(z)-z$ bounded, since the ratio of tails at $z+1$ and $z$ tends to zero. The derivative formula then bounds $Q'(z)$ and its reciprocal by $C e^{C|z|}$, sufficient for the integration. Use $\log a\le a-1$ and apply $R$.

Let $P$ be the joint law of $(V,X)$ and $P_1$ the law of $(V,T(X))$. Factor their densities first by the second coordinate to get
$$
 D(P_1\Vert P)
 =D(\nu\Vert\mu)+\int D(\pi_x\Vert\pi_{T(x)})\,d\mu(x)
 \le (1+b^2 L_b^2)D(\nu\Vert\mu).
$$
Factoring by the first coordinate instead gives the mean of conditional relative entropies, since this marginal has not changed. Jensen under the conditional laws of $P_1$ therefore gives
$$
 \mathbb E_\alpha\log\mathbb E[f(X)\mid V]
 \ge \int\log f\,d\nu-D(P_1\Vert P)
 \ge \int\log f\,d\nu-p^{-1}D(\nu\Vert\mu).
$$
Choose $0<p<1$ with $p^{-1}\ge1+b^2 L_b^2$. The final expression is the right side of (G). This proves (R). The proof gives constants uniform over arbitrary mixing laws with the same bound $b$.

After translating to make the mean positive, increase $b$ to include the shift. Both residual inequalities follow by conditioning and using the Gaussian tail ratio uniformly from arguments at least $-b$. For (survival), with $\bar\Phi=1-\Phi$, take $a=3b$ and use
$$
 S(u+v+3b)\le\bar\Phi(u+v+2b)\le2\bar\Phi(u+b)\bar\Phi(v+b)
 \le2S(u)S(v).
$$
The one-site density is bounded by $\sup\phi$. These are all the additional requirements for the signed estimates and the strict-excess argument in [B, §9](../b/proposal.md#9-strict-excess-over-the-squared-slope).

Adding an independent exponential to $X$, resampled independently also in $X'$, preserves (R) by first taking the conditional means with respect to the extra exponential and using concavity of the power $p$. The conditional distribution functions given $V$ are log-concave by convolution. The upper survival on $u\ge0$ is comparable to a single exponential by conditioning on $Z+V$, and the lower residual bound follows by conditioning on $V$ and the positive addition. The one-site density is still bounded.


**The exponential comparison of B, proved.** For $X=V+E$ with $a\le V\le b$ and independent standard exponential $E$, the conditional density is $e^{-x}e^V\mathbf1_{\{V\le x\}}$. If $x\le y$ then the joint density at $x,y$ for two copies sharing $V$ is at least $e^{a-b}$ times the product of the marginal densities. This follows by bounding one factor $e^V$ below by $e^a$ on $V\le x$, and in the marginal at $y$ by $e^b$ from above. Thus the joint law is a mixture of independent copies with weight $\lambda=e^{a-b}$ and some other coupling of the same marginals. We can decrease $\lambda$ to have $\lambda<1$.

Here is one verification of (R) for any such mixture. On the other coupling write $f_t=e^{-t} f+(1-e^{-t})\mathbb E f$ and define $r(t)$ by $1-r(t)=(1-p)e^t$. For positive $f$ bounded above and away from zero, differentiate $\log\|f_t\|_{r(t)}$, using the geometric mean at order zero. With $h=f_t$ and $r=r(t)$ the derivative times $\mathbb E h^r$ is
$$
 (\mathbb E h)(\mathbb E h^{r-1})-\mathbb E h^r
 -\frac{1-r}{r^2}\operatorname{Ent}(h^r),
 \qquad
 \operatorname{Ent}(w)=\mathbb E(w\log w)-(\mathbb E w)\log\mathbb E w.
$$
This is nonnegative for $r<1$, $r\ne0$. Indeed $\operatorname{Ent}(h^r)\le\operatorname{Cov}(h^r,\log h^r)$ by Jensen. Express the covariances by independent differences. For two positive numbers of ratio $e^{2x}$ with $x\ge0$ the needed bound is exactly
$$
 (1-r)x\sinh(rx)/r\le \sinh x\,\sinh((1-r)x).
$$
For $0<r<1$ use $\sinh(rx)/r\le\sinh x$ and $\sinh((1-r)x)\ge(1-r)x$. For $r<0$ use $\sinh(rx)/r\le\sinh((1-r)x)/(1-r)$ and $\sinh x\ge x$. Hence the norm increases through order zero by continuity. At $t=-\log(1-\lambda)$ choose $p=1-\sqrt{1-\lambda}$, giving $r(t)=p/(p-1)$. Ordinary Hölder applied to $g^p=(f_tg)^p f_t^{-p}$ gives $\mathbb E(f_tg)\ge\|f_t\|_{r(t)}\|g\|_p\ge\|f\|_p\|g\|_p$. The left side is the desired mixture integral. Pass to general tests by approximation. This proves (R) and completes the check of B's shortcut.


## 9. The geometric input shared by both comparisons

**The three counts, proved.** At line 649 I would specify that “geodesic” in the separation argument always means the selected rightmost geodesic. A geodesic for deterministic endpoints is selected using the largest maximizing predecessor among those reachable from its starting site. A stationary geodesic uses predecessor choices of the stationary height recursion. Subpaths of either are selected geodesics for their endpoints. This follows by splicing in a better path, or one farther right at its last differing site. Distinct ancestors give disjoint paths even at the cuts. The first count can use arbitrary paths and the second can use arbitrary geodesics. Separation uses the selected ones because agreement between two meetings is needed.

In the first two counts the endpoint window is bounded and positive-length segments obey the single random bound in (penalty) simultaneously. For the stationary count retain one path per ancestor. The extreme paths bound the total strip by order and (confined). The sum along each intervening path is a difference of stationary heights by recovery. One centered difference between the cuts is bounded by using a characteristic start, and oscillations on each cut cost $O(z^2 A)$ on a strip of radius $z$ outside $Ce^{-c\sqrt z}$. With this strip the segment upper bound costs at most a further factor $\log(2+z)$, absorbed into a larger random $X$. Every use of the bound on the strip therefore has a stretched exponential tail.

On $X\le k^{1/20}$, $A/A_H\le C\sqrt m$ gives $mA_H\ge c k^{1/10}A>2 X A$ at large $k$. The number of tests is $O(m^2 k^{1/20})=O(k^{9/20})$ by (linearwidth). For their success probabilities use (low) at radius at least two so equality at $-A_H$ causes no issue. Splitting works because success on a fixed path is increasing in exactly its counted weights. For (meeting), ancestor changes have expectation $W\mathbb P(\tau_1>T)$ by stationarity. A difference of ancestors at distance $k$ requires at least one change along these $k$ edges. For (additive), the ordered endpoint pairs used for the chosen paths must be the lower indices in both coordinates of each failing rectangle, as in the text. The target rectangle between any two of these then contains the earlier strict one. Its strict inequality forces disjointness even with ties, since meeting would give equality by exchange.

**Separation, proved.** At each interior cut take one representative per occupied station. Two representatives disjoint consecutively on the same third are ordered throughout that third by planarity and their order at the cut. This proves the transitivity used for the two ranks. Paths meeting on both adjacent thirds agree at the cut. Thus each pair of representatives has at least one strict rank increase, giving $N_1N_2$ and $N_2N_3$ occupied stations at the two cuts. For the event $E_\pi$ use the existence of an individual selected witness whose scores pass the three tests. Do not include a simultaneous good event for all paths. Lowering remaining weights leaves every score of that witness unchanged and lowers competitors, so preserves the selected witness. Conditional on the outside and the sites of $\pi$ the increasing event $F_\pi$ uses no conditioned weights. Its conditional probability is the original $\mathbb P(F_\pi)$, justifying the product estimate. The clipped maxima after dropping disjointness are independent by the convention counting arrivals only. The lower tail test (loss) gives an exponential cost $\exp(CtU\sqrt m-ctm)$, uniformly over middle pieces. The subpath lower bound for the final deterministic lists follows by subtracting the two complementary upper bounds. These lists can be chosen with the paths in the inner halves of the two tubes throughout. This precise inclusion is useful in B's general proof.

**Prescribed passages, proved.** In lines 706–732 choose the nearest stations on all cuts by a fixed translation-equivariant rounding rule. The two center lines are integer translates after the initial rounding. At the slice scale $J F_1/A\le F_0+1$, $W/u\le C M$ and $(F_1/A)(W/u)\ge c M^{\kappa/2}$. Thus the $\log(2+a)$ in the positive part is absorbed by half the negative linear term for $M$ large. The interior hitting requirements use distinct counted arrivals in different slices, conditional on both exteriors as well. Conditioning on all these requirements costs at most $p^{-2}$ in the estimate for any single slice, because the other slices use independent variables. At the larger scale test only segments avoiding the inner tubes. This has the unconditional failure bound by (penalty) and uses no counted inner weight. The two tube maxima remain independent with identical laws given the interior hitting requirements alone. Apply the square-bin estimate before imposing any exterior-dependent failure tests. Since $C_M=O((2+\log M)^{b+1})$ and $2(J+1)p^{-2}M^{-8}=O(M^{-15/2})$, the remaining probability is positive for fixed $\epsilon$ and sufficiently large $M$. This proves the comparison for two admissible exteriors with one common draw. No density or distribution-function input was used.


## 10. What to keep common with the other two proposals

**B's comparison, conditional on the stated comparison estimates.** The scale, spatial, meeting, age, addition and separation hypotheses of [B](../b/proposal.md) are precisely the estimates just checked. For the other laws I would organize the proof as follows.

* On nonsaturated compact velocity sets use all supporting slopes and one compact enlargement of them. If the upper endpoint is finite with an atom and $f(w)=b_*$ somewhere, use [the half-line calculation](proposal.md#appendix-b-contact-directions-at-the-upper-endpoint) to exclude nonzero supporting slopes at such $w$. A zero slope at a nonsaturated point cannot then support, because $b_*$ is attained. Hence every slope used has only nonsaturated contacts. Compactness is immediate from interior concavity and the closed contact graph. Conversely any compact family of slopes with only nonsaturated contacts has a compact enlargement of this kind. Work on both reflected compact sets if strict excess is needed. For no upper atom the path entropy bound at large tilt excludes saturation altogether.
* Keep the explicit integrals of (two) over the two marks in every experiment, including the bounded case. Ignore the original weights at the two marked sites for that option. The modified layer uses identical predecessor lists at $x,x+1$, with the same rightmost choice. Hence predecessor order holds across this layer. Away from the marks use the stated translate to its left. At every first and finer observation use the full conditional integral over all hidden weights, summing options and integrating the marks separately. The old auxiliary ranks $F(W_x)$ in the assembled proof cannot be uniform for an atomic $F$, since a positive atom gives an atom in the rank.
* Replace the signed step error outside the hidden region by $C_D(\log P+\log(2+|X|))$ at each changed arrival. Summing $(2+|X|)^{-2}$ on a cut costs $O(1+W_T)$ and only polynomially many cuts are used. This is absorbed by the lower power $A_T\ge cP^{\zeta/4}$ at the chosen heights and by reserving part of the linear spatial coefficient. Large old marks may be excluded in estimating the positive old integral by the exponential tail in §7. The finer signed density difference must still be integrated with all hidden weights and marks. In the finer ordinary upper estimate the fixed arrival tests must lie outside the changed descendant. The reconstruction by zero filling costs $C T_0\log(2+n)$ after integration and this is $O(n^{1/16})$ by the strict inequality $9\gamma_0/20<1/16$. This is exactly the error $O(n^{-7/16})$ after normalizing.
* Use the same half-open convention for both endpoint comparisons. For two distinct maximizing exits the difference is strictly above the lower threshold because the left outlet must beat the right, and at most the upper threshold because the right may tie. Thus the exterior interval has positive length and the final interval in (B6.21) is $(c_--m^*,c_+-m^*]$. This convention gives the correct answer at every tie for the ordinary and the marked option.
* Put the density argument for log-concave $F$, or the conditional version of §8, at the two uses of priced kernels. A law with bounded density needs no search for a favorable site in (shifted). Conditional on the other mark and all other sites, exposing the first original mark shifted by $\alpha$ suffices. On success one constrained optimum contains it, the other avoids it. The difference then has probability at most $\|f_0\|_\infty Ag$ in the required interval. For general densities the search from line 1205 is valid, since the $j-1$ preceding prescribed sites are independent of this site and all are inside the fine box. The geometric sum over prefixes costs $O(1)$.
* For a spread-out law or a lattice law use the two replacements of [B, prescribed arrivals](../b/prescribed-arrivals.md) at the very same places. In the probes the rank decomposition of the even full matrices requires only the second disjoint count above. The small number of additive matrices separates the odd priced maxima conditional on the evens. For each probe use full independent extensions, requiring conditional probability at least one half of agreement and all the prescribed-arrival tests. This test is visible away from the descendant and gives the stated factor two. The two paths at three quarters of each radius enclose all the inner-half geodesics by order. At fixed radius and large $m$ their excursions cost $O(m e^{-c m^{\kappa\theta}})$, so this extension argument is compatible with choosing $m$ independently of the windows in the upper estimate.
* In the suffix take the groups of independent differences and an independent extension on each side, with the odd central differences also included in the scalar. The errors of the entries about the two central entries are controlled by the common spatial modulus. The paired central laws can be coupled within $o(A_0)$ in mean by translating starts, since the displacement difference is $O(W_T/N+1)=o(W_h)$ as $N$ grows and then $T$ is taken sufficiently large. This and the square-bin estimate from §9 explain why one need not prescribe high accuracy near zero for an individual variable with a rough law. Keep the common partial sum restriction independent of the target. In the lattice case $Ag\ge h_*$ and the length $c_+-c_-$ is a multiple of $h_*/A$ by (AP6). Each half-open interval of that length thus has exactly the same mass under the thinned equally weighted lattice, including after arbitrary translations by the two real marks. For (shifted) bound the probability by $1\le Ag/h_*$. In the spread-out case use the string of $m_0$ arrivals from (AP1) within $\lceil(\log P)^B\rceil$ layers, with $B>\max(2,3/\kappa)$. The logarithmic counting cost fits the gap $6\zeta-27\zeta/5>0$.

The extra probabilistic inputs in the last two items are the prescribed-string and independent-sum estimates of B. Nothing in §§1–6 above requires those estimates. I have compared the uses of these inputs and the power and geometry requirements. I am not certifying an independent proof of every Fourier or replacement estimate. In particular this route covers neither an arbitrary nonlattice finite law nor every singular law. The three-point example $\{0,1,\sqrt2\}$ with positive masses already falls outside both classes. Every finite convolution has finite support, and the two distinct nonzero differences cannot have rational ratio.


**C's limit argument, conditional on the comparison and identification results.** The endpoint formula uses the two-site identity with bounded first derivatives of the test and with its value allowed to grow at most linearly, as stated in the assembled text. For $\varphi=f_k\circ z$ its first derivatives are bounded by the bounds on second derivatives of $f$. The pin contributes nothing, since $\sum_\ell f_{\ell k}=0$. This remains true when $j=0$ or when the moving site initially duplicates the previous one. The term involving $d^2$ is positive from integration by parts in $t$, and the other term is negative with the earlier coordinate indices. Thus (endpoint) agrees with the moving-site argument of [C](../c/proposal.md#1-moving-one-endpoint-of-a-stationary-row).

For the sharper assembled estimate I would specify adding independent Gaussian noises to all dyadic blocks, including singletons, of the raw grid vector before subtracting the value at zero from the noisy vector. Equivalently smooth the already translation-invariant test as a function of the raw list. To bound a mixed second derivative first transfer one derivative in the independent Gaussian variables and then take one Lipschitz difference of the test. For the Lipschitz bound of the second derivatives transfer two. If a direction is the sum of $m_1$ distinct such Gaussian coordinates its first derivative has first norm at most $\sqrt{m_1}/\sigma$. For two directions of this type the second derivative involves the product of their Gaussian linear forms less their covariance, with first norm at most $2\sqrt{m_1m_2}/\sigma^2$. Each final interval has such a representation with $m_i\le C\log(2m)$. Thus with $m\asymp n^{\rho/2}$ and $\sigma=m^{-1/2}$ the two derivative errors after summation are
$$
 O(n^{-\rho/4}\sqrt{\log(2+n)}),\qquad
 O(n^{\rho-7/16}\log(2+n)).
$$
Since $\rho\le1/8$ both fit (rowclt). The dyadic version saves a power over the direct independent-increment smoothing in C's proposal, and tests with arbitrary deterministic offsets cost no extra factor.

For the slab arguments the finite spatial estimates supply joint bounds for every pair of common cuts, a stretched exponential modulus on each fixed region, a path penalty at either end, and a tail bound for the location of any near maximizing competitor. In using the last bound one needs the strengthened version of (confined) in §2. Estimates about directional drifts are for fixed nearby slopes, followed by the finite comparisons at heights tending to infinity. The one stationary law in a subsequential limit requires no uncountable simultaneous choice of slopes. The independence of a pinned stationary input and later layers was ensured already in §1. I would retain the common finite estimates with exponential tails and keep the weaker-tail conditional version in C's separate note. The identification theorem itself is outside this check.


## 11. Minimal changes if the main statement stays short

**Recommendation from the checks above.** Keep §§1–6 in their present order. At the limit extend by the plane. At the loss estimate free one end. At (confined) keep the simultaneous negative diameter term, valid at all heights under the displayed comparison of $W,A$. Explicitly keep the intermediate $R^{3/\kappa+3}$ before transferring the lower score from one geodesic. In the signed appendix use the two clips only at the two places requiring one-sided step bounds. In (disjoint) a lower step bound suffices and in the cutting for (path) an upper one suffices. The centering and signs of (orientation) require no change. The plots and persistent ties need the small corrections in §1.

For the extra cases $E+V$ and $Z+V$ with arbitrary independent bounded $V$, and also $E+Z+V$ with all three independent, retain the uniform visible test and the argument of §8, with the coordinator's modified densities for $Z+V$. Adding the independent exponential to each copy in the latter representation preserves the joint lower bound by integrating the pointwise measure inequality against the two independent addition kernels. The conditional distribution functions remain log-concave by the convex sublevel calculation. Hence the longer transport proof can be omitted. These cases need no prescribed-string estimates. This avoids an assumption about the distribution function of the final convolution, which can fail even with a Gaussian component as shown above.

