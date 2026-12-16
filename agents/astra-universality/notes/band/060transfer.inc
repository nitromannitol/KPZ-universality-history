
\section{Completion of the argument}\label{finish}

We prove Theorem~\ref{main}. For the nonconstant case we
now check the inputs to the remainder of M. We specify
the changes for a band wider than one and for the common
inputs of neighboring rows. In references to the scales
of M write $d_0$ for the fine time length denoted there
by $d$, to keep the band parameter separate.

\subsection{From widths to matrices}

By Lemma~\ref{vol} and \eqref{width},
\[
     S_h\ge c h^{1/4}/\log^C(2+h),\qquad
     W_h\ge c h^{1/3},\qquad
     R_h:=S_h^2/W_h\ge c/\log^C(2+h).
\]
For the middle estimate use $W_h\ge c S_h$ as well.
These are enough for the assumption on heights in M,
Proposition 11.1, on every sufficiently late interval
and for M, (22.5). The estimates of M, Sections 15--16,
apply by Propositions~\ref{first} and \ref{rough} and
the selection and projection at retained times checked
in their proofs. In particular the shorter connections
in M, Lemma 15.1, use stays on the shortest pieces and
the first links of M, Proposition 11.3, at the next cutoff.
Each such displacement is feasible using the full band
and each microscopic step costs a bounded amount. The simultaneous
supporting line and lower chord estimates M, (15.4)--(15.5),
have the same exponents as there.

In M, Section 17, use the same tube about the entrance
on each fine time interval. The log sum in \emph{that}
tube is computed by multiplying the corresponding matrices
and setting to zero the mass outside the tube at each
successive time. Its exponential table still has all
ordered minors of size two nonnegative. Indeed start
with two point masses at $x<x'$. At each step multiply
the two current rows by the common matrix, preserving
their ordered minors. Then mask them to their two
prescribed intervals. Both left endpoints are ordered
and both right endpoints are ordered. If both crossed
entries at two columns survive the masks, so do both
ordered entries. This proves preservation. In particular
no exchange at a common vertex is needed when two
jumps cross. There is a finite entry in every row of
a fine matrix by following the rounded velocity.

Take the tube of radius $R_0$ as in M, (17.2), reducing
the radius for the path by $2(r+d+1)$ if needed so that
all data for every entry including the endpoints are
within $R_0$ in moving coordinates from the entrance.
All interior margins in M, Proposition 17.2, are
unaffected. Indeed its path bounds use a fixed power
of the logarithm times $W_{d_0}$, whereas
$R_0=n^\sigma W_{d_0}$ for fixed $\sigma>0$.
Each entry is increasing in the original uniforms
in that tube and the sets of such inputs are deterministic.
The approximation by a maximum over cuts applies.
The segment comparison under the exponential path law
is the same cut probability calculation as in
Section~\ref{thinsec}. On a polynomial box the number
of possible cuts and stations stays polynomial, and
each cut in a sum costs $O(\log n)$. All absolute scores
of feasible pairs or cut lists have deterministic polynomial
bounds. Thus M, Proposition 17.2 and Corollary 17.3, give
the free and fixed-end approximation, motion and redraw
bounds, with the original allowances. Independent
time intervals use disjoint layers at their cuts.

\subsection{Comparisons on the matrices}

We give details of the use of M on these inputs, since
several different forms of independence occur in that
argument.
\begin{enumerate}
\item In M, Sections 18--21, the matrices at successive
fine times are independent, stationary under common
translations and ordered in logs as just proved.
Conditionally on the exterior of any coarse step the
marks inside it remain independent uniforms. The two
tests on it with fixed entrance labels are increasing
in them. The region centers can be translated by
any integer together with their input intervals.
Separation of the translated searches in M, Proposition 21.1,
uses the input radius and the orders of their entrance
stations. With the radius chosen above, the margin
$3R_0$ used for the two witnesses there also gives
disjoint input sets. Hence all conditional tests use
M, Lemma 19.1, on the uniforms themselves. The rest
of the comparison is on maxima, including when the
entries are log sums.
\item For the lower pair test of M, Lemma 22.1,
independent translates of a tube can again include the
fixed additional input margin. Association of failure
events holds for (I). The initial charge and point
loss bounds and the uniform growth estimate needed
there were proved above. M, Lemma 22.2 and Proposition
22.3, now use the preceding matrix comparison and
the choice of retained times with M, (12.2).
They give $R_h\le C_\epsilon h^\epsilon$ for every
$\epsilon>0$. Together with \eqref{width} this gives
M, (26.5), without the argument for Poisson points.
Corollary 22.4 gives the separated powers of $S,a,u$.
\item In M, Sections 23--25, use the matrix convention
called case 1 there. Propositions 23.3 and 24.1 use
independent time intervals, the selected scales,
the supporting line tests and the uniform approximation
at cuts. The definition of a meeting in Section 25 is
distance at most $3 R_0+10$ on a common cut.
With no meeting the data for the specified steps are
disjoint, even when one mark affects several rows
of a one-layer matrix. A witness fixes a list of cuts
and the inputs in its tubes. For the change on a box
in Proposition 25.1, a high crossing with every step
reading inside the box is an increasing event of exactly
its internal independent uniforms. The conditional
increase coupling of M, Section 6, thus preserves
the other witnesses and gives the stated density
bound. The diameter tests there use M, (4.8), for the
aggregate restricted to the list of cuts. It is bounded
by the unrestricted sum with the same diameter lower
bound. This proves the assumptions for the count
and for the exterior test after redrawing the box.
\item In M, Sections 27--30, the separated powers
give the density of retained times. The true free
mean is nonpositive by \eqref{freemean}. The independent
tube trial of Lemma 27.1 uses the internal inputs and
the estimate on any trajectory reading that tube.
The simultaneous high test in Section 29 is furnished
by M, Proposition 11.3, as transferred in
Proposition~\ref{rough}, followed by the free-space
matrix comparison on fixed pairs and exclusion
of large diameter. Restrict the event to steps reading
in the given box as in M, (29.2). Confinement in half
of it supplies the input margin. It remains increasing
in its inputs and disjoint boxes have independent
ones. Thus the counting and changes for Propositions
28.3, 29.1 and 30.2 apply, including the use of
disjoint occurrence for compatible tuples in the
associated setting.
\item In M, Sections 31--35, the paths and weights
use only the ordered maxima over cuts, the preceding
interval and meeting estimates and independent box
inputs. The conditioned high scores on lines in
Proposition 33.1 use the same internal tests. For
Proposition 34.1 and Theorem 35.1, translation and
exchange of disjoint boxes act on the uniforms by
a permutation. At a change across the edge of a
box, all steps reading it are counted as affected,
with the same deterministic bound $R_0$ from their
entrance. In particular unchanged lists keep their
values and the matching of the redraws uses identical
inputs on matched regions. The regularization of
the integrated weights and comparison of exterior
prices require no factorization at a station.
This verifies the use of the displacement response
of Theorem 35.1.
\end{enumerate}


\subsection{Identification and the constants}

M, Propositions 36.1 and 36.2, now apply to expected
maxima with arbitrary prices. In returning to the actual
scores the only approximation is M, (17.3)--(17.4).
At two labels paths use the same scores before the
change of plane and have displacement at most $dh$
in duration $h$, sufficient for the continuity comparison
in Proposition 36.1. In the first slab in M, Section 37,
the continuation is independent of it. Maximizing a
sum of scores over a cut instead of taking the log sum
costs $O(\log n)$ on the entire polynomial range by the
band bound. Hence M, (37.2), holds with the same power
error, allowing a decrease of the exponent. The signed
coefficient in the displacement comparison therefore
has the positive lower bound of M, Proposition 37.2.
Both orientations are admissible throughout, with
exactly the same prescribed-pair means and scales.

M, Theorem 38.2 and Corollary 38.3, use these comparisons
and the convex duality of $f,P$. They give
$0<P''(m)<\infty$ with locally H\"older second derivative,
unique contact $v=P'(m)$, and
$S_h\asymp h^{1/3}, W_h\asymp h^{2/3}$.
Every interior velocity occurs, with
$m=-f'(v)$ and $f''(v)=-1/P''(m)$.
The field estimates of M, Proposition 39.1, apply
by the same count of intermediate positions, the uniform
boundedness per step, the Gibbs segment inequality used
in Section~\ref{thinsec}, and charge at either end.
On compact subsets of $s<t$ the interpolated entries
are eventually all feasible since the velocity is
interior.

Finally use M, Theorem 40.2, with the checks just made.
Order is exact on the grid. The log sum at an intermediate
time differs from a maximum by $O(\log n)$ in original
units and the moving diameter estimate permits a compact
restriction with arbitrarily small limiting error.
For the spatial independence test in that theorem enlarge
input strips by the fixed radius of (I) at both sides.
This is a vanishing fraction of the horizontal unit.
A common rounding of time cuts leaves independent
disjoint intervals. The expectation comparison on the
reversed products in M, Section 40, thus supplies the
same Brownian input required for identification. In the
notation of M, (40.3), with $\Gamma^{\rm rev}$ the
coefficient of Proposition 36.1 in that orientation, use
\[
          D_m=2\Gamma^{\rm rev}(m),\qquad
          H=(D_m^2 P''(m)/2)^{1/3},\qquad
          A=2H^2/D_m.
\]
This proves the asserted convergence.

If (N) fails, all scores are deterministic. A weak limit
at a fixed point of deterministic variables is deterministic,
whereas the directed landscape has a nonconstant one-point
law \citep[Definition 10.1]{DOV}. This proves necessity.

