# Testing nonlinearity by local changes of the noise

Use the notation of [the scale draft](../../manuscript/scale/scale.tex). In lattice space and discrete time let
$$
 h_i(t)=\xi_{i,t}+F_{i,t}\big((h_{i+j}(t-1))_{j\in P}\big),\qquad t=1,2,\dots ,
 \tag{GF1}
$$
where $P\subset\mathbb Z$ is finite and nonempty. Use independent identically distributed real rewards $\xi$, independent of all the rules $F$. Assume each rule finite, convex, coordinatewise nondecreasing and commuting with constant shifts. Assume the order, noise, input, stationary and maximum hypotheses of Section 1 at $d$, with the maximum error of order $N^{1/4}$ and with no hypothesis on $G$. Write $G(r)=(b(d+r)+b(d-r))/2-b(d)$.

**Theorem F, proved under the stated assumptions, conditional on Theorem 1.1 for the final convergence.** For a nonconstant reward assume one of the following.

1. The mass at the essential supremum is less than $1/|P|$. Take this mass to be zero for rewards unbounded above.
2. The updates have the form
$$
 F_{i,t}(x)=\tau\log\sum_{j\in P} a_{i,t,j}\exp(x_j/\tau)
$$
with fixed $\tau>0$ and finite nonnegative random coefficients, at least one strictly positive at each site.

Then
$$
 \limsup_{r\downarrow0}G(r)/r^3>0.
 \tag{GF2}
$$
This part needs no Brownian limit. With the Brownian row limit at $d$, the limsup is infinite provided either the maximum error is $o(N^{1/4})$ in every fixed moment or the second alternative of [Lemma C](critical.md) holds. Thus Theorem 1.1 applies with $p=3$. In particular this covers maxima and the displayed positive temperature rule with their respective reward assumptions. Under reward condition 1 it also covers the two-parent convex updates of Section 14 with cost $b_0|p-p_*|^\nu$, $3/2\leq\nu\leq2$, $0<b_0\leq C$, $0<p_*<1$, at every slope where the stationary hypotheses hold. The maximum estimate there gives $\alpha=1-\nu/2\leq1/4$. For bounded densities, [Proposition S](sparse.md) extends this to $13/9\leq\nu\leq2$ with $b_0$ bounded away from zero and $p_*$ bounded away from zero and one.

With the quantitative split of the single row at $d$ in [Theorem Q](curvature.md) the same conclusions hold with $G(r)\sim\ell r^2$ for $0<\ell<\infty$. That theorem applies to the full class of Theorem 1.1. Under the split the Brownian assumption can be replaced by a strictly positive limsup of the variance of a centered spatial increment divided by its length. A separate [Brownian growth example](diffusion.md) verifies all its microscopic hypotheses, including the stationary rows and finite positive curvature, for a nonlinear equation with a sum or integral of exponential drifts.

The forcing proof uses the cylinder estimate of Section 2. If $G=o(r^3)$, the centered heights of all fixed scaled slopes have a common bound of order $H^{1/4}$ over duration $H$. A change of the noise inside a sufficiently thin cylinder can produce a gain many times this large while barely changing the noise law. The two outer rows needed to dominate the collars can have arbitrarily large fixed scaled slopes. This order of choices is what permits the exponent $1/4$.

## Proof of Theorem F

**Proved step 1. A uniform bound over fixed scaled slopes.** Convexity of $b$ near $d$ follows from the coarse estimate and the opening argument of Section 2. Assume $G(r)=o(r^3)$ and take a supporting line of slope $-v$. Then
$$
 0\leq\Delta(u)=b(d+u)-b(d)+vu\leq2G(|u|)=o(|u|^3).
$$
Let $H$ be a positive integer and put $S=H^{1/4}$. For every fixed $A\in\mathbb R$, set $q=d+A/S$. For $|u|\leq r_0$ with $r_0>0$ sufficiently small and fixed,
$$
 |b(q+u)-b(q)+vu|\leq C\max(|u|,S^{-1})^3
 \tag{GF3}
$$
for all sufficiently large $H$ depending on $A$, with $C$ independent of $A$. If $|u|\geq |A|/S$, use the cubic upper bound at $d$ on both terms. Otherwise use $o(r^3)$ uniformly up to $2|A|/S$ for this fixed $A$.

For each $k\geq1$ we claim
$$
 \|\operatorname{osc}_{0\leq t\leq H,\ |x-vt|\leq S^2+O(1)} Z_q(x,t)\|_k
 \leq C_k S,
 \tag{GF4}
$$
where the threshold in $H$ may depend on $A$ but the constant does not. Use the proof of Section 2 with $p=3$ centered at $q$ instead of $d$, keeping speed $v$. In its auxiliary scaling take $(\lambda h)^{1/4}$ at duration $1\leq h\leq H$, where $\lambda\geq1$ is a fixed constant large enough for (GF3). The normalization parameter called $D$ in that moment proof can be set to one. No lower bound on the slope corrections is used. To see explicitly the only change, for the comparison tilt $a=\beta \sqrt r/(\lambda h)^{1/4}$ the two corrections from (GF3) in a margin have sum at most $2C h a^3$ once $r$ is large, because $a\geq S^{-1}$ and the tilt to be bounded is at most $a/10$. With $L=2r(\lambda h)^{1/2}$ this is at most $a L/100$ on choosing $C\beta^2/\lambda\leq1/100$. The coarser bounds use the same fixed compact interval of physical slopes. The last spatial mesh is bounded below, and the maximum error at duration $h$ costs $O(h^{1/4})$. In the absorption step one can use $\tau=3/2$ since the exponent $\nu$ there is one. This gives (GF4) by the box estimate, with constants depending on the stationary and maximum bounds, fixed slope interval, $v$ and $k$.

**Proved step 2. A path sampled before changing the noise.** Start a stationary field $U$ of slope $d$ pinned at zero. At each update choose a subgradient of the rule at its actual inputs. All coordinates are nonnegative by monotonicity and sum to one by constant shifts. A measurable choice is obtained by taking the minimum norm element of the subgradient set, a compact subset of the simplex defined by the supporting inequalities at rational arguments. Equivalently minimize the norm first with only the first $n$ inequalities on the simplex, then take the limit by compactness. Measurability of the finite minimizations follows by rational approximation with vanishing slack.

Use these probabilities as a backward random path from $(j,H)$, $j$ nearest $vH$, through the original field. Denote its spatial positions by $I_t$. We need only numbers $a<b$ and $c>0$ independent of $H$ such that $\mathbb P(\xi\geq b)>0$ and, for large $H$,
$$
 \mathbb E\sum_{t=1}^H {\bf1}_{\{\xi_{I_t,t}\leq a\}}\geq cH.
 \tag{GF5}
$$
The expectation includes the path. This is also a sufficient replacement for alternatives 1 and 2.

In case 1 choose $a<b$ with $\mathbb P(\xi>a)<1/|P|$ and $\mathbb P(\xi\geq b)>0$. At each deterministic path the reward indicators are independent. For $s>0$ large and $\theta>0$ small,
$$
 |P|e^{s\theta}\big(\mathbb P(\xi>a)+e^{-s}\mathbb P(\xi\leq a)\big)<1.
$$
By exponential Markov and the union bound over at most $|P|^H$ paths, except at exponentially small probability every path sees at least $\theta H$ low rewards. This gives (GF5) with $c=\theta/2$.

In case 2 it remains only to address a finite essential supremum $M$. Fix $\ell_0<a<b$ with $\mathbb P(\ell_0\leq\xi\leq a)>0$ and $\mathbb P(\xi\geq b)>0$. The subgradient probabilities telescope to the probability of a path proportional to its product of coefficients times the exponential of its initial height and total reward divided by $\tau$. Given the initial row, the rules and all rewards but one at a specified vertex on a fixed path of positive weight, its probability as a function of that reward $x$ is
$$
 p(x)=\frac{C_0 e^{x/\tau}}{C_1 e^{x/\tau}+C_2},
 \qquad C_0,C_1>0,\quad C_2\geq0.
$$
For $\ell_0\leq x\leq a$ it is at least $e^{(\ell_0-M)/\tau}p(M)$, whereas it never exceeds $p(M)$ on the support. Integrate and sum over paths at each time. This proves (GF5) with $c=e^{(\ell_0-M)/\tau}\mathbb P(\ell_0\leq\xi\leq a)$.

**Proved step 3. Increasing some rewards.** Put $\gamma=b-a$ and $p=M_0 S/H$ for a large constant $M_0$ to be fixed. At each low site independently with probability $p$ replace its reward by a draw conditioned to be at least $b$. Write $\chi_{i,t}$ for the indicator of this operation. For now generate the indicators on the entire lattice. Starting from zero define
$$
 D_i(t)=\gamma\chi_{i,t}+
 \sum_{\ell\in P} p_{i,t,\ell}D_{i+\ell}(t-1),
$$
where $p_{i,t,\ell}$ are the original subgradient weights. By the supporting inequality, $U+D$ is a subsolution of the modified dynamics wherever these replacements are made. The subsolution at a site is the original height plus $\gamma$ times the conditional expected count of replacements along the frozen path from that site.

At each site up to time $H$, Jensen over the frozen path and the independent coins give
$$
 \mathbb E\big[e^{D_i(t)/\gamma}\mid U,\xi,F\big]\leq e^{(e-1)pH}.
$$
The same argument with a square gives $\mathbb E D_i(t)^2\leq\gamma^2(pH+(pH)^2)$. Also $\mathbb E D_j(H)\geq c\gamma pH$ by (GF5). Cauchy-Schwarz therefore gives
$$
 \mathbb P\big(D_j(H)\geq c\gamma M_0 S/2\big)\geq c^2/8=:\rho
 \tag{GF6}
$$
for $pH\geq1$. On every polynomial number of prescribed sites $D_i(t)\leq4\gamma M_0 S$ simultaneously with probability tending to one, by the exponential bound. The path does not have to stay inside the cylinder below.

**Proved step 4. Cost and comparison.** Actually replace the noise only on $|i-vt|\leq L+C_0$ with $L=\epsilon S^2$, where $0<\epsilon<1$ and the fixed collar covers the parents and moving boundary. The one-site density relative to the original law is
$$
 1-p{\bf1}_{\{x\leq a\}}+
 p\frac{\mathbb P(\xi\leq a)}{\mathbb P(\xi\geq b)}
 {\bf1}_{\{x\geq b\}}.
$$
Its second moment is at most $1+C(a,b)p^2$. The number of modified sites is at most $C H(L+1)$. Thus total variation between the modified and original experiments, including the independent rows and all rules, is at most
$$
 \tfrac12\left(\exp\{C(a,b,P,v,C_0)M_0^2(\epsilon+S^{-2})\}-1\right)^{1/2}.
$$
Here the modified experiment includes the modified array alone, without the original array or the coins.

Use the same initial row as for $U$ and two further independent stationary rows of slopes $d\pm A/S$, pinned at zero then lowered by $A\epsilon S/2$. On the modified array evolve the three rows separately, and evolve their initial maximum to obtain $Y$. In both experiments subtract the common plane of slope $d$ and growth $b(d)$. Before changing the noise, (GF4) bounds the centered oscillations of these rows on the cylinder by $C_k S$ in $L^k$, independently of each fixed $A$. The maximum error at $(j,H)$ has the same bound. Choose $K$ so that failure of any of these bounds with threshold $KS$ costs less than $\rho/8$, also allowing that threshold for the original $U$ by a separate union bound. Choose $M_0$ so that $c\gamma M_0/2>4K+1$. Then choose $\epsilon$ so small that total variation is less than $\rho/8$ for large $H$. Finally take $A$ fixed with $A\epsilon/2>4\gamma M_0+4K+2$.

The tilted rows have plane corrections $H\Delta(\pm A/S)=o(S)$ at each of these fixed slopes in scaled units. The fixed collar and rounding errors are $o(S)$. Thus, except with probability less than $\rho/2$ for large $H$, the corresponding tilted rows dominate $U+D$ on the lateral collars and lie below the modified central row at the terminal. On the base $D=0$. Order and the local recursion give $Y\geq U+D$ throughout the cylinder, by induction using the subsolution inequality only inside it. Yet at the terminal $Y-U\leq3KS$ by the two central bounds and the maximum error estimate. This contradicts (GF6), proving (GF2). Apply [Lemma C](critical.md) to exclude a finite positive limsup under its additional assumptions.

## A shorter forcing test and the scope of the result

**Proved variant.** In (GF1) convexity is unnecessary for (GF2) if the independent rewards have a density $f$ with $\sqrt f$ absolutely continuous and $(\sqrt f)'\in L^2(\mathbb R)$. This includes Gaussian noise. More generally one only needs the squared Hellinger distance of the reward and its translate by $u$ to be $O(u^2)$ for small $u$.

Indeed increase every reward in the cylinder by $p=M_0 S/H$. The subsolution inside is now exactly $U_i(t)+pt$ by constant shifts, so there is no path test. For a density as above, the fundamental theorem of calculus and Cauchy-Schwarz give
$$
 \int(\sqrt{f(x-p)}-\sqrt{f(x)})^2\,dx
 \leq p^2\int |(\sqrt f)'|^2.
$$
The squared distance of the product is at most the sum of the single-site squared distances by multiplying the affinities. Total variation is at most the Hellinger distance in this convention by Cauchy-Schwarz. Thus the cost is $O(M_0\sqrt{\epsilon+S^{-2}})$, as needed in step 4. There take $\rho=1$ and replace both gain bounds by $M_0 S$. When the maximum error is $o(N^{1/4})$, the first part of [Lemma C](critical.md) still applies.

**Proved obstruction to deleting all nondegeneracy conditions.** On real lattice heights use
$$
 h_i(t+1)=\max\{h_i(t),h_{i-1}(t)-2+\zeta_{i,t+1}\},
$$
where the $\zeta$ are independent uniform variables on $[0,1]$. The rule is order preserving, uses fresh independent local noise, commutes with constants and preserves maxima exactly. Local comparison follows by induction with a collar of width $2+|v|$. Every height of at most linear growth is admissible, and the noise affects outputs for some such inputs, for example a line of slope $-3$. At $q\in(-1/4,1/4)$ take independent spatial increments $q\pm 1/4$ with equal probabilities. Every increment exceeds $-1$, so the second term never wins. The profile is static, giving stationary space-time increments, the square root bounds by the moments of sums of independent signs, and the Brownian limit with $D=1/16$. Nevertheless $b(q)=0$ on this interval and $G\equiv0$ near zero. This rules out replacing the power test by the mere presence of random local rules. The example has no independent additive reward at each site.

**Open scope.** Theorem F requires either the path test (GF5) or another mechanism such as the translation test. For max rules the argument does not treat all large top atoms. Its forcing calculation is critical at exponent $1/4$. For an error scale $S=H^\alpha$ the same Gaussian translation by $M_0 S/H$ on width $\epsilon S^2$ has affinity $\exp(-c M_0^2\epsilon S^4/H+o(S^4/H))$ for variance-one rewards and fixed positive $\epsilon$, since the one-site affinity is $\exp(-p^2/8)$ and the site count is asymptotic to $2\epsilon S^2 H$. Hence the two product laws have total variation tending to one when $\alpha>1/4$. This excludes that fixed-width-ratio comparison, leaving smaller widths and different perturbations open.

## Checks on the scale argument

**Proved local checks, conditional on the hypotheses and the later identification theorem of the draft.** In Section 2 the preliminary argument proving convexity uses only the fixed-slope coarse bound. In the regime $u>H$ the unit-increment estimate costs $(\sqrt H/u)^k\leq u^{-k/2}$ in probability. For the refined comparison the spatial costs use the larger moment order $2k/(1-\tau/2)$ while the bad margins cost $M^k u^{-k\tau\nu}$. The strict inequality $\tau\nu>1$ is needed only for that last term to be absorbed. These facts do not require diverging selected ratios when $\lambda$ is fixed and positive as used above.

Section 3 uses the vanishing scaled error both for continuity and for preservation of maxima. The bounded-error variant in [Lemma C](critical.md) modifies only the preliminary argument at cubic order. Once the limsup is infinite the original proof applies. For the compact comparisons in Section 3 use the first lower bound for $Kg$ before dropping the two lowered slants in the comparison of $Kf$ to $Kg$. Constant shifts depending on the two profiles can be discretized on a fixed bounded scaled mesh before taking limits. For countable extension one fixes the common auxiliary rows before exhausting the lists, so there is no union over independent failure events.

In Section 4 the density comparison needs only a moment of the absolute log ratio under the initial tilt. It is the sum of two endpoint changes multiplied by $m/2$ with opposite signs. Both changes have uniformly bounded moments by repinning and the envelope bound for inputs with bounded Lipschitz trend. The clipped-tilt argument (CE3) gives another proof of the lower drift conclusion there.

In Section 11 the coupling can be implemented by first taking independent limiting Brownian rows, then forming the central row from their two halves, and finally sampling the microscopic rows from the conditional laws given those limits. One uses the entire original and copied noise within their retained regions. The two copies remain independent. Closed equality on finite lists after taking the scaled error to zero gives the probability estimate for every such list, hence for the continuous paths by exhaustion. For the scale identification, with $\theta=2z/D$ the correction from the end of Section 2, namely $T_n\Delta(\theta S_n/W_n)/S_n$, is $\Delta(r_n z)/(D^2G(r_n))$. The average over $z=\pm1$ equals $D^{-2}$, giving the time multiplier one after the two centering terms vanish. The selected-radius transfer uses the strict factor $2^{p-2}>1$. It proves regular variation but supplies no summability on its own, as the [last example in Theorem Q](curvature.md) shows.
