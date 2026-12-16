
\section{Where two paths can first meet}

Assume \eqref{fq} for the rest of the paper.
Take M's dual families from Section~53 with two
distinct ordered starts and a common terminal at
duration $T$. The starts and terminal are within
$D w(T)$ of the same moving line, $D$ fixed. One
family first meets at a specified station and time.
The other has disjoint prefixes through that time
at two adjacent stations, then makes a single free
move before departure, both continuing from one of
these stations. This includes a move on the initial
or terminal row when feasible. Subtract the two
unrestricted individual values with their original
ends, using the same affine centering on the two
sides of the comparison. We call the result the
normalized score. In a sum, aggregate the normalized
scores over the family by $\oplus$.

\begin{proposition}\label{fcount}
\proved M, Proposition~53.1 and Corollary~53.4, hold
for these families. In particular, for $b\ge1$,
the expected number of rows admitting a family
of normalized score at least $-b$ is at most $C b^3$.
The expected number of individual positions is
at most $C b^6$. For fixed $b$ the counts are
uniformly integrable.
\end{proposition}
\begin{proof}
We verify all changes to the descent of M,
Sections~52--54. Keep its units
\[
 w_i=w(T)R^{-2i}=w(t_i),\qquad h_i=S_{t_i},
              \qquad 0\le i\le N,\qquad h_N\ge h_* .
\]
In particular the exponents $\log_R(t_i/t_{i+1})$
are in $[2+\eta_0,3.35]$ by
Proposition~\ref{fscale}. Use $U$ at a site to
declare it large according to M, (52.12), with
the group and allowance of that test. We specify
the convention at a cut. Every ordinary path piece
pays on its own half-open time interval. A lower
test with one forbidden site may end at it, since
then there is no charge there. We never need to
start a lower test at such a site if it would be
charged.

\step{Short intervals}
Use M, Lemma~52.1, clipping each of the two rewards
to the indicated range. In an upper test at a
removed site replace both by zero. The proof uses
the free mean comparison with the floor, given by
Lemma~\ref{ffloor}, and the upper ceiling estimate
from Proposition~\ref{fscale}. Changing the single
removed pair costs $O(b_k)$ there. For a fixed
lower test forbid an interior visit to that site
as in Proposition~\ref{fscale}, allowing a terminal
visit. If the initial station equals the forbidden
site omit this test. The estimate for all pairs
in M uses the grids with two adjacent stations
to allow avoidance. Each sublink has the
fixed-pair lower tail with $p=4.99$ just verified,
and no extra payment occurs at the grid stations.
On the two initial short pieces there is at most
one site of $U>h^{.9}$ in a neighborhood of radius
$5s_0$ except with probability
$C L h^5 s_0^2 h^{-1.8p}$. On a feasible path
avoiding the prohibited site the cost after clipping
is thus at most $C s_0h^{.9}+C b_k$ as in M. The
choice of path may depend on the prohibited site,
which is fixed for this estimate. The remaining
covering sums there are unchanged.

For unions of consecutive time groups, round all
intermediate stations away from the forbidden site.
The half-open convention allows exact concatenation.
In M, Lemma~52.2, one fixed pair in the small box
changes any clipped score on a given path by at
most $C B_{ij}$. Thus the same bound with prescribed
data, including the test on conditional refill
probabilities, holds with $q_j$ counting pairs.
All claimed independence is on layers or on
different pairs. In particular the five residue
classes and the estimate M, (52.15), hold.

\step{Contraction}
In M, Lemma~53.2, if the exceptional site is used
between the cuts, record the actual step departing
there. Keep this step with its exact reward in
the unrestricted comparison. A move on that row
takes place immediately before the recorded step.
On either side of the retained step the comparison
uses the lower links between the same stations
as in M, with the later link now starting at the
head of the step. The earlier link ends at its
tail, possibly reached with a free move in the
original family. If the site is unused, the lower
test forbids it on the corresponding whole link.
The cuts at distances $.9t_i$ or $.4t_i$ cannot
charge the exceptional site at the first cut or
force an incompatible last step, by the choice
between these two distances in M. No exception
is allowed at a boundary level.

These long links still have length at least
$.3t_i$ after taking out the paid step. The change
of one station and one time unit is covered by
increasing the fixed angular constant by two,
before choosing $R$. Thus the lower plane matches
the upper one at the supporting slope of each
link. If the next fit fails, decompose the excursion
from the meeting position also at the retained step.
Its own moving displacement is at most one. One
of the remaining parts of duration at most
$3t_{i+1}$ therefore has moving displacement at
least $R^{\rho/2} L a(t_i)t_{i+1}/5$ for $h_*$
sufficiently large, by the calculation of M,
Lemma~53.2. The same change of slope on this
part gives the saving there, using $1/5$ in place
of $1/4$. The number of possibilities for the
additional step at a fixed site is two. The
$O(\log h_i)$ entropy in that proof consequently
suffices. The initial test and the total discarded
mass estimate use only these bounds with no site
exception at level zero.


\step{Forcing}
For M, Lemma~53.3, use the departure version
N, Lemma~5.1, with $t'=t_i$, $w'=w_i$, $h=h_i$.
We give the checks since here $h^3/t'$ need not
be bounded. Use $B'=L^2h$, and let $e$ be the row
one step after the last paid layer of the rectangle
$E$. The local upper tests give the bound $10B'$
including a possible exceptional pair of size at most
$2B'$. For the long moves within the short interval,
use price $D_3 L w_i/t_i$ with appropriate sign.
The gain over a moving displacement of $Lw_i$ is
$D_3 B'$, the loss from curvature at most
$C\tau D_3^2 B'$ since $w_i^2=t_i h_i$.
The lower tests give the required connections
also when starting at a permitted exception,
by taking one step explicitly with loss at most
$2B'+C$ and then using a long link. No other
site needs a change. All these costs are covered
by the constant $C_2$ of that proof, independent
of $L$ and chosen before $D_3$ and $\tau$.
The bounds after refill have the same probability
$.9$ by the tests of Section~52 of M.

For the lower bound on $p_j$ in N, join $m'$
roughly equal subintervals of total duration
$\tau t_i$ on the center line. At each duration
$d$ use the confined positive trial for gain
$S_d$ of Proposition~\ref{fscale}. Their radii
are at most $C\sqrt{d/t_i}\, w_i$ so the tubes
fit for $m'$ large. Reserve the last paid step
inside $E$ by requiring the tube margins to
exceed two. The total gain is at least
$c_\tau(m')^\eta h_i$. Thus $m'$ polynomial in
$1+j$ suffices, with constants allowed to depend
on $L,\tau$ and $h_i$ large after fixing the list
of $j$'s. The logarithm of the number of ends
is still $O(\log h_i)$ by M, (52.4). This verifies
all scale-dependent uses in N, Lemma~5.1.
In particular the high event there is the maximum
over endpoints of piece aggregates paying through
the last visit. For a given successful pair of
ends, failure of access on either side has a witness
on disjoint time layers. Hence the product bound
in N applies even to an arbitrary joint law
at one site. We will also use this version with
fixed separate boundary offers and common walls,
if all local lower links fit and the upper tests
apply in the permitted region. Indeed the anchor
comparison uses only concatenation with the same
offers, and the interior pieces keep the same
restriction in both disjoint-occurrence tests.
The conclusions are the drop of the normalized
score of prefix-disjoint pairs from at least
$-C'B'$ at the first cut to at most $-4C'B'$
at $e$, and the half-mass conclusion on row $e$.

\step{Counting}
Use half-open prefixes and suffixes at the anchors
of M, Corollary~53.4. The lower bound (53.3)
there uses the upper estimate on the middle
including the possible exceptional pair or a split
at a free move. This test and the exterior
probability sum thus hold by forcing, using our
row $e$ in all spatial windows of the same time.
In the annuli of M, Lemma~53.5, the ratio of the
disjoint-pair weight to the product of the two
individual weights is still the normalized minor,
by exchange at the first meeting. For maxima use
its limit on multiplying all scores by an inverse
temperature tending to infinity. The tests on
$[s_i,s_j]$ now use $[s_i,s_j)$ in time. Thus
the blocks used in M, Lemma~53.6, are independent
even for adjacent indices of the chosen grid,
and a prescribed pair can spoil only one such
block. All uses of contraction and the conditional
probability sum there were verified above. This
gives the same bound $C^{q+s}e^{-cn}$ with $q$
individual pairs fixed. In Section~54 of M the
threshold probabilities are for $U$ and the
listed sites are distinct independent pairs.
The recorded-interval count and the summation
of the exponents there use only those probabilities,
the link failure estimates, the contraction,
forcing and the annular estimate with prescriptions.
This proves the two conclusions of M,
Proposition~53.1.

Take the last scale with $h_N\ge\max(h_*,b)$.
Each counted cell contains at most $C b^3$ rows
and $C b^5$ positions. For smaller experiments
count directly using $T\le C b^3$ and speed.
For fixed $b$ apply M, Proposition~60.1. The extra
bounded refill there applies to $U$, with at
most one charge per row on each path, including
the free move convention. The bound on the sum of
exterior probabilities is the one proved above.
\end{proof}

