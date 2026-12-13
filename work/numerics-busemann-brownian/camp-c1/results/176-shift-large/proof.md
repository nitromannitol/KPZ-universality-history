# A large shift error at an intermediate cut

Use the i.i.d. real weights of [117](../117-limits/proof.md), with $\mathbb E|\omega|^r<\infty$, $r>5$, and top mass below $p_c$. The estimates also hold uniformly for all sufficiently high two-sided integer truncations. Use the arriving convention of [96](../96-geometry/proof.md), stationary differences on every cut with mean $d$ in a compact set and $H=H(-m)$ on the cut at age $m$ from a terminal at time zero. Write $\Phi$ for the maximum from an input profile at this cut to the given terminal using the next $m$ layers. It charges arrivals and does not charge the input station. The same layers are used on both sides of
$$
      E_a(m)=\Phi((H_{i+a})_i)-\Phi(H)-ad,\qquad
                        l=|a|\ge1,\quad a\in\mathbb Z.       \tag{LS1}
$$
Only input differences matter. Their stationary law is independent of the next $m$ layers.

**Theorem.** Given any fixed $c>0$, there are $\delta>0$ and $C<\infty$ such that for each integer $N\ge1$ and $u\ge\max(1,cl)$,
$$
     \frac1N\sum_{0\le m<N}\mathbb P\{|E_a(m)|>C u\}
                           \le C u^{-2-\delta}.       \tag{LS2}
$$
No spatial moment hypothesis such as (UM1) is used. The threshold $cl$ is important. Smaller errors are a separate problem.

## 1. Ordinary deviations on squares

On any square of side $C_0 h$ with $1\le h\le C_0 u^{4/3}$, fix a sufficiently small $\epsilon>0$ and clip all weights in absolute value at $u^{1-\epsilon}$, in addition to any original cutoff. With probability of failure at most $C_L u^{-L}$ for each $L<\infty$, these clipped passages differ from the original deterministic shape by at most $u$, simultaneously for all ordered pairs in the square. Constants can depend on $C_0,\epsilon,L$. In particular for an original error above $u$, apart from this exception there is a weight of absolute value above the additional cutoff **in the counted layers between the two endpoints**.

Here are details. Work for large $u$. The shape shift is at most $C h u^{(1-\epsilon)(1-r/2)}=o(u)$ by [115 §1](../115-tail/proof.md). The deterministic bias for the clipped passages is at most $C\sqrt{h\log(2h)}=o(u)$ by [134 §2](../134-ordinary/proof.md), with constants uniform in the cutoff. For fluctuations use the independent copy and fair swaps of that section. With exceptional probability $O_L(u^{-L})$,
$$
 D^2=\max_\pi\sum_{z\in\pi}|\omega_z^{\rm clip}-
                                    \widetilde\omega_z^{\rm clip}|^2
                          \le C(h+u^{2-\epsilon}).
$$
Indeed for the dyadic thresholds $s\ge1$ up to $2u^{1-\epsilon}$ of the absolute differences, (T3) of 115 bounds every maximal path count by $C h s^{-r/2}+u^\epsilon$ outside such an exception. Sum the squared thresholds times these counts using $r>4$. Thus (SQ5) of 134 applied to the two complementary bit choices about a common conditional median bounds the chance of a difference of the two values above $u/4$ by $O_L(u^{-L})$, also after summing over pairs. The swapped copies are independent unconditionally. By (SQ6) of 134 a second independent copy at a fixed pair is within $u/4$ of its mean with probability at least $1/2$. Hence a first-copy error above $u/2$ from its mean has probability $O_L(u^{-L})$. A further polynomial union over pairs is harmless. The last assertion follows because only the counted layers can change the score for that pair.

## 2. Two tests for a loss

It suffices to prove (LS2) for $E_a(m)<-C u$ in both orientations, since $-E_a(m)$ has the law of $E_{-a}(m)$ by spatial stationarity of the input differences. Couple the ordinary winners at all the cuts by following a single stationary recovering path from the terminal, read in the up-right lattice with steps $e_1,e_2$ and weight counted before stepping, as in [173 §1](../173-deletion/proof.md). Translate the terminal to the origin and denote the path by $z_0,z_1,\ldots$. The station at step $m$ corresponds to the site $z_m$, and adding $a$ to this station changes its site by $-a(e_1-e_2)$.

Take
$$
                       h=\lceil u^{4/3}\rceil.
 \tag{LS3}
$$
For sufficiently large $u$ this gives $h\ge C_2 l$ with $C_2$ as large as needed, since $l\le u/c$. Call a length $h$ piece balanced if it has at least $\rho h$ steps of each type, where $\rho>0$ is smaller than half the minimum of both contact fractions throughout the compact and the allowed cutoffs. Take $C_2>2/\rho$.

* On a balanced piece from $m$ to $m+h$, keep the trajectory through the future layers to $z_m$ and test the shifted input there by a path from $z_m-a(e_1-e_2)$ to $z_{m+h}$ with the original value after this latter site is reached. Its best ordinary score between the new endpoints is available by stationary domination.
* When $m\ge h$ and the piece from $m-h$ to $m$ is balanced, keep the actual older height at $z_m$ by using the input station decreased by $a$ in the shifted test. Replace the terminal-side piece from $z_{m-h}$ to $z_m$ by one to $z_m+a(e_1-e_2)$. This uses the original layers of $\Phi$.

In each case both pairs communicate. Their shape values differ by at most $C l$ by interior concavity and uniform boundedness. The centering correction has the same bound. If the original passage and the new one both differ from their shapes by at most $u$, that test gives $E_a(m)\ge-C' u$. In particular when both tests apply, a larger loss requires an error on each of two disjoint sets of layers, $[m,m+h)$ and $[m-h,m)$ in the up-right reading. This remains true for ties, since the unshifted path attains its score on every piece.

## 3. Counting the bad cuts

By [154, (SLP2)](../154-slope-control/proof.md), an unbalanced piece of a recovering path forces an ordinary error (SLP1) on some scale $s=2^j h$, $j\ge0$, from its starting site. Indeed the clipped slope of either extreme range is separated uniformly from $d$ by choosing $\rho$ sufficiently small, using (T4) of 115 and concavity, or by bounding the contacts on a slightly larger compact of labels. The label cutoff in 154 exceeds the endpoints of the original compact by at least one. Take the exponent in 154 small enough that the error probability in any square of fixed multiple of side $s$, simultaneously over pairs as in (T2) of 115, is at most $C s^{2-r+2\eta}$ for arbitrarily small fixed $\eta>0$. As in [173 §2](../173-deletion/proof.md), use a sufficiently large error constant in (SLP1) to cover such a square around an entire $s$-block.

For $s\le N$ apply (DL3) of 173. There are in expectation at most $C(N/s)s^{1-r/2+\eta}$ distinct passing blocks on the path, and each contains at most $2s$ possible starting sites. Count each for at most two choices of $m$. For $s>N$ a bounded number of blocks suffices for these starts and the union bound applies directly. Summing, the expected fraction of cuts with any required piece unbalanced is at most
$$
                              C h^{1-r/2+\eta}.              \tag{LS4}
$$
Both starts, when used, are at indices in $[0,N)$, even if the older piece extends farther than $N$.

For $m<h$ all the needed sites for the first test lie in a square of side $C h$ about the origin. By §1 and the moment assumption, the expected fraction lost from balanced pieces here is at most $C h^2 u^{-r+\eta}$, taking $\epsilon$ sufficiently small. For $h\le m<N$ group the points $z_m$ into $h$-blocks. In the square of side $C h$ around a block, outside the exceptional event of §1, failure of both tests for any one index there forces at least **two distinct** weights of magnitude above $u^{1-\epsilon}$. The pairs of endpoints for each index are inside the square. The event of two such weights or an exception has probability at most $C h^4 u^{-2r+2\eta}$. It uses a bounded enlargement of the block and this estimate holds before selecting any path. Applying (DL3) again and counting at most $2h$ indices per block gives expected lost fraction at most
$$
                             C h^2 u^{-r+\eta}.              \tag{LS5}
$$
The exception in §1 is a failure of the actual clipped passage bound, hence also local. No independence is needed between different possible cut indices in one block.

Write $\lambda=r/2-1-\eta>3/2$. By (LS3), (LS4) is at most $C u^{-4\lambda/3}$ and (LS5) is at most $C u^{8/3-r+\eta}$. Both powers have exponents strictly below $-2$. Adjust constants for bounded $u$. This proves (LS2). $\square$
