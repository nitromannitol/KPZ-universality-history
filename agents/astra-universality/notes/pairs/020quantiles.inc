
\section{Conditioning the score at one end}\label{pcondition}

We give the replacement for the order arguments in M, Sections
7--12 and 22. It will apply also to a short interval with a
price at each end in Section~\ref{pnoise}.

\subsection{The order of one profile}

For arrival payments, start with arbitrary fixed prices at the
initial stations. Missing prices are $-\infty$. With the tilt and
centering absorbed into $\eta$, a new profile has the entries
\begin{equation}\label{pupdate}
       h'(x)=(h(x)+\eta_0(x))\oplus(h(x-1)+\eta_1(x)).
\end{equation}
Here $\oplus$ means maximum or logarithmic sum. Deterministic
restrictions to a graph may delete terms of the formula. Given
$h$ these entries are independent. Write $Q_x(u,h)$ for the
lower quantile of the right side at $0<u<1$, assigning
$-\infty$ when there are no finite terms. It is increasing
in $u$ and coordinatewise in $h$. Deleting terms only decreases
it. The update may therefore be made at independent uniforms,
successively on each row. This gives the full law of all
profiles from this one initial condition. In particular the
scores from a fixed start to all endpoints of a common duration
are associated, by product association as in M, Section~19.1 after Lemma~19.1. For departure pairs the
corresponding statement holds with the terminal prices fixed
and the rows traversed in reverse, replacing $x-1$ by $x+1$.

We may do this while retaining the old paths. On each site
let $F$ be the conditional distribution function of its
update given the preceding profile in the chosen order. Use
a fresh uniform on the quantile interval
$[F(h'(x)-),F(h'(x))]$, with the only point if the interval
is a singleton. The result is uniform conditionally on
everything so far, by the distributional transform
\citep[Proposition~2.15 and Theorem~2.16]{Oer}. It recovers the given update
under $Q_x$ almost surely. A deterministic missing value
uses an independent uniform. Different rows and sites thus
give independent uniforms. Conversely given these uniforms
one may draw the original pairs by regular conditional
probability \citep[Theorem~4.1.18]{Dur}. We only need
finite graphs throughout this construction.

\subsection{The first scale bounds}

By C, Theorem~1.1, the gap at an interior velocity
implies that each supporting label has that velocity as its
only contact. This uses continuity at the ends of an affine
segment. Its whole compact interval of supports has a
neighborhood satisfying \eqref{pstrict}, since $s$ is
continuous or infinite in the interior and the contact graph
is closed. For sums the tilted total
$e^{\eta_0}+e^{m+\eta_1}$ cannot be constant at any label
in such a compact set. Otherwise the binomial argument of C
gives a saturated contact at the corresponding mean.

\proved M, Proposition~7.1, holds on
\eqref{pstrict}. Indeed the insertion and translation
estimates of its proof apply with the modifications already
verified in C, Section~3, proof of
(3.6). For uniformity in M, (7.9),
include the extreme supports of every contact in the compact
range. They form part of the compact set of all supports at
these velocities, by the local secant bounds on $f$ and
closedness. Every such supporting label still has a unique
contact by the same affine interval assertion. For sums
constancy remains impossible there. For maxima the strictly
positive excess in at least one coordinate remains available
with common constants as in M, Section~7.5. Thus M's
approximation of a corner by the two adjacent sides gives
$W_t\le C S_t^2$ even before differentiability is known.

\proved In M, Proposition~8.1, use the arrival
orientation for the free values. In the paragraph excluding
$d=0$ the decreasing failures on reflected hull translates
and the exterior are tests on a single profile from zero.
They are associated by \eqref{pupdate}. The proof only
requires the growth conclusion for $S_t$, common to both
orientations by reversal for prescribed endpoints. The
other free estimates used there hold separately in both
orientations. The same convention works for the return
to a prescribed end in M, Lemma~22.1, in the proof of Proposition~22.3,
after the comparison of Section~\ref{pcompete} below. These
two applications do not require joint comparison of the
profiles from different starts.

\proved M, Sections~9--11, work unchanged through item 1
of Proposition~11.3. In its item 2 use three
independent parts of lengths as equal as possible. Require
the lower bound of item 1 in the outer parts at a fixed
level of success probability at least $1/2$. Join all the
initial stations to one central station and join a second
central station to all the terminal stations, rounding on
the moving line at each cut. Between these two stations
use the single high crossing of M, Corollary~11.2,
with enough gain to pay both losses. The resulting test
is confined and has probability bounded below uniformly.
This proves the simultaneous high score assertion. It will
also hold for the quantile update from one fixed boundary
condition in the following sense.


\subsection{Projection in a finite graph}

Work in the order of \eqref{pupdate}, reversing time if
necessary. In a directed graph take a score $V$ between
two nonempty finite sets on given time faces with prices
on both sets, aggregating with the same operation also
over the two sets. We assume a finite score and use
deterministic restrictions on the allowed sites and
edges. Missing prices are allowed. Use any deterministic
centering additive over steps.

Take a partition of time and finitely many boxes $Q$ in its
intervals, one interval per box. For each $Q$ of duration
$h_Q$ choose fixed sets $I_Q,J_Q$ of stations on its
initial and final faces and real thresholds $B_Q,D_Q$,
$D_Q>0$. Assume that with probability at least $p>0$ the
score from every $x\in I_Q$ to every $y\in J_Q$ using
just the graph and data in the box is at least $B_Q+D_Q$.
An interval of a path passes at $Q$ if it has these ends
and the full graph score in the interval at those ends is
at most $B_Q$. In the maximum take one maximizing path.
For sums use the normalized path measure at $V$. Write
$M_Q$ for the mass passing at $Q$ under this choice.

\begin{lemma}\label{praise}
\proved There are variables $Y_Q$ on the enlarged space of
pairs and uniforms, with
\[
 \E Y_Q=0,\qquad \E Y_Q^2\le p^{-1},\qquad
 \E Y_Q Y_{Q'}=0\quad\text{for disjoint boxes}.
\]
Here disjointness is for the sites charged in the two
boxes. Write $r_y$ for the old mass at exit $y$ on the final face
of this interval, and $m_y$ for the mass there passing
at $Q$, so $\sum m_y=M_Q$. For each nondecreasing bounded
function $\phi$,
\begin{equation}\label{pgain}
 \E[\phi(V)Y_Q]\ge
 \E[\phi(V+L_Q)-\phi(V)],\qquad
 L_Q=\frac{D_Q}2\sum_{y:\ m_y\ge e^{-D_Q/2}r_y}m_y.
\end{equation}
We may also use $\phi(x)=x$ if $V$ is integrable.
\end{lemma}
\begin{proof}
At the start of the interval let $h$ be the profile
from the initial prices. If all $h(x)$ on $I_Q$ are
missing take $Y_Q=0$, since $M_Q=0$. Otherwise put
$c_Q=\bigoplus_{x\in I_Q}h(x)$. Generate a profile on the
restricted box graph with these initial values on $I_Q$
and no others. Use its own quantile map on the original
uniforms, with missing terms deleted. Write $A_Q$ for the
event that all outputs on $J_Q$ are at least
$c_Q+B_Q+D_Q$. This event is increasing in the uniforms
inside $Q$, depends otherwise just on the prices at the
beginning of the interval, and has conditional probability
$p_Q\ge p$ by the simultaneous crossing hypothesis and
aggregation over all entrances. Use
\[
                       Y_Q=\ind_{A_Q}/p_Q-1 .
\]
The first two assertions are immediate by conditioning on
the past. The orthogonality follows by that conditioning
for different intervals, and by conditional independence
for disjoint boxes in the same interval.

Given the past, condition these uniforms on $A_Q$ by
coupling them upwards by product association and
\citet[Section~1, (2)]{Lin}. One may do this separately
for every fixed past in evaluating the expectations. Keep
the other uniforms of the interval and the actual pairs
strictly afterwards. At the end of the interval every
new unrestricted price $h'(y)$ dominates the old one
$h_0'(y)$ by monotonicity, and on $J_Q$ also dominates
$c_Q+B_Q+D_Q$ by comparison with the restricted update.
The new value $V'$ is obtained with the same remaining data.
The conditional-law comparison gives
$\E[\phi(V)Y_Q]=\E[\phi(V')-\phi(V)]$, understood as iterated
integrals. The unused uniforms afterwards need not be kept.

For a maximum the gain is at least $D_Q$ if $M_Q=1$.
For a sum the mass in the profile at $y$ from all
passing entrances, before normalization, is at most
$e^{c_Q+B_Q}$. The ratio to the total there,
$e^{h_0'(y)}$, is $m_y/r_y$ when $r_y>0$ since all
continuations are given the same weight for this $y$.
Thus the gain factor for this exit is at least
$\max(1,e^{D_Q}m_y/r_y)$. Jensen's inequality gives
\[
 V'-V\ \ge\ \sum_{y:r_y>0}r_y\log\max(1,e^{D_Q}m_y/r_y)
             \ \ge\ L_Q .
\]
This proves \eqref{pgain}, including for the identity by
truncation since $L_Q\le D_Q$ and $Y_Q$ is bounded.
\end{proof}

If at most $C_1$ exit windows in the same interval contain
any given station, and $D_Q=D$ throughout, then over this
interval we have deterministically
\begin{equation}\label{pmissing}
          \sum_Q L_Q\ge
                 (D/2)\left(\sum_Q M_Q-C_1e^{-D/2}\right).
\end{equation}
In particular the small mass discarded is controlled
independently of the number of entrance windows.

\begin{proposition}\label{plong}
\proved M, Proposition~12.1, holds.
\end{proposition}
\begin{proof}
Use M through the count of ordinary crossings. This uses
only the estimate (4.8), the sublinear growth,
the free moments and the confinement. Work in the order
of \eqref{pupdate} with the initial and terminal prices
representing the original free problem. In the reversed
order use the same crossing cells, interchanging the two
faces of each box. The tests for an ordinary crossing
give a pair of windows of bounded radius in $W_t$ units
and score at most $C_D S_t$ in the new label. The confined
uniform boost just proved supplies the hypothesis of
Lemma~\ref{praise} with $D_Q=S_t$. Each exit belongs to
at most $C_D'$ windows at each time interval. Thus the
sum of expected gains is at least $c\lfloor T/t\rfloor S_t$
by \eqref{pmissing}, since the sum of expected passing
masses is at least $\lfloor T/t\rfloor/8$. All paths start
in or stay in a deterministic finite domain by the step
bounds. When restricting the graph used for the profile
include the boxes in that domain, giving missing inputs
to extra initial stations if necessary.

Use \eqref{pgain} with the identity. The second moment
of $\sum Y_Q$ is at most a constant times the number of
boxes, by the overlap degree and Lemma~\ref{praise}.
Cauchy--Schwarz gives precisely the last displayed
variance bound in M, the proof of 12.1.
The remainder of the argument uses just the sublevels
of the shape.
\end{proof}
