
\section{Changing a station by one or two}\label{bswitch}

Work from now on at \eqref{bq}. Use $T$ for the
duration and require all ends within moving distance
$D w(T)$ of the same line of slope $v$, $D$ fixed.
For the row identity use a common floor $-B_T$ on the
payments. In all estimates before the identity we allow
either the true array or
\begin{equation}\label{bfloor}
           T^{1-\kappa}/C\le B_T\le C T^{1-\kappa}
\end{equation}
for a sufficiently small fixed $\kappa>0$ to be chosen.
Constants may depend on $C$. Read all tests for large
values on the \emph{original} array. By stationarity
use the following three values on each row, at each $x$,
\begin{equation}\label{bthree}
 V(x),\qquad \min(\eta_0^-(x),\eta_1^-(x)),\qquad
                  \min(\eta_1^-(x),\eta_0^-(x+1)).
\end{equation}
Each has tail bounded by that of $X$. As in N,
Section~4, in a finite extension containing all tested
boxes keep disjoint representatives by inspecting the
values on each row in decreasing order and keeping a
value when its one or two sites are still unused.
Break ties deterministically. A missed value has a
representative at least as large within one on the same
row. We always leave three spare columns when applying
a test. The representatives can be chosen once, also
when more than one set of boxes is used. Only their
disjoint supports are used to bound probabilities.

Take a bounded number of starts with arbitrary offers
and a common terminal. For a time $t$, let $c_z$ be the
aggregate of the uncentered prefixes to station $z$,
including the offers, and $C_x$ the uncentered continuation
from $x$. Thus the full value is
$Z^0=\bigoplus_x(c_x+C_x)$. Here $\oplus$ denotes our
chosen aggregation. We allow one free move from $z$
to $x$ on this row, immediately before payment,
giving value $c_z+C_x$.

\begin{lemma}\label{bswitchlemma}
\proved Fix $D_1<\infty$, $\epsilon>0$.
For $l$ sufficiently large with $l\le T^{1-\kappa/2}$,
and $|z-x|\le1$, suppose
\begin{equation}\label{bnear}
                           c_z+C_x\ge Z^0-D_1 l .
\end{equation}
Then at least one of
\begin{align}
              \min_{|z'-z|\le2} c_{z'}&\ge c_z-\epsilon l ,
                      & \min_{|x'-x|\le2} C_{x'}&\ge C_x-\epsilon l
                                                        \label{bsides}
\end{align}
holds unless one of the following events occurs.
At a scale $r=K l,2K l,\ldots$ up to and including
the first $r\ge 2T$, use the square of radius $20r$
about $(z,t)$ and the level
\[
                     b_r=c_* r(l/r)^\alpha,\qquad
                                    \alpha=10^{-6}.
\]
\begin{enumerate}
\item Two representatives in the square exceed $b_r$.
\item We are within $4r$ in time of an end, and one
representative in the square exceeds $b_r$.
\item An event on the square of probability at most
$C_A r^{-A}$.
\end{enumerate}
Here $A$ can be prescribed arbitrarily large in
advance. Choose $K$ sufficiently large, then $c_*>0$
sufficiently small. The exceptional events are common
to all prices and choices of $x$ as above.
\end{lemma}

\begin{proof}
Use physical positions for the squares. The following
local estimates hold except for the third error.
For any fixed compact sets of labels and of interior
speeds, on subintervals of the square of radius $3r$
with no exceptional payment layer, the following
statements hold, in the uncentered convention.
For a segment of length $d\le 4r$ and displacement $j$
the upper bound on its score is
\[
                         dP(m')-m'j+E_r ,
       \qquad E_r=C_A(b_r+r^{1-\nu}),\qquad \nu=10^{-4}.
\]
For $r/10\le d\le4r$ and interior speed $y=j/d$
in the compact set, the lower bound is $d f(y)-E_r$.
We need only chords with ends within $3r$ of the center,
so their entire feasible paths are in the square.
A layer is exceptional if it has a representative
exceeding $b_r$ in the square of radius $20r$.

Here are details. There are at most $C_A$ disjoint
supports with values above $r^{.998}$ in the square
outside the allowed error, by counting the choices of
disjoint supports and using $r^2\PP(X>r^{.998})\le
C r^{-2.99}$. Hence at most $C_A$ rows with any such
value in the required space, increasing the constant.
Q, Lemma~1.2 gives the upper bound, by splitting at
the larger payments and using $b_r$ there. The number
of choices costs $O_A(\log r)$ in a sum. Q, (1.2)
allows the true pressure in place of that at the floor,
since $r\le4T$ and $\kappa<.01$.

For the lower bound, in the parallel construction
of Q, Lemma~1.2 use its middle trials at the true law.
On the short outside links of length $d^{.94}$
use the two paths from L, Lemma~6.1 in the required
time directions. The following version is simultaneous
for every start of such a link in the inner square.
The total length of finite failed column trials before
success is at most $C\log^2 r$ outside the allowed
error. In fact the circuit bound there is exponential
for each failed length and has total mass strictly
less than one, so the sum over concatenations has an
exponential tail. Use greedy moves on the failed
blocks. Before any exceptional layer they cost at
most $C_A b_r+C r^{.998}\log^2 r$ in loss, and all
other payments on this short path cost $O(d^{.94})$.
Only the portion of the trial before the end of
the link is needed. The fast and slow displacement
bounds still hold with error $O(\log^2 r)$.
This gives the stated lower bound by the crossings
in Q. All estimates are on chords missing the
exceptional layers. To make the error event local
take failure of the estimates when every used row
has all three values bounded by $b_r$ in radius $15r$.
The above proof bounds its probability by using
independent extensions for the trials. It makes
no conditional assertion given the selected representatives.

\step{Keeping a paid step}
Descend through the indicated $r$ in decreasing order.
At each $r$ use cuts at time distance $r$ about $t$,
trimming to the experiment. If the single exceptional
row in the square has time distance at least $.68r$,
use $.6r$ instead. When inside the cuts, retain the
actual step of the path on this row, including its
two endpoints, and remove this step from consideration
on this level. A free move at the same time belongs
to the preceding piece. Each remaining piece has
duration at least $.3r$ apart from rounding, except
possibly at the very top where the whole duration
is at least $r/4$. Indeed a retained step requires
both ends to be farther than $4r$. With no retained
step the only short case could be when both ends are
trimmed.

These intervals are nested. A child piece can meet
\emph{both} earlier pieces, because the representative
on the previously retained row may now be outside
the square. We use subarcs of the earlier pieces,
and interpolate their velocities as follows.


\step{Control of supporting labels}
Set $d_r=(E_r+(D_1+2)l)/r$. Allow a fixed large
constant times $d_r r$ for the error in comparing
a piece and its subarcs. Suppose its speed $y$ lies
in a fixed compact interior interval, with supporting
label $p=-f'(y)$. If a subarc has length
$d'\ge\sqrt{d_r}\,r$ and speed $y'$, then, on the
paths we keep,
\begin{equation}\label{bspeed}
 P(p')-p'y'\ \ge\ P(p)-p y'-C\sqrt{d_r}
\end{equation}
for every $p'$ in a fixed compact price interval.
Include any horizontal free move in the displacement
of the piece containing it. An arc reduced to that
move can be priced at a bounded error.

To prove this, cut at the ends of the piece and of
the subarc. Apply the upper bounds at $p$ on the
two complementary parts and at $p'$ on the subarc,
splitting also at the free move. Use the ordinary
lower bound between the two ends of the piece.
A violation for any $p'$ loses at least
$10 E_r+2(D_1+2)l$ by taking $C$ large enough.
For each specification of the cuts and their
stations the same estimate applies to the entire
restricted aggregate, using a witnessing $p'$.
Both exterior parts can stay unchanged, including
a retained step immediately next to a cut. If the
piece contains the free move, ordinary replacement
of the piece therefore gives a lower trial for
$Z^0$. If it does not, replacement gives a trial
for $c_z+C_x$. Thus by \eqref{bnear} these violations
are impossible on an optimizer of $c_z+C_x$.
In sums the excluded fraction of this very same
aggregate at this scale is at most
$C r^C e^{-E_r-l}$, by summing over cuts, stations
and the bounded choices of retained step type.
All cuts lie within $O(r)$ of $(z,t)$ by speed.
Sum this bound over the scales. A fraction at
least $1/2$ remains when $l$ is sufficiently large.

Here and below keep the parent labels in a fixed
small neighborhood of $m$. Every contact of a
slightly larger closed price interval is in a
compact interior interval by Q, Lemma~1.1. By the
finite-cover argument of Q, (2.3), \eqref{bspeed}
first puts $y'$ in a slightly larger compact
interior interval, for small $d_r$, on testing
a fixed finite set of labels. Include all supporting
labels of that interval in the tests as well.
Then the loss from the plane at $p$ at velocity
$y'$ is at most $C\sqrt{d_r}$. By Lemma~\ref{bholder}
it follows that
\[
                    |-f'(y')-p|\le C d_r^{\theta}
\]
for some $\theta>0$. Indeed for H\"older exponent
$\gamma$ and derivative difference $b$, an interval
of length $c b^{1/\gamma}$ toward $y$ at the
$y'$ end has derivative difference at least $b/2$.
Integrate on this interval.

A child of duration at least $.1r$ splits into
at most two such subarcs, possibly shorter parts
of total length at most $2\sqrt{d_r}\,r$, and
at most one retained step. Hence its speed is within
$C\sqrt{d_r}$ of a convex combination of controlled
speeds. Use monotonicity and H\"older continuity
of $-f'$ to bound its label by the range of the
parent labels enlarged by $C d_r^{\theta'}$ on
each side, with $\theta'>0$. Small $d_r$ puts the
speed itself inside a fixed enlargement of the
compact interval before this last estimate.
The parent speed interval used above can be fixed
to include that enlargement. More explicitly, choose
two nested compact interior intervals, with the
smaller containing all contacts of $|p-m|\le1$
in its interior. Use the smaller to enclose the
controlled subarcs, and the larger for the parents
and the H\"older estimate. The top speed tends
uniformly to $v$ by \eqref{bratios}, and
$\sum_r d_r^{\theta'}$ can be made arbitrarily
small by fixing $K$ large, $c_*$ small and $l$
large, in that order. This completes the induction.

\step{The last change}
At $r=K l$ at least one of the two sides of the
move has a segment of length $\lfloor r/2\rfloor$
with no exceptional payment layer. Indeed if one
side is too short the boundary test forbids an
exception. The assumption on $l$ gives $T\gg r$.
Choose one such side by a fixed rule. It is a
subarc of a remaining piece at this last scale,
so the same argument puts its speed in the
compact interior. For each choice of its outer
station the upper and lower estimates on this
segment allow any change of at most two in the
inner station, with loss $2E_r+O(1)$ by interior
Lipschitz continuity of the shape. The changed
link stays in the square by speed. Sum with the
unchanged outer weights over the outer station.
The trials are disjoint choices of this station
on one cut. The kept paths had at least half
the mass through the prescribed move, and the
opposite side contributes the same common factor.
This gives the corresponding assertion of
\eqref{bsides} since $2E_r+O(1)+\log 2\le\epsilon l$
by further decreasing $c_*$ and increasing $l$.
\end{proof}

