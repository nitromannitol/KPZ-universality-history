# Comparison and a direct bound for the maximum

**Scope, conditional.** Use the [shifted experiment](../a/proposal.md), [comparison of split probabilities](../b/proposal.md), [endpoint calculation](../../synthesis/02-endpoint.md) and [strict excess argument](../../synthesis/02-excess.md). Use the arrival convention and Condition B. All constants can be taken on any fixed compact interval of labels enlarged to include its reflection and the nearby comparison slopes. The proof is conditional on the source results listed in [the layer proposal, §7](proposal.md), as modified below, and the cited portions of the other proposals. The conclusions are uniform in each fixed label. The almost sure event for directional limits may depend on that label.

**Maximum comparison, conditional on the inputs in the first paragraph and the list below.** Let $Z_i=H_i-H_0-di$ denote the centered stationary profile and let $W$ be standard two-sided Brownian motion pinned at zero. Write $D(d)$ for the variance rate of the profile. For every positive integer $N$ and every deterministic list $(c_i)_{|i|\le N}$,
$$
 \left|\mathbb E\max_{|i|\le N}(Z_i+c_i)-\mathbb E\max_{|i|\le N}\big(\sqrt{D(d)}\,W(i)+c_i\big)\right|
 \le C N^{1/2-\rho/5}\log(2N),
$$
where $\rho$ is the exponent in (11.1). The proof uses the last-coordinate calculation (E4)–(E6) and the derivatives of the logarithm of the sum of exponentials in suffix directions.

## The two local comparisons

**Density bounds, proved given the preliminary estimates.** In [B, Lemma 1](../b/proposal.md) use (LC9) directly with $T=t=H$ and a fixed radius large enough for both the input window and $C+1$. The event forces every unpriced kernel to be at most $-(C+1)A_H$. It gives the lower CDF bound even conditionally in the tube problem by independent extension. The last paragraph of [C, §6](proposal.md) gives the opposite upper CDF bound at $C$ for the pair with the two highest prices. Use (LC11) for the right cutoff $D$ in the log-concavity estimate. Thus the bounded-range density lemma uses no row conversion or density estimate for unbounded negative costs. The upper bound in B, §2 needs the full kernel test added to the witness. The optimal value on the indicated route then equals the unrestricted optimum, and the latter tests the two highest prices even when their best connection would leave that tube. This justifies $V-m\ge-CA$ on the event before the other restrictions are dropped.

**Convolution, proved under the split comparison, §3 up to the density estimate.** The fixed price lists for a given even connection come from the two neighboring rewards after splitting the odd matrices. They remain fixed when any of the even connections change. Given these lists and the exterior, independence across disjoint counted intervals survives the separate restrictions, with their masses retained. On one such interval the two independent auxiliary samples with $|Y|\le h=50B/N$ give a difference law dominating $\mu=c^2h\mathbf1_{[-h,h]}\,dx$. Their agreement with the actual sampled score on the two tubes costs a total mass at most $N^{-16}$. Thus the actual restricted law dominates $\mu-\epsilon_j$ for some $0\le\epsilon_j\le\mu$ of mass at most $N^{-16}$, by taking the deficit relative to $\mu$. This is a measure bound. It need not imply a density bound at every smaller interval.

Only the last two connections need be convolved to remove the deficits. Their convolution dominates
$$
 \mu*\mu-\epsilon_{N-1}*\mu-\mu*\epsilon_N
 \ \ge\ (c^4h^3-2c^2hN^{-16})\,dx
 \quad\text{on }[-h,h].
$$
For every $|x|\le10B$, restrict each of the first $N-2$ summands by $|X_j-x/N|<h/(8N)$. This gives at least $c^2h^2/(4N)-N^{-16}$ in mass per interval, and $|x-\sum_{j\le N-2}X_j|\le2|x|/N+h/8<h$. Integrating the last density first and then using Tonelli gives a lower density on $[-10B,10B]$ of
$$
 \frac{c^4 h^3}{2}\left(\frac{c^2 h^2}{4N}-N^{-16}\right)^{N-2}>0
$$
for all large fixed $N$, even or odd. The positivity is independent of the width of the test interval. Pairing all intervals as in [the split comparison, §3](../b/proposal.md) gives the same conclusion.

**A point about measurability, proved given the prefix construction.** Use the actual restricted product law and integrate the absolute value of the difference of the two hidden integrals on each descendant. The suffix variable $X_*$ is a function of visible weights only. The auxiliary arrays are used in estimating its law. No hidden filling is selected when imposing the restrictions on the odd matrices and rewards. For each filling and each option the interval for $X_*$ has length $c_G-c_F\ge g$ and lies in $[-9B,9B]$. The common length, independent of the option, is needed before moving the absolute value outside the integral. One cannot substitute $g$ separately in the two signed contributions. This order of operations in [B, §4](../b/proposal.md) gives (MA4) with $s_j=g_j$. The old realization gives $g_j>0$ on passing reports by strict uniqueness. The nonlinear test of positive conditional probability in §10.4 still has to be made at the finer report.

**Strict excess, proved given the shifted frequency test and (4.9).** The argument of [the shifted experiment, §1](../a/proposal.md) uses disjoint optimal continuations after the two marks. On those paths the exposed suffixes are independent of the unexposed first $m$ arrivals, so the fixed-prefix convolution argument applies. Under the retained Condition B it suffices to take $m=\lceil1+1/\eta\rceil$. The version in [the strict excess note](../../synthesis/02-excess.md) also works. For a first bounded-density vertex $z$, fixing a prefix of length $j$ allows the previous bad arrivals to be charged $4^{1-j}$, independently of the arrival at $z$. The opposite optimum is the one avoiding $z$ on the event in question. The constrained optimum through $z$ has coefficient one at its arrival. This is why a single tested path suffices. Sum over the $2^j$ possible prefixes before summing over sources. At a fixed source the probability of any remaining path with $m$ bad arrivals is at most $2^{-m}$. For $T=\lfloor k^{K_0}\rfloor$ use $m=\lceil(2K_0+12)\log_2 k\rceil$, which fits every fine box for large $k$ since $W_i\ge c\sqrt{T_i}$.

Use the exterior bracket from [the split comparison, §2](../b/proposal.md) for this argument. It contains the realized difference by continuation comparison whenever both top stations are in the bracket. Its length $A_i g_i$ is bounded by $C A_i a_i$ on the passing tests. This removes the slack test in [the shifted experiment, §2](../a/proposal.md). The two shifted marks are allowed in a witnessing old array. In comparing to a fresh ordinary path in (10.3), recompute the old exterior bounds for the ordinary option, as in [the release, §10.2](../../../../../KPZ-universality/lpp/sections/sec10.tex#L112-L144). No shifted draw is used to sample the fresh ordinary interior. This avoids any assertion of domination of a translated weight law by the original law. The pointwise-in-shifts estimates suffice by integration.

## Combined order and exponents

**Conditional on the imports above and the remaining release inputs below.** The following order avoids feeding strict excess back into the scales.

1. Use the finite launch moment (LC2) and the C24 insertion increment at the places specified in [C, §§1–4](proposal.md). This gives (LC1), (LC3), (LC9), $W_T\ge c\sqrt T$ and $A_T\ge cT^{1/4}$. Use [the layer estimates, §§5–6](proposal.md) for (7.1), (7.2) and the one-pair high score. With $P_c=\lceil10/\kappa\rceil$ the common exponent $1/(8P_c)$ suffices. Use $\kappa_0=\kappa/3$, $P_0=\lceil2/\kappa\rceil$ in the smaller-height choices, and $\gamma_9=\kappa/16$ for (9.3).
2. Keep [Proposition 4.2](../../../../../KPZ-universality/lpp/sections/sec04.tex#L158-L419), including (4.7)–(4.9), with age exponent $\gamma_4=1/256$ as in [the layer estimates, §7](proposal.md). Take $K_0>\max(26,12/\gamma_4+4)$. Keep Lemma 3.2, the disjoint occurrence input in Lemma 3.4, Lemmas 7.4–7.5, (7.11)–(7.12), [the exact path separation argument](../../synthesis/01-separation.md), and Lemma 8.1. The fixed-range density lemma above suffices in these applications. The split comparison replaces Proposition 8.2, the bin test, §9.3 and Corollary 7.3. Keep the geometry and frequency tests of §§9.1–9.2, 10.1–10.3, the last-exit and projection argument of §10.4, the common prefix of §10.5 and its positive probability in §10.7, with the modifications in the split comparison. The arbitrary-filling comparison is needed in the prefix argument.
3. Sample every $L$th dyadic level with $c2^{\kappa L}\ge8$ in (LC1). Use the fixed principal radius of the split comparison. At an earlier width first exceeding $(D+3)W_i$ the overshoot is bounded by the fixed adjacent scale ratio, so the number of uses of that earlier index is bounded independently of $D$. The earlier uniform continuation bound thus costs only $C\sqrt D$ at the current scale. Choose $D$ large before the suffix parameters. With $l$ the refinement lag, $J\ge c_J\log P$ principal levels, $CP^{-\eta_1}$ the joint exceptional probability and $C_a,c_*$ the constants in (MA4), take
$$
 \Lambda=1+\frac{c_*^2}{4C_a^2},\qquad
 \eta_*=\min\{1,\eta_1,c_J\log(\Lambda)/(2l)\},\qquad
 0<\zeta<\min\{\gamma_9/16,\eta_*/48\}.
$$
For both report laws the sum over passing fine levels costs at most $C(\log P)P^{27\zeta/5}\le P^{6\zeta}$ for large $P$. Thus (MA5) with truncation $P^{6\zeta}$, discarded mass $CP^{-10}$ and at least $J/2$ joint passes gives error at most
$$
 CP^{-10}+C\big(P^{12\zeta-\eta_*}+(\log P)P^{6\zeta-10}\big)^{1/2}
 \le C'P^{-\eta_*/4}.
$$
Use the constant test and telescope over successive squarings. Restore the profile by [the zero-filled box estimate](../../../../../KPZ-universality/lpp/sections/sec11.tex#L106-L123). Since $9\gamma_9/20<1/16$, the reconstruction error is at most $Cn^{-7/16}\operatorname{Lip}(G)$ and we can take $\rho=\eta_*/8$ in (11.1).
4. Summing (4.7) gives $D=d^2+2\delta(d)$ and $|V(k)/k-D|\le C k^{-\rho}$. Insertion gives $D\ge c_{\rm ins}$ and monotone coupling gives Hölder exponent $\rho/3$ by the calculation in [§11.2](../../../../../KPZ-universality/lpp/sections/sec11.tex#L144-L152). For strict excess run only the shifted fine test again with $0<\zeta'<\min\{\gamma_9/16,\rho/12\}$. Then $B=k^{-\rho/2}$ makes $k^{6\zeta'}B^2+kT^{-\gamma_4}+k^{-\rho}=o(B)$ in (4.9). Use $|d|\ge\sqrt{c_{\rm ins}/2}$ for the shifted comparison and insertion below that threshold. This replaces the remaining input from released §5.1. The proof of (11.4) uses the variance rate before strict excess.

## The last endpoint and the maximum

**Check of (E4)–(E8), proved under the hypotheses there.** In (E4) shifting earlier indices by one, with the explicit subtraction of $h=e/\sqrt n$, gives exactly the centered earlier sites. The last argument includes $+h$ under the law before translation. The pin cancels by invariance. Hence the remainder is $w'(1)-w(1)+w(0)$, including when $j=a_{k-1}$. For the square test the cross derivative is $-2$, so (E5) has coefficient $e^2+2q_n$. In (E6) use $\sum_{i<k}f_{ik}=-f_{kk}$ before changing the ordinary evaluation point. This avoids a factor of $k$. The two radii $n\le n'\le2n$ in (E8) can be compared at $b=n$ in (E5). The normalized fourth moment bound in (E7) gives $O(n^{-2+2r})$ above cutoff $n^2$ at order $2+r$, and the interpolation weight $(2-r)/(2+r)>4/7$ suffices for $r=\delta/4$. The general moment bootstrap and the process interpolation in (E8) can both be omitted for the LPP maximum.

**A short proof of (11.4), proved under (LC3), (4.8), (11.1) and $0\le D=d^2+2\delta(d)\le C$.** Take $n=2N$ in (E1)–(E6). Here $e=d$, $r_j=0$, $q_n=\delta(d)$, and the error at $(l,j)$ is at most $C((j-l)^{-\rho}+n^{-7/16})$. Thus $\delta=\rho$ in (E2). Split $[-N,N]$ into $m\asymp n^{2\rho/5}$ consecutive integer blocks of lengths at most $Cn/m$, with zero a left endpoint. Retain the left sites $a_i$ and put $u_i=\max_{j\text{ in block }i}c_j/\sqrt n$. In either process the normalized expected error in the maximum from using these sites is at most $Cm^{-1/2}\log(2m)$ by (LC3) or the Gaussian maximal inequality, with moment order $\max(4,\log(2m))$ and the sum over blocks.

For site values $x$ and pin index $p$ with $a_p=0$ use
$$
 F(x)=s^{-1}\log\sum_i\exp(s(x_i+u_i))-x_p,
 \qquad s=n^{\rho/5}.
$$
The error is at most $s^{-1}\log m$ for a pinned profile. The linear subtraction gives invariance under adding constants. On completing a gap by independent future Gaussian increments as in (E6), the moving coordinate shifts a suffix of site values. Each earlier coordinate shifts one site. For all directions $v,w,z$ of sup norm at most one, differentiating the exponential probabilities yields
$$
 D^2F[v,w]=s\operatorname{Cov}(v_I,w_I),\qquad
 D^3F[v,w,z]=s^2\mathbb E[(v_I-\mathbb Ev_I)(w_I-\mathbb Ew_I)(z_I-\mathbb Ez_I)]
$$
where $I$ has probabilities proportional to $\exp(s(x_i+u_i))$. The map from the partial vector to the completed vector has linear part of sup norm one. Consequently $M_1+M_2\le Cs$ and $M_3\le Cs^2$ in every step of (E6), after averaging over the future as well. Each earlier site occurs at most once for each $j$ in the sum. The total normalized error is at most
$$
 C\left(m^{-1/2}\log(2m)+s^{-1}\log m+n^{-\rho}ms^2\right)
 \le C'n^{-\rho/5}\log(2n).
$$
This gives (11.4) for every $\gamma'<\rho/5$, for instance $\rho/6$, after multiplying by $\sqrt n$. No continuity in the slope or strict excess enters this last step.

**General Lipschitz tests, proved under the endpoint assumptions.** For the full process use independent centered Gaussian noises of variance $\sigma^2$ on all dyadic blocks of the ordered sites, padding the length to a power of two. Add to each site the noises of its ancestors including the singleton. The maximum perturbation has first norm $O(\sigma\log(2m))$ by the Gaussian union bound. Each singleton and suffix direction is the sum of at most $C\log(2m)$ disjoint block indicators. Thus it lifts to a Gaussian direction with Euclidean norm at most $C\sqrt{\log(2m)}$ in the block variables. Applying one and two density derivatives and then the original Lipschitz bound as in (E3) gives $M_1+M_2\le C\sigma^{-1}\sqrt{\log(2m)}$ and $M_3\le C\sigma^{-2}\log(2m)$. For independent singleton smoothing alone, the Euclidean norm of the corresponding suffix indicator is the square root of its length. The block construction gives the same powers as the maximum proof for Lipschitz tests under (LC3), choosing $\sigma=n^{-\rho/5}$. Under (E7)–(E8) alone take $a=1/2-1/p$, $m\asymp n^{\delta/(1+3a)}$ and $\sigma=m^{-a}$. The three errors are $O(m^{-a}\log(2m))$, $O(n^{-\delta}m^{1+2a}\log(2m))$ and $O(mn^{-3/8})$. The last is smaller because $\delta<1/4$. Hence every exponent below $\delta a/(1+3a)$ is available.
