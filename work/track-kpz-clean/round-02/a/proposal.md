# Strict excess from the reports at small scales

In the reversed coordinates of [the released LPP paper, §4.2](../../../../../KPZ-universality/lpp/sections/sec04.tex#L158-L223), let $H$ be the stationary profile with mean increment $d$. Put $V(k):=\operatorname{Var}(H_k-H_0)$ and $q_k:=D_{0k}(1)$ for the mass in (4.6). All estimates below are uniform on a fixed compact interval of slopes enlarged to contain its reflection. The event defining the Busemann field may depend on the slope.

**Theorem, conditional.** Under [Condition B](../../../../../KPZ-universality/lpp/sections/sec01.tex#L13-L20) and the inputs below there is $c>0$ depending only on the law and the compact interval such that
$$
 D(d):=\lim_{k\to\infty} V(k)/k\ \geq\ d^2+c\,.
$$

Use (4.7) and (4.9), [the insertion estimate in C24](../../../../unified/kpz-unified-short.tex#L3880-L4129), the proof of the fine band assertion of [Lemma 10.1(i)](../../../../../KPZ-universality/lpp/sections/sec10.tex#L7-L16) and the estimate $|q_k-\delta(d)|\leq Ck^{-\rho}$ from [Proposition 11.1 at the constant test](../../../../../KPZ-universality/lpp/sections/sec11.tex#L9-L22), with $0<\rho<1/4$. Use [the first synthesis](../../synthesis/01-assembly.md) with [the scale estimate (S1)](../../synthesis/01-scales.md), so the scale and report estimates use insertion and have no dependence on (5.1).

**Method, conditional on the stated inputs.** The term $|d|B$ in (4.9) is decisive away from zero. For every $\epsilon>0$ we bound the error integral up to polynomial age by $C_\epsilon k^\epsilon B^2$ using the ordinary report probability. This avoids comparing two densities at the upper endpoint of the weight law.

## A bound for extra sources

**Definitions.** Fix large integers $k,T$. Use $n=k$ in [§9](../../../../../KPZ-universality/lpp/sections/sec09.tex#L131-L190). At each source $O=(x,-s)$ with $0\leq s<T$ and $-s\leq x\leq0$, use (4.5), replacing the two marks by a pair of law $\mu$ independent of the other weights and the pinned input. Both marked sites are inside the box attached to their source at every relevant level. The pair may depend in law on $O$. A **success** means that the respective marked sites maximize for terminals $0,k$. Let $\nu_\mu$ be the sum of the laws restricted to success, with the source retained. We count no ages outside this list.

For a fine level $i$ write $T_i,W_i,A_i$ for its height, width and cost scale and $B_c$ for the box of cell $c$ in (9.4). At that level a report specifies the cell $c$ of the source or the ordinary meeting, the pinned input, the ordinary weights outside $B_c$, and an interval $I$ of length $\ell$ containing the raw terminal difference. The intervals may form a countable measurable partition chosen from this exterior and input for each cell. Write $a_i$ and $b_i$ for the ordinary and extra source report densities with respect to the same measure, counting cells and intervals and using product sampling for the exterior given the input. In particular $a_i$ is the conditional probability of the ordinary meeting in $c$ and difference in $I$, calculated before selecting the cell and interval.

**Lemma, proved under the stated hypotheses.** Fix $\zeta>0$. Suppose each cell has at most $CT_i^2$ sources, $A_i\leq CT_i$, and $T_i\leq k^{9\zeta/5}$ on the finite nonempty set of fine levels. Assume the following for some $c_0,c_1>0$.

1. Except for $\nu_\mu$-mass at most $Ck^{-10}$, each outcome has $a_i\geq c_0\ell/A_i$ at a fraction at least $c_1$ of these levels.
2. On success the two maximizing continuations are disjoint and the first $m$ steps after the marks have both forward cones inside $B_c$, with $m$ a fixed positive integer. The ordinary weight law $\lambda$ satisfies $\lambda^{*m}\leq M\,dx$.

Then
$$
 \nu_\mu(1)\leq C' k^{6\zeta}+Ck^{-10}\,,
 \tag{EX1}
$$
where $C'$ depends only on $m,M,c_0,c_1$ and the constants in the size bounds.

**Proof of the lemma, proved under hypotheses 1 and 2.** Fix a cell, the exterior, a candidate source and two disjoint prefixes of $m$ steps from the marked sites. Condition on the marks and every weight except the $m$ arrivals of the first prefix. On success with these prefixes the common parent value cancels. The raw difference is a fixed number plus the sum of the $m$ unexposed weights, since the two optimal suffix values after the prefixes use only later layers. Thus the probability of the specified success in $I$ is at most $M\ell$. This uses product sampling before imposing success. Summing over at most $4^m$ prefix pairs and the cell gives $b_i\leq C4^m M T_i^2\ell$.

On the reports in hypothesis 1 this is at most $C''T_i^2 A_i a_i\leq C''' k^{27\zeta/5}a_i$. Integrate and average over the levels. The integral of $a_i$ is at most one. The left side counts each nonexceptional outcome with weight at least $c_1$. This proves (EX1).

**Scope of the interval test, proved.** The bound on $b_i$ works for each single interval chosen on the exterior. Averaging requires coverage as in hypothesis 1 and bounded total ordinary mass. A family of multiplicity at most $L$ costs at most a factor $L$ in the latter bound. Repeating each interval $L$ times multiplies the summed ordinary mass by $L$ exactly, so one cannot claim normalization for arbitrary labeled families. Nesting between levels is unnecessary.

## Applying the lemma

**Verification, conditional on the cited report estimates.** For fixed $0\leq\alpha,\beta\leq1/8$ take the pair to be $(W_x+\alpha,W_{x+1}+\beta)$ on the source layer. Then $\nu_\mu(1)=\sum_{s<T}\sum_{x=-s}^0 P_{sx}(\alpha,\beta)$. Use $m\geq2$ with $m/(m-1)\leq1+\eta$ in Condition B. The convolution bound holds with $M=\|f_0\|_{m/(m-1)}^m$ by [§7, the fixed number of layers estimate](../../../../../KPZ-universality/lpp/sections/sec07.tex#L209-L219). Ties are null by independence and atomlessness. A meeting of the arms would give competing origins by exchanging prefixes. A success has $s\geq k-1$. The box clearance in (9.4) contains every such fixed prefix for large $k$, since $T_i\geq 2^{\zeta\lfloor\log_2 k\rfloor}$ and $W_i\geq c\sqrt{T_i}$. The size bounds follow from (9.3), $W_i\leq CT_i$ and $A_i\leq C\sqrt{W_i}$.

For hypothesis 1 we use the proof of Lemma 10.1(i) with the shifted pair as an additional option for the old realization. This extension is needed because that lemma is stated for the kernel $K_F$. Here are the changes.

* **Frequency, conditional on §9.1 and §10.1.** In the underlying ordinary array the new option has density one before testing success. Thus polynomial union bounds over the deterministic list of sources still apply. In [Lemma 9.1](../../../../../KPZ-universality/lpp/sections/sec09.tex#L42-L50) the single layer change is bounded by $2+\max(|H_l-H_{l-1}|,|H_{l+1}-H_l|)$. The three segments considered there still use ordinary geodesics off the modified step. In [§10.1, (10.1)](../../../../../KPZ-universality/lpp/sections/sec10.tex#L27-L59) the step costs at most $C/A_i$ and admits the same stay. The remaining events on separated layers and the ordinary resampling tests use the original product array.
* **Boundary, conditional on §§9.3 and 10.2.** In the [slack test (9.9)](../../../../../KPZ-universality/lpp/sections/sec09.tex#L192-L205) the last weight left unexposed at the upper cut is an ordinary weight, strictly after the source. Failure places the raw difference within $\ell$ of a continuation difference, regardless of the choice of $I$. The same union bound applies. In [§10.2](../../../../../KPZ-universality/lpp/sections/sec10.tex#L91-L136) add the shifted source integral to the positive integral test for existence of an old realization. The bound on differences between options is still $C\log k=o(A_i)$. The old option and the ordinary option agree outside the box except for the fixed transition changes on the modified layer. For (10.3) the prefix and suffix comparisons use the old array in the option being tested, so the ordinary comparison is unchanged.
* **Ordinary probability, conditional on §§10.3 and 10.5–10.7.** Only the ordinary fresh meeting is needed. The proof in [§10.7 through part (i)](../../../../../KPZ-universality/lpp/sections/sec10.tex#L392-L420) uses the old realization through (10.2), (10.3) and (9.9). It resamples ordinary weights to force a meeting. In (10.5)–(10.6) the left endpoint of $I$ is fixed given the report, and only its length and the two strict comparisons enter. This gives $a_i\geq c_0\ell/A_i$. The frequency proof gives hypothesis 1 with $c_1=1/2$, uniformly for each fixed shift pair. All estimates are in probability for fixed shifts. Integration uses measurability of the finite maximizing tests and requires no simultaneous uniqueness event over shifts.

**Conclusion, proved under the imports.** Write $\gamma_4>0$ for the exponent in (4.9). Choose the cutoff exponent $K_0$ in §9.2 sufficiently large for the ordinary and original displaced tails and with $K_0>\max(4,12/\gamma_4)$. Use $T=\lfloor k^{K_0}\rfloor$ in (4.9). This is at least $8k$ for large $k$, and all successful sources with $s<T$ lie in the retained cells. We need no tail estimate for the extra law. Fix the resulting $\rho$ from Proposition 11.1. Run the fine band estimate separately with $0<6\zeta<\rho/2$ and $\zeta<\gamma_9/16$, where $\gamma_9$ denotes $\gamma$ in (9.3). No uniformity of $\rho$ as $\zeta$ varies is required.

Reflect in the diagonal for negative slopes, preserving $V(k)$ and $q_k$ by (4.7). Use $B=k^{-\rho/2}$, independent of $d$, for large $k$. Integrate (EX1) over $0\leq\beta\leq\alpha\leq B$. By (4.9) and $V(k)-V(k-1)=d^2+2q_k$,
$$
 q_k\geq |d|B+B^2/2-CkT^{-\gamma_4}-C k^{6\zeta}B^2\,.
$$
Both errors and $k^{-\rho}$ are $o(B)$. Thus for every fixed $d_*>0$ one sufficiently large $k$ gives $\delta(d)\geq d_* B/2$ throughout $|d|\geq d_*$. Summation of (4.7) gives $D(d)=d^2+2\delta(d)$. Insertion gives $V(k+1)-V(k)\geq c_{\rm ins}>0$ for $k\geq1$. Taking $d_*=\sqrt{c_{\rm ins}/2}$ gives $D(d)-d^2\geq c_{\rm ins}/2$ for $|d|\leq d_*$.

**Scope, proved under the imports.** This replaces the whole of §5.1 for the strict bound. It retains the translation inequality (4.9). It does not supply the early scale estimate without insertion. The report argument uses no log-concavity and applies with a bounded convolution density whenever the stated inputs hold. For the insertion bound alone, put $q=b(d)$ and $p=q+d$ for the supporting plane coefficients. The two quantities $\mathbb E(W-p)_+^2$ and $\mathbb E(W-q)_+^2$ are at most one each since $p,q\geq0$ and $W\leq1$. Thus this lower bound cannot certify excess for $|d|\geq\sqrt2$. It gives no upper bound on the actual variance.

**Pointwise comparison, proved.** With $F$ extended by constants, unconditioned integration of the two shifts on $[0,B]^2$ gives mark density $g_B(u)g_B(w)$ for $g_B(u):=F(u)-F(u-B)$. For $0<B<1/8$ this is positive on $(1,1+B)^2$, where $K_F$ vanishes. Thus a pointwise bound by a multiple of $K_F$ fails. A comparison after averaging over the other weights is possible, as shown separately by [a local change of heights](contraction.md).

**Other weight laws, proved under hypothesis 1 and the stated geometric bounds.** For the integrated shifts the following estimate can replace the convolution hypothesis. Suppose $\|g_B\|_\infty\leq C B^\theta$ for some $\theta>0$, and use the same tests as in hypothesis 1 for the integrated measure, with exceptional mass at most $Ck^{-10}$. On success the raw difference equals $u-w$ plus the two continuations' difference computed before sampling the marks. For fixed $w$, integrating $u$ over the allowed interval costs at most $C\ell B^\theta$. Since $\int g_B=B$, the cell density is at most $CT_i^2\ell B^{1+\theta}$. The average over levels gives a bound $Ck^{6\zeta}B^{1+\theta}+Ck^{-10}$ for the total integrated mass. Use $6\zeta<\theta\rho/2$ in the conclusion. This argument requires a common reporting grid and passing test for the integrated measure. The set $a_i\geq c_0\ell/A_i$ is such a test if hypothesis 1 holds uniformly for each fixed shift, by Fubini.

## Reports without a terminal bin

**Corollary, proved under the following assumptions.** Retain the size bounds and hypothesis 2 of the lemma. Report only the cell, pinned input and exterior. Let $a_i$ now be the ordinary conditional probability of a meeting in that cell, with no condition on the height difference. On the upper cut of the box choose exterior-measurable stations $l_-<l_+$ with finite continuations to both terminals. Write $F,G$ for terminals $0,k$ and $\Delta(l)$ for the raw passage difference to $F,G$ in that order, omitting the departure weight at this cut. Let
$$
 g:=\frac{\Delta(l_-)-\Delta(l_+)}{A_i}\,.
$$
```text
upper cut     left outlet     l-    arm to F    arm to G    l+     right outlet
Δ nonincreasing   ------------------------------------------------------->
```

**Figure 1.** Stations increase to the right. The two arms lie between the bracketing sites. The two outlets for the ordinary lower bound lie outside this window.

Suppose that outside $\nu_\mu$-mass at most $Ck^{-10}$, at least a fraction $c_1$ of the levels satisfy both of the following.

1. The selected arms reach the cut between $l_-$ and $l_+$.
2. The ordinary probability satisfies $a_i\geq c_0 g$.

Then (EX1) holds without a partition or a slack test.

**Proof of the corollary, proved under its two requirements.** At level $i$ restrict the extra measure to outcomes satisfying both requirements. On this restriction the raw difference belongs to $[\Delta(l_+),\Delta(l_-)]$. Indeed, testing each selected site for the other terminal brackets the difference by the two continuation differences there. Path exchange orders these differences, since $\Delta$ is nonincreasing. The endpoints of the larger interval are fixed given the exterior. The prefix bound therefore gives report density at most $C4^m M T_i^2 A_i g$, including zero if $g=0$. This is at most $C'T_i^2A_i a_i$ by the second requirement. Integrate and average as in the lemma. Each required outcome is counted on a positive fraction of levels, and the ordinary meeting probabilities sum to at most one at each level.

**Ordinary lower bound, conditional on (10.2) and the single ordinary meeting construction of §§10.3, 10.5–10.7.** Take the bracketing sites at the edges of a fixed upper window containing the selected sites. Enlarge $L_0$ if necessary to place the final left and right tubes strictly outside that window. Use an old realization whose selected arms satisfy the first requirement and whose boundary prices satisfy (10.2). Write $H^{\rm old}_0-H^{\rm old}_k$ for its raw difference and $[a,b]$ for the above exterior interval centered by this difference and divided by $A_i$. Then $a\leq0\leq b$, $b-a=g$, and $|a|,|b|\leq2B_0$ by (10.2) at the bracketing sites.

On the ordinary prefix event of probability at least $c>0$ in [§10.7](../../../../../KPZ-universality/lpp/sections/sec10.tex#L414-L420), put $m^o:=U^o-V^o$ as in [§10.5](../../../../../KPZ-universality/lpp/sections/sec10.tex#L318-L326). The two reference paths first meet backwards in the cell and $|m^o|\leq2B_{\rm box}$, where $B_{\rm box}$ denotes the constant $B$ of §10. Use the route maxima of [§10.6](../../../../../KPZ-universality/lpp/sections/sec10.tex#L330-L391). Throughout the two outlet windows, $R_F-R_G$ is at least $b$ on the left and at most $a$ on the right by monotonicity of $\Delta$. Therefore $V_{L,F}-V_{L,G}\geq b$ and $V_{R,F}-V_{R,G}\leq a$. On the suffix event $\mathcal S$, the condition
$$
 m^o+V_{L,F}-V_{R,G}\in(a,b)\cap(-1,1)
$$
forces the left choice for $F$ and the right choice for $G$, both strictly. Indeed the tested quantity exceeds $V_{R,F}-V_{R,G}$ and falls below $V_{L,F}-V_{L,G}$. Thus the ordinary meeting is in the cell. Since $a\leq0\leq b$, the interval has length at least $g/\max(1,2B_0)$. By the proof of (10.6) at $z'=0$, the image of the restricted suffix measure under $-(V_{L,F}-V_{R,G})$ dominates $c$ times Lebesgue measure on $[-2B_{\rm box}-2,2B_{\rm box}+2]$. Subtracting $m^o$ from the allowed interval and reflecting keeps it inside this range. The old realization and the prefix may be fixed in this argument, since the meeting probability is an integral over a fresh ordinary filling for the prescribed exterior. Integrating first in the suffix and then on the prefix event proves $a_i\geq c' g$.

**Frequency, conditional on the same estimates.** For each shifted pair, §9.1 and (10.2) put the arms inside the fixed upper window on most fine levels outside negligible extra mass. The proof above needs only the existence of one suitable old realization per exterior. As in §10.2, this can be tested by positivity of the restricted integral over the cell. The regularity and exterior tests are those of §10.7 for a single ordinary fresh meeting. Neither (9.9) nor any restriction on the distance of the raw difference from the interval endpoints is needed.
