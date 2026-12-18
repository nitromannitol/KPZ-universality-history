# One comparison for the ordinary and shifted marks

**Conclusion, conditional.** I would use [C's layers](../c/proposal.md) through the two scale exponents and fixed-window estimates, [B's comparison](../b/proposal.md) without bins, and the [last endpoint](../../synthesis/02-endpoint.md) for the Brownian estimate. The [strict excess argument](../../synthesis/02-excess.md) works at the same levels and with the same age cutoff as B's comparison. It needs the constant-test convergence, before Brownian comparison. It has no role in proving the two scale exponents. All applications here assume the indicated manuscript inputs. This is an author comparison.

## Both measures in the same estimate

**Lemma, proved given the following inputs.** Fix a compact slope interval enlarged by reflection. Let $P\le k\le P^2$, $K_0>\max(26,12/\gamma_4)$, where $\gamma_4>0$ is from (4.9), and use the levels, cells and pinned input of [§9.2](../../../../../KPZ-universality/lpp/sections/sec09.tex#L131-L190) with no observation of a terminal height. Include the usual age truncation of the displaced measure. For the extra sources use exactly $0\le s<\lfloor P^{K_0}\rfloor$, $-s\le x\le0$, and the option (4.5) with the original weights at the marks increased by a fixed $0\le\beta\le\alpha\le1/8$. Denote either unnormalized measure on successful sources by $\nu$, retaining the source. For the displaced law the weight is $K_F$ of the two uniform ranks. For the extra law it is one. All experiments use the same product law before success is imposed.

Suppose at a fine level the ordinary meeting probability $a$ given the input and exterior, evaluated before selecting the cell, satisfies $a\ge c_0 g$, with
$$
 I=[\Delta(l_+),\Delta(l_-)],\quad
 \Delta(l)=L(l,F)-L(l,G),\quad g=|I|/A_i
$$
at two bracketing stations with four feasible continuations. Require also that both actual arms reach the top cut in the bracket. Here $F,G$ are the terminals at $0,k$, and each continuation omits the weight at the upper cut. Assume that outside $\nu$-mass $CP^{-10}$ these tests hold on at least half the fine levels. Assume the geometry of (9.3)–(9.4), $W_i\ge c\sqrt{T_i}$ and $A_i,W_i\le CT_i$. Then for every event $E$ observed by the last principal report,
$$
 \nu(E)\le C P^{27\zeta/5}\mathbb P(E)+CP^{-10}
        \le P^{6\zeta}\mathbb P(E)+CP^{-10}
 \qquad(P\text{ sufficiently large}).
 \tag{A1}
$$
For the extra law the case $E=\Omega$ suffices. The constants are uniform for every fixed pair of shifts.

**Proof.** Retain the outcomes at each level that meet both tests. For disjoint arms, testing the opposite continuation from either selected station bounds the raw terminal difference between the two selected values of $\Delta$. Exchange of tails orders $\Delta$, so the difference belongs to $I$. The event that both arms reach the bracket can use hidden weights. It is imposed inside the probability integral. The interval used for the bound is fixed given the exterior.

For the original displaced law the common parent term cancels. Thus for each source the raw difference on success is the first rank minus the second plus a fixed number after exposing everything else. The first rank costs at most $|I|$, even with the factor $K_F\le1$.

For the extra law the following proof requires only $dF=f_0\,dx$. Choose $M<\infty$ and $0<r\le1/4$ with $\mathbb P(f_0(\omega)>M)\le r$. Put $m=\lceil (2K_0+12)\log_2 P\rceil$. The first $m$ steps after the first mark are ordinary. They exist on success since $s\ge k-1$. Both forward cones of this duration are inside the box since $m=o(\sqrt{T_i})$. The probability of some first-arm prefix of length $m$ with every arrival in $\{f_0>M\}$ is at most $(2r)^m$. This event can be discarded for all levels at total cost $O(P^{-12})$ after summing the $O(P^{2K_0})$ sources.

On each remaining success take the first arrival $z$ of the first arm with $f_0(\omega_z)\le M$. For each of at most $2^j$ prescribed prefixes ending at that step $j$, fix everything except $\omega_z$. The first optimum equals the optimum constrained to visit $z$, which is a fixed number plus $\omega_z$. The second equals the optimum constrained to avoid $z$, fixed by the exposure. Indeed the arms are disjoint by uniqueness and exchange, as they start from distinct winning ancestors. The interval and density restriction therefore cost at most $M|I|$. The first $j-1$ prescribed arrivals lie in $\{f_0>M\}$ at joint cost at most $r^{j-1}$ after averaging. Thus the retained contribution is at most
$$
 \sum_{j=1}^m 2^j r^{j-1} M|I|\le 2M|I|/(1-2r).
$$
This is a bound on joint mass before normalization by success. It includes $g=0$.

For either law sum over the at most $CT_i^2$ sources in the cell. The density of the restricted report relative to counting measure on cells times the input and exterior law is at most $CT_i^2 A_i g\le C'T_i^2 A_i a$. Insert $\mathbf1_E$ before integrating, possible by nesting. Integrating the ordinary density over $E$ costs at most $\mathbb P(E)$. Average over all fine levels and multiply by two, then restore the exceptions. This proves (A1) since $T_i\le P^{9\zeta/5}$. B's sum without averaging also works with its logarithmic loss. Stopping at the first actual bracket event would need measurability which the argument does not require.

**Verification, conditional on B and the cited parts of §§9–10.** For each extra option add its success integral to the positive-integral test for an old realization. Use that realization for the normalization in (10.2). For (10.3) evaluate the old array with the very same option as the fresh path being bounded. The modified transition changes the parent contribution left of the source from $A_l$ to $A_{l+1}$. Thus an exterior prefix in one option need not be an allowed prefix in another. The comparison of old heights across options costs at most $C\log P=o(A_i)$ by comparing each with ordinary evolution. This is a height estimate. The deterministic comparison of path pieces uses the identical option on both arrays. The shifts affect only one step of bounded size, preserve the stay, and leave the three ordinary geodesic segments in Lemma 9.1 unchanged as types of paths. The fixed-shift ordinary array has product law before success. The polynomial union over all candidate vertices and sources of §§9.1 and 10.1 therefore applies. The original top-position test applies to the actual shifted paths. The positive-integral test alone would only certify positions for some old paths. The resampling for $a$ is the ordinary one. Fubini justifies all fixed-shift assertions under the integral in (4.9).

## Mixing and the strict bound with one choice of parameters

**Proved under B's comparison, (A1), (4.7), (4.9) and insertion.** Fix $K_0$ first, increasing it if needed for the original age estimates. The bound $W_T\ge c\sqrt T$ and (7.10) cost $CP^{2-K_0/2}$ for the ordinary cutoff, and the translation tail costs $CP^{2-K_0\gamma_4}$ for the original displaced cutoff. No age tail of the shifted measure is needed. In B's notation choose
$$
 0<\zeta<\min(\gamma_9/16,\eta_*/48),\qquad
 \rho=\eta_*/8 .
$$
Here $\gamma_9$ is the exponent in (9.3), and $\eta_*$ is fixed by the principal tests before $\zeta$ is chosen. B's (MA5) gives a mass error $O(k^{-\eta_*/4})$ after comparison and telescoping. Even keeping only $|q_k-\delta(d)|\le Ck^{-\rho}$ from (11.1) suffices, since $6\zeta<\rho$.

Now use $P=k$ and $a=k^{-(6\zeta+\rho)/2}$, uniformly for all slopes, once $k$ is large enough that $a\le1/8$. Reflect the slope if necessary, preserving $V(k)$ and $q_k$ by (4.7). Integrate (A1) on the triangle of shifts. By (4.9) and (4.7),
$$
 \delta(d)\ge |d|a+a^2/2
   -C\bigl(k^{1-K_0\gamma_4}+k^{6\zeta}a^2+k^{-\rho}\bigr).
$$
Every error is $o(a)$. For $d_*^2=c_{\rm ins}/2$, one fixed sufficiently large $k$ gives $\delta(d)\ge d_*a/2$ throughout $|d|\ge d_*$. Summing the increments in (4.7) gives $D(d)=d^2+2\delta(d)$. For $|d|\le d_*$, insertion gives $D(d)\ge c_{\rm ins}$. This proves a uniform strict excess. The second fine-band run in the original synthesis is valid and can be dropped with this choice. If one has only an unspecified exponent in (11.1) independent of the choice above, keep the separate run.

## Checks on the dependencies

**B, conditional on the prefix estimates.** The measured length is $g$, the variation of the two continuation prices' difference across the bracket. In the upper bound the fixed tube optimum equals the true one on occupation. Its centered value exceeds $-CA$ there because the unrestricted kernel connects the two largest prices, even when that connection leaves the tube. This lower test must be imposed in the witness outside the descendant. One can then drop all other conditions except this lower bound and the interval of length $Ag$. In the lower bound the odd additive matrices separate the even variables from the prices at both terminals. For fixed visible data $c_G-c_F\ge g$ by testing the other terminal on each route. For every hidden filling the integral in the scalar variable has the same length $c_G-c_F$. It is essential to take the absolute value outside this integral only after restricting its nonnegative integrand to a dominated Lebesgue measure. In the two experiments these lengths may differ. The lower bound by $g$ in each, followed by $a\le C_a g$, is exactly what (MA4) needs. A single deficit of mass $\epsilon$ can remove the density from an interval of length $\epsilon$ even for a uniform law. B's pairing avoids this problem because convolving either deficit with the bounded lower density costs at most the product of mass and supremum.

**C, conditional on (LC2) and insertion.** The early contradiction can use the low event before $W\le CA^2$ is available. Maximizing $A_T^2/W_T$ over shorter times at a fixed slope gives (LC7) with $a=1$ by cross multiplication. On a violating sequence the stationary input costs $O_L(\sqrt W)=o(A)$ on each fixed tube, after which localization controls its complement. In the covariance estimate the normalization $T\le CA^2W$ and $A^2\le CW$ give $W^3\ge cTA^2$. Thus $\ell_d(A/T)\ge c(A/T)^{2/3}$, enough for differentiability before invoking insertion. Directional identification on each fixed contact interval then gives the convergence and means required by [C24](../../../../unified/kpz-unified-short.tex#L3874-L4129). Two trials at the extremes of $I_T$ give $W\le CA^2$. This order avoids any use of (4.9) or (5.1) in (LC1).

**C to B, proved under the layer conclusions.** In B's §1 take (LC9) at a fixed radius larger than both the starting span and $C+1$ to bound the low tail away from zero. For the maximal-price pair use C §6 for a uniform high probability at fixed threshold. The secants of the logarithm then give the required density bounds without row conversion. For a restricted lower bound on a connection take $N$ large first, since $rW/W_H\ge crN^\kappa$ makes excursions of positive score rare at scale $H$. The two restricted laws then use disjoint tubes before imposing any conditions. This also justifies the change from auxiliary copies to restricted sampling in [the synthesis](../../synthesis/02-comparison.md). Keep (7.12), Lemmas 7.4 and 7.5, [the separation proof](../../synthesis/01-separation.md), Lemma 8.1, the tests of §§9–10 and the prefix for arbitrary fillings. C's handoff retaining §5.1, the full Lemma 7.2 and Corollary 7.3 can be shortened accordingly.

**Last endpoint, proved under (4.8) and (11.1).** In (E4) the indices $a_i-1$ are distinct and strictly below $j$, even when $a_{k-1}=j$. The pin cancels by translation invariance, so (4.8) uses only these lower indices. The errors $C((j-l)^{-\rho}+n^{-7/16})$ sum to $O(n^{1-\rho})$ for each fixed $l$ since $0<\rho<1/4$. This verifies (E2). The constant-test convergence identifies the mass, and the endpoint comparison alone would allow $D=d^2$. The extra estimate (A1) with (4.9) is what excludes this case away from zero.

**Scope, proved locally and conditional for the complete paper.** The shifted estimate uses only absolute continuity. Continuous log-concave distribution functions on $[0,1]$ with full support are absolutely continuous because they are locally Lipschitz in the interior and have no endpoint atoms. This class includes $F(x)=1/(1-\log x)$ for $0<x\le1$, extended continuously at zero. Indeed $(\log F)''=\log x/[x^2(1-\log x)^2]\le0$, whereas $\int_0^1 f_0^{1+\eta}=\int_0^\infty e^{\eta t}(1+t)^{-2-2\eta}\,dt=\infty$ for every $\eta>0$. Thus one cannot deduce the old convolution hypothesis from log-concavity alone. The explicit uses in §§5.1, 7.3 and 9.3 are removed in the combined proof. The extension of the whole paper requires checking the hypotheses of all retained inputs.
