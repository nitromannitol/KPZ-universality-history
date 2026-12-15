
\subsection*{A direction test with no integrability on losses}

The following strengthens the reduction for pairs. We use the
binary reference path and the count of nearly axial blocks from
\texttt{criterion-search/notes/astra/change-of-law.md}, subsection
\emph{Maxima with nonintegrable individual losses} (15 December,
18:51 Eastern time). That proof follows the reference with a
path whose expected correction cost is finite. Here we repair
whole intervals, so \emph{even the cheaper step can have infinite
mean loss}. For sums we use the drift correction from that note.

\begin{theorem}\label{thm:allpairs}
At $0<v<1$ take any law on real pairs in generating coordinates,
i.i.d.\ across sites. If both upper endpoints $b_0,b_1$ are finite,
then \textup{(N)}, \textup{(R)} and \eqref{oneblock} agree without
any other hypothesis. For maxima the test uses only the joint law
of the two top indicators. With $P_h(j)$ the probability of a
path to $(j,h)$ making only steps attaining their respective
upper endpoints, the test is
\begin{equation}\label{onlyatoms}
       \sum_{j=0}^h e^{a(j-hv)}P_h(j)<1
                  \quad\text{for some }h\ge1,\ a\in\R .
\end{equation}
For sums the test is absence of \eqref{propagate}. Whenever
the test fails in the finite upper case,
\[
            G_n(\lfloor nv\rfloor)/n\ \pto\ s(v)
\]
and no fixed-unit landscape limit is possible. If either upper
endpoint is infinite, all three tests pass provided that the
original score is below a fixed linear bound with probability
tending to one. In particular the reductions apply under
\textup{(T)} with no restriction on the pair law.
\end{theorem}

\begin{lemma}[Bounded-cost connections]\label{lem:cones}
On the two-step directed lattice pay at departures. Given
$0<\gamma<1/2$, take a field of independent good sites of common
probability sufficiently close to one. There is a translation
equivariant choice of a random set of sites, called anchors,
with positive probability of containing zero, as follows.
\begin{enumerate}
\item Two anchors at times $t,t+l$ with displacement between
$\gamma l$ and $(1-\gamma)l$ are connected by a path of good
departure sites, for all $l\ge l_0(\gamma)$.
\item The chance that a deterministic list of $m$ sites at
distinct times contains no anchor tends to zero uniformly in
the list. One may also take a random list independent of the
good sites.
\end{enumerate}
\end{lemma}
\begin{proof}
First recall the high-density estimate on the oriented square
lattice in coordinates with steps east and north. Put independent
failures of probability $q$ on sites. Require success either at
every departure or at every arrival, throughout using one
convention. If the reachable set from the origin is finite,
its edge boundary drawn in the dual lattice is even and contains
a simple circuit surrounding the origin. Indeed membership
changes an even number of times around each face. Decompose
into simple circuits and count intersections with a horizontal
ray starting at the origin, an odd number in total. The connected
reachable set stays inside the selected circuit, as none of
its internal paths can cross an edge of the dual boundary.
Hence the inner end of each crossed edge is reachable and the
outer end is not. Exactly half the boundary edges of a circuit
of length $j$ are oriented outwards, by equality of the two
counts of horizontal steps and of vertical steps on the circuit.
These require at least $j/4$ different failures. There are at
most $C j^2 4^j$ such circuits. For small $q$ the sum of
$C j^2 4^j q^{j/4}$ is less than one. An infinite reachable
set gives an infinite path by successive choices among finitely
many first steps with arbitrarily long extensions.

Fix an integer $b>4/\gamma$. Require at an anchor a forward
infinite path of good departures with displacement at least
$(1-1/b)l-b$ in its first $l$ steps and a backward infinite
path with displacement in the original direction at most
$l/b+b$ in its last $l$ steps, for every $l\ge1$.
Both requirements use good sites at the original departures.
For the forward path reflect space by $(x,t)\mapsto(t-x,t)$.
In these coordinates use blocks of $b$ steps, waiting until
the last step and then moving by zero or one. The full column
of $b$ departure sites must be good. Columns indexed by
the block time and spatial coordinate are disjoint. Thus
the forward event has positive probability by the preceding
departure estimate. For the backward path in the original
coordinates move by zero or minus one first, then wait.
This requires a column of $b$ good sites at the landing
position, an arrival test in block coordinates. The two events
use disjoint time layers and their intersection has positive
probability. They imply the required inequalities also within
blocks. For $l$ sufficiently large the forward path from the
first anchor is to the right of the second at time $t+l$,
while the backward path from the second is to the right of
the first at time $t$. Since the paths cannot reverse order
without meeting, they give a connecting path.

An anchor is the decreasing limit of the same requirements for
the first $N$ steps in both directions. This follows from finite
branching. The finite events read at most $2N+1$ consecutive
time layers. If $a>0$ is the anchor probability, first choose
$j$ so $(1-a)^j$ is small, then $N$ so the approximation error
times $j$ is small. From a sufficiently long list take $j$
times at separations above $2N+1$. The probability of no anchor
is bounded by $(1-a)^j$ plus the stated approximation error
times $j$. This proves uniformity.
\end{proof}
