
\section{Exponential bounds}\label{ttails}

\step{Disjoint occurrence}
We use the product bound for disjoint occurrence of any finite
number of Borel events on a finite product of independent real
variables \citep[Theorem 6, (21)]{AGH}. A witness for an event
specifies coordinates whose values imply the event for every
completion. Only the product of the individual probabilities
will be used. A continuous kernel may be coded by one real.
For example interleave the binary digits of its countable
rational evaluations transformed to $(0,1)$, with a fixed
enumeration of all digit places, using expansions with
infinitely many zeros. The conditions for decoding and for
local uniform continuity of the rational list are Borel,
and one may supply a fixed continuous kernel on invalid codes.

\begin{lemma}\label{tupper}
In every frame in Section~\ref{tgeometry},
\[
              \PP\{K(0,0;0,1)>u\}\le C e^{-cu}\qquad(u\ge1).
\]
\end{lemma}
\begin{proof}
Fix $p=2^{-20}$. For every integer $i$ test scores on
$[i-1,i+1]\times[0,1]$. Two events are
\begin{enumerate}
\item a score above $B$,
\item a score above $-3B$ at displacement of magnitude at least
one and duration less than $\gamma$.
\end{enumerate}
Choose $B>1$ large and then $\gamma>0$ small so each has
probability at most $p$, by Lemma~\ref{tjump}.

For a specified list of $k$ such events the probability
of witnessing them on intervals with disjoint interiors is
at most $p^k$. Indeed shorten the witnessing intervals to
dyadic endpoints from within, keeping their spatial arguments.
The strict inequalities persist. Use first a fixed dyadic
mesh and the consecutive two-time kernels as the independent
variables. All scores with times on this grid are measurable
functions of the intervening variables by \eqref{tcomp} and
density, first on rational arguments and then everywhere.
Equivalently compute suprema over rational intermediate
positions. For tests over spatial arguments rational
positions suffice by density, also at displacement one.
Use the same formulas on all inputs in the product, so
an interval witnesses the event for every completion.
Apply disjoint occurrence and then increase the dyadic grid.
The grid events for the original scores are nested.

Use the path of Lemma~\ref{tgeo}. Stop each time it moves
one unit from the last stop, starting at zero. The number
$m$ of such moves is finite by continuity. Include one
final partial piece, possibly empty. Each piece is in the
box of its starting integer $i$. If its score $v$ is
positive, record $\lfloor v/(2B)\rfloor$ occurrences of the
first event at $i$. They have disjoint witnessing intervals
by the intermediate value theorem for the accumulated score,
using successive increases by $2B$. For each full move
of duration below $\gamma$ with no such record and score
greater than $-3B$, record one occurrence of the second
event. The total number $k$ of records satisfies
\[
       K(0,0;0,1)/B\le -3m+2+5/\gamma+7k .
\]
Indeed a piece with $j$ records of the first kind scores at
most $2B(j+1)$, while at least $m-k-1/\gamma$ full moves
score at most $-3B$. The count of possible lists at $m,k$
is bounded by $2^m 2^{m+k}2^k$ by the directions of the
moves, the allocation of records to pieces and their types.
Summing $2^{2m+2k}p^k$ subject to the displayed inequality
with left side above $u/B$ proves the bound.

We record a further consequence. For each $\epsilon>0$
there are fixed $D,C$ such that with probability at
least $1-\epsilon$ a maximizing path at these endpoints
stays in $[-D,D]$ and every subpath scores at least $-C$,
uniformly in the field. Indeed take first a lower bound
on the full score in probability by \eqref{tframe}. The
same sum with this lower bound and with $m$ above
a threshold tends to zero as the threshold increases.
This bounds the path, and then Lemma~\ref{tjump}
bounds the prefix and suffix above, giving the
subpath bound. This event is measurable by requiring
existence of paths in a countable union of deterministic
compact families up to a null set, by the almost sure
modulus in Lemma~\ref{tgeo}. On any such family use
closed score tests on rational partitions and compact
projection. To choose the compact families, for each
epsilon of the form $2^{-l}$ choose deterministic
displacement thresholds at successively small time
gaps from Lemma~\ref{tjump}, with summable failure
probabilities of sum less than that epsilon, and
use Arzelà--Ascoli \citep[p.~1, Theorem]{AA}.
\end{proof}

For the lower estimate we use spatial independence. The
level argument on a finite graph is in
\citet[Lemma 4.4]{M}, following the argument there credited
to the unified draft. A step of a continuum approximation
can read a whole neighborhood. The next proof uses separations
of level sets in the continuous field to cope with that
neighborhood.

\begin{lemma}\label{tlower}
In every frame in Section~\ref{tgeometry},
\[
             \PP\{K(0,0;0,1)<-u\}\le C e^{-cu}\qquad(u\ge1).
\]
\end{lemma}

\begin{proof}
Fix the original field, scale and frame, writing $w$ for
the chosen slope after rescaling the original field to
duration one. Thus $K$ in this proof includes the change of
frame. Write $L(x,t)=K(0,0;x,t)$ for $t>0$.
For any $\zeta\in(0,1/100)$ choose $a\in(0,1/2)$ so small
that $\PP\{|L(0,a)|>1\}<\zeta$, using the frame bounds
at duration $a$. By the end of the proof of
Lemma~\ref{tupper} there are fixed $D,B>10$,
independent even of $a$, such that on $[a,1]$ with probability
at least $0.95$ a maximizing path from zero to zero stays
within $D-1$ and every subpath scores above $-B+4$.
Use translation and the units of $1-a$.

Use a spatial grid $q\Z$ in the original coordinates and
write positions in the chosen frame by subtracting $wt$.
On $[a,1]$ take $m$ equal steps of size $h$. Allow every
list with positions within $D$, rounded zero at the two
ends, and steps of displacement at most $R/4$ in original
coordinates. Approximate the steps by \eqref{tstrip} with
width $R<1$, applying the deterministic change of frame
to the approximants too. We can make the following assertions
with the indicated probabilities.
\begin{enumerate}
\item Except with probability $3\zeta$, all step scores in
the approximation are at most the $K$ scores plus $1/(2m)$
and agree to within that error whenever the $K$ score
is at least $-B$. The variation of $L$ between any two
positions in the box within distance $6R$ and time difference
at most $h$ is below one.
\item With probability at least $3/4$ some allowed list has
every consecutive segment of approximate score at least $-B$.
\end{enumerate}
For the choices, use continuity of $L$ on the compact set
away from its source for $R$ small and then $h$ small.
Require $|w|h<R/10$. A side in \eqref{tprobe} then stays at
least $R/2$ from both ends in the moving coordinates.
The sum through any such point includes just the
deterministic correction of the full step on changing
frame. By Lemma~\ref{tjump} take $h$ small enough
that all these sums are below $-B-1$ simultaneously
except with probability $\zeta$. The simultaneous
error in \eqref{tstrip} can be taken below
$\min(\zeta,1/(2m))$ on any finite list.
For the second assertion require also that a path as above
has steps of size below $R/8$ in original coordinates at
the selected times off an additional event of probability
$0.05$. Here the almost sure modulus
of Lemma~\ref{tgeo} suffices for the fixed field law.
Finally take $q$ sufficiently small that rounding costs
less than $1/(2m)$ on every step by continuity on a compact
set at this fixed duration, with error probability below
$0.05$. Rounding this path gives the second assertion.

Suppose $L(0,1)<-u$ and the first assertion and
$|L(0,a)|\le1$ hold. Then $-L$ goes from at most two to
above $u-1$ on every allowed list, changing by less than
one per step. Use disjoint bands of values of $-L$ of
width $B+6$, separated by three, between $3$ and $u-2$.
There are at least $c u-C$ such bands. In each, every list
has a segment wholly inside the band on which $-L$ increases
by more than $B+1$. For example stop on first reaching two
below the top, and start at the last value below two above
the bottom before this stop. Each such segment scores
strictly below $-B$ in the approximation by superadditivity
and the step error.

For a band, specify the data read on one such segment for
each allowed list. This witnesses failure of the second
assertion in the sense of disjoint occurrence, since the
family of allowed lists is deterministic. Neither the level
function nor the coupling to it is needed to certify the
failure after these coordinates are specified. Distinct bands
read disjoint sets. At a common step, intersecting sets
would imply entrances within $4R$ of one another, contradicting
the variation bound for $L$. Different steps use different
independent arrays. Hence the probability of this strict
lower tail is at most $4\zeta+4^{-c u+C}$ by disjoint
occurrence. The constants do not depend on the choices
after $\zeta$. Send $\zeta$ to zero.
\end{proof}
