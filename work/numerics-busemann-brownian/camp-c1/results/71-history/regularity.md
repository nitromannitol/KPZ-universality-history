# Regular intervals on most observed levels

Keep the setup of [the two experiments](setup.md). Work on one of the bands in (H1). We give estimates that hold simultaneously for all choices of the center vertex in the polynomial region of that setup. They apply to $\mu$ or the summands of $\nu$ after increasing the exponent of the error sufficiently before polynomial unions. When using just the principal band all constants are independent of $\zeta$.

At a deterministic cell $c$ of a level write $T=T_i,W=W_i,A=A_i$ and use local time $s$ as in (H3). Use $X$ from (H3) or this coordinate translated by any deterministic real number for the cell. Write $e$ for score divided by $A$ and $\operatorname{diam}$ for transverse range in $X$. For a path using one altered transition as in (H6), subtract the same plane on total displacement as in [67](../67-kernels/regularity.md), even on the extra possible step of station displacement $-1$. Such a step has score bounded in absolute value by a fixed constant before division. Empty paths have score and diameter zero.

On a deterministic interval within $[-8T,8T]$ use the following requirements $\mathcal K(C)$, for fixed $B\ge1$, $0<\rho_0<1$, $0<\gamma\le1$ and $b_0>0$ chosen below.

* All path portions, with initial position $X_0$, satisfy
$$
 e\le C-b_0\operatorname{diam}+\gamma |X_0| .
 \tag{H11}
$$
* On every subinterval of length at least $\rho_0 T$ each pair of endpoints in $|X|\le B$ has a connection with
$$
 e\ge-C .
 \tag{H12}
$$

Require both for ordinary paths and also, separately, with any one prescribed altered transition, allowing every time and station of this change. The event itself is tested with *ordinary weights*. The weights are unchanged when a transition is altered. The constants will be uniform in the translated origin. A subinterval test involves only the layers after the beginning through the end of the subinterval.

**Proposition 1.** One can fix $b_0\in(0,1]$ depending only on the fixed model and principal record parameters. For each positive allowable fraction, conditional error $\delta_0>0$, and $D>0$, a finite $C$ can be chosen so that except on an event of underlying probability $O(n^{-D})$ the following holds. For each possible center vertex, all but the allowable fraction of levels in the band, at the corresponding cells, have $\mathcal K(C)$ on the full interval $[-8T,8T]$ and also have
$$
 P_c\{\mathcal K(C)\}\ge1-\delta_0
 \tag{H13}
$$
with the actual exterior kept fixed. The constant can be chosen independently of the deterministic box radii. One may require this for a fixed finite number of such choices, and use either part restricted to a deterministic subinterval. The conditional test on a subinterval needs only its own exterior for that interval.

The proof uses a free endpoint for the short pieces near the center. Their scales need not be records.

## 1. Single-interval estimates

First work in the full product array with $T$ a large record. On $[-16T,16T]$, in the indicated moving coordinates, there is a random $Z\ge1$ with stretched exponential tail such that for every subpath of positive length $m$ including ones with at most one altered step,
$$
 e\le Z(m/T)^\theta\log(2+|X_0|)
            -c(T/m)^\theta\operatorname{diam}.
 \tag{H14}
$$
The same holds from the final position. Here and below exponents may be reduced while preserving the conclusions after constant changes. For ordinary paths this is (K1) at $32T$. For the others split into the two ordinary parts before and after the altered step, including empty parts. The step itself has $e\le C/A$ and transverse diameter at most $2/W$, both bounded by constants times $(m/T)^{2\theta}$ after reducing $\theta$, by (E5) of [65](../65-records/scales.md). For the second ordinary part use
$$
 \log(2+|X_{\rm second}|)\le
 \log(2+|X_0|)+C\sqrt{1+d_1}
$$
with $d_1$ the preceding diameter. The square-root term after multiplication by $Z(m/T)^\theta$ can be absorbed by half the first diameter penalty plus $C(Z+Z^2)(m/T)^\theta$, since $m/T\le32$. This proves (H14) by enlarging the prefactor. The end version follows by using the two end bounds in reverse order.

For arbitrary pairs in a fixed bounded window with gap at least a fixed positive fraction of $T$, the maximal $e$ is simultaneously bounded below by a constant of arbitrarily large probability, for all sufficiently large $T$. For ordinary paths use (K2). To include the altered transition into a layer $r$ between the endpoints, take an ordinary optimizer. Its full position range is bounded on the high probability event by (K1),(K2). A stay at that transition is always allowed, irrespective of the altered station. If the ordinary path did not stay, force a stay at its old position at $r-1$ and adjust the remainder from layer $r$, provided that remainder has at least a third of the full duration. Otherwise use a stay ending at the old position at $r$ and adjust the beginning up to $r-1$, of duration at least a third for large $T$. In each case the new long portion has score bounded below by (K2) in the enlarged window, and the old complementary portion has the same bound or better by subtracting the bounded upper scores from the full score. Thus the lower bound holds simultaneously with the same type of high probability, uniformly in the change. This proof only requires the indicated existence statement on the interval, which can be tested without the extending array.

Here is the short-time substitute. For large integers $j$, consider lengths at most $2^{-j}T$ within $[-16T,16T]$. From **any** specified point in $|X|\le B+1$ at either endpoint layer of such a time interval, there is a path to the other layer, with its other endpoint free, having
$$
 e\ge-2^{-\theta_1 j},\qquad \operatorname{diam}\le 2^{-\theta_1 j}
 \tag{H15}
$$
for some $\theta_1>0$, with or without any single altered transition. This holds simultaneously except with probability at most $C_B\exp(-c_B 2^{\theta_2 j})$ for some $\theta_2>0$.

To verify it first take ordinary paths, tracing back a stationary maximizing path from a specified output in $|X|\le B+3$, using any independent extension needed for this estimate. On the compact window $|X|\le B+6$ impose (K7) at the central label and (K1), both at $32T$, with prefactors bounded by $2^{\delta j}$ for small fixed $\delta>0$. Write $\theta>0$ for a common exponent in the positive powers of time and space and in the diameter coefficient, taking $\theta<1$. At a first time along the path when its distance from the start would exceed one, it is still in the compact window. Its score on the segment traversed is an increment of the centered stationary potential. It is bounded below by $-C_B 2^{\delta j}$ there by (K7). But (K1) from the fixed end bounds it above by $C_B 2^{(\delta-\theta)j}-c 2^{\theta j}$, a contradiction for large $j$. Thus the path remains in the compact window. For its full diameter the same comparison gives
$$
 \operatorname{diam}\le C_B 2^{-(\theta-\delta)j}.
$$
Using (K7) again gives a lower bound on $e$ by $-C_B 2^{(\delta-\theta(\theta-\delta))j}$. Choose $\delta$ with $\delta<\theta(\theta-\delta)$. This proves the assertion for ordinary paths, with room to reduce the exponent. For a fixed input, trace the corresponding path in the array with both space and time reversed. The endpoint exchange of the counted uniform costs at most $1/A$. This tends to zero at a power rate in $T$, hence in $2^j$ for positive integer lengths under consideration. Use a union bound over the two orientations only, since the estimates were simultaneous.

For a prescribed modification, proceed from the fixed end as far as its step, make a stay, then again use an ordinary path with a free far endpoint. The new starting point is in the enlarged window, and the sum of the two costs and the extra step still has the stated bound by decreasing $\theta_1$. The two diameters and step size are handled in the same way. This proves (H15). In particular this is an existence event on the layers of the given short interval alone. Auxiliary stationary fields are not conditioned on in using it.


## 2. Tests on disjoint annuli

Fix a deterministic possible center vertex and let $u$ be its time. At each level in the band use its cell and coordinates. Partition around $u$ into the interval $[u-1,u+1]$ and the intervals $[u+2^m,u+2^{m+1}]$ with their reflections for $m\ge0$. Group the central interval with $m=0$. Count layers with the usual left endpoint omitted. Within $[-8T,8T]$ in local time the needed indices satisfy $0\le m\le r_i+4$, since $|u-t_c|\le T/16$. Intersect each interval with that local range, discarding empty pieces. Each $m$ occurs at most three times. All tests for different $m$ on this deterministic sequence use disjoint counted layers, including when testing conditional failure probabilities by integration over the fresh part. This last assertion uses the deterministic cell at each level before the union over vertices.

Choose a large fixed integer $J_0$ and write $j=r_i-m$, $q_j=\max(J_0,j-2)$. On each such interval use the following requirements on **every** subinterval of it, in each case allowing one altered transition.

* For $j>J_0+2$, every path piece has
$$
 e\le C\,2^{-\theta' j}\log(2+|X_0|)
                 -c_0\operatorname{diam}
 \tag{H16}
$$
with fixed $C,c_0,\theta'>0$. This follows with failure probability $C\exp(-c 2^{\theta' j})$ after decreasing $\theta'$ from (H14) since the length is at most $2^{1-j}T$. For $j\le J_0+2$ use $Z_0\log(2+|X_0|)-c_0\operatorname{diam}$ on the right, choosing $c_0>0$ uniformly by $m_{\rm length}\le16T$ and (H14). For fixed $J_0$ these failures have arbitrarily small probabilities for $Z_0$ sufficiently large.
* For pieces of length at most $2^{-q_j}T$ impose (H15) with $q_j$ as the short-time index. For $j>J_0+2$ this includes every piece. For $j\le J_0+2$ also impose (H12) with threshold $2^{-J_0}T$ on the length, window $B+1$, and constant $Z_0$. The failures of this last test can be made arbitrarily unlikely by the long-pair argument with $J_0$ fixed, taking $Z_0$ large and then $n$ sufficiently large.

Here and below the tests for a subinterval use its own data. In particular we impose the score inequalities themselves, and the existence of paths for the specified endpoints. The probability bounds from the full interval control all tests in a single annulus by restriction.

If all these tests hold at a level, (H11) follows by splitting at the boundaries, summing the logarithmic coefficients to a finite constant $C_1=C_1(J_0,Z_0)$ and noting
$$
 \log(2+|X_0'|)\le\log(2+|X_0|)+\log(2+\textstyle\sum d_l)
$$
for any new start, with $d_l$ the successive diameters. Absorb $C_1$ times the second logarithm by a constant plus $(c_0/2)\sum d_l$ and the first by a constant plus $\gamma|X_0|$. Thus $b_0$ may be fixed as $\min(c_0/2,1)$.

For (H12) split the proposed interval in the same way. At least one piece has length at least $2^{-J_0}T$ when $J_0$ is large depending on $\rho_0$. Indeed the total length of all the pieces with $j>J_0+2$ is $O(2^{-J_0}T)$, and the other pieces number $O(1+J_0)$. If all were short their sum would be less than $\rho_0 T$. Reserve one long piece for the joining step. Work inwards from both ends to this piece. On each other long piece keep the moving coordinate of the current end by rounding to the nearest station at the next cut and use the long-pair bound. On each short piece use the free endpoint path. The total drift in either direction is at most
$$
 C(1+J_0)/W+C(1+J_0)2^{-\theta_1 J_0}
                +C\sum_{j>J_0+2}2^{-\theta_1(j-2)}<1/2
$$
for large $J_0$ and then large $n$. Thus the endpoints remain in $|X|\le B+1$ for all tests, including the reserved step at which arbitrary endpoints can be joined. The sum of the short losses is bounded by the same geometric bound without the rounding term, and the long losses total at most $C(1+J_0)Z_0$. Each piece observes the given single transition if present, so concatenation proves (H12).

## 3. Counting failures

For a pair $(i,m)$ let the test mean all the requirements of Section 2 on the at most three intervals of index $m$. Require it on the actual array. Require also that its failure probability with independent resampling inside $\mathcal B_c$ be at most
$$
 c_1\delta_0/(1+|r_i-m|)^2
$$
with $c_1>0$ fixed small enough to sum to at most $\delta_0$. At a deterministic cell the resampled array has the original product law when the exterior is integrated over, so Markov's inequality bounds the combined failure probability by the original one times $1+C(1+|j|)^2/\delta_0$. This gives (H13) by a conditional union bound whenever all pairs at the level pass. In particular no independence of the resamplings across different tests is needed here.

At index $m$ let $B_m$ be zero if no corresponding pair fails and otherwise be $1+\max |r_i-m|$ over failed pairs. At most $2B_m$ levels are lost due to this index. At each fixed $a_1>0$ we can make
$$
 \sup_m \mathbb E \exp(a_1 B_m)
$$
arbitrarily close to one, uniformly for each deterministic choice of the center vertex, by first increasing $J_0$ and then $Z_0$ and taking $n$ sufficiently large. Indeed there are at most two choices at each distance. For $j>J_0+2$ use the failure bounds $C(1+j)^2\exp(-c2^{\theta' j})$ from (H14)–(H16). Among the $O(1+J_0)$ nearer choices the short-time test has a bound $C(1+J_0)^2\exp(-c2^{\theta_2 J_0})$. Its sum even with the exponential moment weights can be made arbitrarily small. The remaining finitely many failure probabilities at those distances then tend to zero with $Z_0$ in the stated order of choices.

The variables $B_m$ for this deterministic vertex are independent. The number of $m$ is $O(N)$ and the number of levels in the band is at least $cN$ with $c$ allowed to depend on the band. Apply exponential Markov to $2\sum B_m$ at a sufficiently large fixed parameter and make the preceding moment bound sufficiently close to one. This bounds the probability of losing more than the stated fraction by an arbitrary inverse power of $n$, enough even after a union over all possible vertices in the polynomial region. This proves Proposition 1.

## 4. Events separated from the center in time

We record a simpler version for deterministic events on time strips. At each level and deterministic cell suppose an event uses only weights on a time interval or union of intervals at distance between $c_2 T_i$ and $C_2 T_i$ from **every** possible center time in that cell, where $0<c_2<C_2$ are fixed. The test may use the exterior only, and is fixed at that cell. For every prescribed positive fraction and $D>0$ there is a sufficiently small $p>0$ such that if each test has product failure probability at most $p$, then simultaneously for every center vertex as above, all but that fraction of its levels pass except with probability $O(n^{-D})$. This holds also for a fixed collection tested together on those time strips by bounding its total probability of failure.

Indeed for any deterministic center, indices $r_i$ in each residue class modulo a sufficiently large fixed integer use disjoint time strips, by the lower and upper distances. If there are too many failures some class has at least a fixed positive multiple of $N$ of them. A union bound over subsets of that many indices costs at most $2^{N+1}$, and their joint probability is at most the corresponding power of $p$. Decrease $p$ to meet the desired error exponent after the polynomial union over centers. All conclusions of this section use constants independent of the individual choices of the cells.

