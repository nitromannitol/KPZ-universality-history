
\section{Checking the hypotheses}\label{tmodels}

\subsection{A deduction for products}

Use the conventions of \citet[Theorems 9 and 12]{C},
abbreviated C, including measurability and testing actual
scores on compacts. In particular (T) tests all spatial
positions for length measure. Take the product of i.i.d.\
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
gives \eqref{tstrip} before taking a limit, with vanishing
errors. We detail the modifications. Use a moving interval
centered at the initial position of each entry, of radius
$R$ in the scaled coordinates. Extend from each side to
any of the indicated later points and back to any of the
earlier points. The durations of the extensions stay
bounded away from zero in scaled units. Subtracting the
extensions at a side visit gives the expression in braces
in \eqref{tprobe} by cancellation of the affine terms.
At visits within physical distance $n^{1/3}$ of the
side the centered extension errors tend to zero in
scaled units by the modulus. For an integral also use
the modulus on the longer of the two pieces of the
original connection, integrating the shorter as in C.
For a jump past this band use C, (0.9), uncrossing
against a central transition with endpoints in the
half band. The lower bound on its aggregate there
uses the weak test of C, (0.1), forced by tightness
by C, Theorem 9. The extension at either end of this
transition again has vanishing error. Summing over
the possible layers and types of exits costs
$O(n^{-1/3}\log n)$. The contribution through a
specified side is bounded for each probe, hence also
using the minimum on a fixed finite list of probes.
The restricted score is a lower bound.

\step{Coupling}
On a subsequence converging to $K$, use the representation
theorem \citep[Theorem 6.7]{Bil} on the continuous
interpolations, and conditional laws given the interpolations
to retain their input data. The maxima over times in
\eqref{tprobe} are continuous functionals here. On a grid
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

\step{Composition}
At a fixed cut the restricted score is bounded above by
the maximum of the two full scores summed through a
position in the strip, up to a vanishing error. For a
log aggregate use the mass bound $O_R(n^{2/3})$ at the
cut. Use vertical probes at each side one interval
duration before and after the interval. For fixed
endpoints and width tending to infinity the first and third
scores in \eqref{tprobe} sum to at most
$-cR^2+O_{\PP}(1)$ in the limit by \eqref{tframe}.
The two subtractions are bounded in probability uniformly
in the time of the exit by stationarity and tightness.
Pass to the limit for fixed width using the compact
maximum, then let the width increase. With
superadditivity this proves \eqref{tcomp}.
Theorem~\ref{tmain} now applies.
\end{proof}

