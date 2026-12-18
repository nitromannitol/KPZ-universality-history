# A lower bound on the bending of the stationary speed

Use the stationary heights and models of [the model proofs](models.md) and [the undirected polymer note](green.md). Let $b(q)$ be the growth per unit time at slope $q$ and put $G(r)=(b(d+r)+b(d-r))/2-b(d)$.

**Theorem, proved under the stated stationary assumptions.** Assume existence of the specified stationary fields jointly with the noise at every slope near $d$, and the spatial and unit estimates (CI1). The following laws satisfy
$$
 \limsup_{r\downarrow0}\frac{G(r)}{r^3}>0 .
 \tag{CF1}
$$

1. In first passage take finite nonnegative i.i.d. costs with essential infimum zero, or costs with mass strictly less than $1/3$ at their essential infimum.
2. In (CM6) take $\xi_{ab}(x,t;k,l)=\eta_{ab}(x,t;k,l)+\xi(x,t)$, where $\xi$ consists of nonconstant i.i.d. rewards independent of $\eta$. Require the moment and finite dependence assumptions there. For positive temperature allow atoms. At zero temperature assume zero mass at the top reward.
3. In (GK1) take $a(Q,R)=c(Q,R)e^{\xi(Q)}$, with nonconstant i.i.d. real $\xi$ independent of the $c$ field, retaining (GK1) and the finite dependence assumptions. Require joint stationarity of the stationary solution with the factors. The factors satisfy (GK1) almost surely under the given product law.

Thus in all three cases one may omit the growth power hypothesis from (CT1). A positive limsup gives the required infinite limsup at every exponent above three. The positive lower variance and the row test (CT2) remain separate hypotheses. Equation (CF1) alone uses neither.

The change of law and the scale $H^{1/4}$ are from [Section 19 of the unified draft](../../manuscript/unified/unified.tex). We use stationary heights in each of the two environments. No row must be held fixed under the change. This is useful when a height on the starting line is determined in part by the noise being changed.

## Proof

**Step 1, proved. Narrow cylinders under an upper bound on $G$.** Suppose $G(r)=o(r^3)$. Convexity of $b$ follows from [Steps 1–2 of the trajectory proof](comparison-theorem.md), which do not use (CT1). The supporting slope $-v$ is then unique, and $0\le\Delta(a)=b(d+a)-b(d)+va=o(|a|^3)$. Fix an integer $H$ tending to infinity and write $S=H^{1/4}$. For each fixed $A$ let $q=d+A/S$. Uniformly for small $|u|$,
$$
 |b(q+u)-b(q)+vu|\le C\max(|u|,S^{-1})^3
$$
for all sufficiently large $H$ depending on $A$, with $C$ independent of $A$. For $|u|\ge |A|/S$ this is the cubic upper bound around $d$. On the remaining range both corrections are $o_A(S^{-3})$.

The proof of (CT8) therefore applies around $q$ with exponent three, fixed $\lambda\ge1$ and time scales $(\lambda h)^{1/4}$ at $1\le h\le H$. Indeed the comparison slopes $q\pm a$ there have $a=c_1\sqrt r/(\lambda h)^{1/4}\ge 1/S$ for large $r$, and the correction to each margin costs at most $C h a^3$. Choose $c_1$ small enough that this is at most $aL/100$ at radius $L=2r(\lambda h)^{1/2}$. The factor used to absorb the unknown moment has exponent $\nu=1$, so one may use $\tau=3/2$ for the power of the tail threshold in that argument. The coarse bound and the small comparison losses are unchanged. Thus in the moving region
$$
 -g\le t\le H+g,\qquad |x-vt|\le 2S^2,\qquad
 g=\lceil H^{1/100}\rceil
$$
the centered oscillation of the stationary field at $q$ has every fixed norm bounded by $C_j S$, independently of $A$ for large $H$. This also follows for the enlarged time interval by subdivision. The exponent $1/100$ suffices for the losses verified in these three models, which have $\beta=1$.

Pin stationary heights at $(0,0)$ on the original noise at slopes $d,d\pm A/S$, with $A>0$ to be chosen. With probability at least $0.99$ their errors from their planes are at most $KS$ in this region for a fixed $K$ independent of $A$. Let $Q=([vH],H)$, $\Pi(x,t)=dx+b(d)t$, and let $0<\varepsilon<1/2$. The desired strip has $|x-vt|\le \varepsilon S^2$. Shift the tilted heights down by $A\varepsilon S/2$. Their time corrections over the entire interval are $o_A(S)$. Taking $A\varepsilon>20(K+1)$ gives a margin of at least $S$ over the middle height on the corresponding sides and a loss of at least $S$ relative to it at $Q$, also within moving distance $O_v(g)$ of those positions.

**Step 2, proved. Paths in the original environment.** In first passage follow a calibrated path from $Q$ back to the row at zero. By [Step 2 of the model proof](models.md) its time overshoot is at most $g$ except with probability tending to zero. It cannot reach a side because the tilted height there, propagated by (CM1) along the common segment, would beat the central height at $Q$. Remove loops, which have cost zero by calibration. The result is a simple path.

In the killed walk take the chain $p_d$ of [Step 1 of the undirected polymer proof](green.md) and stop on the first visit to zero. Its conditional mass going above $H+g$ is $o(1)$ outside a vanishing exception by Step 2 there. For the paths stopped on their first side hit before reaching the base or the enlarged top, compare the tilted chain and the central chain. The ratio of the probabilities of such a stopped path ending at $P$ is
$$
 \frac{p_d(\pi)}{p_{q}(\pi)}
 =\exp\{H_d(P)-H_q(P)-H_d(Q)+H_q(Q)\}
 \le e^{-2S}
$$
for the tilt on that side, since the added constants cancel. The tilted probabilities sum to at most one at first exit. Thus the central mass staying in the strip until the base and below the enlarged top is $1-o(1)$.

In the model with time jumps stop the backwards path on first reaching a time at most $g$. Keep only jumps with $|k|+l\le g/(2+2|v|)$. The discarded probability tends to zero by (CM8), or at zero temperature no optimal path uses a discarded jump. Stop first on a side if necessary. At positive temperature initialize the state at $Q$ with probabilities $\exp((F_a(Q)-H_d(Q))/\tau)$, where now $\tau$ denotes temperature. For a stopped path ending at $P$ in state $b$ the probability is
$$
 \exp\{(F_b(P)+\operatorname{score}(\pi)-H_d(Q))/\tau\}.
$$
At the possible exits the component discrepancy from the scalar height is at most $g$ with high probability by Step 5 of the model proof. Comparing to the shifted tilted probabilities therefore bounds the total side loss by $2\exp((-2S+g)/\tau)$. At zero temperature the same comparison of scores excludes a side hit. Every kept stop on the bottom lies at a time in $[0,g]$.

We next show that there are constants $\gamma,\sigma,\mu>0$ independent of $H,\varepsilon,A$ such that, with probability at least $0.95$ for large $H$, mass at least $\mu$ consists of these confined paths with at least $\sigma H$ distinct sites or edges where a reward can be improved by $\gamma$. Use mass one on a selected path in the optimizing models. The assertion includes the error bounds of Step 1.

**Step 3, proved. Sufficiently many improvable edges in first passage.** If the mass at the essential infimum is less than $1/3$, choose $a<b$ with $\mathbb P(\omega_e\le a)>0$ and $\mathbb P(\omega_e<b)<1/3$. The first $H$ edges of every simple path from $Q$ contain at least $\sigma H$ costs at least $b$ outside an exponentially small event for some $\sigma>0$. Indeed the number of such paths is at most $4\cdot3^{H-1}$. Choose $s$ large and then $\sigma$ small so that
$$
 3e^{s\sigma}\big(\mathbb P(\omega_e<b)+e^{-s}\mathbb P(\omega_e\ge b)\big)<1
$$
and apply the exponential Markov inequality. Each designated cost can be lowered by at least $b-a$.

For essential infimum zero use (CM2), even when there is an atom at zero. Tile by disjoint lattice squares of side $R$, a large fixed integer. Call a square good if every path from it to the boundary of its enlargement by distance $R$ costs at least $c R/2$, with $c$ from (CM2). It suffices to test paths until their first exit. The probability a square fails to be good tends to zero by (CM2) and a union over starting and ending vertices. Tests are independent for squares in a common residue class modulo five in both coordinates. For a prescribed simple nearest-neighbor chain of $m$ distinct squares the probability that half of them fail is at most $25\cdot 2^m p_R^{m/50}$, where $p_R$ is the failure probability. Indeed at least one of the 25 classes must contain $m/50$ failures. There are at most $4^m$ chains from the square of $Q$. Choose $R$ sufficiently large. With probability tending to one all such chains of length at least $H/(3R)$ have at least half good squares.

Follow the simple calibrated path up to its first visit to height $\lfloor H/2\rfloor$ and erase loops of the sequence of visited squares to obtain such a chain. The original path visits each of its good squares and subsequently exits the enlargement before reaching time zero. A simple path inside this enlargement through its first boundary hit has at most $25R^2$ edges. Thus some edge there costs at least $b=c/(50R)$. Each edge is in at most 25 enlarged squares. This gives $\sigma H$ distinct edges for a fixed $\sigma>0$. Since the essential infimum is zero there is positive probability of a cost at most $b/2$.

**Step 4, proved. Sufficiently many improvable sites for the killed walk.** Choose $a<b$ with both $\mathbb P(\xi\le a)$ and $\mathbb P(\xi\ge b)$ positive. A square of side $R$ is now good when it contains a site with $\xi\le a$. The same counting argument applies by independence, since the failure probability tends to zero. On its success event every path reaching time $\lfloor H/2\rfloor$ from $Q$ visits at least $m=\lfloor H/(7R)\rfloor$ distinct good squares before that time, for large $H$.

Fix this environment and the stationary field. Each transition of $p_d$ has probability at least $\underline a^2$, since the reverse inequality from the harmonic equation gives $e^{H_d(R)-H_d(Q)}\ge a(R,Q)$. At the first visit to the $j$th distinct good square, $j\le m$, the probability of visiting a prescribed low site in it before reaching the base is at least $\lambda_*=(\underline a^2)^{2R}$, by a route of length at most $2R$ in that square. The chain reaches the lower row almost surely. These entrance times are stopping times, so the expected number of successful visits among the $m$ prescribed, distinct low sites is at least $\lambda_*m$. This number is at most $m$, so it exceeds $\lambda_*m/2$ with probability at least $\lambda_*/2$. This argument requires no independence among the visits. The sites occur as departures on the backward path since the good squares are away from the base. Intersect with Step 2. For large $H$ at least $\lambda_*/4$ of the chain mass in the strip can be improved on a positive fraction of $H$ distinct sites.

**Step 5, proved. Sufficiently many improvable sites for paths with time jumps.** Use the deterministic finite set of paths from $Q$ to the first time at most $g$, restricted to the small jumps and the strip of Step 2. Replace the starting component value at the lower endpoint $P$ by $\Pi(P)$. This changes each score by at most $KS+g$ on the good event. At positive temperature call the normalized probabilities in this finite set the probabilities with plane boundary. The log partition function multiplied by $\tau$ in the set is at least $\Pi(Q)-C_K S$ by Step 2. The same holds for the maximum at temperature zero.

We first bound the effect of unbounded upper rewards. At a destination $P$ let
$$
 Y(P)=\sup_{a,b,(k,l)\in\mathcal D}\big(\xi_{ab}(P;k,l)-\tfrac14c(|k|+l)^{1+\delta}\big)_+.
$$
This has every finite moment by summing higher moment bounds over displacements. It has finite dependence range in $P$. With probability tending to one, along every path backwards from $Q$ of total displacement sum $R\ge H/2$, the sum of $Y$ over the arrival sites is at most $C R$. To prove this take dyadic $r$ starting at $H$ and consider $r/2\le R\le r$. For a threshold $2^j$, $j\ge0$, the probability that some such path visits $k$ distinct sites above the threshold is bounded by
$$
 \left(C(r/k)^2\mathbb P(Y>2^j)^{1/L}\right)^k,\qquad 1\le k\le r,
$$
where $L$ is a fixed number of residue classes separating sites within each class beyond the dependence range. Indeed record the $k$ sites in order from $Q$. Their two coordinate displacements have sum of absolute values at most $r$, giving at most $4^k\binom{r+2k}{2k}$ lists. A largest residue class contains at least $k/L$ specified sites. Use $k=\lceil C_1 r\,2^{-2j}\rceil$ for $2^j\le\sqrt r$, taking $C_1$ large so that the parenthesis is at most $2^{-j-1}$ by a high moment. For $k>r$ the event is impossible. For $2^j\le r^{1/4}$ the bound is exponentially small in $\sqrt r$. Above this range up to $\sqrt r$ the sum is $O(r^{-1/4})$. Higher levels are excluded by a union bound on the $O(r^2)$ sites and a high moment. Sum over $r$. The retained contributions are bounded by a constant times $r$ by summing $2^{j+1}k$ and using that all visited sites are distinct.

Consequently, for paths with $m$ steps, the total score before the boundary term is at most
$$
 C' m-\tfrac12 c\sum (|k|+l)^{1+\delta}.
$$
Indeed absorb $CR$ in one quarter of the superlinear penalty plus $C'm$. Paths with at most $c_1H$ steps or with $R>C_2 H$ have aggregate at most $\Pi(Q)-H$ for $c_1>0$ small and $C_2$ large, independently of $\varepsilon,A$. In fact one half of the remaining penalty gives a loss at least $cR^{1+\delta}/(4m^\delta)$ by convexity, where $R\ge H-g$ and $m\le H$. The other half makes the sum of exponentials over all displacements at each step finite at positive temperature. This leaves at most $C m$ in the aggregate per length besides the first loss and the boundary plane of size $O(H)$. Summing over lengths costs at most $\tau\log H$. At zero temperature just discard the last half of the remaining penalty.

At positive temperature with a bounded upper reward $\xi$ fix $\ell\le a<b$ with $p_*=\mathbb P(\ell\le\xi\le a)>0$ and $\mathbb P(\xi\ge b)>0$. Write $B$ for an upper bound for $\xi$. For each fixed allowed path $\pi$ and each of its $m$ distinct arrival sites, condition on all other marks and on the residual array. Its probability with plane boundary as a function of the remaining mark $x$ is $p(x)=C_0 e^{x/\tau}/(C_1 e^{x/\tau}+C_2)$, with $C_0,C_1>0$ and $C_2\ge0$, since no path visits the site twice. Thus
$$
 \mathbb E[p(\xi)e^{-\mathbf1_{\ell\le\xi\le a}}]
 \le (1-\lambda_0)\mathbb E[p(\xi)],\qquad
 \lambda_0=(1-e^{-1})p_*e^{(\ell-B)/\tau}>0.
$$
Iterate over the distinct sites by independence, leaving all the other indicator factors in the integrand at each step. Sum over paths with $m\ge c_1H$. The expected mass with fewer than $\sigma H$ low rewards is at most $e^{\sigma H}(1-\lambda_0)^{c_1H}$ for these paths. Choose $\sigma>0$ small. With probability tending to one this mass decays exponentially in $H$ by Markov's inequality. Returning to the stationary boundary costs a factor at most $\exp(2(KS+g)/\tau)$ in normalized probabilities. The short paths are negligible as well. This gives the required mass in Step 2 without conditioning an initial stationary profile on the rewards.

At zero temperature or with an unbounded upper reward $\xi$, consider the remaining paths with $m\ge c_1H$ and $R\le C_2H$. There are at most $\exp(C_3H)$ such paths by counting compositions as in the model proof. Take $a$ below the essential supremum with $\mathbb P(\xi>a)$ arbitrarily small, using the absence of an atom there. A prescribed path with at least $c_1H$ steps has fewer than $c_1H/2$ rewards at most $a$ with probability at most $2^H\mathbb P(\xi>a)^{c_1H/2}$. Sum over the paths and choose $b>a$ with $\mathbb P(\xi\ge b)>0$.

**Step 6, proved. Changing the law.** In the strip of Step 2 including an outer margin $C_vg$ and times from $-g$ to $H+g$, independently at each designated low reward toss a coin of probability $p_H=M S/H$. On success redraw from the conditional law above or at the high threshold. For first passage use high costs and redraw at or below the low threshold, treating costs with the opposite sign. The gap $\gamma$ is fixed and positive. Leave all other random variables unchanged. A single mark's likelihood ratio is
$$
 1-p_H\mathbf1_{\mathcal A}
 +p_H\frac{\mathbb P(\mathcal A)}{\mathbb P(\mathcal B)}
    \mathbf1_{\mathcal B},
$$
where $\mathcal A$ is eligibility and $\mathcal B$ the redraw set. Its second moment is at most $1+C p_H^2$. There are $O_v(H(\varepsilon S^2+g))$ marks in the strip. Because $S^4=H$, the total variation cost of the change to the entire noise is at most
$$
 \tfrac12\left(\exp(C M^2(\varepsilon+g/S^2))-1\right)^{1/2}.
 \tag{CF2}
$$
This uses only the product law of the changed marks, independently of the residual variables. If the observed noise is a function of the marks, take the original stationary fields conditionally on that function. The bound still holds for the resulting modified noise law.

Given the original paths and fields, each path in the designated mass has at least $\sigma H$ distinct eligible marks. Its gain exceeds $\gamma\sigma M S/2$ except with coin probability at most $\exp(-c\sigma M S)$ by the binomial bound. In the repeated-visit case count only one visit per distinct eligible mark. By averaging and Markov's inequality, with probability tending to one at least $\mu/2$ of the original mass receives that gain. For a maximizing path the same conclusion uses the one path alone.

**Step 7, proved. Contradiction.** Sample a central stationary field on the modified noise using the original conditional law given the noise. All pointwise stationary identities still hold by absolute continuity. Pin both central fields at zero at the base origin. By (CF2) the modified field stays within $KS$ of its plane on the required box outside probability at most $0.01$ plus (CF2). Increase $K$ initially if needed. In (CM7) include the bound $g$ on the component discrepancies in the box, which has probability tending to one under the unmodified law.

Every path of the improved mass can be tested against the new central field using its original lower endpoint. The original and new boundary values there differ by at most $2KS+2g$. For the killed walk use the stopped representation (GK2). For time jumps the stopped paths are disjoint cylinders in the backward decomposition, so their total weight is bounded by the new output exponential even though the winning paths may change. For passage use (CM1). Consequently the new central terminal height minus the original one is at least
$$
 \gamma\sigma M S/2 -2KS-2g+\tau\log(\mu/2),
$$
with $\tau=1$ for the killed walk and $\tau=0$ in a maximizing model. Both central terminal heights are within $KS$ of the same plane. First choose $K$ as above, then $M$ with $\gamma\sigma M/2>4K+2$, then $\varepsilon$ small enough to make (CF2) less than $0.05$ for large $H$, and finally $A$ to ensure the side margins. The good events now have positive joint probability by a union bound, a contradiction.
