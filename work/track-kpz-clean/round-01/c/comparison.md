# Joint route to Theorem 1.1

**Conditional recommendation.** Keep the hypotheses and normalization of [proposal C](proposal.md), using the released sections at da25e8f. Use [the scale argument](../../synthesis/01-scales.md), the middle-segment count and (MA5) of [proposal A](../a/proposal.md), then §4 alone of [proposal B](../b/proposal.md) and Steps 1 to 11 of C. The results below are proved implications of the stated estimates. The scale, density and profile estimates from the working manuscripts remain conditional imports.

## Uniformity in the label

**Proved under (S1), the sublevel derivative bound there and released (3.15).** The following replaces Lemma 6.12 and the part of Lemma 6.1 needed for this use. Put $W=w_H(p)$, $A=A_H(p)$, $R=W/H$, $\Delta=A/W$ and $s=A/H$. All constants are uniform on compact intervals of labels enlarged slightly in advance. Take $H$ large. The upper power in (S1) gives $w_H/H\to0$, so the contacts are unique by (3.15).

For $|b-p|\le\epsilon_0\Delta$,
$$
 \psi_b(x)\ge \psi_p(x)-\epsilon_0\Delta|x-\rho(p)|
$$
by using $\rho(p)$ in the support function at $b$. Outside $\{\psi_p\le2s\}$ this exceeds $s$ for a small fixed $\epsilon_0$, by the secant from $\rho(p)$ and $\ell_p(2s)\le CR$. Hence $\rho(b)$ belongs to that sublevel. The affine difference of the losses has a zero between the contacts, so its absolute value throughout the sublevel is at most $C\epsilon_0s$. Thus $\ell_b(s)\asymp R$ by comparing to $\ell_p(s/2)$ and $\ell_p(2s)$. With $r=A_H(b)/A$ we have
$$
 r^2\asymp \ell_b(rs)/\ell_b(s)\in[\min(1,r),\max(1,r)]
$$
by (S1), (3.15) and convex sublevel dilation. This forces $r\asymp1$ and $w_H(b)\asymp W$.

Take $U=MH$ with $M$ a sufficiently large fixed integer. By the derivative estimate at $D=1$, the sublevel at $A_U/U$ contains $|x-\rho(p)|\le c w_U/U$ since reaching its boundary requires at least this distance. Throughout this interval,
$$
 |G'(x)-p|\le C A_U/w_U\le C M^{-\kappa/2}\Delta\le\epsilon_0\Delta .
$$
Its image under $x\mapsto x/(1+x)$ contains $|v-v_p|\le c_MR$. For each sign $\sigma$ choose $x_l$ there with
$$
 \sigma\left(\frac{x_l}{1+x_l}-v_p\right)=aR(1+2^{-\varepsilon l}),
 \qquad l\ge1,\quad 0<a<c_M/2,\quad 0<4\varepsilon<\kappa.
$$
Then $b_l=G'(x_l)$ gives (6.27). The comparison at $H$ and (S1) at $b_l$ give $w_{2^l H}(b_l)/(2^lH)\le C2^{-\kappa l}R$, proving (6.28). This avoids (6.26) and the covering argument on the measure of labels.

**Dependencies for §§7 to 10, conditional.** For (6.24) take a dyadic height comparable to $H/(CL)^{1/\kappa}$, using the upper power of (S1). Retain the concatenation for (6.25) and the estimate (6.14) giving a positive lower bound on the chance of a high score at a prescribed pair of sites. Every height satisfies (6.8). The preceding paragraph uses both exponents in (S1), with no further lower bound on $\kappa$. Insertion alone supplies a positive variance lower bound. Retain (4.7), (5.1) for the strict excess over $d^2$.

## The comparison of report densities

**Audit of A, conditional on the released report construction.** The two experiments in (MA5) must use the same slope, the same $P$ band and the same scales and thresholds for $P\le k_j\le P^2$. Keep the identity in §10.7 under “Identifying both refined densities” even if dropping “The mass of the common measure”. It certifies that the common prefix event is visible, that the threshold is independent of the hidden draw for each descendant, and that the bin still has width $\delta_i$ in parent units. Apply suffix domination to the nonnegative absolute difference of the two already integrated densities. Then put the absolute value outside the descendant sum and integrals for the lower bound. The full prefix event for an ordinary meeting is used only to bound $A_*$ below. In particular it cannot be imposed on each hidden draw before the absolute difference. This gives (MA4). The conditional independence used for the second moments holds in the product of the two ordinary experiments. The discarded density is charged in expectation at most $\epsilon$ per visited index and experiment, including discarded mass singular at the refinement. The stated choice $6\zeta<\eta_*/8$ leaves room for the claimed rate. Retain the final reconstruction in §11.1, the Hölder estimate for $\sqrt D$ in §11.2 and (11.4) from §11.3. No curvature is assumed there.

## Direct entry to B §4

**Proved under the preceding inputs and Proposition 7.1.** Use $p=d+b(d)$ and $v=\rho(p)/(1+\rho(p))$ from the unique contact, and $j$ nearest $vT$. Set $A=A_T(p)$ and $W=w_T(p)$. Then $A^2\asymp W=o(T)$ uniformly and $A\ge cT^{1/4}$ by (4.1). At this one terminal (7.3) gives for all feasible starts
$$
 K^d_{0,T}(i,j)/A\le X-c|i|/A^2,\qquad \mathbb P(X>z)\le Ce^{-cz}\quad(z\ge1).
$$
For $i=0,\pm\lfloor A^2\rfloor$ the trials are feasible for large $T$ and (7.2) gives a uniform first absolute moment after normalization. Apply the secant argument of (3.5) to their log-concave distribution functions to bound their lower tails by $Ce^{-cz}$. This also proves (11.9) for every fixed radius, before knowing the curvature.

For $e=d+z/A$ stationarity yields (B6). Absorb $|z|\le z_0<c/2$ in the path bound. On $u\le |i|/A^2\le 2u$ for $u\ge1$, the probability that the centered input at $e$ exceeds $cu/4$ in units of $A$ is at most $Ce^{-c'\sqrt u}$ by (4.3), and Brownian input has the same bound. Compare to the trial at zero and sum dyadically. The maximizing radius has the same tail. Its value has bounded fourth moment by Cauchy–Schwarz applied on each annulus to (4.3) with eighth moments and to the tail of the radius, using the zero trial for its negative part. This proves the truncation in Step 4a. In the application of (11.4) take offsets tending to $-\infty$ at infeasible sites. Use the two separated trials for Step 4b, with clipping at $R=2$. For Step 4c use $A_{2T}\le CA_T$ from (S1) to control the overshoot. The dyadic quotient compares two differences at the same $T$, so $T/A^3$ cancels before there is any bound on this ratio. This gives curvature and both powers at every height. Sections 11.4 and 11.5 and B §§1 to 3 can be dropped in this version.

## Identification and the two barriers

**Audit of C, proved under these inputs and the three references in C.** In Steps 1 and 2 use the scales just obtained, (7.1), (7.2) and the preceding proof of (11.9). At slope $f'(w)$ the grid velocity $w$ is exactly the new characteristic. The constant in (C1) is uniform at each fixed pair because the rounded slope eventually lies in a fixed compact interval. Steps 3 and 4 use only positive-duration estimates even at an exit near a time endpoint. Fixed triples suffice for every expectation and for the countably many simultaneous assertions in Step 11. If a separate conclusion of simultaneous composition for all real triples is wanted, (7.1) and the lower bound of (7.2) confine every maximizing cut on any compact set of triples with both time gaps bounded below. Under local uniform convergence the event of maximizing in a given closed radius for every triple in a finite rational list passes by compactness. The error is uniform in the list. Increase the list, then the radius, then use continuity and the compact exhaustion.

Steps 5 to 8 use (11.4) only for the original direction. In (C3) the crossed paths furnish both feasibility and the inequality. The boundary moment argument requires the normalized separation $\rho/h^{2/3}\to\infty$ and smoothing $l/g\to0$ by powers. Both hold. At an adaptive switch use the joint test multiplied by the indicator of a candidate run, keeping the product approximation unconditional. The polynomial union then preserves the error.

In (C6) moving $h$ from the left profile gives $-Q_h^\top(-B)$ and adding it to the right gives $S_h B$. In (C7) first discard starts outside the interval of radius $\log^{2/3}(1/h)$ using the uniform physical exit estimates, then change drift. The density loss is $h^{-o(1)}$. The two reflection tests use independent outward increments even off the pin and have opposite monotonicity conditionally on the two Brownian barriers. Integrate over their independent laws before applying the power $9/10$ of (C7). The shift $c_1$ is independent of these increments. Its interval of length $O(\eta)$ and the surviving length $O(\eta)$ give the two factors in addition to $(\eta^4)^{9/10}$. With $M/g$ candidates their combined cost is $h^{27/25-o(1)}=o(h)$. For separated barriers condition only on the barriers, integrate in the translated shift, and charge the bad event separately. Thus the switching rule never conditions Step 8 on a successful feasibility test. Step 10 uses the right derivative, giving a weak lower test on the input and a strict upper test on the output. These determine the joint law. Step 11 still needs DZ25 for all starts in one common field.

**Scope.** I found no further obstruction to these links under the stated imports. For the vertex model use the two-sided proof. The optional version in C §6 allows the upper profile to lack transpose equilibrium when that symmetry is unavailable in another model. All directional events here are for each fixed direction. Pairwise slope comparisons require an intersection for only the two deterministic slopes involved.
