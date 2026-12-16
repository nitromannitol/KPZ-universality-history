
\section{A uniform concentration estimate without association}\label{tconc}

The following is the principal change to the comparison at
a potential meeting. In P, Lemma 5.1, raising the input at
a box used an ordered realization of one profile by quantiles.
An ordered matrix need not admit that realization. We will
instead raise the score on \emph{every regular crossing} that
touches the changed data. The probability of the change will
be a power of the desired accuracy. It is important that the
power be independent of how many opportunities we use.

\begin{proposition}\label{tanti}
\proved Fix $\nu>0$, $B,D\ge1$. Take a dyadic duration
$l\le n$ made of equal steps $d$ with
$l/d,W_l/R_0\ge n^\nu$. Use the matrices of
Lemma~\ref{tlocal}. In a common window $[-B W_l,B W_l]$
on each face take separate lists of arbitrary prices,
at least one finite on each face. Allow a spatial interval
restriction containing $[-H W_l,H W_l]$, requiring stations
and step data to be inside. Write $V$ for the best total.
There is $L$ so that, for large $H$ and $n\ge H^L$,
\begin{equation}\label{tantiineq}
                \sup_z\PP\{|V-z|\le H^{-L} S_l\}\le H^{-D}.
\end{equation}
Translations of the windows are allowed.
\end{proposition}
\begin{proof}
Use the station grid and round all cell centers to it, enlarging
fixed radii by at most two grid spacings. The proof of the
uniform bound can extend by independent data on either side
of a restriction. Thus it also applies after conditioning on
exterior data that fixes the prices.

\step{Choice of sizes}
Take dyadic integers
\[
 H\le g<2H,\qquad H^{B_0}\le b<2H^{B_0},\qquad
 H^A\le m<2H^A,\qquad k=l/m,
 \qquad B_0=10(D+10).
\]
We choose $A>2B_0$ sufficiently large below, then $L$ last.
In particular $k/d,W_k/R_0\ge n^{\nu/2}$. We may require
any fixed power of $H$ used below to be less than $n^{\nu/100}$
by the final choice of $L$. For fixed $A$ we use errors
smaller than every power of $1/H$. This includes rapid
errors at $n$.

Work in the coupling to $K$. At each dyadic division into
intervals of length $r$ between $k$ and $l$ impose
\[
        |R(p,p')|\le H^{1/5} S_r
\]
on all pairs on the two faces in the spatial range of radius
$2H W_l$. Also require for pieces in such an interval
starting or ending in that spatial range the upper bound
\begin{equation}\label{tupglobal}
           K(p,p')\le
         S_r\{H^{1/5}-c_1 |y-x|^2/W_r^2\}.
\end{equation}
Here and below decrease $c_1$ by a fixed factor if needed.
These events have the stated small error by
Proposition~\ref{tsharp}. There are polynomially many cells
in $H$ for fixed $A$, and we can reserve half the penalty
in \eqref{tcell} to sum any exterior cells. Include the
estimates of Proposition~\ref{tproducts}.

For all endpoint choices in the windows the full matrix
optimum stays within $H W_l/4$. In fact its lower bound
is $-C(B^2+H^{1/5}) S_l$ by the fixed-end comparison.
A visit outside that radius costs at least $c H^2 S_l$
on the scale of the two upper bounds \eqref{tupglobal}.
Thus the restriction is immaterial, including the required
room for the input sets. The optimum is finite, also directly
by following the chord up to rounding. Fix an optimizer
giving $V$, taking a deterministic tie rule. As a list in
$K$ its slack between its own ends is at most $n^{-10}$.
By the dyadic argument for \eqref{tangle} every displacement
at a dyadic division of size $r\ge k$ is bounded by
$C H^{1/10} W_r$. The trajectory between those two times
on all the fine cuts has the same bound on its diameter.
Indeed the lower comparison of its $K$ score between the
two ends, with this slack, and \eqref{tupglobal} applied
on both sides of any cut give that bound.


\step{Counting exceptions}
On each interval of length $bk$ record one center at a
multiple of $W_{bk}$ nearest to the position at its beginning.
The whole trajectory there is within $H W_{bk}$ of the
center for large $H$. For a fixed list of these centers
test each interval of length $gk$, within its assigned
spatial range of radius $2H W_{bk}$. Write
\[
                 Z=C_0(\log H)^{2/3}
\]
where $C_0$ will depend on $B_0$ and the field bounds,
independently of $A$. Test all the preceding parabolic
bounds with $Z$ in place of $H^{1/5}$ at each dyadic
subinterval down to length $k$. Require \eqref{tupglobal}
just for both positions inside this range. The tests are
on $K$ in this time interval alone. In fact the restrictions
to the whole time intervals with disjoint interiors are
independent, by taking increasing finite sets of cuts,
composition and continuity.

Each test of a $gk$ interval fails with probability at most
$H^{-2 B_0}$ for $C_0$ sufficiently large. Indeed there are
$O(g)$ time intervals and $O(1+H b^{2/3})$ cells per
spatial range even at the smallest size. Apply
\eqref{tcell}--\eqref{tbox} and absorb the polynomial factors.
For a fixed list, independence and the exponential moment at
one for the indicator sum give probability at most
\[
            \exp\{-m H^{-D-4}/(2g)\}
\]
that more than $m H^{-D-4}/g$ of the intervals fail.
There are at most $(C H m)^{m/b}$ lists since positions
are confined on the scale $W_l$. The union bound is smaller
than every power of $1/H$, by the choices of $A,B_0$.
In particular the count holds for the list of the optimizer,
without conditioning on that list.

Discard the first and last $k$ intervals as locations of a
trial. Among the rest call an interval regular if its own
$gk$ interval and those containing the two neighboring
$k$ intervals all passed. There are at most $3m H^{-D-4}$
irregular intervals on this event. On a regular interval
and its two neighbors the displacement and diameter bound
improves to
\begin{equation}\label{tregular}
                       C \sqrt Z W_k .
\end{equation}
Indeed at size $gk$ the global velocity bound in units
$k,W_k$ is $C H^{1/10}g^{-1/3}$, which is bounded. Now
use the local tests on the successive dyadic halves. The
sum of changes of velocity is bounded by
$C\sqrt Z$ in these units by \eqref{tchord}. Use the
local upper bound at $k$ at intermediate cuts as above.
Every station used is in the indicated range by the
global bounds. The score over the three intervals is at
most $4 Z S_k$ by the upper bounds at $k$.

\step{An independent change in the middle interval}
In each of the interior $k$ intervals take the boxes $Q$
of radius $2 W_k$ about multiples of $W_k$ within
$H W_l/2$ of zero. The time range is exactly this $k$
interval. A trial concerns only the marks of $Q$.
Call it touched when a reading interval of some step
of the chosen path intersects the box. A time interval
has at least one touched trial and at most $C H$ of them
on the global event, by the diameter bound and
$R_0/W_k\to0$. Every touched regular trial has a center
at distance at most $C\sqrt Z W_k$ from both ends of the
three consecutive intervals by \eqref{tregular}. Thus one
can reach the center at the beginning of the middle
interval from the beginning of the preceding one, and
reach the end of the following one from that center at
the end of the middle interval, at total cost at most
$C_1 Z S_k$. These two connections use unchanged data.
Indeed the two local face tests give the lower bounds
in $K$ by the parabola, and the fixed-end comparison gives
them in the matrices. The center lies in each required
spatial test range since the corresponding path stations
are within $H W_{bk}$ and the extra distance is at most
$C\sqrt Z W_k$. The connections fit the imposed spatial
restriction by \eqref{tupglobal} at $k$ as in the
confinement argument. The constants $C,C_1$ here are
independent of $A$.

Let $E_Q$ be the event of a matrix path staying and reading
only within $Q$ between the two copies of its center with
score at least $(C_1+10)Z S_k$. Then
\begin{equation}\label{tforce}
                     p_Q=\PP(E_Q)\ge H^{-C_2}
\end{equation}
where $C_2$ is independent of $A$. To prove this divide the
interval into $j$ equal intervals at cuts, with $j$ the
first dyadic integer above $C_3 Z^{3/2}$. Require in each
a crossing with both positions at the center and score
at least $c_0 S_{k/j}/2$. Each has probability at least
$c_0/2$ by \eqref{tpos} and Proposition~\ref{tproducts},
also if it must stay and read within distance $C_4 W_{k/j}$
from that center. Indeed the diameter tail in that proposition
makes the loss less than $c_0/4$ by taking $C_4$ large,
and the data margin fits by $W_{k/j}/R_0\to\infty$.
Multiply the probabilities and take $C_3$ large since
$j S_{k/j}=j^{2/3} S_k$. This proves \eqref{tforce}.

Replacing $Q$ independently conditional on $E_Q$, while
keeping its exterior, gives a new value $V'_Q$. On any
touched regular trial, substitution and the two unchanged
connections give
\[
                             V'_Q\ge V+S_k .
\]
If the box is untouched the old optimizer still gives $V$.
Both comparisons apply to the same optimizer for all trials.
A loss is possible only on touched irregular trials or
on the exceptional events.


\step{Projection}
Now choose $A$ large enough that $H^{(C_2+1)/2}m^{-1/6}
=o(H^{-D})$. Increase $L$ to meet all scale conditions
and $S_k>2H^{-L}S_l$. For any $z$ take
$\phi(V)=\ind_{\{V>z+H^{-L} S_l\}}$. On $|V-z|\le H^{-L} S_l$
the gain forces a change from zero to one on at least
$m/2$ trials, off the exceptions. On the other samples
the total loss in this indicator is at most
$C m H^{-D-3}$ off the exceptions. The number of all
trials is at most $C m H W_l/W_k=C H m^{5/3}$.
Consequently, with $Y_Q=\ind_{E_Q}/p_Q-1$,
\begin{align*}
 \frac m2\PP\{|V-z|\le H^{-L}S_l\}
 &\le \sum_Q\E[\phi(V'_Q)-\phi(V)]+o(m H^{-D})\\
 &=\E\Big[\phi(V)\sum_Q Y_Q\Big]+o(m H^{-D})\\
 &\le C (H^{1+C_2}m^{5/3})^{1/2}+o(m H^{-D}).
\end{align*}
The last line uses Cauchy--Schwarz, bounded overlap degree
and independence on disjoint boxes. This proves
\eqref{tantiineq}. The coupling to the continuous field
was for the estimates on the old optimizer. In the
middle line only the product law on columns is used.
\end{proof}

