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

**Use in M Proposition 22.3.** The added linear score preserves all comparisons at fixed endpoints. For the free experiment on a mesh, in each retained system of units $r,W_r,S_r$, $r\le n$, put $\lambda=\theta a_n/a_r$, $|\lambda|<1/2$. A tilted competitive path has unshifted score at least $-\lambda x-\Lambda(1+l)^{1-\eta/2}-E$ by the trial of velocity zero at duration $l\ge 1$ from (15.7), rounding within one station. For shorter lengths use the preferred displacement and its tail. Thus the tests at $p=\pm1$ in M Lemma 16.1 still bound the whole velocity when $l\ge C(\Lambda^{2/\eta}+E+d_{\rm gap})$. Take $A$ to include the derivative bound on the resulting compact set. The rest of that lemma applies with the original $F$. At shorter whole lengths the same lines first give $|x|\le C(\Lambda^{2/\eta}+E+d_{\rm gap})$, sufficient to bound the unshifted loss for the last comparison of the proof. This changes the treatment of free paths in M Proposition 17.2 and Corollary 17.3. In the latter, a short changed piece costs an additional $|\lambda|$ times its displacement in these units, preserving the estimates. In M §21 the short low score test (17.7) still holds by absorbing the tilt. Thus if the analogues of the other matrix estimates have been obtained, one can use the upper response bound simultaneously for these tilts with the original retained sizes and constants. No derivative modulus is needed at the new label.

