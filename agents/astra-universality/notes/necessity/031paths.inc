
\begin{proof}
A bound called rapid below means $O_A(h^{-A})$
for each $A$, or for a prescribed sufficiently large
$A$ when constants in a test depend on $A$.
Since $L R^k\le C_R h^2$, this suffices.
For bounds proved in a larger independent array
take as exceptional event just failure of the stated
implication on the data in the enlargement. This
convention also applies to paths temporarily constructed
in an infinite extension. Use fixed small losses in
fractions of $e_k$ throughout.

\step{Upper bounds}
Take a ceiling and a negative floor of magnitude
$C_R B_k$. Use all the chords, including those on
bad rows, for the clipped estimate. On good rows
this estimates the desired scores from above.
With $J=1+L l^{1/3}/h$ we have
\begin{equation}\label{nratio}
           B_k/V_l(J)\ge c_R (L R^k)^{\delta}
\end{equation}
by \eqref{nangle} and $l^{1/3}=h R^{-k}$.
Use the upper estimate just proved at height
$C B_k$ in the changed tilt. To cover the spatial
window by intervals of the width in that estimate
costs only a polynomial in $L R^k$ by \eqref{nangle}.
Indeed the preferred line differs from the moving
line by $O(J l^{2/3})$ over this duration, by Q, (3.3),
\eqref{nangle} and the quadratic lower bound on
$\psi$. Use a tilt grid of spacing $c e_k/(Lh^2)$,
including endpoints. Both the displacement bound and
$|q'|\le C L/h$ on this interval (using one-sided
derivatives) allow the interpolation. The tail
$C\exp(-c e_k/B_k)$ suffices after both polynomial
unions, since $e_k/B_k=\epsilon L^\delta(1+k)^8$.
Coupling prescribed pairs with independent ones
changes every clipped path by at most $C Q_k B_k$,
less than the reserved error. This proves item 1.

\step{Links on grids}
For item 2, use scales $s$ from $s_0\asymp h^{1/2}$,
doubling up to $s_1\asymp c l$, with small fixed
$c$ depending on $D$. Beginning from either end use
the next time on the grid of spacing $s$ at distance
in $[s,2s]$, rounding as necessary, with moving
position nearest to the chord on the spatial grid
of spacing $\lfloor s^{2/3}\rfloor$. End the two
chains by joining their last stations. The central
link has length comparable to $l$, and we use $s=l$
for it. A link of scale $s>s_0$ is between deterministic
grid points. Put
\[
   N_s=L(t/s)^{1/3},\quad J_s=1+L(s/t)^{1/3},\quad
   E_s=c' e_k(s/l)^{.01},\quad
   B=\min(s^{.44},E_s/N_s^{\delta/2}),\quad
   U=B/N_s^{\delta/2}.
\]
Use $c'$ small, with $\sum_s E_s\le e_k/10$ counting
both chains. The list of grid links at scale $s$
has cardinality at most a fixed power of $N_s$
times a constant. Indeed there are $O(1+l/s)$
time choices per grid and $O(1+L h^2/s^{2/3})$
spatial choices. The speed at either rounding of
the link differs from $v$ by at most $C J_s s^{-1/3}$.

Here are the margins we need:
\begin{align}
 &E_s/V_s(J_s)\ge c N_s^{4\delta},\qquad
 Q_k\le C N_s^{\delta/8},\qquad N_s\le C s^4,\notag\\
 & U\ge s^{1/3},\qquad Q_k B=o_M(E_s).
                                                     \label{nmargin}
\end{align}
Indeed writing $r=(t/s)^{1/3}$, the first ratio
is at least $c L^\gamma r^{.97}(1+k)^{-2}$,
with $r\ge R^k$. The second follows the same way.
For the last line, if the cap $s^{.44}$ is active,
use $s^{.44}/N_s^{\delta/2}\ge s^{.43}$ at large $s$.
The notation $o_M$ means that the ratio can be made
arbitrarily small by taking $M$ large. Small $c_0$
allows the indicated angles uniformly at these scales.

\step{A fixed grid link}
First test one pair with negative floor $-B$ and
positive ceiling $U$, with endpoints moved horizontally
by $O(B)$ deterministically as specified below. This
changes the speed by $O(s^{-.56})$ and total shape
terms by $O(B)$ on our compact set. First disregard
prescriptions. At a supporting tilt for its new speed,
of size at most $C J_s s^{-1/3}$, we have the original
trial at cost $C V_s(J_s)$ by \eqref{nmean}. This trial
can be confined to a tube of radius $C J_s s^{2/3}$,
retaining fixed positive probability. In fact use
the original upper test of Lemma~\ref{nbase} at the
supporting tilt for suffixes, and that tilt plus or
minus $J_s s^{-1/3}$ for prefixes. For an excursion
to distance $D' J_s s^{2/3}$ the linear penalty
$D' J_s^2s^{1/3}$ dominates both the tilt correction
$O(J_s^2 s^{1/3})$ and the upper errors $O(V_s(J_s))$
by taking $D'$ large enough. Summing over the possible
excursion stations costs $O(\log s)$. Extend the
constant slightly so the trial has the prefix and
suffix bounds at the supporting tilt as well. There
is no upper clipping anywhere in this tube with high
probability. If the cap in $B$ is active, even
$s^2\PP(V>U)=o(1)$. Otherwise use
$U\ge c N_s^{3\delta}V_s(J_s)$ in
$C J_s s^{5/3}\PP(V>U)$.

Thus M, Lemma~4.4 applies to the unrestricted clipped
link on this tilt at height $C(V_s(J_s)+B)$ exactly
as in Q, proof of (6.2). The original successful path
measure in the tube supplies the segment bounds.
On a failure use the clipped prefixes, for which
the negative jump is bounded by $B+C$. P, Section~1
applies to the underlying independent pairs. Therefore,
except on probability $C\exp(-c N_s^{\delta/2})$,
the centered clipped score is at least the negative of
the original deterministic loss minus $E_s/10$.
Here and in what follows $c$ may depend on $c'$.
The fixed prescriptions are harmless, since changing
these pairs costs at most $2 Q_k B$.

Moreover except on the same order of probability
one can discard paths leaving a fixed enlargement
by $C L h^2$, losing at most one in score. Test
the clipped prefixes at tilts $\pm L/h$ and the
suffixes at zero. The upper estimate before
Lemma~\ref{nslab} applies at height $C(V_s(J_s)+B)$
using \eqref{nangle}. Thus $E_s$ suffices as upper
error with the stated probability, absorbing the
changed pairs. Here it is enough to test from
one specified end or to one specified end, on the
two time faces. The resulting displacement penalty
is $C L^2 h$ against costs $O(L^2h)$ for changing
tilt, the original deterministic loss, and the
allowed errors. Take the constant in the enlargement
large. We use the unrestricted optimizer or path
measure and this confinement simultaneously.

\step{Which payments on this link use the floor}
We verify the following variant of Q, Lemma~8.2.
There exist $\sigma\in(0,1/4)$ and $\kappa>0$,
independent of $s$, such that for
\[
                   m_0=\lfloor\kappa B\rfloor,\qquad
                   m_1=\lceil4m_0/\sigma\rceil
\]
all maximizing paths, and paths carrying all but
$e^{-c\log^2 h}$ of the clipped weight in a sum, avoid
every originally $\le-B$ payment at least $2m_0$
steps from the ends. Their first and last $m_1$ steps
each have displacement at most $(1-3\sigma)m_1$.
The error in probability is rapid. It suffices to
require $M$ large after the required power of the error
is fixed.

To see this, use Q, Lemma~1.2, for the clipped law.
For duration scales $a'\ge c B$ the three estimates
there hold with the following changes.
\begin{enumerate}
\item In its first estimate, for full clipped scores
use error $C(a')^{1-\nu/2}+(C_A+Q_k)U$ with
$\nu=10^{-4}$. In a square of side $O(a')$ there
are at most $C_A$ unprescribed sites with
$V>(a')^{.998}$ off a rapid error, by the independent
site count since $r=5$. Split a path just before
and just after each such payment and each prescribed
payment. On the remaining parts use the first
estimate in a fresh extension to the prescribed
sites, since these subfamilies do not use them.
The original error multiplied by $C_A+Q_k+1$,
and the entropy $O((C_A+Q_k+1)\log h)$ of specifying
cuts, fit the first term since
$Q_k\le C(a')^{\nu/4}$ by \eqref{nmargin} and
$B\ge s^{1/3}$.
\item For the lower and density estimates keep the
same conclusions using paths of the given array and
the shape of the unconditioned clipped law. In the
parallel trials of Q, Lemma~1.2, use
$\lceil(a')^{.01}\rceil$ initial blocks for the
column tests. At most $Q_k$ of the $c(a')^{.04}$
disjoint data regions are affected. The circuit
estimate for a failed extension loses at most a factor
$q_0^{-Q_k}$ for fixed closed probability $q_0>0$,
absorbed by the exponential in $(a')^{.01}$.
One may independently close some columns if necessary
to make $q_0$ positive. In the density estimate
the disjoint list of circuits loses the same factor
just once and has exponential decay in $(a')^{.95}$.
The same reasoning gives a station with all four
column trials successful within distance $h^{.05}$
of each grid station on its row. Indeed test the first
$\lceil h^{.01}\rceil$ blocks at stations separated by
$C h^{.01}$ and use the same extension bound. The
four trials there need only hold with fixed positive
joint probability, by a union bound since their
individual failure probabilities can be taken small.
\end{enumerate}

For the lower bound on the whole grid link at the
clipped shape use Q, (1.4), to bound a median, then
bounded differences with layer oscillation $2B$ as
in Q, Lemma~8.2. Since $B\le s^{.44}$ the error
$C B\sqrt{s}\log s+2 Q_k B$ is $O(s^{.98})$
including the prescribed sites. The estimates are
uniform over the polynomially many tested grid pairs.

Apply the path comparison Q, (2.2)--(2.3) and
Lemma~8.2, to nominal nested intervals of lengths
decreasing from the link length $d'$ to either
$m_0$ or $m_1$. At a length $a'$ take the next
length $\lceil(a')^{1-\nu/8}\rceil$ or the stopping
length if larger. There are boundedly many levels
since $B\ge s^{1/3}$. In the comparison of a subarc
with its parent, after division by subarc length
the error is at most
\[
                C(a')^{-\nu/4}
                     +C(C_A+Q_k)U/(\kappa B).
\]
Indeed use the supporting tilt of the parent on
both complementary pieces and each of the finitely
many test tilts on the subarc, precisely as in Q,
(2.3). The lower bounds at the whole link and later
at good endpoints and the upper bounds just proved
give this error also with the additive $2\log^2 h$
from the sum restriction. Use the compact contact
argument there a bounded number of times. It fixes
interior margins, and an allowed strictly positive
error in the displayed bound, before fixing
$\sigma,\kappa$ or increasing $M$. Choose $\sigma$
so that all the resulting speeds are at most
$1-4\sigma$, then $\kappa$ small. The second term
can be made arbitrarily small by \eqref{nmargin}
and $U/B=N_s^{-\delta/2}$.

Specifically, for a tested payment center the nominal
intervals at that payment and translate minimally to
fit the link. For a displacement test anchor at the
indicated end. Move the two cuts inwards at level
$i\ge1$ by between $3i\lceil B^{.97}\rceil$ and
$(3i+2)\lceil B^{.97}\rceil$ to good stations on
the path, available by the density assertion at
scale $B$. This preserves nesting and leaves length
comparable to the nominal one. Apply the speed
comparison before using the good-end lower bound
on that interval. The path increments in the sum
case are the prefix log partition increments of
Q, (2.2). The comparison simultaneously for all
subarcs costs at most $e^{-c\log^2 h}$ in relative
weight, by conditioning at the later cut as there.
At the last interval of length at most $m_0$ the
score increment is at least $-C\kappa B$ by the
lower bound. A floored payment at its center forces
an upper bound
\[
               -B+C\kappa B+C(C_A+Q_k)U+o(B)
\]
by splitting off the one step, impossible with these
choices. The same speed comparison restored to the
nominal end segments proves the displacement claim.

\step{Joining the actual paths}
Choose one of the stations within $h^{.05}$ of each
grid station with all four column trials successful.
These are the actual endpoints to be joined. In the
clipped estimates above take \emph{deterministic}
ends, the nominal initial grid point moved $4m_0$
to the right and the nominal final one moved $4m_0$
to the left. Since $h^{.05}=o(m_0)$, the successful
fast path from each actual end towards the interior
crosses the retained paths between $2m_0$ and $m_1$,
in reversed coordinates at the terminal end. Indeed
it cannot close the initial separation before $2m_0$
and its speed by $m_1$ is at least $1-\sigma-o(1)$
against $1-3\sigma$, using the columns with parameter
$\sigma$. Every intervening clipped payment is at
most the original. The discarded pieces have total
positive score $O(B)$ by the short-scale upper bound
above at $m_1$, and the two new pieces have loss
$O(B)$ by the open columns. The preimage count is
at most $(m_1+1)^2 2^{2m_1}$ by retaining both
discarded step sequences and the meeting times.
As in Q, Proposition~8.3, this costs $O(B)$ in score.
We have thus joined the chosen stations at the prescribed
loss for the nominal chord plus at most $E_s$,
staying within the enlargement. This argument required
the score estimates only between fixed grid points,
even when the stations chosen in their neighborhoods
depend on the full data.

\step{The two outside links}
For lengths of order $s_0$ use the fast paths in one
direction and the slow paths from the opposite end,
with speed margins fixed inside the two axes. They
cross at stations. The open-column construction of L,
Lemma~6.1 \citep{L}, gives these trials with displacement
error at most $C h^{.05}$ and total loss at most
\begin{equation}\label{nfirst}
               C h^{1/2}+C(C_A+Q_k)B_k
\end{equation}
on every such piece with no bad payment row, except
for rapid probability. To check this under the
prescriptions, use blocks of fixed length as in L.
Except on a rapid error no run of finite failed
attempts before an infinite continuation uses more
than $h^{.05}$ blocks in total. For a specified list
of extinction lengths the bounds from the surrounding
closed circuits multiply using disjoint time layers,
even with the adaptive restart. Explicitly the
probability of a finite attempt using $u$ blocks
is at most $2^{-4u}$ times $q_0^{-q'}$ with $q'$ the
number of prescriptions in those blocks. This follows
by the circuit count of L after decreasing the fixed
closed probability $q_0$, since the surrounding circuit
has length at least $c u$ and at least one forced
closure is required. Use a positive lower choice
of $q_0$ by additional independent closures if needed.
For all compositions of a total length $l'$ the
bound is $2^{-3l'}q_0^{-Q_k}$, which suffices since
$Q_k=o(h^{.05})$. The argument works in both time
directions. In exceptional blocks use the greedy
step of L. At most $Q_k$ payment rows contain a
prescription. Of the other rows in such a short
piece, at most $C_A$ can have a best-move loss
above $h^{.7}$ within its reachable square, except
for a rapid error. Indeed each row has at most
$C h^{1/2}$ tests of tail $O(h^{-3.5})$, and rows
are independent. The union over all possible starts
costs a fixed power of $h$. The remaining greedy
payments cost at most $C h^{.75}$ if this estimate
is used directly. Decreasing the intermediate
threshold to $h^{.4}$ gives the stated
\eqref{nfirst}, since the expected number of exceptional
rows is still $O(h^{-1})$. All costs on marked
rows of this counting argument are bounded by
$C_R B_k$ in the no-bad-row implication.
The bound \eqref{nfirst} is smaller than $e_k/10$
for $M$ sufficiently large, also allowing for
bounded deterministic terms per step. These short
pieces cannot exit the spatial enlargement.

Finally the sum of the deterministic losses on grid
links differs from $d\psi(y)$ by at most
$C(l^{1/3}+L l^{2/3}/h+h^{1/2})$. Indeed at length
$s$ the nominal speed error is $O(s^{-1/3})$ and
the supporting slopes have size
$O(L/h+s^{-1/3})$ by the quadratic bounds. Sum the
resulting geometric series, treating the two short
links by their lengths. This error is $o_M(e_k)$
by \eqref{nallow}. All exponential errors for grid
links sum to the asserted order since $N_s$ grows
geometrically towards the smaller scales and bounds
the grid counts by a fixed power. The argument also
covers any subinterval of the indicated duration
range. This proves the lemma.
\end{proof}
