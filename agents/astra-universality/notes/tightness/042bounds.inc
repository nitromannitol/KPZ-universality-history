
\subsection{Estimates on products}

Write $K^{\rm m}$ for the maximum of the sums on the station grid.
The inequalities below apply also to consecutive subintervals
with ends at cuts. Use the coupling of Lemma~\ref{tlocal}
with a full field. Take a total duration at most $100n$ and
initial positions of magnitude below $n^4$. All possible
cut positions stay within $n^5$ by the deterministic range.

\begin{proposition}\label{tproducts}
\proved The following estimates hold with rapid error.
\begin{enumerate}
\item Each list scores at most $K$ between its endpoints plus
$n^{-900}$. For $l$ the duration and $|y-x|\le C l d^{-1/3}$
with $C$ fixed, the matrix optimum agrees with $K$ to within
$n^{-15}$. This agreement holds for the free score with
either end prescribed.
\item M, Corollary 17.3 and (17.7), hold with the indicated
$S_l,W_l$ and with $\Lambda$ denoting a fixed power of
$\log(2+n)$ times a fixed constant, allowed to increase in
each bound. In particular moving the prescribed station by
at most $W_r\log^{C_0}(2+n)$ or independently redrawing a
consecutive piece of length at most $4r$ changes the free
score by at most $\Lambda S_r$, $d\le r\le n$.
\item M, (25.2)--(25.3) and (29.1), hold in their time and
space ranges, up to rapid error in probability. In (25.2)
one may use a fixed positive multiple of the \emph{square}
of the normalized diameter instead of a multiple of the
diameter.
\end{enumerate}
\end{proposition}
\begin{proof}
Sum the step errors and use superadditivity. In the indicated
cone take a path attaining $K$. By \eqref{tangle} and
\eqref{tall} its step displacements have size at most
$C'(1+\log n)W_d$. Round all positions to the station grid
at a cost at most $2n^{-20}$ per step by the endpoint
estimate above. For a free end the maximizing displacement
is at most $C(1+\log n)W_l$ by comparison with the zero
displacement trial using \eqref{tall} and the exclusion
of distant ends. This fits the band needed at the step
level by the same argument. The proof also works within
any deterministic region if the chosen trial path has
room for the input sets at every step.

Here are details for the movement assertions. In $r,W_r,S_r$
units take a matrix list within $E$ of the free optimum, or
of the optimum for fixed ends with bounded velocity at duration
at least one. Its slack for the continuous field evaluated
on the list is at most $E+n^{-10}$, by item 1. A sublist
of duration $j$ therefore has displacement of magnitude
at most
\[
    C\{j+(1+\log n) j^{2/3}+\sqrt{(E+n^{-10})j}\}
\]
by \eqref{tangle} applied on cuts. For this use one may
interpolate a list by optimal continuous paths on each step.
For free ends use the full velocity estimate there too.
Its score has absolute value at most $C(j+E+\Lambda)$ by
\eqref{tall}, squaring this bound for the displacement
and dividing by $j$, and using the slack bound on the
sublist. These estimates give M, (17.6). If the total
duration is shorter than a large fixed power of the logarithm
the free score has absolute value at most $\Lambda$.
Otherwise for a change at an end or a redraw take a part of
the optimizer covering the change of length between $L$ and
$3L$ where $L$ is a sufficiently large power of the logarithm.
The same ends after the change have bounded velocity
in these units. Item 1 and \eqref{tall} furnish a new piece
losing at most $\Lambda$ against the old one. Reverse the
comparison and take maxima with arbitrary offers. The estimates
hold for polynomially many prescribed redraws by the union bound.
For a piece of duration at most four and score at least $-B$
in these units, split at any cut and use \eqref{tall} on
both parts to bound displacement by $C\sqrt{B+\Lambda}$.
This gives M, (17.7).

For item 3 take units of a given interval. A piece starting
in a specified unit cell has score $V$ and diameter $D$
in these units. Split at a cut attaining greatest distance
from its start. Use \eqref{tcell} on the first portion
and the remainder, taking the trivial zero for an empty
portion. Summing over the other two cells, reserving half
the squared penalties for summation, gives
\[
       \PP\{\sup(V+cD^2)>u\}\le C e^{-c' u^{3/2}}
                         +O_a(n^{-a}),\qquad u\ge1 .
\]
The ending-cell test follows in the same way. This proves
the asserted (25.2). For the independent-interval estimates
use the proof by multiplying exponential moments and summing
cell indices in M, (25.3) and (29.1), with the following
precaution. In each interval intersect the events for a
specified transition with success of the coupling for that
interval, involving an independent full field in that interval.
On success the supremum is bounded by that in the full field
plus the uniform error. Thus the expectation of the exponential
times the success indicator is bounded by $C e^{-c|i-j|}$
at a small fixed parameter, including for $V+V^++cD$ after
decreasing $c$. The same holds for pieces on partial intervals.
The omitted failure probabilities add to rapid error over the
polynomial list of intervals. This does not use an exponential
moment of a matrix entry on a coupling failure.
\end{proof}

