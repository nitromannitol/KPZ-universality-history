
\subsection{A loss for the aggregate of disjoint pairs}

\begin{proof}[Proof of item 2 of Proposition~\ref{fcommon}]
We use the idea of counting the earlier possible
meetings in P, Proposition~5.3, here for the full
pair aggregate. Fix a band of positive fractional
length strictly inside the indicated interval and
divide it into $m$ nearly equal parts of lengths
$l$ up to rounding. Put $s=l^{1/3}$ and $b=l^{2/3}$.
We take $m$ large and fixed before $n\to\infty$.
Give the band faces their full exterior prefix
and suffix offers separately. Its optimization
still has value $M$. Let $D_a$ be the normalized
pair score with disjointness required from the
beginning of this band through row $a$, without
restrictions beyond the given walls. It is
nonincreasing.

\step{Lists of cuts}
Assume item 2 fails for a sufficiently small
$\theta$. Fix all the cut stations of both
members, including the ends of the band and
of the whole experiment. We can retain a pair
score at least $2M-2\theta h$ on such a choice
by losing $O_m(\log n)$, since tested positions
are in the bounded window. Each path's tested
aggregate with this choice is at least $M-2\theta h$
by bounding the other by $M$. Thus both lists
at corresponding cuts are within $b$ by item 1,
applied with smaller tolerance depending on $m$
and $2\theta$ taken below its slack. We can
require this after choosing $m$, with arbitrarily
small exception. Also, with arbitrarily small
exception, the sum of the crossing scores on
the first list inside the band is at least
$-C h$ by (61.4) and (61.1) of M on the two
complementary pieces. Here $C$ is fixed before
$m$. Hence this sum is at least $-m s$ for
large $m$.

Record the cells of width $b$ containing the
first list at the cuts. By M, (61.2), outside
upper limiting probability $C(1+m)e^{-cm}$,
the total index variation is at most $C_1m$.
The number of such cell lists is at most
$e^{C_2 m}$ by summing the exponential of minus
the variation and using the $O_D(m)$ initial
choices. At all but $m/8$ interior cuts both
neighboring index steps have magnitude at most
$20(C_1+1)$. Thus both paths at the neighboring
cuts are within $C_4 b$ of the current center
in moving coordinates. Here $C_4$ depends only
on the variation constant.

\step{Simultaneous local tests}
For every interior cut of a deterministic list,
use as center that cut time and the cell center.
Take the two neighboring cuts as the anchors
in time. Apply the forcing test of the proof of
Proposition~\ref{fcount} with duration parameter
$t'=2l$, $h'=S_{2l}\asymp s$, $w'=w(2l)\asymp b$
and allowance $L$ fixed large. The refill region
is the central rectangle of moving radius $Lw'/4$
and time radius $\tau t'$. The local estimates
needed for forcing have probability of failure
at most $\epsilon_0$ by taking $L$ sufficiently
large, uniformly at large $n$. To check this
directly, use the $k=0$ test of M, Lemma~52.1,
on the time interval between the neighbors with
the prescribed fixed enlargement for the lower
links. At fixed $L$ the probability of any clipping
is $o(1)$. By Markov, failure of the conditional
$.9$ test after independent refill costs at most
ten times the unconditional failure probability.
Also require every unrestricted crossing between
the two adjacent faces around the center with
initial station within $C_4 b$ to have score
at most $L^2 h'$. This follows with the same
small exception by (61.1). For a deterministic
list these tests may use an independent extension
to the full spatial line, but only the indicated
time layers. For the actual list the required
links and boxes lie within the walls by the
margin $w/D$, for large $m$ after fixing $L$.

Choose $\epsilon_0$ small in terms of $C_2$
before fixing $L$. At indices in one residue
class modulo three the tests are independent.
Thus the chance of more than $m/8$ failures
on any list is at most
$3 e^{C_2m}2^m(2\epsilon_0)^{m/24}$, which
is at most $e^{-m}$ for our choice.

\step{The count}
There are now at least $m/2$ distinct eligible
centers. At each use the fixed stations on both
neighboring cuts. The pair of prefixes is
disjoint through the first of these cuts.
Dropping the later disjointness condition, the
two middle scores are at most $2L^2 h'$ in
total. Thus the disjoint prefix aggregate together
with the two ordinary suffix values has score
at least $2M-C_0 L^2 h'$, with $C_0$ absolute
since $2\theta h\le s$ by choice of $\theta$.
This is exactly the anchor hypothesis for the
band problem. It includes the full sums over
paths in each segment, since fixing the cuts
before bounding the middle preserves the
disjoint-prefix constraint.

Use the necessary exterior event of conditional
probability at least $p'>0$ of the drop in $D_a$
and the half-mass assertion. Sum its probabilities
over all distinct deterministic centers on the
grid of the band. To bound the sum by $C_L/p'$,
observe that in one sample the intervals from the earlier
anchor to the row after the refill must intersect
for all successes, by monotonicity and the
common threshold $C'L^2h'$. They occupy at most
a bounded number of consecutive cut indices.
At each given index the half-mass windows are
on a single row, with overlap at most $C_L$,
for the same path measure. These bounds apply
also conditional on the exterior of the band.
By Markov the required $m/2$ events have probability
at most $2C_L/(p'm)$. Take $m$ large enough for
this and the previous errors and finally use
item 1 and the required small $\theta$. This
proves the proposition.
\end{proof}

