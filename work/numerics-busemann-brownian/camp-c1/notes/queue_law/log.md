# Stationary queue search

## 2026-12-11 23:55 UTC. Matrix products on a down-right cut

Heuristic plan. For nonnegative integer service of law $p$ and down-right words composed of horizontal letters $X_i$ and vertical letters $Y_j$, look for nonnegative matrices with
$$Y_j X_i=p_{\min(i,j)}A_{i-j},\qquad A_d=\sum_{k\ge0}X_{k+d^+}Y_{k+d^-}.$$
Here $d^+=\max(d,0)$ and $d^-=\max(-d,0)$. The relation implements a corner update with fresh service. It admits reciprocal tilts $X_i\mapsto x^i X_i$, $Y_j\mapsto x^{-j}Y_j$, hence a family of stationary laws may handle both directional identification and the Brownian limit. A bounded service excludes some finite-rank attempts by the support argument of [the project log at 20:42](../../log.md). I start with unbounded laws having eventually geometric tails, allowing arbitrary initial probabilities. A useful necessary test comes from the cylinder with two vertices. Cyclic traces $\operatorname{tr}(A_c A_{D-c})$ must give an invariant measure under $c\mapsto\max(0,\min(D,c))+W-W'$ for $D\ge0$ and independent services $W,W'$. At $D=0$ this identifies all products $\operatorname{tr}(A_c A_{-c})$ up to normalization. No numerics yet.

## 2026-12-11 23:59 UTC. Finite matrix obstruction

Author proof in [Proposition 1](REPORT.md). A finite-dimensional relation on all down-right cuts forces an invertible recurrence for $A_d$ on $d\geq0$. Continuing the recurrence to negative indices first forces $p$ geometric in its tail, then comparison of the continued formula for $Y_l A_d X_l$ with its defining formula at $d=0$ forces full geometricity. This works even for an unbounded law with support gaps. The two-site cylinder test is unnecessary. Next seek a representation on horizontal words only or a genuinely infinite-dimensional relation with a Brownian cumulative observable.

## 2026-12-12 00:11 UTC. Infinite matrices and aggregating geometric queues

Author calculations, no theorem on the desired limit. Some infinite-dimensional corner representations are impossible. Suppose in (QL1) that $Y_i=X_i^*$ are Hilbert-space adjoints of bounded operators and $T=A_0=\sum X_i X_i^*$ in strong operator sense is bounded and nonzero. Assume full support. Then $X_i^* X_i=p_i T$, so $X_i=\sqrt{p_i}U_i T^{1/2}$, where the $U_i$ are isometries from the closure of the range of $T$ into itself. The codomain restriction follows from $X_i X_i^*\leq T$. For unit vectors $v_n$ on this space with $\langle v_n,Tv_n\rangle\to\|T\|$, the sum $T=\sum p_i U_i T U_i^*$ forces $\|U_i^*v_n\|\to1$ separately at every $i$. Thus $U_i U_i^*v_n-v_n\to0$ and $\|U_j^*U_i\|=1$. Equation (QL1) gives $A_1=\sqrt{p_{j+1}/p_j}T^{1/2}U_j^*U_{j+1}T^{1/2}$ for every $j$. By density of the range of $T^{1/2}$, all the middle operators including the scalar have to coincide. Their norms force the geometric law. An indefinite inner product and nonadjoint kernels remain open.

Another trial uses an aggregate of coupled geometric queues with ordered gaps $D\geq S$. For positive coefficients $u,v$ update both using the same fresh service $W$. The minimum of the aggregated outgoing edges is
$$
 (u+v)W+\min(v(D-L)^+,u(K-S)^+)
$$
when previous sojourns $K\geq L$ belong to $S,D$, respectively. The extra term vanishes on $uS+vD=0$ and sometimes is positive when queues make opposite choices. If both events have positive probability and the fresh service is independent of the coupled inputs, then this minimum cannot be independent of the incoming aggregate, by comparison of its conditional and unconditional Laplace transforms. This prevents the direct aggregate from supplying fresh service.

With opposite coefficients one can try $S+\gamma(D-S)$ for integer $\gamma\geq2$, where $D$ is the departure gap of a queue having independent geometric arrivals and service $S$. Denote their tail parameters by $a,s$ with $a>s$. In the natural representation by the previous sojourn, let $L$ shift the state by one upwards, $R$ downwards with $Re_0=0$, and $E=e_0e_0^*$. Transition operators in column orientation have
$$
 X_0=(1-a)(1-s)(I-aR)^{-1},\qquad
 Z_i=X_i X_0^{-1}=s^i L^i+\sum_{u=1}^{\lfloor i/\gamma\rfloor}a^u s^{i-\gamma u} L^{i-\gamma u} E.
$$
These formulas follow by splitting on idle time $u$. If (QL1) holds for a full-support $p$, then $Y_j sL=(p_1/p_0)Y_{j-1}$ for $j\geq1$. Hence for $j\geq i$, applying $Y_j$ to $Z_i$ on the subspace $L\ell^1$ gives
$$
 ((p_1/p_0)^i-p_i/p_0)Y_{j-i}L=0.
$$
Taking $j=i+1$ and using $Y_1L=(p_1/(p_0s))Y_0\ne0$ forces geometricity. This excludes extension of this arrival representation by the same hidden states. A law of the same observable using more hidden states remains open.

The determinantal Bernoulli push update differs at a pushed particle, as explained just after Section 3.5 in [arXiv:2107.07984, paragraph containing “do not get to attempt”](https://arxiv.org/pdf/2107.07984). The mixed geometric-Bernoulli push update in [arXiv:1811.06475, equation (3.13)](https://arxiv.org/pdf/1811.06475) has distinct extra jump probabilities after strict push and no push, unless the parameter $\nu=0$ in the nondegenerate regime. These direct identifications do not supply the required model.

## 2026-12-12 00:12 UTC. Physical time changes

Author calculation. For zero mass $q$ and positive conditional geometric success $r$, consider a queue by integer time slots with arrivals $a$ and current unfinished jobs $j$, after processing the previous slot. At $j=0$, only the incoming initial zero-length jobs complete immediately, so the capacity is geometric $K$ of tail $q$. At $j>0$ it is zero with probability $1-r$ and $1+K$ otherwise. Capacity in excess of available jobs is unused. Write $X_a,Y_j$ for count and carrier matrices, $U=Y_0,V=X_0,c=1-q,h=1-r$. Summation over all inputs yielding a fixed output gives, for $n\geq1$,
$$
 U X_n=q^n X_n U+r q^{n-1}\sum_{k=1}^n X_{n-k}Y_k,\qquad
 Y_n V=c X_n U+h\sum_{k=1}^n X_{n-k}Y_k.
$$
For $k,b\geq1$ it gives $Y_k X_b=c q^{-k} U X_{k+b}$. One derived relation is
$$
 Y_n V=(r-q)X_n U/r+(h q/r)q^{-n} U X_n.
$$
I shared this relation with the idle route. In scalar positive solutions, $Y_k X_b=c q^{-k}U X_{k+b}$ forces $X_b$ geometric in $b\geq1$. The second relation then forces $r=q$ since its left side scales with the $q^{-n}$-weighted geometric sequence. I return to hidden states of the particle-index queue, avoiding duplication with the idle and contour routes.

## 2026-12-12 00:20 UTC. Horizontal Hankel rank

Author proof and full reread in [horizontal.md](horizontal.md). The triangular inversion of reflected arrival profiles used in the parent queue route extends past predictions to profile measures. Removing bounded shifts of raw arrivals gives a finite-dimensional quotient if the arrival process has finite Hankel rank. The crucial trivial-intersection argument uses the cost of zero-output runs and holds even when the hidden representation has signed entries. A separate test on null signed measures rules out the first violation of a geometric ratio. This covers finite horizontal hidden states without assuming a finite representation of joint down-right words. No Brownian limit follows from the obstruction. Next try stationary laws with controlled infinite-dimensional predictions on a different cut, using the one-step profile identity (QH4) where useful.

## 2026-12-12 00:34 UTC. Positive shift operator

Author proof in [renewal.md](renewal.md). For decreasing discrete services, subtraction from the reflected arrival profile conjugates to an independent countdown operation on the output gaps, even conditionally on their past. This follows by driving the queue with independent stationary renewal clocks rather than fixed waiting times under a boundary shift. For Bernoulli service of success mass $p\leq1/2$, the countdown law is Bernoulli of success mass $p/(1-p)$. The expected residual shift has the exact conditional identity (QR4). Its quantitative implications for the stationary row are open.

A separate candidate for a tractable infinite-dimensional horizontal process is the output of an auxiliary server with service $u$ fed by geometric arrivals. Its cumulative gaps differ from an independent sum by a sojourn boundary. A necessary test comes from conditioning on a long zero suffix. For a fixed prefix $w$ with total $T$, apart from cases where the input sum on the suffix is at most $T$, the prefix must arise entirely from services whenever it is followed by zeros. Hence the relative masses of two equal-sum prefixes before a long zero string should force the actual service to be an exponential tilt of $u$. I will check whether that tilt can give a fixed point.

## 2026-12-12 00:40 UTC. One auxiliary server

Author proof in [auxiliary.md](auxiliary.md). For geometric primitive input and auxiliary service of full support with rational probability generating function, stationarity of that output under a second queue forces the service law of the second queue to be an exponential tilt and the numerator of the auxiliary generating function to be constant. For a convolution of geometric services I also get geometricity. The key observation is that a denominator zero gives a weighted transfer of an observable of the past. At two positive zeros with appropriate signs and nondegeneracy, the transfer conflicts with strict convexity of the vertical transform. This leaves reciprocal polynomial services with other poles and genuinely infinite-dimensional constructions open.

Earlier tests on a contour representation by signed Cauchy kernels led to a denominator defect. If the intermediate angular variable $x$ has fixed product $x y=z$, then integrating $(1-x_s/x)^{-1}(1-y_t/y)^{-1}x^i y^j$ in angle on $|x_s|<|x|<z/|y_t|$ gives $x_s^{(i-j)^+}y_t^{(j-i)^+}z^{\min(i,j)}/(1-x_s y_t/z)$. For nonconstant random $z$, the extra denominator does not permit the required scalar moments. Indeed constancy of the ratio of consecutive averaged moments for an interval of $x_s y_t$ forces $\mathbb E z\,\mathbb E z^{-1}=1$ by differentiation at zero. A two-component cancellation of the denominator fixes this order of multiplication only. With inner vectors $(1,-x_s/x)$ and $(1,y_t/y)$ the reversed order has rank two where the desired uncorrected kernel has rank one, already at a single fixed radius. I set aside this signed-kernel trial.

A Gumbel comparison gives a different conditional location. Independent Gumbel perturbations of the two incoming edges give location $\log(e^x+e^y)$ at heights $x,y$, by multiplying the two Gumbel distribution functions. The location for a single Gumbel vertex is $\max(x,y)$. The difference $\log(1+e^{-|x-y|})$ varies with the incoming gaps. Thus the direct link in [the edge model](https://arxiv.org/abs/2306.17060) does not supply a vertex model. The deterministic carrier rule of the box-ball system applied to positive alternating run lengths $W_i,A_i$ gives new hole length $(A_i-J_i)^++W_{i+1}$, with $J_i$ the workload just after loading the preceding ball run. This matches the interdeparture formula after an index shift. To use a joint invariant law here the old ball lengths would have to be i.i.d. and independent of the hole process, a further requirement. I have no such nongeometric law.

## 2026-12-12 00:48 UTC. Weighted recovery from past observations

Author proof [past.md](past.md). The weighted conditional expectation $g\mapsto\mathbb E[s^{J_0}g(A_{\leq0})\mid D_{\leq0}]$ is injective for every complex $|s|\leq1$, including zero. The endpoint weight at $s=0$ is an indicator and fixing the positive terminal value of the observed cumulative profile still gives a triangular system. As a consequence a fixed rational denominator for the one-step conditional generating functions must have roots disjoint from service poles. This rules out the trial with geometric conditional positive idle times and arbitrary past-dependent probability of a positive idle gap for every nongeometric rational service. It leaves general past-dependent kernels.

## 2026-12-12 00:58 UTC. The first two gap masses

Author proof [tail.md](tail.md). For Bernoulli-geometric service the stationary conditional gap law cannot have a single deterministic ratio already at every gap $b\geq2$, even when both initial masses depend on the whole past. The two-step idle identity (QT1) applied to the constant function gives a recurrence on a second function $f$. Applying (QT1) to that $f$ forces its first-order residual in (QT4) to vanish. This rules out a larger trial than geometric conditional idle times. Quantitative decay around a more general prediction kernel remains open.

The one-site countdown identity does not iterate directly through arbitrarily many queues with a fixed zero initial height. For the first gap alone, $m$ successive such updates convolve with $p^{*m}$. Subtracting a unit before them could be represented by a positive output kernel on every initial law only if $p^{*m}$ has nonincreasing masses. Indeed triangular inversion of convolution forces the countdown kernel at zero. If $p_1>0$ the ratio of the first two masses is $m p_1/p_0$, exceeding one for large $m$. This leaves an actual stationary boundary open.

## 2026-12-12 01:07 UTC. Infinite rank after every service word

Author proof [context.md](context.md) checked against (QH1) and the support and rank-one parts of [horizontal.md](horizontal.md). It is enough to examine a space of signed predictions small near zero cumulative gaps at all fixed thresholds. Differences of predictions after equal-sum output words belong to this space with a product of service probabilities as coefficients. If the prediction rank after any fixed word of support elements is finite, closure and ergodic averaging produce its unconditioned prediction in the same space. Substitution of the word for forced zeros then makes every threshold rate vanish, contrary to a repeated-word lower bound. This eliminates finite-state renewal blocks and finite rank after a marker. The initial approach went through conversion to physical-time count rank after positive gaps and a proposed extension of [Proposition 17](../idle/count.md). The direct comparison (QC2) avoids that step.

## 2026-12-12 01:14 UTC. Reversing a signed angular kernel

Heuristic algebra extending the signed-angle attempt at 00:40 UTC. Normalize angles by $x_v y_v=z_v$ with radial moments $\int z_v^k\,d\nu(v)=p_k$, and order the radii so $|x_s|<|x_v|<|x_t|$ and $|y_s|>|y_v|>|y_t|$. The two-component correction multiplies the angular kernel in the $Y_j X_i$ order by $1-x_s y_t/z_v$. In the $X_i Y_j$ order the uncorrected prefactors from the middle state give $c(v)=1-z_v$. If $p_0=p_1$, the mean of $c$ vanishes. This permits a rank-one reversed matrix, with scalar
$$
 M(w)=\int\frac{1-z_v}{1-z_v/w}\,d\nu(v),\qquad w=x_t y_s.
$$
The corner normalization would then require $M(w)=1-x_s y_t$. This is impossible on independent open sets of outer $x_s,y_s,x_t,y_t$ because the two sides vary in disjoint pairs of variables. Imposing a curve such as $y_s=1/(a-x_s)$ fails in the original order. The pointwise identity $x_v y_v=a y_v-1$ would give $p_1=a p_0 y_t-p_0$ for all $t$ by the desired corner moments. This excludes the simple rank restoration. Larger operator-valued representations remain open.

## 2026-12-12 01:28 UTC. Recovery and two poles for Bernoulli service

[bernoulli.md](bernoulli.md), Lemma 1 and Theorem 3 are author proofs. I rechecked the simple-pole and double-pole equations by extracting the constant and linear coefficients multiplying each exponential in (QB1). The positive-idle inversion recovers any input-past observable on the event of a positive terminal input. The two-pole test rules out a common quadratic denominator for the conditional generating functions, including a repeated pole. The first construction attempted finite hidden prediction of the next gap with unrestricted dependence on the infinite past. A stronger shift inversion for sequences of input-past observables appears to constrain all larger finite pole sets.

The corner relation has a general factorization by first storing a service value and a choice of the larger incoming height, then reconstructing the hidden state recursively on the corresponding side. The resulting state amounts to a recovering path with its weights. The Markov property for a version retaining the limiting information is already studied in [the corner report (DC26) and (DC27)](../corner/REPORT.md). I did not identify an independent stack law or control the tilted transfer growth. A separate latent geometric construction with independent horizontal latent variable $b$ and hidden integer $s$ uses the emitted gap $i=b+t-s$ when the new hidden state is $t$. For the direct queue version with independent hidden services $u$ and a reverse vertical queue with independent hidden services $v$, the coefficients at equal outer states zero and $i=j$ are a constant times $(ab)^i$ for latent geometric tail parameters $a,b$. The corner identity forces geometric service. More general hidden transitions remain open.

## 2026-12-12 01:30 UTC. Spectral propagation and a proposed numerical test

For sequences $v=(v_b)_{b\geq1}$ of bounded input-past observables, the operator $Lv$ with entries $\mathbb E[v_{b+J_0}(A_{\leq0})\mid D_{\leq0}]$ appears injective by fixing the terminal count plus $b$ during triangular inversion. It commutes with the forward shift $S$. On each simple pole label $a$ from a common denominator for Bernoulli service, $(S-c_a(qS+p a)L)(X_b g_a)_{b\geq1}=0$. Commuting the different annihilators predicts new labels at products of pairs and a necessary resonance for each original label
$$
 a=bc\left(1+\frac1{b/(1-b)+c/(1-c)+p}\right)
$$
with two distinct other labels $b,c$. Positive real labels alone cannot satisfy this for a largest label. I will test complex labels subject to (QP1) with $q=p=1/2$. Prediction before testing is that for some $0<\alpha<p$ the quantity $\log|q+p/a|+\alpha\log|a|$ strictly exceeds the smaller corresponding quantity for $b,c$. Values of $\alpha$ near $p$ may fail near the unit boundary because nonreal pairs allow a phase loss. This is only an algebraic test of a candidate exclusion.

The test at $p=1/2$ in [resonance.py](resonance.py) with seed 44467 and 50,000 pairs found negative margins for every grid value $\alpha=j/32$, $0\leq j\leq16$. For example at $\alpha=1/4$, rounded labels $a=-.216-.113i,b=-.187+.161i,c=-.121+.265i$ produced a margin near $-.0168$. The conjectured order fails numerically on this grid. I next test $p=1/10$ and $p=1/100$ with the same generator. For small $p$, (QP1) requires a positive real part of $1/a$ unless $|a|$ is small, so I expect possible margins near zero for $\alpha=p/2$ and need to check the rare region $|a|=O(p)$ separately if so.

The same grid at $p=.1$ and $.01$ also gave negative margins near $\alpha=p/2$ and at smaller values. This candidate order is set aside. [shift.md](shift.md) proves the shifted inversion and the necessary resonance relation (QS2) for any finite collection of simple poles. This excludes every collection of simple positive real poles and every collection of at most three simple poles. The transfer calculation uses the commutation of the shift and the sojourn-weighted shift kernel. Next try a positive representation of conditional idle tails using a descending ladder kernel.

## 2026-12-12 01:43 UTC. Extreme conditional tails

[extreme.md](extreme.md) proves that for uniform service and for bounded integer service with positive masses at zero and one, every fixed future block can be forced above every fixed threshold with conditional probability arbitrarily close to one by a positive-probability past event. I checked the profile density in Step 3, the conditional induction in Step 4, and the finite-column invariance principle in Step 5. The key observation arose from the vertical walk representation of idle tails. In reverse order, high output followed by very little total output allows many terminal sojourns on successive rows to be forced near zero. The law of a fixed number of later columns can then be bounded from below by Brownian passage with that fixed number of columns. In the queue orientation $\phi(n)=1$ at every separation, including for the selected uniform law. This rules out any uniformly tight predictor family and subsumes the pole exclusions for Bernoulli service. These statements give no contradiction to an $L^2$ estimate.

The moving-service bound may be made insensitive to an arbitrary fixed further output word by compensating the earlier insertion at the first future arrival jump of sufficient size. I will test whether this yields unbounded prediction even after a prescribed terminal block.

## 2026-12-12 01:46 UTC. Worst-case error after retaining the final gaps

[extension.md](extension.md) gives the strengthened result and [checks.md](checks.md) records the reread of both proofs. For every finite window length the essential supremum over earlier pasts of the total variation error of any window-based predictor is one conditional on almost every exact final window. Adding a service before the end of the low-output block and compensating at the first later input jump large enough leaves all later likelihood factors unchanged. This excludes uniform forgetting after regular windows and leaves average estimates open. The discrete version of this extension assumes a full interval of support.

## 2026-12-12 01:56 UTC. Other cuts

A geometric plus uniform service separates into an independent integer service and independent phase assigned to each vertex. The integer recursion gains the curl of neighboring phase-order indicators as in [the label construction](../idle/labels.md). Absorbing this curl into bounded deterministic changes of the two edge variables would require partial sums of the phase differences along a row to stay bounded. Two independent rows of uniform gap phases have cumulative difference with variance growing linearly. A direct bounded change of height by independent phases therefore does not remove the curl. Related rounding attempts are in the parent log.

A comparison with negative exponential vertex weights gives the update $H_i'=\max(H_i,H_{i+1})-E_i$, where $E_i$ are independent exponentials. For the intermediate $Y_i=\max(H_i,H_{i+1})$, strict local maxima are impossible since each maximizing height is used in an adjacent comparison too. On finite windows the density of $H'$ times $\exp(-\sum H'_i)$ is a survival function of a positively weighted law of $Y$. For a test profile with a strict peak, inclusion-exclusion expresses this survival function as the sum for raising the left neighbor to the peak and raising the right neighbor to the peak, minus the term for raising both. This constraint does not yield a tractable stationary profile. The sign reversal is also outside the nonnegative queue convention. I return to unbounded discrete services where an extreme high output does not force a small terminal sojourn.
