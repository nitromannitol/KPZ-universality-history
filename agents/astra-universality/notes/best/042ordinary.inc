
\subsection{The first count and a strengthening for two paths}

\begin{proof}[Proof of Proposition~\ref{bpair}]
The uniform cell bound is proved. It also applies to
threshold $-C_0 h_N$ for any fixed $C_0$ by taking
a bounded number of coarser levels, or by increasing
the initial allowance by a fixed factor if these
levels go past index zero. Indeed in this case
$h_0/h_N$ is bounded, so there are only boundedly
many levels, and the initial failure estimate is
summable over allowances against their spatial
multiplicity. For general $u$ take the last $N$
with $h_N\ge\max(u,h_*)$. There are $O(u^3)$ rows
and $O(u^5)$ positions per final cell with constants
depending on $h_*$. When there is no such scale use
the two cones, with $T\le C(1+u)^3$.

For later use we give also the exponential estimate
of M, Proposition~53.1 for the absence of comparisons
on the last $l$ levels. We use this estimate only
for disjoint prefixes. In M, Lemma~53.5 the local
test for disjoint pairs on the time interval from
about $t_i/3$ to about $t_j/3$ before the meeting
has probability at most any prescribed $p>0$ for
$j-i$ sufficiently large and fixed, then $h_j$
large. Here are the checks. The reduction to the
extreme endpoints of windows of radii $D_4 w_i,D_4 w_j$
holds by the ordered minors formula in N,
Section~6.3. Confinement of the extreme chords
uses Lemma~\ref{bbasic}, Q, (3.2), and M, (51.5),
also under \eqref{bfloor}. Indeed at any length
$d\le C T$ the latter upper estimate persists with
the same original units. Apply Q, proof of (6.5)
and the following grid argument at $d,2d$ with
the floor at least $(2d)^{1/3.02}$, replacing it
by $d$ for comparison if larger. This gives M,
(4.6) in the same original width. Impose the upper
ceiling and restore the gains as in
Lemma~\ref{bbasic}. The same estimates apply with
a fixed larger tube restriction to both disjoint
and unrestricted paths in the local test.

For those extreme chords use the descent with minimum
allowance $M_0$ large and count even one large
representative as failure. Include the conditional
test for a region centered $t_k/2$ before the
meeting at step $k$. The probability of any
failure at a fixed step, summed over all possible
allowances, is $o_{M_0}(1)$ by Lemma~\ref{bgroup}
and the single-value union bound. Therefore on all
but a small event at least half the steps are
successful at $M_0$, by Markov and the allowance
rule. The $D_4 w_j$ terminal displacement is
absorbed in the fit calculation for $M_0$ large.
The proof of M, Lemma~53.5 now applies with the
drop obtained above. We use the two cut anchors
in its disjointness test at each such interior step
at time distances $.2t_k$ on the two sides of
this new center. The loss tolerance $D_5 h_j$
is absorbed by $M_0^2 h_k$. The expected count
of the resulting exterior events, with radius
averages, is bounded independently of $j-i$ since
the drop intervals are disjoint in increasing time
order with decreasing thresholds. This proves the
local test estimate after choosing $M_0$ and then
$j-i$. This argument uses precisely the same
cut and charge conventions as the full descent.

On $s$ recorded intervals containing $n$ indices
in all fix the $q$ specified representatives.
Within each interval at most one of them can be
large at any of its tests. Indeed another one used
earlier would have been large at its first record
if still present. A later one would be large at
its last record if already large within the interval.
At a failure we therefore have a link failure,
a moderate sum failure, or a further large support
disjoint from all the specified ones. The conditional
argument of M, Lemma~53.6 and N, Section~6.3 bounds
the probability of more than a sufficiently small
fixed fraction of these $n$ indices being failures
by $C^q e^{-c n}$. For the link and remaining
large charges use exactly the five classes of time
groups there, with the final charge treated separately.
The large-value count even with the smaller thresholds
has bound $C_R M^{-6}R^{-2(j-i)}$ at group $j$
by $u_i\ge2+\eta_0$ and the volume estimate.
For the additional moderate failures sum
\eqref{bmod} over subsets of indices of the indicated
size and over their mesh allowances, choosing $C_*$
large enough. This reasoning bounds intersections
with the selection and uses no independence given
that selection.

Consequently the block argument giving M, (53.8)
works. In detail, except for the preceding error,
at most $n/100+2s$ indices fail or have allowance
above $M$, by the rule for decreasing allowances.
Between two allowance-$M$ indices on an interval
the fitted pair must pass the local disjointness
test above. Replace its disjoint part between these
cuts by ordinary choices in the local tube. As in
M, Lemma~53.6 keep the fit only at the last record
and the specified meeting or extra step. The last
fit is later in time than the two cuts and is
unaffected. The aggregate after replacement has
normalized score at most $C R^{3.35} M^2$ times
the height at the last record by the successful
step estimate there, with disjointness dropped.
For sums, after splitting by the four cut stations,
each new pair is counted with its own four stations.
Thus a failure of the test with sufficiently large
fixed $D_5$ would contradict the retained lower
bound $-2h_N$. Take blocks of fixed index length
$m_0$ as in that lemma at $p=.01$. Some common
residue class gives at least $.9n/m_0-6s$ tests.
Drop the at most $2q$ blocks meeting prescribed
sites and a fixed initial number so that all
tests are interior if required. The others use
disjoint payment layers. Summing over subsets and
classes gives a bound $C^{q+s}e^{-c n}$.
Use a geometric mean with the gap failure estimates
before integrating the prescribed data. With this
factor one can sum the lengths directly as in M,
(54.10), giving $C e^{-c l}$ for the expected
number of final cells admitting a subfamily
without comparisons on the last $l$ steps.

For uniform integrability use M, Proposition~60.1,
first keeping only comparisons on a fixed number
of last levels. At an ordinary comparison the
number of sites in $E$ and number of positions
counted for it are now bounded in terms of the
fixed parameters. Delete comparisons with any
original individual reward there outside $[-B,B]$.
To see that the expected cost tends to zero as
$B\to\infty$, sum the product of the necessary exterior probability
and this interior probability, using the radius
weights. Likewise require bounded new payments in
the force event, at cost less than half its positive
conditional probability. Now every score can change
only by a fixed bounded amount, so the inequality
of counts in M, (60.2) follows by keeping the same
paths in the larger threshold count. The forced
events have bounded overlap and that larger count
has bounded expectation. This gives uniform
integrability by the argument there. Boundary
positions at these levels are in a fixed bounded
window at an end and the omitted comparison levels
cost a vanishing expected count. This proves all
assertions.
\end{proof}

