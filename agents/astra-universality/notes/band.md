# Products on a bounded band

16 December. I use M for [the microscopic paper](../results/microscopic.tex), P for [pairs](../results/pairs.tex) and R for [three scores](../results/boundary.tex). This is work on forward products. The return obstructions are independent of this question.

**Open target.** On the integer lattice take every allowable displacement in a fixed band $[0,d]$ of positive length. Give each row of the transition matrix its scores by the same function of i.i.d. marks within fixed radius of the departing column, with fresh marks at each time. Assume inverse Monge and bounded scores first. Work on an open interval of supporting labels with all contacts interior and $f(v)<s(v)$ at those contacts. Seek first a proof using no association and then reduced moments. The most accessible new application should include models with shared edge noise, for example $\eta(x,y)=A(x)+g(y-x)+B(y)$ with arbitrary joint dependence of bounded $A,B$ at the same column and deterministic concave $g$ on the band.

## Two replacements for association

**Proved implications.** Use the notation of M §§4–8, in a forward product on a bounded band. Suppose the conclusions of M §§3–5 on free means, the hull $I_h$, widths, point losses and displacement charge hold. Include the comparisons of widths under dilation. Allow $0<\xi<1$ fixed in the definition of $S$. Then M Proposition 8.1 holds with no association assumption. Also, M Lemma 22.1 holds if the spatial comparison is tested at all sufficiently small tilts of the free score, as specified below. For this second conclusion assume also the stated record, rapid growth above the cutoff and locality in a tube.

### Growth strictly slower than linear

Use M's proof through (8.2) and the sentence before “Excluding $d=0$”. Here $d$ in that proof is the ratio of the free loss to the running height plus free loss. In this paragraph assume that ratio tends to zero. Then $U_s(0)/H\to0$ in first norm. Start at zero, use the best endpoint in each consecutive piece of duration $s$ and continue from that endpoint. Break ties to the left. The error per piece for a sum is at most $\log(1+ds)$, using $d$ now for the largest step. Each displacement differs from $vs$ for a contact $v$ by $O(W_s)$ in second norm. Indeed (4.8) bounds its tail on the event that the winning score exceeds $-c L S_s$, for displacement at least $L W_s$, with a sufficiently small $c>0$. The complementary probability is $O_p(L^{-p})$ for any fixed $p>2$ by the preferred point loss estimate and $\log(1+ds)=o(H)$. The mean of the negative part of the selected score is $o(H)$.

Use $q$ such pieces and reserve $L=\lceil q^{3/4}\rceil$ more, keeping $q$ fixed as $s\to\infty$. The first $q$ displacements are i.i.d. by stationarity and time independence. Take the target to be the nearest integer to the sum of their means plus the midpoint of the hull of $I_{Ls}$. That hull has length at least $c L W_s$ for all large $s$ by $W_{Ls}/W_s\to L$. Chebyshev's inequality gives probability at most $Cq/L^2$ of missing the hull with the required last displacement. On a hit use the independent last block. The total mean loss with the hit indicator is at most
$$
                         q\,o_s(H)+C L H
$$
by the point loss estimate on the hull. In particular for all large fixed $q$ and then all large $s$ this target is reachable and passes the point test at length $(q+L)s$ with probability $1/2$ and budget $2S_{(q+L)s}$. The point loss estimate there and Cauchy–Schwarz bound the remaining contribution to the mean negative part by $C(q+L)H\sqrt q/L$. Thus
$$
  1=\lim_{s\to\infty} b_{(q+L)s}/((q+L)H)
           \le C (L/q+\sqrt q/L).
$$
This fails as $q\to\infty$. The proof for a positive limiting free loss ratio in M uses independence of successive pieces and upper tails alone for forward products.

### A lower bound on one pair difference with a choice of tilt

Suppose $n\to\infty$, $S_n/n^\xi\to\infty$, and the record inequality $R_i\le C_0R_n$ holds for $i\le n$ with $S_i\ge c S_n$ for each fixed $c>0$ eventually, using $R_i=S_i^2/W_i$. In the following definition $v$ is an original contact and $\theta$ ranges in a fixed sufficiently small interval about zero. Set
$$
 U_{h,\theta}(x)=\bigoplus_y \left(K(x,0;y,h)+\theta a_n(y-x-vh)\right),
 \qquad a_n=S_n/W_n.
$$
For some $c>0$ independent of $n$, there are $h\le n$, $S_h\ge c S_n$, $0\le k\le W_n/c$ and $\theta$ in this interval such that
$$
 \mathbb E|U_{h,\theta}(k)-U_{h,\theta}(0)|\ge c S_n.
$$
Here assume $a_n\le C a_h$ at all smaller large sizes, and $W_h\le C W_n$. The hypotheses on ratios and heights follow from the estimates and record used in M §22 whenever those are available.

**Proof.** Suppose otherwise on a subsequence. At zero tilt the proof of M Lemma 22.1 through “All starts in a window” applies verbatim, with the stated record taking the place of its lower bound at $n^{1/10}$. For $S_h\ge c S_n$ this gives $U_{h,0}(0)/S_n\to0$ in probability. The argument that each limit is a constant applies also for each fixed $\theta$. Indeed the displacement penalty in (4.8) absorbs the tilt since $|\theta|a_n\le c' a_h$ for arbitrarily small fixed $c'>0$. The preferred end provides a lower trial with shift $O(S_h)$, by (5.1) and the width comparison. Hence normalized scores have bounded moments and restriction to a tube of radius $L W_h$ changes them negligibly in probability as $n$ and then $L$ grow. These tube restrictions are independent on two translates at separation $\lceil 3 L W_h\rceil$ with fixed extra distance for the input radius. The pair difference hypothesis implies independence of the limiting score with itself.

Take $j\le n$ attaining $b_j\sim S_n$, then $a$ the first time with $S_a\ge\epsilon S_n$ for a fixed small $\epsilon>0$. As in M, $S_a\sim\epsilon S_n$, $W_a\ge c\epsilon^2 W_n$, $2a<j$, $S_{j-a}\ge c S_n$ with an absolute $c$ at small $\epsilon$. Put $h=j-a$. By subselection on rational tilts the convex functions
$$
 B_n(\theta)=\frac1{S_n}\max_y\{K_h(y)+\theta a_n(y-vh)\}
$$
converge in probability on a dense set to deterministic finite values, including zero at zero. Their difference from the normalized free sums is at most $\log(1+dh)/S_n=o(1)$. The limit extends to a finite convex function $B$ in the interior, and the convergence holds at every fixed interior point. For details, two outer rational values bound a convex function from above between them, and using an intermediate rational value bounds the opposite secants on any smaller compact interval. The resulting equicontinuity there in probability proves the assertion. For the same reason, at every differentiability point of $B$, the moving displacement divided by $W_n$ at any winning end tends to $B'(\theta)$ in probability, by taking bounding secants on both sides and then decreasing their lengths.

Choose such a point so close to zero that $B(\theta)-\theta B'(\theta)>-\epsilon$. This is possible by local boundedness of slopes and countability of the jumps of a monotone derivative. The unshifted score at this random end exceeds $-2\epsilon S_n$ with probability tending to one. With probability tending to one its displacement also belongs to a single deterministic translate of the reflected hull at time $a$, centered up to rounding at $vh+B'(\theta)W_n$, since the hull has length at least $c'\epsilon^2 W_n$. Choose the fixed final target accordingly. Append an independent $a$-step trial from the selected end. The mean negative part on success is at most $C\epsilon S_n$. The target passes the point probability test at time $j$ with budget $2 S_j$ and probability $1/2$ for all small fixed $\epsilon$ and then large $n$. Its expected loss on failure is $o(S_n)$ by the point loss estimate. This contradicts $b_j\sim S_n$.

**Use in M Proposition 22.3.** The added linear score preserves all comparisons at fixed endpoints. For the free experiment on a mesh, in each retained system of units $r,W_r,S_r$, $r\le n$, put $\lambda=\theta a_n/a_r$, $|\lambda|<1/2$. A tilted competitive path has unshifted score at least $-\lambda x-\Lambda(1+l)^{1-\eta/2}-E$ by the trial of velocity zero at duration $l\ge 1$ from (15.5), rounding within one station. For shorter lengths use the preferred displacement and its tail. Thus the tests at $p=\pm1$ in M Lemma 16.1 still bound the whole velocity when $l\ge C(\Lambda^{2/\eta}+E+d_{\rm gap})$. Take $A$ to include the derivative bound on the resulting compact set. The rest of that lemma applies with the original $F$. At shorter whole lengths the same lines first give $|x|\le C(\Lambda^{2/\eta}+E+d_{\rm gap})$, sufficient to bound the unshifted loss for the last comparison of the proof. This changes the treatment of free paths in M Proposition 17.2 and Corollary 17.3. In the latter, a short changed piece costs an additional $|\lambda|$ times its displacement in these units, preserving the estimates. In M §21 the short low score test (17.7) still holds by absorbing the tilt. Thus if the analogues of the other matrix estimates have been obtained, one can use the upper response bound simultaneously for these tilts with the original retained sizes and constants. No derivative modulus is needed at the new label.


## Neighboring prefix scores and the point loss estimate

**Proved for bounded band kernels with bounded entries.** No monotonicity in the i.i.d. marks is needed. Keep labels in a compact set with all contact velocities interior. For this part the gap $f<s$ is unnecessary. The band has displacements $0,\ldots,d$. Each allowed reward has absolute value at most $M_0$. All estimates hold also after reversing time and space. The i.i.d. marks can be taken uniform in $[0,1]$ and the row functions Borel.

### A thin rectangle

Suppose the reward on step zero is random with mean $\mu$. For $h\to\infty$, $j\to\infty$, $j/h\to0$,
$$
            \mathbb E G_h(j)=\mu h+(g+o(1))\sqrt{hj},
            \qquad 0<g<\infty. \tag{1}
$$
The comparison for $0\le j\le h$ has absolute error from $\mu h$ bounded by $C\sqrt{h(j+1)}$. The constant $g$ need not be identified. Compare [Martin (2004), Theorem 2.4](https://arxiv.org/pdf/math/0301055#page=5) for the shape with independent vertex disorder. Here the joint covariance on different columns enters, and (1) concerns the finite mean.

**Proof.** Write $T(h,j)$ for the maximum of the sum of $h$ centered step-zero rewards over all weakly increasing column lists in $[0,j]$ of that length, with no restriction on jumps and no endpoint condition. The absolute difference of $G_h(j)-\mu h$ from $T(h,j)$ is bounded by
$$
          2M_0 j+\log \binom{h+j}{j}.
$$
For the upper bound use departure columns, paying for at most $j$ moves and the number of paths. For the lower bound follow a maximizing list $a_i$ with steps zero or one. At each step $i$ with present position $x$ take a unit step if $x<a_i$ or $j-x=h-i+1$, and otherwise stay. The final position is $j$. Until a forced move the position never overtakes the list, and after a forced move all remaining steps are moves. Every stay therefore matches its column.

Here are bounds for $T$ with constants independent of $h,j$. For fixed $j\ge1$, round each list to be constant on each of $j2^k$ time intervals of nearly equal length, using the first column of a nonempty interval. Use cuts at integer parts of exact subdivision times so the partitions are nested. Stop when the partition is into singleton times and empty intervals. There are at most $\binom{j2^k+j}{j}\le\exp(Cj(k+1))$ possible rounded lists at level $k$. The initial level has expected maximum at most $C\sqrt{hj}$ by bounded differences in the independent time inputs and integration of the union bound. At level $k$ before stopping, the changes by the next refinement occupy at most $j$ intervals, of total length at most $2h\,2^{-k}$. Each fixed change is centered and has subgaussian scale $C\sqrt{h\,2^{-k}}$ by the same inequality. Thus the expected maximum absolute change is at most $C\sqrt{hj(k+1)2^{-k}}$. This proves $0\le\mathbb E T(h,j)\le C\sqrt{hj}$ for all $h,j$, including $j>h$ by the trivial bound and $j=0$ directly. We use [Warnke, Theorem 1](https://arxiv.org/abs/1212.5796) as in M §3.

For fixed $j$ there is a limit $a_j=\lim_{h\to\infty} h^{-1/2}\mathbb E T(h,j)$. Indeed fix the partition first and apply [Durrett, Theorem 3.10.7](https://sites.math.duke.edu/~rtd/PTE/PTE5_011119.pdf#page=208) to the column sums in each interval. These finite vectors are independent for different intervals, and bounded second moments after normalization give convergence of the expectation of their finite maximum of sums. The expected errors just proved are summable uniformly after normalization. In particular $a_j>0$ for some $j$, by comparing the first and last constant lists at a separation greater than the dependence range. The limiting centered normal variables are independent with positive variance. Set $g=\sup_{j\ge1} a_j/\sqrt j$.

For $h,j$ as in (1) take any fixed integer $L\ge1$ and $q=\lfloor j/L\rfloor$ nearly equal successive time intervals. For a lower bound use $T$ with column displacement budget $L$ in each interval, each new left boundary being the preceding right boundary. This gives lower limit at least $a_L/\sqrt L$ for $\mathbb E T(h,j)/\sqrt{hj}$. For an upper bound the same sum with budgets $i_r\ge0$ summing to $j$ and consecutive column intervals is maximized over at most $\binom{j+q}{q}$ lists. Indeed put the internal boundaries at the last visited column of the earlier interval. At a fixed list the sum fluctuates on subgaussian scale $C\sqrt h$ by bounded differences. Maximizing costs at most $C\sqrt{h q\log(eL)}$ in expectation for $j\ge 2L$. For $i_r\le D$ and lengths $h_r$ the means are bounded by $(g\sqrt{i_r}+o(1))\sqrt{h_r}$ uniformly at fixed $D$. For $i_r>D$ their sum is at most $C\sqrt{(h/q+1)j^2/D}$ by Cauchy–Schwarz and the count $j/D$. The resulting upper limit is at most
$$
                g+C\sqrt{L/D}+C\sqrt{\log(eL)/L}.
$$
Send $D$ and then $L$ to infinity. The entropy and step corrections are $o(\sqrt{hj})$ in (1), and at most $C\sqrt{hj}$ throughout $1\le j\le h$. This proves both assertions.

The usual pressure and shape arguments of M §3.1 apply. For completeness its count at the lower endpoint can use $\binom{h+j}{j}$ and a deterministic path has mean within $2M_0 j$ of $\mu h$. Reflect the band for the upper endpoint. The incident layer concentration is immediate since one changed layer costs at most $2M_0$. Concatenation, rational nets and convex duality are unchanged. Thus (1) also gives $f(u)=\mu+g\sqrt u+o(\sqrt u)$ as $u\downarrow0$ by approximating by rational velocities and choosing arbitrarily long multiples. In particular no finite support line touches that axis. With a deterministic axis the near-axis count still gives continuity.


### Consequence for prefixes

Fix $\xi\in(0,1)$ and put $\gamma=\xi/2$, $\nu=\gamma/10$. Work in a polynomial box at size $t$. Require all reachable scores over durations $h\le t$ to differ from their means by at most $t^{\nu/4}\sqrt h$. This has failure at most $C\exp(-c t^{\nu/2})$. For each fixed pair, each prescribed cut and each specified intermediate column the sum of the two scores is at most the score between the endpoints. Call a path good if these deficits for its own cut positions between the fixed pair are all at most $t^\nu$. An optimizer is good. In a logarithmic sum the probability under the normalized path weights of any failure is at most $C t^2 e^{-t^\nu}$ by the product at a cut.

Suppose the lower axis is random. For a good path of length $h\ge t^\gamma$, displacement $j$ and $j/h\ge t^{-5\nu}$, consider a first or last portion of length $h'$ with $1/4\le h'/h\le3/4$. There is $u_0>0$ such that at all sufficiently large $t$ its average velocity is at least
$$
                 \min\{u_0,(3/4)^\nu j/h\}. \tag{2}
$$
Indeed if $j/h\to0$ then $j\to\infty$ and the two fluctuation errors and the permitted deficit are $o(\sqrt{hj})$. Divide the comparison of the three means, after subtracting the linear terms, by $g\sqrt{hj}$. If $h'/h\to a$ and the fraction of displacement in the portion tends to $b$, (1) and the bound for bounded displacement give
$$
                      1\le\sqrt{ab}+\sqrt{(1-a)(1-b)}.
$$
Thus $a=b$. For a positive limit of $j/h$, a limiting portion velocity zero would imply equality in the concavity inequality for $f$ between zero and a positive velocity with mixing weights bounded away from zero. This contradicts the square-root asymptotic of $f$. These two contradictions prove uniformity by subselection. The same argument applies to the other axis in reflected coordinates when random.

For use along nested portions, require the same deficit condition also on every subarc with its own endpoints. The maximum still passes all tests, and the sum rule loses at most $C t^4 e^{-t^\nu}$ in conditional path probability. Condition on the subarc endpoints and use the previous bound. For a path between endpoints with velocity in a fixed compact interior interval, each prefix of length $h\ge t^\gamma$ now has velocity at least $t^{-2\nu}$ at each random axis in the corresponding coordinates. To see this, start at the whole path and shrink to the prefix by reversing successive doublings from $h$, combining the last two if necessary to ensure all ratios are in $[1/4,3/4]$. If $h>3t_{\rm whole}/4$, use a shorter initial portion of length $\lfloor t_{\rm whole}/2\rfloor$ and monotonicity of displacement. There are at most $\log_{4/3} t+1$ reductions and (2) incurs at most the factor $(3/4)^\nu$ per reduction starting with the minimum of $u_0$ and the endpoint margin. All inputs remain above $t^{-3\nu}$.

Take as candidates the deterministic family obeying these prefix velocity inequalities. Compute $L$ at their vertices by the unrestricted centered prefix rule. At two such vertices on the same layer at distance at most any fixed $D$ their $L$ values differ by at most $C_D t^\gamma$ on the concentration event. For duration up to $4t^\gamma$ use the trivial bound. At greater duration consider lowering the endpoint by at most $D$. At a random lower axis, each fully good prefix path to the old endpoint makes more than $D$ units of displacement over its final segment of length $\lceil t^\gamma\rceil$. Indeed apply (2) to successively shorter terminal segments as above starting at velocity at least $t^{-2\nu}$. The final velocity is at least $c t^{-3\nu}$, with all intermediate velocities above the threshold in (2). Reconnect only the last $\lceil t^\gamma\rceil$ steps. In the sum this costs at most $C t^\gamma$ including the logarithm of the number of possible old continuations and the factor two for the mass of good paths.

If that axis is deterministic, change the last positive step by one unit, keeping the subsequent stays. Each such change costs a bounded amount and has at most $t$ preimages, since specifying the changed time recovers the original path. Iterate at most $D$ times on the full sum or a single path. The lowering is possible because the requested endpoint is reachable. Reflect to treat increases using the upper axis. This proves the stated difference bound.

### Applying the bounds of M §§4–5

The one probability to lower tail argument works at all possible endpoints. For a fixed test probability and budget $s\ge S_t$, if $s\ge c_0 t$ use boundedness. Otherwise choose $c_0$ small relative to the uniform pressure gap at the axes. The probability test then puts the velocity in a compact interior by the mean upper bound and concentration. Use the deterministic candidate family above for M Lemma 4.4. The common success event supplies the required path measure by restriction and renormalization, costing at most $\log 2$ in (4.10) for sums. Item 2 uses unrestricted prefixes even though the path family has been narrowed. Along steps $-L$ can increase by only a bounded amount. Use bands separated by $s$. Two different bands of vertices cannot involve the same input mark, since the two departures on the same time layer would be at bounded spatial distance and their $L$ values differ by $O(t^{\xi/2})<s$. Thus the same lists of obstruction segments as in that lemma certify disjoint occurrence of the complements of the path measure test. Apply the arbitrary-event product bound of P §1.1 to these marks. The exceptional probability for the simultaneous prefix estimate is absorbed into $C\exp(-c u^\theta)$ for the endpoint cost threshold $us$ since only $u\le C t$ matters. This proves M Proposition 4.5.

For clarity, the earlier estimates used here do not depend on this proposition. With the inverse Monge inequality in place, M Lemmas 4.1–4.2 use time independence and bounded reaches. For M Proposition 4.3 the high test inside one strip has the following shorter proof. Cut at the earliest time at which some piece in that strip has score over $H/3$. At that time the largest score on all pieces up to that cut is at most $H/3+C$ by the single-layer bound, including $\log(d+1)$ for a sum. Restart on later layers. If a piece has score above $jH$, at least $j$ such successes are required, by composing across the cuts with extra cost $O(\log t)$ per cut. Otherwise the piece splits across at most $j$ pieces of the subdivision, each contributing at most $H/3+C$. These successive successes cost at most $\epsilon^j$ by time independence and M Lemma 4.2. In crossing from strip to strip enlarge each line spacing by $2d$ to account for overshoot, and use disjoint time layers in the tests on completed pieces. For the sum rule the cut list still costs $O(\log t)$ per piece. The remaining arguments for M Propositions 4.3 and 5.1, including the row sum over possible changes of position, are unchanged.

