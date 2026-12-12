# Diffusivity log

## 2026-12-11 21:47 UTC

Read BRIEF, LESSONS, checkpoint, the author check of 01 to 04, parent attempt log, project instructions, Dec 7 addendum, README, RESULTS, RULED-OUT, PROGRESS, R37 and R38 reports and handoffs, T1 partial report and R34 controls. Scope is uniform $[0,1]$ at the selected $t_*$, with author-level unit moment estimates from 01. The covariance bound (AD1) is open. Prior controls include spectrally oscillatory stationary processes, fractional Gaussian noise, zero-time gradients, unit sensitivity at fixed slab height and failure of column localization even for exponentials. No numerical test or prediction yet. No simulation will be run without first recording a prediction.

Antidiagonal slopes have a split covariance identity (AD2), proved in REPORT. It cancels same-sign covariances, so on its own cannot recover even the variance of a slope sum. Investigate whether stationarity of the full interval law, fresh uniform noise and the divergence form give scale-dependent bounds on the symmetric part.

## 2026-12-11 22:02 UTC

The scalar antidiagonal split identity has a three-direction version. For neighboring ordered slope changes the same-site term vanishes, and the neighboring transport product is exactly the product of the mean changes and the difference of their mean speeds. Under middle-profile coalescence, all initially reversed pairs of nearby mass portions must eventually meet. This gives Proposition 2 in REPORT, a curvature obstruction contingent on small variances at all three labels. Mixing follows directly from the common i.i.d. field. No one-label inference follows from (AD8) alone, since monotonicity only bounds the mean block change by its mean scale $kd$.

A stronger fixed-direction consequence is Proposition 1. If the row variance is at most linear then $b_t(h)$ in REPORT is at most $C\sqrt h \log^{5/2}(2/h)$. The bound is necessary for either the all-length or equal-length target. A violation of (AD3) implies a negative answer along a variance subsequence. There is no proof of violation. The first gap for that route is the actual size of $b_{t_*}$. Step 1 of Proposition 1 gives $Y\leq C\sqrt{TD}$ under quadratic exposure and $D\leq T$ by testing the sign of one tilted supremum against the other. This simplifies the Harris step in 03 and 04. No proof of (AD1) yet.

Partial route from conditional gradient estimates. For two independent evolutions from the same stationary antidiagonal profile, let $X_i,X_i'$ be the positions of a tagged infinitesimal discrepancy initially at $i$ under the two evolutions. If $G_j$ is the conditional chance that tag $j$ lies in $[0,n)$ at the terminal time, then
$$
\sum_j\mathbb E(G_j-G_{j-1})^2
=2\mathbb E\left[\min(n,|X_i-X'_{i-1}|)-\min(n,|X_i-X'_i|)\right] .
$$
This follows by translating the start, counting the $n-|X_i-X'_{i-1}|$ translates where both tags lie in the block when their separation is below $n$, and expanding the square. A stationary weighted loss comparison would need control of the law seen by a tag. The number of arrivals to a site after one step equals zero exactly at a repeated maximum of the previous heights, apart from ties. Thus the weight is not bounded below by a positive constant. The fixed-time energy estimate in the main log N2 is not yet summable. No estimate is inferred from it.

## 2026-12-11 22:06 UTC

Recorded the exact consequences and a bounded counterexample for equal-length adjacent covariance in equal.md. R37 and R38 reports and the supplied R29 checks showed no corresponding equal-length obstruction. The full R29 report is absent. No novelty asserted. If the equal-length estimate gives $\delta>1/3$, (P2) and the continuity of the dyadic limit yield an all-length linear lower bound, without convergence of the diffusivity. For convergence it suffices in addition to bound one side of the defect at ratio $1:2$ by $o(n)$. This does not prove either estimate for the uniform model.

## 2026-12-11 22:17 UTC

Moved to a coordinate y which labels all the mass in a fixed band $(a_0,a_2]$. At each layer let $L_i=h^0_i-h^2_i$, so $W_i=L_{i+1}-L_i=U_i+V_i$. Let $F(L_i)=h^0_i-h^1_i$ and on $L_i\le y\le L_{i+1}$ put $F(y)=F(L_i)+\min(y-L_i,U_i)$. Slopes are 1 for the low label followed by 0 for the high label. The boundaries move to $L_i'=L_i+W_i^L$. Since $U_i^L=\min(W_i^L,U_i)$, $F'(L_i')=F(L_i')$, where the prime denotes an update. Hence on a new cell $[b,c]=[L_i',L_{i+1}']$,
$$
F'(y)=\min(F(b)+y-b,F(c)) .
$$
The total increase on this cell is $V_i^R U_{i+1}^L$, by swapping the adjacent inverted blocks. Its expectation is (AD7). Subtracting $p y$ with $p=d_1/(d_1+d_2)$ turns this into a shortest-path rule with costs $(1-p)(y-b)$ and $p(c-y)$. The first gap is a lower bound on the cost per unit time. A generic stationary location in the mass coordinate has probability at most $2\epsilon/(d_1+d_2)$ of being within $\epsilon$ of a cell boundary, by integration over $[L_0,L_1]$ and normalization by $\mathbb E W_0$. A minimizing path may preferentially use rare boundaries. A zero-cost channel corresponds to site paths which can share an outer cocycle value difference throughout. This prevents an inference from that one-time probability.

Other routes considered. The thin-tube attachments of arXiv:2611.33433v1, Proposition 4.4, require first-order contact on one side of an angle. A polynomial bound in the cusp height seems to require quantitative control on a wider angular scale. Supposing an angular width $h$ and a cusp height $d$, a longitudinal stage of length $s^3$ requires $hd s^3$ small against $ds$, hence $s\ll h^{-1/2}$. Connecting a transverse displacement of order $s$ at angle $r$ with only a $\sqrt{s/r}$ error requires $s\gg d^{-2}/r$, hence $r\gg h^{1/2}/d^2$. Monotonicity alone does not give an approximate plateau out to that angle, as illustrated by the bare modulus $\exp(-\sqrt{\log(1/h)})$. These are limitations of this estimate only.

For the proposal of two copies driven by independent noises on the initial layer and then common noises, the current computation gives $A_l-A_{l+1}$ as a time difference. Even with spatially independent copies initially, summing across $l\ge0$ introduces the final total of mixed covariances on the half-line. There is also a reverse meeting term $U_0^R V_0^L$ when the two middle profiles are different. Neither has a useful estimate yet.

## 2026-12-11 22:25 UTC · prediction D1 before simulation

Consider two independent continuations of a common stationary antidiagonal field. Let $A(r,L;n)$ be the expected clipped separation $\min(n,|X^r-X^{\prime r}|)$ of one antidiagonal mark under the two continuations. The mark starts $L$ steps before the split, undergoes $L$ common moves, then $r$ moves in each of the two independent continuations. For a fixed integer $M$ the differences $A(r+1,M-r-1;n)-A(r,M-r;n)$ are nonnegative in the plane. Indeed if $G_i$ is the conditional probability that mark $i$ ends inside $[0,n)$ after $r$ steps given the split profile, then the difference is $\sum_i\mathbb E[C_i^{M-r}\operatorname{Var}(G_i\mid\text{preceding profile and history})]$, by assigning each mark to its position at the split and counting translations of the block. The arrival count $C_i^{M-r}$ is known before the last common fresh noise is drawn. Thus the sum over $0\le r<M$ is at most $n$. For the same split, let $Z(r;n)$ be the covariance of the two antidiagonal slope sums after $r$ steps. The positive differences $Z(r;n)-Z(r+1;n)$ telescope to the variance as $r\to\infty$ by future measurability. A scale-independent inequality of $Z(r;n)-Z(2r;n)$ by a constant times $A(2r,M-2r;n)-A(r,M-r;n)$ would give a linear upper bound. The desired two-sided estimate would need cancellation in normalized differences across n or another additional input. No such comparison proved.

Numerical prediction. In a ring of size 8192 with exponential or uniform weights, start at zero mean slopes. Compare the dyadic increments for $r\le128$ and $M-2r\in\{0,r,4r,16r\}$ and several clips $n$. Include the exponential law as a control since it has a product stationary profile with antidiagonal variance eight per edge at symmetry. I expect the ratio of the Z loss to the A gain for large clips to stay of constant order for all these horizons, with some dependence on $(M-2r)/r$. A ratio growing as a power for large M would instead make this comparison questionable. I expect no exact proportionality to the variance even in the exponential control. Test with independent seeds and short common-history windows. Caution that large $L$ may have too few independent ancestors, clips much smaller than the typical mark displacement may have poor signal, and uniform weights require an approximate burn-in. The sampled symmetric direction is a diagnostic, with no asserted identification with $t_*$.

## 2026-12-11 22:33 UTC · D1 results and a qualitative limit

The plane identity and limit are in [marks.md](marks.md). The argument uses a fixed mark in a second continuation to translate the first slab. This avoids a false independence between the first cut and the first slab. It replaces a proposed off-path change of measure whose Jacobian would have depended on the random maximizing path. After translation the first slab is i.i.d., and endpoint convergence in probability plus the simultaneous convergence of finite geodesics of arXiv:1510.00860v3, Theorem 2.2(ii), suffices. There is no rate here.

Numerical D1. Compile and run in this directory with
```
gcc -Wall -std=c11 -O3 -march=native marks.c -o marks -lm
mkdir -p d1
for i in 0 1 2 3 4 5 6 7; do
    for law in 0 1; do
        ./marks "$law" 16 "261212${i}${law}" > "d1/run-${law}-${i}.csv"
    done
done
python3 read_marks.py > d1.out
```
The eight seeds per law each use 16 pairs of continuations. Uniform uses a burn of 32768 steps from zero slope, then continues one of the replicas to the next sample. The exponential control begins each replicate with independent differences of exponentials of mean two. Both evolve for 2176 common steps before each split. At $n=64$, $r=128$, $M=2r$ the exponential control gave a ratio of the dyadic Z loss to the A gain $8.33\pm0.28$, at $M=18r$ it gave $12.82\pm0.65$. At $n=8$, $r=128$, $M=2r$ it gave $4.17\pm0.16$. For the uniform weights the corresponding values were $0.2423\pm0.0049$, $0.381\pm0.014$ and $0.1258\pm0.0080$. For $n=64$, $M=18r$, the ratios at $r=4,16,128$ were $(13.73,14.20,12.82)$ in the exponential control and $(0.448,0.399,0.381)$ with uniform weights. These are empirical standard errors across eight seeds using linearization of the ratio. They are compatible with bounded ratios at the tested scales and show appreciable dependence on the parameters, including in the control. These tests concern antidiagonal slopes with nearly zero mean in finite rings. No extrapolation to $t_*$ or to the plane is asserted. The missing step is a comparison for the horizontal quantities in (D1), (D3), or a separate quantitative proof.

## 2026-12-11 22:47 UTC · horizontal derivative

The [queue identities](queue.md) give an exact derivative loss (D5), a local estimate (D6) and a deterministic modification switching one busy to a weak idle. After the service derivative $G_i-H_{i-1}$ is squared the loss has an extra mixed term with no sign. The deterministic modification acts on the layer between two fixed height profiles. Its first gap is quantitative volume control. Under uniform services the law on the allowed heights has constant density, but clipping to a barrier can collapse dimension. Holding the output fixed, strong idles cannot all be modified to make (D6) useful. Neither a sum of the error terms over rows nor a bound of the predictor losses in (D3) follows yet.

Other attempts. With a common uniform phase at each antidiagonal update, increasing all heights on a half-line by 1 gives a new half-line increase of 1. Its cut at $i$ stays if $D_i\ge0$ or $-1<D_i<0$ and $w_i<1+D_i$, moving left otherwise. This follows by rounding up to the next common phase above the larger of the two parents. The single-step randomness is useful only on $-1<D_i<0$, and passing to the finite difference does not remove the arrival count in (D1). A real level variable gives the norm $\int|\sum_i f_i\mathbf1_{\{h_i\ge y\}}|^2dy$ for centered coefficients with sum zero. Its value for the two ends of a horizontal block is its height difference. A fresh height above its two parents creates an orthogonal interval only if every other active height is below the higher parent. The mixed term from other higher heights is precisely a problem in (D5) at a horizontal cut. No estimate was obtained from this reformulation.

## 2026-12-11 22:57 UTC · D2 prediction before simulation

For a fixed antidiagonal target, let $N_t$ be the number of sites $t$ layers earlier whose paths visit it. At $N_t=1$ the preimage of the target is a singleton $i$ whose immediate neighbors both have other targets. The probability of $N_t=1,N_{t+1}=0$ is the drop in survival. The directed result of [Krishnan, Rassoul-Agha and Seppäläinen, Theorem 1.1](https://arxiv.org/pdf/2610.27433) concerns the two predecessor paths and the center. Their arbitrary spacing triple result involves extra edge directions and is not used. A local calculation controls the singleton making a turn by its death probability. If one could also bound the probability of $N_t=1,N_{t+1}=2$ by a fixed multiple of the probability of $N_t=1,N_{t+1}=0$, then visits to singleton size would consist of straight segments whose starts have finite expected count. The run estimate of 01 would then give a bound of order $t^{-1}$ up to logarithms for the probability that three consecutive starts have distinct positions after t steps. A deterministic conditional comparison fails since one neighbor can be much lower than the center even after the fresh weights.

D2 will compare probabilities of transitions from a singleton in antidiagonal simulations with exponential weights at the symmetric direction and with uniform weights at mean slopes 0, 0.5 and 1.25. I predict that the birth and death probabilities at a singleton are comparable over tested times, with their ratio near one or slightly below in the symmetric exponential control. I expect the ratio to be larger at slope 1.25, and I do not assume a ratio at most one. A ratio increasing systematically with t in the exponential control would push against the proposed comparison. No numerical extrapolation to $t_*$ or the infinite plane is intended.

## 2026-12-11 23:02 UTC · D2 results

[Triples, (T1) and (T2)](triples.md) give a local turn comparison and an estimate still requiring the birth count. The paper on first-pair coalescence provides context for the distinction between predecessor triples and antidiagonal triples. This side route has not given a direct estimate of adjacent covariance.

Numerical D2. Compile and run in this directory with
```
gcc -std=c11 -O3 -march=native -Wall triples.c -o triples -lm
mkdir -p d2
for i in 0 1 2 3 4 5 6 7; do
    for law in 0 1 2 3; do
        ./triples "$law" 64 "2612123$i$law" > "d2/run-$law-$i.csv"
    done
done
python3 read_triples.py > d2.out
```
The ring has 8192 sites, using eight seeds of 64 windows of 512 steps, and a burn of 32768 steps for the uniform law from the stated constant slope. The exponential control starts afresh at each window with an independent product profile. The bin labeled $t$ pools times $[t,2t)$ except for 512 which stands alone. At $t=128$ the ratios of birth to death count, with empirical standard errors by linearization across seeds, were $0.0596\pm0.0015$ in the exponential control and $0.1044\pm0.0015$, $0.1296\pm0.0011$, $0.1750\pm0.0008$ under the three uniform slopes. The exponential ratio was much smaller than the predicted near-one value. The uniform ratio increased with the slope and stayed below one at the tested scales. Yet at slope 1.25 the fraction of singletons with a gap over one to a lower neighbor before fresh noise was about 0.687 at $t=128$, illustrating how a pointwise comparison would fail. These are finite simulations with uncontrolled convergence, and no identification of a tested slope with $t_*$.
