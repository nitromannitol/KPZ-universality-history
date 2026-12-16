
\begin{lemma}\label{ashort}
\proved Put $\nu=10^{-4}$. For $d$ at least a fixed
positive power of $n$, in a box of side polynomial
in $n$, the following hold outside a rapid error.
\begin{enumerate}
\item For every segment of duration $l\le 5d$ and
displacement $j$, the aggregate restricted to paths whose
used rewards after clipping are at most $d^{.998}$ is
bounded above by
\[
                lP_{B,H}(m)-mj+C d^{1-\nu}
\]
simultaneously for $|m|\le M$.
\item Fix $I\Subset(0,1)$, and $\delta>0$ less than
one tenth its distance to the axes. Call a station good
in a time direction if it has both a fast and a slow
path of L, Lemma~6.1 in that direction with
$T\le d^{.9}$ and $Y\le d^{.99}$, with parameter $\delta$.
At any chord with duration $d/2\le l\le 5d$ and speed
$z\in I$ whose ends are good towards its interior,
\[
                    G_{B,H}\ge l f_{B,H}(z)-C d^{1-\nu}.
\]
The path bounds may be witnessed by arbitrary paths
satisfying them, using the same fixed constant in the
loss bound as in L.
\item For each fixed $\eps>0$, one can choose that
constant so that on every directed path segment of
length $l\ge d^{.95}$ all but $\eps l$ positions are
good in both directions, even with $T,Y$ replaced by
fixed constants.
\end{enumerate}
Here cutoffs are deterministic. Items 1--3 hold jointly
for polynomially many choices of $d,B,H$ and finitely
many $I,\delta,\eps$.
\end{lemma}

\begin{proof}
For item 1 replace the rewards above the threshold by
the threshold and then cut at $d^{1/32}$. For
$l\ge d^{1/2}$ the proof of the exponential estimate
in Lemma~\ref{apressure} works with $l^{1/16}$ in
place of $l^{1/32}$ throughout. For smaller $l$ use
the deterministic upper bound. Use a price mesh of
size $1/d$. At each dyadic level $u\ge d^{1/32}$,
\eqref{acount} gives at most
$C d u^{-r/2}+C\log^2 n$ visits on any path, outside
a rapid error. Summing the contributions up to $d^{.998}$
adds at most $C d^{1-\nu}$.

For item 3 take the four open-column trials in L,
proof of Lemma~6.1. Each failure has a witness of
length $j\ge1$ in the circuit enumeration there.
Its data use at most $C_\delta j$ layers around the
station and the sum of probabilities at $j$ is at most
$C j^2 4^j q^{j/4}$ with $q$ arbitrarily small. Success
from the station gives fixed $T,Y$. For a given path
of length $l$ with $\eps l$ failed sites, choose one
witness per failure. From their centered time intervals
of radii $\lceil C_\delta j\rceil$ extract disjoint
ones in order of decreasing length. The triples cover
the original intervals, so the sum of retained $j$'s
is at least $c_\delta\eps l$. For a fixed retained
list the probability bound multiplies. Sum over subsets
of positions and witnesses, inserting $e^{a j}$ for
each retained witness and the factor
$e^{-a c_\delta\eps l}$. The resulting upper bound is
\[
     e^{-a c_\delta\eps l}
       \left(1+4\sum_{j\ge1} C j^2 4^j q^{j/4}e^{a j}
       \right)^{l+1}.
\]
Choose $a$ large then $q$ small to pay $2^l$ paths
and the polynomial union. Enlarge the loss constant in
all trials if needed.

For item 2 shorten the chord by $L=\lfloor d^{.94}\rfloor$
at each end. Use a common offset of the two rounded
cuts in $[-\delta L,\delta L]$ with spacing
$\lceil 20d^{.9}\rceil$. For each offset require
\eqref{atube} for the middle part and at its two ends
the open-column paths just used in the directions
towards the outer ends. For the latter require extension
only for $\lceil\log^2 n\rceil$ blocks. Failure of
infinite extension after that is a rapid error by
the same circuit bound. The finite tests use disjoint
data across offsets, and at a given offset the middle
part and outer tests read disjoint time layers. Hence
each trial has probability bounded below and there
are at least $c d^{.04}$ independent trials. At a
successful offset the short links are made by crossing
a fast path and a reverse slow path as in L, (2.2).
Their displacements suffice since $d^{.9}=o(L)$.
The total loss is at most $C L+2d^{.99}$. The central
speed differs by $O(1/d)$ and the shape is locally
Lipschitz. This proves the claim including the union
over chords.
\end{proof}
