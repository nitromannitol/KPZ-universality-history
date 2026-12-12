# Direction helper handoff · 2026-12-12 03:32 UTC

**Status.** No proof or disproof of the Brownian target. Stop at the quota transition. The recent claims are conditional author proofs pending lead check on an interval of (DO1) with $\beta=1/2$. See [the report](REPORT.md), [the log](log.md), [the marked law](palm.md), [the response criterion](response.md) and [information about the mean](information.md). I have a promising **unverified** construction below to remove the extra invariant-label condition of (DY2). It does not yet give the Brownian theorem even if completed.

## Next item. Ergodicity on the graph of jump labels at a fixed mean

Goal. Every translation-invariant bounded $A(\omega,p)$ on the graph $\mathcal J$ in [response.md](response.md) is a function of $p$ almost everywhere for $\mathcal N$. It suffices to prove this under the finite marked measure $\mathcal Q$ of [palm.md](palm.md) on the interval $J_1$ used for the response, since all horizontal jump sites are translates of the root, and a jump has positive mass. In that case (DY2) follows from zero ordinary response for almost every mean via (DY10), for observables with the stated differentiability and (DY1).

The proposed proof is an overlap of two independently sampled upper profiles at a common jump label $p$ through two independent short slabs and one shared longer slab. The marks at the bottom can be coupled to coincide with probability bounded below, uniformly as the heights tend to infinity. This would forbid an invariant event and its complement each having positive conditional measure on a common set of means.

### 1. Mark observations and conditional selections

Assume there is a nontrivial invariant event, called a color, with its conditional probabilities and those of the complementary color both at least $\delta_0>0$ for $p$ in a positive measure set $E$. Take $p$ uniform on $E$. At that $p$ take two samples from $\mathcal Q_p$ conditioned on the two different colors. Almost sure invariance on the whole jump graph can be arranged under every translation by countability.

Under $\mathcal Q$ the marked shift one row down in (DX4) is invertible up to null sets. Its inverse follows the same scalar height level to row $+1$, using the tiling of the range by the intervals between consecutive values of $D$, as in Step 2 there. The inverse shift through $r$ rows is measurable in the field on rows at and above zero, the mark and the label, since the normalizations of heights from the root to the new row use only those rows. The shifted marked field has the same measure in both directions. Approximate the invariant color indicator in $\mathcal Q$ first norm by a function of $p$ and a finite window of the weights (no mark is needed since the color is a function of $\omega,p$). Evaluate the approximant after the *inverse* shift to height $r$ greater than the window size. This approximates the same invariant indicator with the same error and is upper measurable including $p,c$. Thus the color is measurable modulo null sets in upper rows and $p,c$. Conditioning on color does not bias the lower independent rows. The color itself is unchanged by changing $c$ at a fixed field and label.

For integer $W\to\infty$ randomize the location of each marked origin by an independent uniform shift into $0,\ldots,W-1$. Translate the fields accordingly and renormalize the heights at column zero. By horizontal stationarity in (DX1) the new measure, before normalization by color, is
$$
 W^{-1}\,\mathbb P(d\omega)\sum_{p\in\mathcal J(\omega)}
           \mathbf1_{\{0<c<D_W\}}\,dc,
 \qquad D_W=h^-((W,0))-h^+((W,0)).
$$
Here $D_0=0$, and both $h^\pm$ use the common zero at column zero. Conditional on each shifted field and label the mark is uniform on $(0,D_W)$. This remains true under the color restrictions by invariance and independence of $c$. Recentring at the unique site of the interval containing the mark restores the original conditional marked law. Consequently one can sample the shifted upper fields first, then the independent slabs, and finally couple the two marks in any way preserving their conditional uniform laws. After recentering at the **bottom** site of each transported mark the two marginal laws are still the two different conditional marked laws by (DX4), even when the slab heights are deterministic functions of $p$.

### 2. Regularity of the upper profiles in these samples

Write $u^\pm(y)=(h^\pm((y,0))+p y)/\sqrt W$. With probability at least $3/4$ jointly, taking appropriate fixed constants, both upper samples satisfy
$$
 \begin{gathered}
 d\le D_W/\sqrt W\le C,\qquad
 |u^\pm(y)|\le C(1+|y|/W)^{3/4}\quad(y\in\mathbb Z),\\
 \sup_{|y-j|\le 2\gamma W}|u^\pm(y)-u^\pm(j)|\le\epsilon
                  \quad(j=0,W).
 \end{gathered}
$$
First fix $d>0$ small and $C$ large. For the lower bound, under the shifted mark measure the bad total mass is at most $d\sqrt W\,\mathbb E N_W(J_1)/W=O(d)$ by (DV1). For the upper and local bounds use the proof of (DX5), partitioning $J_1$ into intervals of length $W^{-1/2}$. On each interval the sum of the weights $D_W$ is bounded in second norm by $C\sqrt W$, and the centered profiles on subintervals of length $l\le W$ have maximal norms at most $C_q(\sqrt l+l/\sqrt W)$ by comparing to the extreme means and (MV38). For the global envelope on radii $RW$, partition instead at length $(RW)^{-1/2}$. The weight bound per interval remains $C\sqrt W$ and the number of intervals grows by $\sqrt R$. Thus the integrated $q$th moment of the normalized maximum on radius $RW$ is at most $C_q R^{1/2+q/2}$, enough for the envelope by dyadic summation. Color conditioning and restriction to $E$ cost only fixed factors. Choose $\epsilon\ll d$ and then $\gamma$ small. All high probability estimates of this paragraph are integrated in $p$.

### 3. Common lower slab

The upper samples are on row zero. Append a short independent slab of height $s$ for each sample from rows $[-s,0)$ and the same lower slab of height $T$ for both from rows $[-s-T,-s)$. Use common iid weights on all rows still lower. The intended choices are the first dyadic heights with $w_T(p)\ge\lambda W$, $w_s(p)\ge\lambda' W$, with $\lambda>0$ a small fixed constant and $\lambda'>0$ much smaller, selected last. By (DL5) these widths are comparable to the specified targets, each uniformly in $p$ with constants independent of the small multipliers. Write $\rho=\rho(p)$, $k_j=j-\lfloor\rho s\rfloor$, $x_j=k_j-\lfloor\rho T\rfloor$ for $j=0,W$. Let $R_x^T(k)$ be the ordinary first-entrance score in the common slab, centered with $\mu(p)$, omitting the terminal weight. Define
$$
 G(x)=\big(R_x^T(k_0)-R_x^T(k_W)\big)/\sqrt W .
$$
It is nonincreasing by planarity. For $\lambda$ sufficiently small, the event $G(x_0)>1$, $G(x_W)<-1$ has probability close to one by (TU2) in [19](../../results/19-tilts/basic.md) on the unfavorable long displacements, and (DL11),(AT5) on the aligned ones. The unfavorable upper penalty divided by $\sqrt W$ is at least a constant times $\sqrt{W/w_T}$.

On the whole start interval $[x_0,x_W]$ require also the following with high probability. The two normalized target scores are bounded in absolute value by a fixed $B_0$ depending on $\lambda$. Adjacent changes of $G$ are at most $\epsilon$. Varying either target over the gate $|k-k_j|\le\gamma W$ changes its normalized score by at most $\epsilon$ uniformly in the starts. One can decrease $\gamma$ after $\lambda$ is chosen. To justify the modulus, compare all score differences along the start face with the two stationary profiles at means $p\pm L/\sqrt{w_T}$ for sufficiently large fixed $L$. Their first entrances bracket the deterministic target interval simultaneously with high probability, by (DO5), (DO4) and order at the extreme starts. Crossing gives the two increment bounds. Apply (MV38) and the bounded scaled deterministic drift. Reverse the slab by a half-turn as in [extinction.md](extinction.md) for the target face. Use (DL11) for the point scores. Require also an upper bound for all middle columns, of the form $R_x^T(k)/\sqrt W\le B_0-c_0 |k-k_0|/W$ for all such $x$, by (TU2) and a bounded number of intervals of starts.

### 4. Forcing the two short upper slabs independently

In each system tune negative score levels $b_0,b_W$ so that both are at most $-1$, of bounded magnitude depending on $C$, and
$$
 b_0-b_W=\tfrac12(u^+(W)+u^-(W)).
$$
In the short slab use the same centered score convention at $p$. The goal is to give each gate $|k-k_j|\le\gamma W$ a normalized continuation maximum at level $b_j+u^\pm(j)$ up to a few $\epsilon$, and to suppress all competing middle starts outside the gates. This has to hold for both signs in one slab. It suffices that all competitors be too low after the upper bound for the common lower slab is added.

Proposed event with probability uniformly bounded below, using [the simultaneous negative event (DK7)](barriers.md), [the log CDF argument in 15](../../results/15-all-lengths/proof.md), and Harris. Restrict paths in the short slab to transverse deviation at most $\gamma W/4$ from the characteristic through their own starting site, throughout the path. Let $M_j$ be the largest of their centered scores divided by $\sqrt W$ over starts in gate $j$. Require $b_j-\epsilon\le M_j\le b_j$ for both gates. For starts outside both gates but within $R W$ of $k_0$, require all restricted path scores divided by $\sqrt W$ to be at most $-B$ with $B$ large fixed. First take $R$ large enough to discard the remote starts by the lower-slab linear penalty and the sublinear upper envelope, then $B$ large enough to cover everything inside $RW$. The joint event of all the upper inequalities has probability bounded below by (DK7) at height $s$, since $W/w_s$ is fixed up to constants once $\lambda'$ is chosen.

To ensure the two lower inequalities without losing that probability, condition for each $j$ on the other upper inequalities. These are convex decreasing constraints on finitely many uniform variables. The conditional CDF $F_j$ of $M_j$ is log concave by the same convex-volume argument as for (AT5). A path starting at the center of gate $j$ and remaining within $\gamma W/4$ of its characteristic is independent of the other constraints in the sense that **the entire restricted family from that center uses disjoint sites from all the constraints with other starts outside this gate**. Its aligned fixed-terminal maximum gives $F_j(b_j)\to0$ uniformly as $\lambda'\to0$, by (AT5), (DL11) and the (TU2) exclusion of long excursions. Also $F_j(1)\ge 1/2$ for small $\lambda'$ by (TU2) over $O(W/w_s)$ starting intervals and Harris for the decreasing constraints. Concavity of $\log F_j$ then gives $F_j(b_j-\epsilon)/F_j(b_j)\le 1/8$ for sufficiently small $\lambda'$. Union bound the two conditional losses given all upper inequalities.

The further desired upper bounds are decreasing events, so by Harris their failure probabilities given all upper inequalities are at most the unconditional probabilities. For starts in $RW$, paths leaving their own restricted tubes must have score too low even with the upper profile added. For remote starts, the score plus upper profile must be defeated by the linear penalty from the common slab. Use (TU2) over intervals of $w_s$ starts with a logarithmic or slowly linear allowance in distance, including over all the remote intervals, and the upper bound $C(1+|y|/W)^{3/4}$ on the normalized upper reward. On the scale $\sqrt W$ the short-slab transverse penalty per $W$ is at least $c\sqrt{W/w_s}$, while the random allowance has scale $\sqrt{w_s/W}$. Thus the unconditional probability of any failure can be made smaller than $1/8$ as $\lambda'$ decreases. This part, including the order of constants and the precise all-distance inequalities, still needs to be written and checked. On the remaining event each gate maximum including the lower score at $x$ and upper continuation for sign $\pm$ differs from $R_x^T(k_j)/\sqrt W+b_j+u^\pm(j)$ by at most $3\epsilon$. Only the middle terminal varies in the first term and the upper terminal in the last term, both within the controlled windows.

### 5. Coupling the output mark positions

On the interval of starts where $|G(x)|\le d/4$, the plus profile must choose the left gate and the minus profile the right one, in both systems. This follows from the prescribed bias, the lower bound $D_W/\sqrt W\ge d$, and the gate errors. The lower discrepancy levels $\widehat D_x/\sqrt W$ in each system are within $6\epsilon$ of $D_W/(2\sqrt W)-G(x)$, hence strictly between $0$ and $D_W/\sqrt W$. By the crossing from positive to negative $G$ and the small adjacent changes, choose $x_a<x_b$ in this interval with $G(x_a)-G(x_b)\ge d/3$ (take $d<1$).

For each $x_a\le x<x_b$ and for **both** systems the horizontal jump size at the lower row is bounded below by
$$
 [R_x^T(k_0^+)-R_{x+1}^T(k_0^+)]
 -[R_x^T(k_W^-)-R_{x+1}^T(k_W^-)]\ge0,
$$
where $k_0^+$ is the rightmost column of the left gate, $k_W^-$ the leftmost of the right gate. This is the deterministic crossing comparison with the extreme terminals. Sum in $x$. The lower bound telescopes to at least $(d/3-4\epsilon)\sqrt W$ by the gate modulus of the common slab. Since the full lower jump intervals here lie inside $(0,D_W)$ in each system, the conditional distributions of the two lower marked positions have overlap at least $(d/3-4\epsilon)/C$ on the good event. Couple the two marks by first matching those positions with the common masses of their discrete distributions, then choosing the mark uniformly within its corresponding interval intersected with $(0,D_W)$. This keeps the two conditional uniform mass marginals exactly. Because the common-slab good probability and both independent short-slab good probabilities are uniformly positive, the positions agree with probability bounded below independently of $W$.

After recentering at the transported positions, on agreement the fields in every fixed finite window of the new origin agree for all large $W$, including rows below and up through the common slab. Both use the same label $p$. A single measurable function of $p$ and a fixed finite field window approximating the invariant color indicator in $\mathcal Q$ first norm would thus have to approximate two opposite values with probability bounded below, impossible as the approximation error can be chosen arbitrarily small. The cost of passing to the two conditional laws is bounded uniformly by $1/(\delta_0 |E|)$. This is the intended contradiction.

## Scope and other attempts

The overlap argument is an unverified outline, not a proof in the registry. The statements (DX1)–(DX5), (DY1)–(DY10), (DZ1)–(DZ5) have author proofs in the linked files. (DY2) is still a hypothesis. Even if overlap establishes the desired ergodicity, (DY3)–(DY6) give only a first-order response approximation integrated over means. The main unresolved issue is finding a spatial martingale or another observable with Gaussian fluctuations, nonzero mean response, and a controlled residual so as to identify the conserved horizontal mode. The information bound (DZ3) limits the improvement of estimating the mean to a constant factor and does not by itself yield a Gaussian likelihood expansion.

