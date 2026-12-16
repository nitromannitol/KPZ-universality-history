
\subsection{A deduction for products}

Use the conventions of \citet[Theorems 9 and 12]{C},
abbreviated C, including measurability and testing actual
scores on compacts. In particular require all such entries
to be real with probability tending to one and to agree
with continuous versions to vanishing error in probability,
using all spatial positions for length measure. Take the product of i.i.d.\
stationary inverse Monge kernels under maximum or log
integration of exponentials against counting or length
measure. Assume the following form of locality.
The inputs are independent identically distributed marks
in unit columns, independent between layers. For each
interval of length at most $C h$, restriction of both
indices to that interval can be computed with error
$h^{-a}$ apart from probability $O_{C,a}(h^{-a})$
using only the marks within distance $h$ of the interval,
for every $a,C\ge1$, matching missing entries.
Use the same rule on integer translates, in a common
realization with the field. In particular this includes
finite dependence on the marks.

\begin{corollary}\label{tforward}
\proved For such a product, \textup{(N,T)} on page one
are necessary and sufficient for the landscape limit
there, with no further tests.
\end{corollary}
\begin{proof}
Assume \textup{(T)}. Locality gives the approximation in
C for separated intervals by using one third of the
separation for the extra data. Stationarity and
independence on intervals of disjoint interiors pass
to limits by common rounding of faces and translations,
using the modulus. Order follows by C, Proposition 8.
Superadditivity through an intermediate point follows
by restriction to that point, or to a unit interval
for length measure. Its mass is one and the oscillation
of each centered score there, in scaled units, vanishes
in probability. Use a countable dense set and continuity.

\step{Probes}
The proof of C, Theorem 12, paragraphs on sides and jumps,
gives the extension bounds of \eqref{texit}. We detail the modifications. Use a moving interval
centered at the initial position of each entry, of radius
$R$ in the scaled coordinates. Extend from each side to
any fixed later point and back to any earlier point,
on the times where both extensions have duration at
least a fixed positive rational number. Subtracting the
extensions at a side visit gives the expression
in \eqref{texit} by cancellation of the affine terms.
At visits within physical distance $n^{1/3}$ of the
side the centered extension errors tend to zero in
scaled units by the modulus. For an integral also use
the modulus on the longer of the two pieces of the
original connection, integrating the shorter as in C.
For a jump past this band use C, (0.9), uncrossing
against a central transition with endpoints in the
half band. The extension at either end of this
transition again has vanishing error. For clarity the
central aggregate used on the left of C, (0.9),
is bounded below by a fixed negative number in
original units, with high probability simultaneously.
Indeed on some fixed bounded square the aggregate of
the raw kernel is above $-B$ with positive probability
for finite $B$. This follows from one real product
of length at least three with positive probability,
by restricting both ends of an internal factor to
increasing bounded intervals. In a log integral that
factor must have positive mass. The affine correction
is bounded on the square and its translates.
Place at least $c n^{1/6}$ integer translates
inside the half band, separated by $4n^{1/6}$ or
more. In each use the approximation with $h=n^{1/6}$
and $a=24$. These tests use independent inputs and
succeed with probability bounded below on relaxing
the threshold by one. A further relaxation by one
gives the assertion on the original array, since
even the sum of approximation errors in probability
over the $O(n^{7/6})$ tests tends to zero.
Summing over
the possible layers and types of exits costs
$O(n^{-1/3}\log n)$. Thus on a sequence
with convergent times one can use every rational
extension strictly to either side of the limiting
time. The restricted score is a lower bound.

\step{Composition}
At a fixed cut the restricted score is bounded above by
the maximum of the two full scores summed through a
position in the strip, up to a vanishing error. For a
log aggregate use the mass bound $O_R(n^{2/3})$ at the
cut. Use vertical probes at each side one interval
duration before and after the interval. For fixed
endpoints and width tending to infinity the first and third
scores in \eqref{texit} sum to at most
$-cR^2+O_{\PP}(1)$ in the limit by \eqref{tframe}.
The two subtractions are bounded in probability uniformly
in the time of the exit by stationarity and tightness.
Pass to the limit for fixed width using the compact
maximum, then let the width increase. With
superadditivity this proves \eqref{tcomp}.
This use of vertical extensions is prior to Lemma~\ref{texits}.


\step{Local inputs}
By Lemma~\ref{texits} and the coupling argument
following it we have the desired exit comparison.
On a grid
$q\Z$ use physical sites $\lfloor vj\rfloor+i m_n$ for
position $i q$ at integer time $j$, where $m_n$ is
nearest to $q n^{2/3}$. The rounding error in scaled
space vanishes for a finite table. In the computation
inside the moving intervals use the same translated rule
for every center, taking the hull of the two consecutive
physical intervals with $h=R n^{2/3}/4$ in the locality
condition. Its length is $O_{v,R}(h)$. Nonexpansion
of either aggregate gives total error at most
$O(n h^{-a})$ in original units except with probability
$O(n h^{-a})$, choosing $a>3$. In each spatial column
group the marks along the interval of layers after the
shifts by $\lfloor vj\rfloor$. The resulting independent
columns have spacing $q/m_n$ in the indexing of
\eqref{tstrip}, and the marks used at $x$ are within
$2R$ for large $n$. Different time intervals use disjoint
marks. This gives the joint approximation at any desired
tolerance by taking one sufficiently large index.

Theorem~\ref{tmain} now applies.
\end{proof}

