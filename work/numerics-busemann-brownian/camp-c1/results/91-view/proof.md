# Heights and paths viewed from an ordinary meeting or a displaced source

Use station and time coordinates $(i,t)$, corresponding to $(i,t-i)$ in the reversed lattice. Let $W_i(t)=\omega_{(-i,i-t)}$ for product uniform $[0,1]$ weights. Fix $d\in\mathbb R$, write $v=v(d)$ for the contact in [81, Theorem 1](../81-diagonal/proof.md) and use the ordinary heights
$$
 H_i(t)=B((-i,i-t),0)
       =W_i(t)+\max\{H_{i-1}(t-1),H_i(t-1)\}.
$$
A backward path follows the maximizing parent. Given a vertex $O=(x,-s)$, write $\widetilde H$ for the heights using one changed transition, into time $-s$. For stations $i\le x$ take parents $i,i+1$ on the preceding layer. At the other stations and all other times keep the ordinary rule. Thus $x,x+1$ have the same parent choices. Both fields use the same weights and agree before the change.

Let $F=(0,0),G=(k,0)$, $k\ge1$ integer. We use two measures on experiments.

* In the ordinary probability law take $O$ to be the first common vertex of the two ordinary paths going backward. The two marked arms, in order from left to right, run forward from $O$ to $F,G$ by reversing the paths.
* For the second measure sum over all $s\ge0$ and $x\in\mathbb Z$. In the summand for $O=(x,-s)$ restrict the original probability to success, meaning that the paths in $\widetilde H$ to $F,G$ use $x,x+1$ respectively on layer $-s$. Mark the two arms from these sites to the terminals. This sum uses **unit weight** on success.

Translate the array and paths to put $O$ at $(0,0)$. Pin both height fields by subtracting the same ordinary height at $(0,-1)$ in translated coordinates. Keep all weights, both pinned height fields, both parent maps, and the two arms. Record a cemetery symbol at times beyond the ends of the arms. Write $\mathcal P_k,\mathcal U_k$ for the resulting two measures. For a radius $R\ge1$, restriction to $R$ means keeping the arrays on $|i|,|t|\le R$ and the two arm positions at all integer times $0\le t\le R$. The norm $\|\cdot\|_R$ is the supremum of absolute differences on events of that restriction. Use
$$
 K=\min\{W_0(0),W_1(0)\}-W_0(0)W_1(0)
$$
in translated coordinates.

**Theorem 1.** There are a probability law $\mathcal P$ and a finite nonzero measure $\mathcal U$ on the infinite arrays with two marked infinite arms, depending on $d$. On every compact interval of $d$ there are $c,\kappa>0$ and $C<\infty$ such that for all integers $k\ge1$,
$$
 \begin{split}
 \|\mathcal P_k-\mathcal P\|_{k^\kappa}
       +\|\mathcal U_k-\mathcal U\|_{k^\kappa}&\le C k^{-c},\\
 \sup_k \mathcal U_k(1)+\mathcal U(1)&\le C,\qquad
 \int K\,d\mathcal U=\frac{D(d)-d^2}{2}\ge c .
 \end{split} \tag{VW1}
$$
Here $D(d)$ is the antidiagonal diffusivity in 81. In particular the same total variation estimate holds on multiplying the second measures by $K$. The weight marginal of $\mathcal P$ is the meeting law in [90, (IN1)](../90-insertion/proof.md) in station and time coordinates.

**Theorem 2.** Under each limiting measure the following assertions hold almost everywhere.

1. Both fields satisfy their recursions with unique maximizing parents. In each field all backward paths eventually coalesce. In fact, except on a set of mass $C k^{-c}$, all backward paths from the window of radius $k^\kappa$ in **both** fields have a single common ancestor by time $-k$.
2. The two marked arms are ordinary forward geodesics of direction $v$. In $\mathcal P$ they meet only at their origin and both extend through it along a single backward geodesic of the same limiting fraction. In $\mathcal U$ they are disjoint, with a common preceding parent in the changed rule. The backward path from that parent has the same limiting fraction.
3. Both weight marginals are absolutely continuous with respect to product uniforms on each finite set, and singular with respect to product uniforms on the full lattice.

Here a geodesic maximizes between every two of its vertices, and limiting fraction means station displacement divided by elapsed time tends to $v$, measuring in the same orientation in numerator and denominator. Assertions about a set of mass at most $C k^{-c}$ allow changing constants and decreasing $\kappa$.

The two measures with weights $1$ and $K$ are distinguished because the variance formula in [78 §6](../78-uniform/tex/shift.tex) uses the latter. We remove $K$ for the age estimate by the local change of heights in [80](../80-contraction/proof.md). For the convergence proof we insert a test into the report densities of [78 §§18–26](../78-uniform/uniform.pdf). The proof for ordinary weight observables is in 90 §1. The extra issue here is that changing the input far earlier can affect all the nearby heights. We force every winning path to the small region through a common interval on an earlier layer, including for arbitrary replacements of the weights inside. This also gives the coalescence assertion.

## 1. Summing the unweighted insertions

Use a compact interval of $d$ throughout. The corresponding horizontal labels are in a compact subinterval of $(1/2,\infty)$ by 81. We use the matched scales $A_T\asymp\sqrt{w_T}$ on this whole compact set from 81 §3. Consequently [78 §§7–26](../78-uniform/uniform.pdf) apply with their ordinary all-height estimates, as explained in 90 §1. In particular $c\sqrt T\le w_T\le C T^{1-\lambda}$ for some $\lambda>0$.

Let $D_{sx}$ denote the mass of the summand for $s,x$ multiplied by $K$. By [80, (LC5)](../80-contraction/proof.md) at $\alpha=\beta=0$, with $R=\lceil C_1\log(2+s)\rceil$ and $C_1$ sufficiently large, its unweighted mass is at most
$$
       C\log^8(2+s)D_{sx}+C(2+s)^{-20}.
$$
There are at most $s+1$ candidates at age $s$ by the cone of $F$. By [78 §6, Proposition on the translation identity](../78-uniform/tex/shift.tex), $\sum_{s\ge T,x}D_{sx}\le C k T^{-\eta}$ for $T\ge 8k$ sufficiently large. Sum the last displayed comparison over dyadic age intervals starting at $T$. This gives
$$
       \mathcal U_k\{s\ge T\}\le C k T^{-\eta'}
                    \qquad(T\ge8k) \tag{VW2}
$$
for some $\eta'>0$, using the underlying experiments to record age. This proves finiteness for each $k$ with uniform bounds at bounded lengths. A uniform bound for all $k$ will follow by the comparison below.

Fix large $n$, $n\le k\le n^2$. Increase the age exponent $K_0$ of [78 §18](../78-uniform/tex/reports.tex) so the omitted mass in (VW2) and the ordinary flag probability are at most $C n^{-10}$ for these lengths. The lower ages are at least $k$ and $k-1$ respectively by the step sizes. Keep precisely the summands for sources in admissible cells, as in (18.4) of 78.

In the report argument we may use the unit weight in place of $K$ everywhere. Here are the details relevant to this replacement.

* On the polynomial age range, every union bound for bad product events in [78 §§17–20](../78-uniform/tex/arms.tex) used only the bound by one and a polynomial count. The proof of strict bracketing in §18 uses an ordinary uniform on the top cut. It gives the same error with the new weight. In the density bound $b(h_i)\le C T_i^2\ell$ the two child weights still have joint density one before imposing success. One of them gives the factor $\ell$ from the difference bin.
* Positivity of a restricted old density in §20 can be imposed using this sum of unweighted probabilities. The deterministic comparison rules are unchanged. Sections 21–24 use the ordinary probability for the upper estimate on $a$ and the same passing conditions for either measure. In particular failures of the prescribed frequencies on the fine band have mass $O(n^{-10})$ in the new sum, since the product bounds there allow paying for all sources. In §§25–26 a shared filling identifies the same successful children and the same summands. The only bound needed at stopping is the one on $b$ above.

The total retained mass has not been assumed bounded independently of $n$.

## 2. The earlier cut for all the inner sites

Use the principal levels of [78 §18](../78-uniform/tex/reports.tex). In decreasing order their heights are $T_i$, $0\le i\le J$, where $J\asymp\log n$ and $c n^{\gamma/4}\le T_i\le n^{9\gamma/20}$ for a fixed $0<\gamma<\lambda/8$. Their widths are $W_i=w_{T_i}$. Take
$$
       R=n^\kappa,\qquad 0<\kappa<\gamma/8.
$$
Here and below a local test at size $R$ uses a common window for the two experiments, even if their lengths differ.

Fix one or two passing histories at the same level $i\le J-l_0$ and take the common prefix event $E$ of [78 §23](../78-uniform/tex/prefix.tex). As there, $l_0$ is a fixed lag. The weights in the finer box, contained in $H^-$ of [78 §21](../78-uniform/tex/upper.tex), may be filled arbitrarily in the deterministic comparisons. Let $T=T_i$, $W=W_i$, $h=T/8$ and use the local time $s$ and transverse coordinate $X$ of the larger cell. In this section $s$ denotes local time rather than age. The two inner regions are
$$
 H^-=\{|s|\le3h/4,\ |X|\le1\},\qquad
 H^+=\{|s|\le7h/8,\ |X|\le R_0\}
$$
with $R_0>10$. Every translated test window about any candidate $O$ in the cell is in $H^-$ with room for its parents and the pin. Indeed $|s(O)|\le h/2$, $|X(O)|\le1/128+o(1)$, and $R=o(\min(T,W))$. Marks of length $R$ fit as well.

Here is a consequence of the prefix construction. For either the ordinary transition or a change at any $O$ in the cell, every selected path to a vertex of $H^-$ goes through the interval $J_0$ at time $s_0=-h-\tau$ in [78 §23](../78-uniform/tex/prefix.tex), staying inside the common box from there until it reaches the vertex. The values on $J_0$ are identical up to one additive constant common to all options. All the paths to $J_0$ have the same ancestor at $s_0-T/4$. Comparisons of selected paths use almost sure uniqueness.

To prove this, use the **first entry** $P$ into $H^+$ along a maximizing path to the tested vertex. It is one of the entries of [78 §21](../78-uniform/tex/upper.tex). In fact, a first contact away from the bottom face is within $2/W$ of a lateral face, which places it outside $H^-$ too. Truncate the path at $P$. Until and including $P$ it avoids $H^-$, so the middle piece has the path penalty from the qualifying completion of §22 without any hidden gain. The earlier terms are those in the proof of (23.5) in 78. Thus the normalized height at $P$, with the pin of §23, is at most
$$
       B_0+C_4+\sum_{\mathrm{used}} f,\qquad
       C_4=4C+10+7\gamma_0(D+1).
$$
The sum is over the first two reward intervals only. Here $D$ denotes the box radius of §23. Indeed the first contact with the large box has the price bound (20.5), and the path penalties add exactly as in (23.5) with no $\beta^\star$. An alternative from the bottom site nearest zero uses both free maxima $f_0,f_1$, the initial and first rectangle connections, then the connection from $-h$ to $P$ avoiding $H^-$ in §21. Its normalized height is at least
$$
       -B_0-2C+f_0+f_1-C_1-C_0 .
$$
Since $f_0,f_1\ge F_0>100B$ and $B=100(1+C+B_0+D_{\max})$, the winner uses both rewards. Its second reward starts in $J_0$ and ends at $-h$ in $|X|\le2\alpha$. The rest through the tested vertex stays in the common box by [78 §22, first conclusion of the confinement lemma](../78-uniform/tex/hidden.tex), since both endpoints of that portion are in $|X|\le R_0+1$. The assertion at $J_0$ is the first conclusion of the prefix lemma in §23 and the common input assertion for the additive first rectangle in [78 §12](../78-uniform/tex/counts.tex). The displacement is strictly later than $s_0$ for every option.

![The entry comparison for the earlier cut](entry.svg)

*Figure 1. The part up to the first entry $P$ avoids the dark region. Both early rewards are forced. From the common cut $J_0$, all further comparisons for the tested sites use shared data.*

This proves that a common filling gives the same pinned arrays in the window for both histories when the center is the same under translation. For the marked arms, the common reference paths of 78 §23 agree with the selected terminal paths through $h+\tau$ when the distinct sides are used. This includes the two length-$R$ segments in the test, since $|s(O)|\le h/2$. All these statements apply to almost every filling with the given passing data, by the uniqueness and Fubini argument at the end of the relative-list comparison in §23. There are only finitely many changed options at these reports.

## 3. A coupling of conditional measures

Write $\mathcal H_i$ for the information in the level-$i$ report of [78, (18.5)](../78-uniform/tex/reports.tex) and $h_i$ for its value, including the flag convention. The reference experiment for sampling reports is always ordinary. Off the flag, write $a(h_i)$ for its density at this report. Denote by $a_i^V(h_i)$ and $b_i^V(h_i)$ the **measures on the local restriction** obtained in the two report density formulas of §18 by retaining the local arrays and arms in the integration. The second uses all admissible unweighted sources. In particular $a_i^V(1)=a$ off the flag. The densities use counting measure on the cell and bin and the product draw for the initial differences and visible weights, with the initial differences sampled from their own law.

Here is the stronger estimate we will prove. Write $P^0_k$ for the ordinary law of the coarsest report. For either experiment let $\Lambda_k$ be the joint measure on this report and its own local restriction, with the report centered at its own meeting or source. In the second experiment use only admissible summands, and in the first include flags. Then for $n\le k,k'\le n^2$,
$$
 \begin{split}
 \|\Lambda_k-P^0_k\otimes(\mathcal P_{k'}|_R)\|_{\rm TV}
                         &\le C n^{-c} &&\text{in the first experiment},\\
 \|\Lambda_k-P^0_k\otimes(\mathcal U_{k'}|_R)\|_{\rm TV}
                         &\le C n^{-c} &&\text{in the second}.
 \end{split}\tag{VW3}
$$
The total variation here is the supremum over events of the product space. In the proof use the variation norm $|\rho|$ of a finite signed measure, the total mass of its variation. For a pair of measures add their norms.

### The overlap

On the ordinary report space put
$$
 Y_i=(a_i^V/a,\ b_i^V/a).
$$
On a flag take the conditional ordinary law in the first coordinate and zero in the second. Use any fixed value on ordinary null reports where the ratio is undefined. All report variables here, and the spaces of finite measures on the local arrays, are standard Borel. One may use a countable generating algebra of the local space to determine each finite measure and to compute variation by finite partitions.

Call a principal report good if it passes the tests of [78 §§23–24](../78-uniform/tex/suffix.tex) and satisfies $a\le C_a\delta_i$, $\delta_i=\ell/A_i$, with the choices of [78 §26](../78-uniform/tex/martingale.tex). At almost every pair of such ordinary reports of the same level $i\le J-l_0$, the two **ordinary conditional distributions** of $Y_{i+l_0}$ have a common submeasure of mass at least a fixed $p>0$.

To verify this claim take a descendant $c'$ and use the common visible prefix $u$ and the scalar threshold $q$ of [78 §25](../78-uniform/tex/overlap.tex). On its prefix event $E$ and suffix event $\mathcal S$ with $q\in\mathcal I$, the finer denominator is the common function $\mathfrak a_{c'}(u,q)$ of that section. The two finer numerators are common measures as well. Indeed fill the hidden box with the same array, then impose the reference tests of §25. The reference meeting, if in $c'$, gives the actual center upon passage of the bin test. The reference success at each source in $c'$ likewise gives the corresponding actual test. Both reveal the same local arrays and arms between histories by Section 2 above. This gives equality of the numerators after integration. Use a generating algebra to take a common null set if needed.

The ordinary conditional distribution of the refinement has density $a(h_i,y)/a(h_i)$ against the additional data $M_{h_i}(dy)$ of §18. The image lower bound of §24 applies to every nonnegative function of $q$ with the visible prefix fixed. Thus each law of $Y_{i+l_0}$ dominates the image under the common ratio map of
$$
 \frac{c_1}{C_a\delta_i}
 \sum_{c'}\mathfrak a_{c'}(u,q)\,
       \mathbf1_{\{u\in E,\ q\in\mathcal I\}}\,d\Pi_{c'}(u)\,dq ,
 \tag{VW4}
$$
where $\Pi_{c'}$ is the common prefix draw outside the descendant box. A zero denominator has zero mass here. The last integration in the proof of 78 §25 gives a lower bound $p_{\rm pre}\delta_i$ for the integral before its prefactor. In detail, reinsert the hidden product draw separately for each descendant, use Tonelli and restrict the resulting full prefix to $E_{\rm full}$. Its probability is at least $p_{\rm pre}>0$. There the ordinary reference meeting belongs to a unique descendant, and the interval of allowed thresholds for that descendant has length $\delta_i$. The lower bound for the common mass follows. This argument does not require a density for the reference height difference.

### Stopping on the fine band

As in [78 §26](../78-uniform/tex/martingale.tex), retain an admissible successful source if some fine report satisfies $a\ge c_f\delta_i$ and stop there at the first such report. The ordinary lower estimate of [78 §25](../78-uniform/tex/overlap.tex) and the fine-band passing frequency give omitted mass $O(n^{-10})$. At this stop $b/a\le C_f T_i^2 A_i\le n^{6\zeta}=:L_n$ for large $n$, because $T_i\le n^{9\zeta/5}$ on this band. The stopping events at the respective levels are disjoint when read on an ordinary history. Integrating the bound on each and summing shows that the retained marginal is dominated by $L_n$ times ordinary probability at every principal level. The small positive $\zeta$ is chosen after fixing all principal constants.

Replace the second coordinate of $Y_i$ by the corresponding ratio for retained mass and call the resulting pair $M_i$. Under ordinary sampling, $M_i$ is a martingale on the principal reports when tested on any fixed measurable set, in each coordinate. Indeed integrating against any event of the report gives the joint mass for that event and the local test. No singular part is missing by the domination just proved. Moreover
$$
       |M_i|\le1+L_n,\qquad
       \mathbb E |Y_i-M_i|\le C n^{-10}.
 \tag{VW5}
$$
The difference of second components is nonnegative and its expectation charges at most the omitted mass. There is no assumption of absolute continuity of the full second measure on reports.

### Matching at a common level

Start two ordinary experiments with independent coarsest reports, of lengths $k,k'$ in $[n,n^2]$. Until a match, advance one level by independent ordinary conditional draws unless both reports are good and $i\le J-l_0$. In that case advance $l_0$ levels and couple the conditional laws of the two $Y_{i+l_0}$ by their common part, with independent residuals on failure. A draw from the common part is a match. Draw the finer histories conditionally on these values with their correct marginal conditional kernels. Upon a match stop the comparison, and otherwise stop at $J$ at the latest. Denote this index by $I$.

These choices can be made measurably. For example, against the sum of the two distributions take the minimum of their densities. The ratios on a refining sequence of finite generating partitions converge almost everywhere by the bounded martingale convergence theorem, giving jointly measurable versions. Sample conditional histories by ordinary regular conditional probabilities given the current history and the finer value of $Y$. This suffices almost surely for each marginal. Even a qualification of (VW4) outside a product null set at each level suffices. Before a match the law at each visited index is absolutely continuous with respect to the product of the ordinary laws at that index, by induction. Indeed a residual joint draw on failure is dominated, at the given histories, by a finite multiple of the product of the two transition laws whenever the failure probability is positive.

For each experiment the transitions have their correct ordinary marginal given the joint past, even when the choices of step size use both reports. Skipped intermediate reports are functions of the reached report. Completing after stopping by the usual conditional law gives each full string its original ordinary marginal. This can also be checked on a function of the last report by successively taking its ordinary conditional expectations at the visited levels.

By [78 §26, the frequency estimate (26.1)](../78-uniform/tex/martingale.tex) at least $J/2$ eligible indices are good in both except on an event of probability $C n^{-\eta_0}$. That estimate uses only the four **individual** loss bounds and the $l_0$ end indices, so applies to this coupling. On this frequency event, reaching $J$ without matching requires at least $J/(2l_0)$ trials. At each trial the conditional match probability is at least $p$ by (VW4). Thus for some $\eta_1>0$ independent of $\zeta$,
$$
      \mathbb P\{\text{no match}\}
             \le C n^{-\eta_0}+(1-p)^{\lfloor J/(2l_0)\rfloor}
             \le C' n^{-\eta_1}.
$$
The trial bound follows by induction on reaching successive trials without success, without conditioning on the frequency event.

By the marginal transition property, $M^1-M^2$ sampled on the visited indices is a martingale on each test. Use bounded stopping and Jensen on finite partitions from a countable algebra, then take the supremum for variation. At a match the full $Y$ values agree, so (VW5), summed over the possible indices of a match, yields
$$
 \mathbb E |M_0^1-M_0^2|
 \le \mathbb E |M_I^1-M_I^2|
 \le C(J+1)n^{-10}+2(1+L_n)C'n^{-\eta_1}
 \le C'' n^{-c} \tag{VW6}
$$
after taking $6\zeta<\eta_1/2$ and $\zeta<\gamma/16$. Independence of the initial reports allows replacement of $M_0^2$ on the left by its mean, by convexity again. Integrating this conditional variation estimate and restoring the lost masses in both experiments proves (VW3).

Taking the local marginals gives a Cauchy estimate uniform for $n\le k,k'\le n^2$. For $n\ge2$ compare to all larger lengths by the chain $n,n^2,n^4,\ldots$ with the same original window, projecting the estimates on larger windows. The errors sum to $O(n^{-c})$. In particular the total masses are uniformly bounded, by comparison to one fixed large length and (VW2) at bounded lengths. On each fixed finite restriction we have limits in variation, consistent on projection. The total mass limit for the second is positive, since (6.3) of 78 and [81, (Z3)](../81-diagonal/proof.md) give
$$
       \lim_{k\to\infty}\int K\,d\mathcal U_k
                 =\tfrac12(D(d)-d^2)\ge c
$$
by [89, (SP1)](../89-split/proof.md). Extend the consistent probabilities after normalization, then restore the mass. This gives (VW1), including the rate on the window of radius $k^\kappa$. Arms are infinite by the deterministic lower bound on the ages. Projection to the weights identifies the first marginal by 90.

## 4. Coalescence and directions under the limiting measures

A failure of the recursions, the presence of a tie, or a failure of a fixed finite segment of a marked arm to follow the appropriate maximizing parents can be tested on finite windows. These events have zero limiting mass by total variation, using the minimum age for the arms. For unbounded time use a countable union. After time zero both recursions are ordinary. In the ordinary law the two arms are distinct for times strictly after zero by the first meeting property. In the second they are distinct from time zero on by distinct children and unique parents. Their segments, and the ordinary backward extensions where specified, are geodesics since a maximizing-parent path realizes the height difference and every alternative scores at most this difference.

To prove coalescence first work in the finite experiments with $k=n$. Mark a failure if the union of the ancestor sets from the local window in the two fields has at least two members at time $-n$ after translation. This event need not be determined by the local restriction. Include its indicator as a further local variable in the two numerators in Section 3. On every qualifying common filling contributing to (VW4) that indicator is **zero** for each experiment. Indeed the known common time from Section 2 precedes the window and has distance less than $n$ from $O$ since $T_i\le n^{9\gamma/20}$. Before that time the two parent maps agree. The initial layer of the experiment is much earlier still, by the margin in [78 §18](../78-uniform/tex/reports.tex).

In the coupling use the common part restricted to pairs of measures assigning zero mass to failure. This still gives probability at least $p$ by (VW4). The stopping argument for the mass of failure now compares the first $M_0$ to zero, using that at a match the corresponding $Y_I$ assigns zero mass there. In detail, each retained coordinate has expectation of its failure mass unchanged at $I$. It vanishes on a match by domination by the full numerator there, and on no match costs at most $(1+L_n)\mathbb P\{\text{no match}\}$ in expectation. Restoring the omissions gives mass $O(n^{-c})$ under each original experiment of length $n$.

The event about ancestors at time $-n$ uses a larger window than the one in (VW1) at $k=n$. We next repeat this finite argument with the same time test and a larger terminal separation. Take a fixed integer $A_*>3/\kappa$ and $k'=\lceil n^{A_*}\rceil$. Use the proof of Section 3 with the bands based on $n$, initial depth $n^{K_0+4}$ and terminals at separation $k'$ in both experiments. Increase $K_0>2A_*+20$ further as needed in (VW2) and in the ordinary age bound of [78 §12](../78-uniform/tex/counts.tex), and increase the bin exponent as in §18. The comparisons apply with these changes. Here are the uses of the length range. The paths to the two terminals have lengths between $n/4$ and $n^{K_0+1}$ on the admissible events. The distant-path test and slope propagation of [78 §17](../78-uniform/tex/arms.tex) allow this entire range. The estimates on ordinary gradients and all unions over cells, locations and sources allow the enlarged polynomial domains with these fixed powers. The coarse cells cover the relevant cones and omit mass at most $C n^{-10}$. The reported bin and continuation comparisons concern the two paths at the cuts, and use the separation only for the minimum age and these domain bounds. In particular the ordinary density upper test and passing estimates still have power errors, with possibly different exponents. The principal levels still number at least $c\log n$ and have the same bounds in terms of $n$. Choose $\zeta$ after these constants. The preceding zero-on-match argument gives the failure estimate at length $k'$ with exponent possibly reduced.

The test uses only the parent maps within radius $3n+3$, by the step sizes. This radius fits $(k')^\kappa$ and so (VW1) gives the same power bound for the limits. This proves the quantitative coalescence assertion. Taking larger windows proves eventual coalescence almost everywhere, because any finite list of vertices fits them and the failure probabilities tend to zero.

For the direction assertion let $n$ increase through powers of two and again take $k'=\lceil n^{A_*}\rceil$. In those finite experiments, except on a set of mass $O(n^{-c})$, each of the marked arms through duration $n$ and the ordinary backward extension from the meeting or the common preceding parent through duration $n$ stays within
$$
                           C w_n (\log n)^P
$$
of the line of fraction $v$ through its starting site. To check the estimate, restrict to the polynomial age range as above. All relevant sites and segments are in a polynomial box. The ordinary rays satisfy the prescribed ray bound of [78 §10](../78-uniform/tex/kernel.tex), and the changed heights differ from the ordinary heights with the same earlier pin by $C\log n$ throughout that box outside arbitrarily small inverse power errors. For this last observation use the maximum neighboring gradient on the preceding layer and the nonexpansion of the subsequent maxima as in §17. All forward segments after the change therefore get within $C\log n$ of the ordinary stationary height difference.

More explicitly, for a segment of duration $n$ following maximizing parents on ordinary steps, measure the largest absolute displacement $Y$ from the line through its later endpoint. With $A=A_n,W=w_n$ its centered score is at most $A(C(\log n)^P-cY/W)$ by the first path bound of 78 §10. It is at least $-C A(\log n)^P-C\log n\sqrt{1+Y}$ by following the characteristic to the earlier layer and using the antidiagonal maximal inequality of §5, just as in the proof of the corollary of §17. In this comparison the first increment is the centered height difference to a deterministic nearest characteristic station, bounded by the prescribed characteristic estimate of §4 and the matching from 81. The second runs along the earlier layer. These simultaneous tests on all prescribed positions have the required errors by taking large logarithmic powers, using the stretched exponential tails before the polynomial unions. Since $A\asymp\sqrt W$, the comparison gives the displayed bound, also measured from the other endpoint, with possibly larger $P$. This proof covers a subsegment of a longer arm because its endpoints realize the corresponding height difference.

Apply (VW1) on the window of radius $3n+3$ to transfer this assertion to the limits. Since $w_n\le C n^{1-\lambda}$, the deviations divided by $n$ tend to zero. Summability of the exceptional masses on powers of two and use of the next larger dyadic time for intermediate times give the direction assertions.

## 5. The weight laws

Any product null set in a fixed window remains null under either finite experiment. Indeed the center ranges over countably many fixed translations, with restrictions of the original product probabilities. By (VW1) the same holds in each limit.

On the other hand, with product weights almost surely there cannot be two disjoint ordinary forward geodesics in this deterministic direction from a fixed pair of adjacent sites on a common layer. Apply [81, Theorem 1](../81-diagonal/proof.md) in the orientation of increasing time, using reflection of both coordinates. Almost surely the Busemann limit holds simultaneously along all sequences with that direction. Along each edge of any such geodesic the increment therefore equals its starting weight, by taking endpoints on the geodesic. The endpoint convention is immaterial for geodesics between fixed sites. The forward recovering paths are unique by continuous weights and independence of the fresh layer in the reflected recursion. They coalesce almost surely by [78 §12](../78-uniform/tex/counts.tex) with the matched scales of 81.

For measurability one may take the union over integer $m\ge1$ of the events that for every length $l\ge m$ there are two disjoint finite geodesics to that length, both staying within $h^{1-\lambda/2}$ of their own lines at every time $m\le h\le l$. This countable test is equivalent to existence of disjoint infinite arms with the corresponding eventual bound by finite branching and extraction of initial segments. It is null under product weights by the preceding paragraph. It has full mass in the second limit for the pair $(0,0),(1,0)$, by Section 4. In the first limit use the pair $(0,1),(1,1)$ immediately after the first split. Thus even the weight marginals alone are singular on the full array. $\square$

**Scope.** The assertions specify two infinite outgoing arms in each limit. The number of all infinite outgoing arms is a further question. Formula (VW3) is an estimate for the reports defined in [78 §18](../78-uniform/tex/reports.tex). It does not imply the exponent below $1/4$ in the one-sided adjacent-block estimate (B4).
