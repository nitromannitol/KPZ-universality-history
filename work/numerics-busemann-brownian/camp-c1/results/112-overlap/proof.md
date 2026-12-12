# Overlap of unbinned report refinements at a positive gap

## 1. Statement

We use the bounded laws below critical top mass and a compact set of difference labels avoiding zero. Fix a label $d$ in this set. Take the construction and tests of [109](../109-brackets/proof.md), allowing a sufficiently large fixed lower requirement on the box radius $D$ as specified below. We use $s,X$ in a cell $c$, $h=T/8$ for its middle time parameter, and $\mathfrak h$ for its history. For local aligned comparisons suppose the entire family of descendant cells and boxes at the refinement being used is carried by translation from one copy to the other. Work with the refinement integral (U1) in [110](../110-tests/proof.md) on these nested cells and boxes. Thus the common background for each cell is product in the newly exposed weights, given its earlier exterior. There is **no observation of the terminal difference**.

Use $a(\mathfrak h)$ for the full ordinary density, the fresh probability of first meeting in $c$, and $b(\mathfrak h)$ for the full displaced density, the sum and integral on success with sources in $c$ in [104](../104-reports/proof.md), without passing restrictions. Include all sites of each cell in use. Write $M_{\mathfrak h}$ for the background for further observations $y$ at the specified descendant level, and $a(\mathfrak h,y), b(\mathfrak h,y)$ for these densities in the descendant. Fix $0<\delta\le1$. A history qualifies if it admits a passing old realization of 109 with $g_i\ge\delta A$ in the positive-density sense at the end of that result. The old realization can be ordinary or displaced.

**Theorem 1.** For two qualifying aligned histories $\mathfrak h_1,\mathfrak h_2$ with possibly different lengths $n\le k_1,k_2\le n^2$ at the same level, let the refinement be sufficiently far down by a fixed number of steps of [108](../108-slacks/proof.md). In particular the entire closed descendant box including its lower time cut is inside $H^-$ of 109 for each descendant. For any $L\ge1$ and any $z_1,z_2\in\mathbb R$, set
$$
 X_j(y)=\min\{L,b(\mathfrak h_j,y)/a(\mathfrak h_j,y)\}
$$
with value zero when the denominator vanishes. Then $a(\mathfrak h_j)\ge c_\delta>0$ and
$$
     |z_1-z_2|\le C_\delta\sum_{j=1}^2
            \int |X_j(y)-z_j|
                    \frac{a(\mathfrak h_j,y)}{a(\mathfrak h_j)}
                                           \,dM_{\mathfrak h_j}(y). \tag{O1}
$$
The constants and refinement distance can depend on the tests of 109 and $\delta$ and are uniform in the parameters of the two histories, $n$ large and $L$. We assume the descendant time and width ratios to the parent tend uniformly to zero with the number of steps and that the error of the shear in parent units is $o(1)$ as in 109. The aligned bands of [92, §22](../92-full/tex/reports.tex) with the scale bounds (G2) satisfy the hypotheses.

The ordinary lower bound follows at once from (R1) at fixed $\delta$, say with $\epsilon=1/2$. In proving (O1) we make no assumption on whether the law of any height difference has a density on the real line. The absolute first moment in (O1) will permit a separate choice of power close to one.

## 2. A common estimate of the reference difference

Share the fresh prefix through $s_1$ as in 109 §4, using the common event $E$ outside $H^-$ and the full event $E_{\rm full}$. On the latter the ordinary reference pair has first meeting in $c$. Both the ordinary and displaced reference tests below are in the prefix and do not refer to the suffix. The ordinary test for a descendant $c'$ is a first meeting of the reference pair in $c'$. The displaced test for a source in $c'$ is that all maximizers for the two reference sites use the respective marked children at the source layer. Recall that $m^\star$ is the difference of the two centered reference heights divided by $A$. When $E$ holds this is common to both histories for every common hidden filling and option, and $|m^\star|\le 2B$ by (R8).

We claim that at the prescribed refinement there are events $E_{c'}$ and estimates $m_0(c')$ with these properties.
* Each is determined by the shared prefix outside $\mathcal B_{c'}$, given the original two histories. We have $E_{c'}\subset E$. There is a full event $E_*$ of probability at least $p_*>0$ contained in $E_{\rm full}$ and almost surely in every $E_{c'}$.
* On $E_{c'}$, in **every** hidden filling and option giving its corresponding reference test for $c'$,
$$
                   |m^\star-m_0(c')|<\delta/64,\qquad |m_0(c')|\le2B .
 \tag{O2}
$$
Here and below every filling uses values in the support interval. The conclusion for a history using a qualifying completion is deterministic once a completion exists.

Use an auxiliary product array on $I=[-h,h]$ agreeing on the shared box, as for $E_{\rm full}$. Require (G3) and (G4) of [96](../96-geometry/proof.md) on $I$ with fixed constants, the latter for endpoints in $|X|\le 2$ at durations at least $T/32$, with total failure probability at most $p_{\rm meet}/8$. This choice uses only $p_{\rm meet}$ and fixed windows. Use the scale ratios on fixed fractions to express the bounds in units of $W,A,T$. In particular the upper bound from a starting point in $|X|\le2$ in these units has the form
$$
                  C_3 (t/T)^\theta-c_3(T/t)^\theta
                                  \operatorname{diam}_X\pi
 \tag{O3}
$$
for positive duration $t$. All optimizing paths in the indicated long connections are inside $|X|\le D-1$ by their lower bound and (O3), on requiring $D$ sufficiently large in the initial choice in 109. This requirement precedes $B$ and the suffix choices. The long connections have spatial modulus $C_3|\Delta X|^\theta$ at fixed times for changing one endpoint, reducing $\theta$ if necessary.

Choose a small $\lambda>0$ below $1/16$ so that $2C_3(3\lambda)^\theta<\delta/64$. Choose $0<\rho<1/128$ sufficiently small after $\lambda$. Additionally require on the auxiliary array that from any station with $|X|\le2$, over any forward subinterval of $I$ of length at most $3\rho T$, there is a path with free final endpoint, score at least $-1$ in normalized units, and diameter less than $\lambda/4$. By [104, §3](../104-reports/proof.md) the failure probability can be made less than $p_{\rm meet}/8$. Impose both extra tests in $E_{\rm full}$ to obtain $E_*$ at fixed positive probability as in 109. Define $E_{c'}$ by $E$ and strictly positive conditional probability of $E_*$ given the shared prefix outside $\mathcal B_{c'}$. This uses the full prefix law with auxiliary randomness, independently of success. It has the first stated property, since for fixed $n$ there are only finitely many descendants. On each such exterior we can therefore use some auxiliary array with all the stated tests and agreement on the visible part of the shared box.

Let $u$ be the center time of $c'$ in parent coordinates and $X_0$ the moving coordinate in the parent through its center station. Thus $|u|\le h/2$ and $|X_0|<1/16$ for large $n$. Put $w=u+\lfloor\rho T\rfloor$. Take the refinement distance large enough that the entire closed box $\mathcal B_{c'}$ lies in
$$
                     |s-u|<\rho T/4,\qquad |X-X_0|<\lambda/4 .
$$
This works uniformly by fixed $D$, the center and shear conventions and the ratios for the scales. Include also the adjacent child at every possible mark, which has the same bounds for large $n$. Define an envelope by $|s-u|\le\lfloor\rho T\rfloor$ and $|X-X_0|\le\lambda$.

Take either reference trajectory in any of the tests in (O2). In the ordinary test take the selected paths, and in the displaced test take any maximizing paths to the respective references. Each passes inside the envelope at the meeting or the indicated marked child and is confined inside the parent box from $s_0$ to $s_1$ by 109. Its last contact $p$ with the envelope, at or after that visit, is at time $\le w$. From $p$ on, omitting $p$ itself, its portion to $h$ uses common visible ordinary weights and transitions. This includes the case that the last contact is at $w$. Indeed the displaced transition if present was already taken, and after a last contact the path cannot be in the small hidden box before $w$.

If the contact is before $w$, it is within $1/W$ of a lateral face on the inside. Use the auxiliary free-end path to $w$, which stays clear of the descendant box by the diameter bound and is in the shared region. If the contact is at $w$, use the empty piece. From there join the actual position of the trajectory at $h$ by the long auxiliary connection. Its duration is at least $T/32$ and both positions are within 2. This is an available candidate using only shared weights, of total score at least $-1-C_3$ upon increasing $C_3$ in advance for the long lower bound. By optimality the actual portion from $p$ to $h$ scores at least as much. The upper estimate on its part from $w$ to $h$ can be used with a fixed constant even if the position at $w$ is unknown, by applying (G3) from the known end at $h$. Now (O3) on the part from $p$ to $w$ implies a diameter smaller than $\lambda$ if $\rho$ was sufficiently small. Indeed its score is bounded below by a fixed negative constant while the penalty for diameter $\lambda$ is at least $c_3(2\rho)^{-\theta}\lambda$. For an empty piece the conclusion is automatic. Thus the position of each trajectory at $w$ is within $2\lambda$ of $X_0$.

For each reference and a station $x$ on the cut at $w$, take the normalized centered score $K_{\rm L}(x)$ or $K_{\rm R}(x)$ of the best continuation to that reference site, restricted inside the shared box with station at $h$ in $|X|\le2$. They are visible. For $|X(x)|\le1$ these values are finite for large $n$, since a central path can continue to the specified site with a fixed macroscopic duration in the interior direction. By the common long connections to the possible intermediate stations at $h$ and unconstrained maximization over those stations subject to this window, each function has the modulus $C_3|\Delta X|^\theta$. Infeasibility from some intermediate stations to the reference can simply omit those stations. The actual reference trajectories use this class of continuations. If their stations at $w$ are $x_{\rm L},x_{\rm R}$, testing the other continuation from each of them gives
$$
 K_{\rm L}(x_{\rm R})-K_{\rm R}(x_{\rm R})
          \le m^\star\le K_{\rm L}(x_{\rm L})-K_{\rm R}(x_{\rm L}).
$$
Use $x_0$ nearest $X_0$ on the cut and define $m_0(c')$ to be $K_{\rm L}(x_0)-K_{\rm R}(x_0)$ projected onto $[-2B,2B]$, with any bounded default off the event. Projection can only reduce the distance to $m^\star$. Both bounding differences are within $2C_3(3\lambda)^\theta$ of the unprojected value. This proves (O2), with no need to select the completion measurably.

## 3. Choosing both suffixes

For each history fix an old witness as in the hypothesis, possible by positivity. It gives the bracket $[D_-,D_+]$ and old $Z$ in (R10), possibly different for the two histories. In normalized units one of its sides about zero has length at least $\delta/2$. On that side take the interval of signed values with absolute value strictly between $\delta/8$ and $3\delta/8$. For each visible shared prefix on $E_{c'}$ require the suffix event $\mathcal S$ of 109 and
$$
                      m_0(c')+H
$$
to be in that interval for the given history. Here $H=V_{{\rm L},F}-V_{{\rm R},G}$ of 109 uses the relative lists and exterior terminal prices. The interval of $H$ has length $\delta/4$ inside $[-4B',4B']$ by $|m_0(c')|\le2B$ and $B'=4B$. For large $n$ this suffix event has conditional probability at least a fixed $c>0$ under its unconditioned fresh law by (R11). The target depends on the exposed prefix but never on the hidden filling, the option, or an answer to either reference test. In each case where that reference test holds, (O2) places $m^\star+H$ strictly inside the normalized bracket. By (R9)–(R10) all terminal maxima must then use their respective sides. The reference test implies the terminal meeting or all-winner success in the descendant, respectively, by 109 §4.

The reverse implication holds even on hidden fillings on which the reference test was **not** assumed. On $E$ and $\mathcal S$ all terminal maximizers use the two prescribed routes, by the strict bounds of 109 §5. In the ordinary option, if the two selected paths use the same side, they have a common ancestor at $h+\tau$ in the notation of 109. This occurs strictly later than the descendant cell. Thus a meeting in the descendant requires different sides, in their order by the consistent parent rule. On different sides the selected paths back to $s_0$ through the earlier cuts give exactly the reference test. In the displaced option, a side available as a winner for both terminals would allow the same ancestral prefix to be used by both, contradicting success. Hence on success the maximizing sides are distinct and unambiguous. They are in the stated order, since reversed order of the marked children and the two sides would force a meeting between the source and the side cut. At that meeting one could use the same prefix in both maximizations. On the ordered distinct sides the all-winner requirement is the reference test, since the entire sets of maximizing inputs are shared on the respective additive rectangles. These arguments do not impose any restrictions on ties within one side beyond the specified ordinary selection and displaced success rules.

## 4. Integration

Identify the two copies by translation. For each descendant $c'$ let $\Pi_{c'}$ be the product law of common prefix data $u'$ outside its box and inside the parent box. The summand in the refinement for history $j$ is this law times the product law of its suffix. On $E_{c'}$ let $\mathfrak a_{c'}(u')$ be the probability of the ordinary reference test in a fresh draw of the hidden box and $\mathfrak b_{c'}(u')$ the sum and area integral of the displaced reference tests over the sources in $c'$ in such a draw. Outside $E_{c'}$ take both zero. These are common functions. All tests use the common relative input on $J_0$ and the shared weights to the reference sites by 109 §4. The two marked children for any source in the sum are inside the hidden box and its two unused background weights have their ordinary product law. For each history on $E_{c'}$ and the respective suffix event of §3, the equivalence there gives the exact identities
$$
              a(\mathfrak h_j,y)=\mathfrak a_{c'}(u'),\qquad
              b(\mathfrak h_j,y)=\mathfrak b_{c'}(u'). \tag{O4}
$$
The equality uses the **full** densities in the hidden box. There is no conditioning on regularity of any hidden filling in (O4).

Write $\mathfrak x=\min\{L,\mathfrak b_{c'}/\mathfrak a_{c'}\}$ with the same zero convention. Since $a(\mathfrak h_j)\le1$, restrict the two integrals in (O1) to these events to bound their sum from below by
$$
   c\sum_{c'}\int \mathfrak a_{c'}(u')
                    (|\mathfrak x-z_1|+|\mathfrak x-z_2|)\,d\Pi_{c'}(u')
     \ \ge\ c|z_1-z_2|\sum_{c'}\int\mathfrak a_{c'}\,d\Pi_{c'} .
$$
Including a fresh hidden box recovers the same full prefix law for each $c'$. Integrate on that law, adding the auxiliary randomness in §2, and restrict to $E_*$. Almost surely all $E_{c'}$ hold there, and the ordinary reference meeting lies in exactly one descendant. Consequently the sum on the right is at least $p_*$. This proves (O1). The pair of witnesses was used only to verify the bound at a fixed pair of histories, so no measurable choice across exterior pairs is required.
