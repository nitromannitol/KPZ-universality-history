
\begin{proof}
By the lower links between any two cut stations,
$|L_q+U_q-F_q|\le C B'$ and
$L_{12}\ge L_1+L_2-C B'$ as in M, (53.3).
All links from the first cut stations to any
station at the times of $E$ or $e$ within moving
distance $4Lw'+2$, and from such a station to
the final cut stations, are at least $-C B'$.
Here and below the constant in this comparison
is independent of how small $\tau$ is, by
\eqref{nquad}. By concatenation, any old prefix
to such a station scores at most $L_q+C B'$,
and any corresponding suffix at most $U_q+C B'$.
Any piece between two such stations, including
paths leaving the box, scores at most $C B'$.
Choose $C_2$ bounding these constants and the
local lower connection costs, and set
$C'=1000(C_2+1)$. Within moving radius $4Lw'+2$
between the extreme times of $E$ and $e$ the
upper bound is $10B'$, improved to $-1000 C' B'$
for moving displacement at least $Lw'$.
Use \eqref{nupp} at zero and $\pm D_3 L/h$,
taking $D_3$ large then $\tau$ small so the
quadratic tilt correction fits. These last two
bounds hold also when the local tests pass in
the refilled array.

Take all pieces from a departure in $E$ to
the head of a step whose departure is in $E$.
These pieces include that last payment. They
can leave $E$ and return. Let $A$ be the maximum
over choices of the two ends of the aggregate of
such pieces with those ends. Write $\bar A$ for
the aggregate over all ends, so
$A\le\bar A\le A+O(\log h)$. Let $B_*$ denote
the aggregate over pairs of pieces whose paid
sites in $E$ are disjoint. With $\PP'$ denoting
the fresh probability,
\begin{equation}\label{np0}
                     \PP'(A\le20 B')\ge .9 .
\end{equation}
Indeed, on the new local tests, excursions beyond
radius $4Lw'$ between successive visits to $E$
can be split at their first and last crossings of
radius $3Lw'$. Each outside part between the
visit and a crossing costs at least $1000C' B'$
in loss. The middle part reads only unchanged data
and scores at most $C_2 B'$. Cut stations can be
taken within two of the stated radii. With $j$
such excursions the at most $j+1$ remaining
pieces cost at most $10(j+1)B'$ on the upper side.
Specifying the cuts costs $O((j+1)\log h)$ in a
sum, so summing the geometric bound gives
\eqref{np0}. No payment is detached from its step.

Put $b'=100 C' B'$. As in M, (53.6), for any $u$,
\begin{equation}\label{nrace}
 \PP'(A\ge u,\ B_*\ge2A-b')
           \le2\left(\PP'(A\ge u-4b')+e^{-b'}\right)^2 .
\end{equation}
To check this for sums take two independent lists,
each with $\lceil3 e^{2b'}\rceil$ rounds of independent
unit exponentials for all pieces. In each round
include a piece of score $s$ if its variable is
at most $e^{s-u}$. Given the environment, on
$A\ge u$ an arrival occurs with probability at least
$1-e^{-1}$ in each list per round. The first
arrival has the normalized path law of $\bar A$.
On the event on the left the probability of disjoint
paid sets in $E$ for two such draws is at least
$e^{-b'-O(\log h)}\ge e^{-2b'}$. Hence a disjoint
pair appears with probability at least $1/2$.
Fix the lists of exponential variables. Disjoint
occurrence on the \emph{independent pairs}, as in P,
Section~1, bounds the probability by the product of
the two single-list probabilities. This needs no
order on the two coordinates. Integrate the lists.
If $A<u-4b'$ the chance of any arrival is at most
$\lceil3e^{2b'}\rceil e^{-4b'+O(\log h)}\le e^{-b'}$.
For maxima use directly the two disjoint witnesses
of scores at least $u-b'$.

For $p_j=\PP'(A\ge(1+4j)b')$, and every fixed
finite list of indices, we have
$p_j\ge\exp(-C(1+j)^C)$ at all sufficiently large
$h$. Indeed concatenate $m'$ independent links
in the middle time interval of length $\tau t'$,
following the center up to rounding. Each can supply
at least the cube root of its duration in centered
score with probability bounded below independently
of $m'$ at sufficiently large $h$. This follows
from the convergence hypothesis and the unbounded
upper support used in M, Section~51. The upper
estimate in Lemma~\ref{nbase} confines such trials
to a fixed multiple of duration to the power $2/3$
by first asking for twice as much gain. For $m'$
large these tubes fit in $E$. The total gain is at
least $c_\tau (m')^{2/3} h$ and a sufficiently large
polynomial in $1+j$ for $m'$ proves the bound.
Only unrestricted original product probabilities
inside $E$ have been used.

Thus for some $j\ge1$ on a fixed finite list,
$p_j\ge8 p_{j-1}^2$. Otherwise by \eqref{np0}
we would have $8p_j\le(.8)^{2^j}$ throughout.
Take $u=(1+4j)b'$ and use \eqref{nrace}. We now
check access to a high piece, since conditioning
on its value need not improve the scores to its
ends. For a fixed choice of ends, an exceedance
at level $u$ is witnessed on its time layers.
Failure of a link from either initial cut station
to its beginning, or from its end to either final
cut station, with loss at most $C_2 B'$, uses
only earlier or later layers. Thus existence of
such an exceedance with a failed connection implies
disjoint occurrence of $A\ge u$ and failure of
the simultaneous connection test. The probability
of the latter is at most $.1$ by the conditional
hypothesis. P, Section~1, therefore gives a cost
of at most $.1 p_j$, as in the argument of P,
Section~4. The use of a maximum over ends in $A$
ensures a witness with the \emph{same} threshold.
Consequently with probability at least
$.9p_j-3p_{j-1}^2$, bounded below, we have
\[
 A\ge b',\qquad B_*<2A-b',
\]
and an attaining piece with all four connections.

Attach this piece to the cut stations for each
path separately. The new scores $F_q'$ satisfy
\[
                   |F_q'-F_q-A|\le10(C_2+1)B'.
\]
Indeed a path avoiding the region has unchanged
score and one using it decomposes at the first
and last paid visits into unchanged exterior
parts and a piece counted by $\bar A$. The old
comparisons bound those exterior parts. For
the lower bound use the four connections.
The same lower construction with disjoint
prefixes through $a'$ proves the first inequality
of \eqref{ndrop}. For disjointness through $e$
one either avoids the region on at least one
path or must use pieces counted by $B_*$.
The gap $b'$ covers the two exterior errors,
the $O(\log h)$ choices of ends and $4 C' B'$.
Finally paths visiting $E$ but outside the
specified window at $e$ have after their last
paid visit an unchanged part crossing radius
$3Lw'$ before $e$, with loss at least $1000C' B'$
up to a bounded rounding of the displacement.
The rest is bounded by the old suffix comparison.
Their total contribution, also counting all last
visits and crossing stations, is less than a
quarter, as is the mass avoiding $E$.
These paths cannot win at zero temperature.
\end{proof}
