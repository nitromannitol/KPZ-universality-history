
\subsection{The full mass of disjoint pairs}

\begin{proof}[Conclusion of Proposition~\ref{fixedcommon}]
Fix a band strictly inside the middle interval with a fixed
positive fraction of the total duration. We claim that for
each $D,C$ the following event has arbitrarily small probability
by taking $a$ small, then $n$ large. In the band, consider two
crossings in $[-Dw,Dw]$, confined to the permitted region.
Require them to be disjoint and within $aw$ of each other at
every row. The event is that the aggregate over \emph{all} such
pairs of the sum of their crossing scores, with no offers, is
at least $-Ch$.

\step{Reduction to this event}
Apply the first assertion at spatial tolerance $a$ (decreasing
also the excluded distance to the time faces if needed). Outside
its small exceptional event any two stations farther apart than
$aw$ on a row of the band cannot both support tested contributions
of score at least $M-\theta_0 h$ for a fixed $\theta_0>0$.
Pairs with such a separation therefore have total score at most
$2M-\theta_0 h+O(\log n)$, by a union over rows and station
pairs with $M$ on the other member. Here and below these upper
bounds on aggregates apply also to maxima. Thus a failure of the
second assertion with $0<\theta<\min(1,\theta_0/3)$ would require
a pair aggregate at least $2M-2\theta h$ with both conditions on
the band. Use \eqref{offlim} and the upper bounds on the two
complementary pieces per crossing, fixing the outside ends and
cut positions at the band faces. This gives the claimed event
with a fixed $C$ \emph{independent} of $a,\theta$, since the
bounds require only $D$, the band and the prescribed small error.

\step{Splitting the copies}
Subdivide the band into $m$ almost equal intervals and specify a
path's list of positions on the subdivision and at all midpoints.
Here $m$ is fixed before $n$ increases. We show that the event
of the claim implies the following probability bound, with
arbitrarily small additive error:
\[
  2\PP\left\{
   \begin{array}{c}
   \text{two independent samples admit two lists within } aw\\
   \text{at corresponding entries, with both lists in the window}\\
   \text{and individual list scores at least }-C' h
   \end{array}\right\}.
\]
The list score is the sum of unrestricted centered scores on
consecutive pieces. The constant $C'$ is independent of $m,a$.
For maxima disjointness permits Lemma~\ref{disjoint} with a
choice of one path per test, once each crossing is bounded above
by a fixed multiple of $h$ by \eqref{simplecharge}. This implies
the individual lower bounds on the required event.


For sums first restrict the event to total single crossing score
between $-C_2 h$ and $C_2 h$, summing over the allowed paths in
the window with arbitrary endpoints there. The upper bound costs
arbitrarily small probability by \eqref{simplecharge} and the
polynomial number of ends. The lower bound is forced by the
event itself for $C_2>C$. In
$\lceil 4 e^{(C+2C_2)h}\rceil$ rounds make two lists of paths
using independent exponential variables of mean one, one per
path per list per round. Enter a path of score $V$ if its variable
is at most $\exp(V+C_2 h)$. As in \eqref{tworace}, the first
arrival in each race, when present, has the normalized path law.
The chance of finding a required pair in some common round is
at least $1/2$, since in each round it is at least
$(1-e^{-1})^2 e^{-(C+2C_2)h}$.

Fix all the exponential variables. Admission is an increasing
test on just the path's sites. Apply Lemma~\ref{disjoint} with
the two paths as choices, preserving the restrictions on their
recorded positions and dropping disjointness after separation.
In the independent samples we may extend the data and drop all
spatial restrictions in the scores between recorded stations.
The conditional probability given such a sample of \emph{any}
admission of a path of a specified station list of score below
$-C' h$ is at most
$\lceil 4 e^{(C+2C_2)h}\rceil e^{(C_2-C')h}$
by summing its path weights. Choose $C'>C+3C_2+1$.
The number of station lists is polynomial in $n$ for fixed $m$.
This proves the splitting bound. The use of the races before
forgetting the unrecorded positions is what allows arbitrary
fine-scale multiplicities.

\step{Counting the lists}
Put $l$ equal to the length of one interval up to rounding
and use $s=l^{1/3}$, $b=l^{2/3}$. Take $a w\le b$. In the
independent samples we may assume the following, outside an
arbitrarily small probability for $m$ sufficiently large then
$n$ large. The absolute index steps in cells of width $b$ on the
first list at the $m+1$ subdivision rows have sum at most $C_1m$
by \eqref{roughvar}, since $m s/h\asymp m^{2/3}$ and
the initial cell count is $O_D(m)$. In each list the sum of the
$m$ losses at the recorded midpoints relative to unrestricted
scores between the respective ends is at most $C_3 h$. Indeed
the unrestricted scores sum to at most the full score for the
whole band, bounded above uniformly on the window by
\eqref{simplecharge}. Thus on at least $m/2$ intervals both
losses are at most $10C_3 h/m$ and the first index step is at
most $10 C_1$. Both pairs of ends there lie in fixed windows
in units $b$ about the center of that initial cell.

There are at most $e^{C_4m}$ such first cell lists, by summing
the exponential of minus total variation as in the proof of
Proposition~\ref{common}. On a specified successful interval
we require midpoints of the two independent samples within
$aw/b$ of each other in its own units, at slack at most
$10 C_3 h/(m s)=O(m^{-2/3})$. By the preceding midpoint estimate
the probability is at most $q_m$, with $q_m\to0$ as $m\to\infty$,
for $a$ sufficiently small depending on $m$ and all sufficiently
large $n$. The tests are independent in the different intervals
since they use only their own departure layers. The total cost
is at most $e^{C_4 m}2^m q_m^{m/2}$. Take $m$ sufficiently large
for the required error, then $a$ small, then $\theta$ small by
the reduction at the beginning of this proof. This proves the
proposition.
\end{proof}

