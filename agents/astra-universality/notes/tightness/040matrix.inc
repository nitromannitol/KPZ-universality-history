
\section{Local matrices for a continuous field}\label{tmatrix}

We next work with a member $K$ of $\mathfrak K$ in the original
frame. Use
\[
 S_l=l^{1/3},\qquad W_l=l^{2/3},\qquad
 a_l=S_l/W_l,\qquad u_l=W_l/l,\qquad F_l(x)=\lambda x^2 .
\]
A change of scale in $\mathfrak K$ is allowed at every $n$.
Here $n$ is an auxiliary size, unrelated to the index of
the microscopic fields on page one. We will use the matrix
argument of M at this size. We state in detail the bounds
supplying its hypotheses.

\subsection{Consequences of the point estimates}

With rapid error in $n$, for all positions and times in a
box of radius $n^{10}$ and $t-s\ge n^{-100}$,
\begin{equation}\label{tall}
        |R(p,p')|\le (\log n)^2 (t-s)^{1/3}.
\end{equation}
Cover the durations dyadically and the positions and times
in units of each duration. Apply \eqref{tbox} on overlapping
time windows with durations a fixed fraction of their sizes,
using the proof there with $1/4$ in place of $1/2$.
There are polynomially many tests with polynomial factors.
On the same ranges we can use composition and optimal
paths simultaneously. Indeed on any compact set with times
separated from a proposed cut the two scores summed through
a point on the cut tend to $-\infty$ uniformly as the point
escapes, by \eqref{tcell} and summation over cells. Thus
\eqref{tcomp} extends from a countable dense set by continuity
and is attained. The same proof as in Lemma~\ref{tgeo} gives
paths, since the bound of Lemma~\ref{tjump} works for the
whole box and the exclusion in the proof of Lemma~\ref{tgeo}
works uniformly for endpoints in a compact set. For this last
assertion use the inequalities there on a fixed bounded time
range with the middle time separated from the earlier or
later endpoint by a fixed positive distance, extending to
fixed times outside that range. The terms involving a
displacement of order $R$ are uniformly negative of order
$R^2$ by \eqref{tcell}, while the vertical terms have the
compact bounds at the translated origin. Take a countable
exhaustion. One may equally use finite maximizing lists.

We record the elementary path estimate used several times
below. If a path of slack $\psi$ between prescribed ends
at duration $l$ has an intermediate point at time distance
$h$ from its beginning, compare the two pieces to the full
chord. If the three parabolic errors are bounded in absolute
value by $Z S_l$, its deviation $z$ from the chord satisfies
\begin{equation}\label{tchord}
 \lambda z^2 l/(h(l-h))\le 3Z S_l+\psi .
\end{equation}
This is subtraction of the three parabolas. The same
comparison applies to every subinterval because substitution
cannot increase slack. Thus, when the bounds hold at each
required scale with a common $Z\ge1$, the displacement on
a segment of duration $b$ differs from $b$ times the full
velocity by at most
\begin{equation}\label{tangle}
                    C(\sqrt Z W_b+\sqrt{\psi b}).
\end{equation}
Enlarge the segment by successive factors two up to the
full interval, with a final factor in $[1,2]$. Compare the
two child endpoints to the parent chord. The velocity changes
are bounded by $C(\sqrt Z j^{-1/3}+\sqrt{\psi/j})$ at
parent duration $j$, summable starting at $b$. This argument
also works with consecutive parent lengths in ratios between
$3/2$ and three, apart from one final bounded ratio. One can
use just equal halves for a segment at one end. For a free
terminal, comparison with the trial of displacement zero
also bounds the full velocity by the same expression at $l$.

In using \eqref{tall} to estimate paths between ends of
magnitude at most $n^5$, durations in $[1,100n]$ and
slack at most $n$, one may assume all intermediate
positions lie within $n^8$, with rapid error. Indeed
for a displacement to a position outside this range
one of the two parts has score at most $-c n^{15}$
by \eqref{tcell} on the whole duration scale with summation
over the outer cells. The other part is bounded above by
$(\log n)^2 S_{100n}$ up to constants using the same estimate
from the specified end. Compare the lower full chord bound
from \eqref{tall}. For free endpoints take first the analogous
upper bound from the given start, excluding displacement
greater than $n^3$ by the trial at zero displacement. In
all these tests the endpoints range over time and space
boxes of polynomial size.

In particular at any endpoint of a score of duration in
$[1,100n]$ and positions of magnitude below $n^5$, changing
position by at most $2 n^{-100}$ costs at most $n^{-20}$
with rapid error, simultaneously. Use the segment at that
end of duration $b=n^{-90}$ on an optimal path. Its
displacement is at most $C n^5 b+C(\log n) W_b$ by
\eqref{tangle}. Replace just this piece from the new
endpoint. Both its original and new absolute scores are
$O((\log n)^2 S_b)$ by \eqref{tall}. Reverse the change for
the other inequality.

