
\subsection{Examples with checks before identification}

The following verifications use earlier estimates for the
individual models. We specify the stopping points in the
companion papers. In particular the comparisons producing
curvature and the scalar calibration in those papers are
substantial parts of the applications.

\begin{lemma}\label{tstepchecks}
\proved Use the following scores of M, Section 1.
\begin{enumerate}
\item On $\Z^2$ use two directed steps $(0,1),(1,1)$
with i.i.d.\ pairs of real rewards at departures or
at arrivals and arbitrary dependence within a pair.
Take maxima or log sums of exponential scores.
Assume $\E\exp(c\max_i|\eta_i|)<\infty$ for some $c>0$.
Use $0<v<1$ with $f(v)<s(v)$ as in C, Proposition 14.
\item On $\Z$ at the rings of independent rate-one Poisson
clocks replace a height by the maximum of that height
plus one and the neighbors' heights plus $a\in[0,1]$.
Use $|v|<1$ and the score from one given site.
\item For a planar homogeneous Poisson process of positive
intensity with i.i.d.\ bounded positive marks, maximize
collected marks less half the integral of squared velocity.
Use any $v\in\R$.
\item Take minus the first-passage time in the plane
on the square lattice, using i.i.d.\ finite nonnegative
costs $\tau$. Require mass at the infimum below $1/2$
if it is zero and below the oriented bond threshold
otherwise. Take any finite $v$ and
$u^5\PP(\tau>u)^4\to0$.
\end{enumerate}
All satisfy the tests on page one with $b=f(v),c=f'(v)$,
$\lambda=-f''(v)/2$. Here the tilted pressure is
$P(m)=\sup_z(f(z)+mz)$ and $m=-f'(v)$. One may use
$D=2\Gamma(m)$ in \eqref{tcal}, where $\Gamma$ is
the coefficient of M, Proposition 36.1, in the
orientation starting at time zero.
\end{lemma}

\begin{proof}
For first passage work first with cost cap $\log^2(2+n)$
and with open crossings, which may visit the two end levels
only at the prescribed ends. Curvature and the available
scales are M, Theorem 38.2 and Corollary 38.3, including
the compact range of labels in M, Section 41.1.
For pairs use P, Section 7, up through the application
of M, Section 39. In particular the supplied estimates
allow any dependence within a pair.
Use the cap-dependent center and label in the fourth
case. The changes in affine centering to the original
ones vanish after division by $n^{1/3}$, the second
derivatives converge, and the $\Gamma$'s converge,
by M, (36.2)--(36.3), (38.2)--(38.3) and the proof
of Corollary 41.1. Thus the required relation under
change of scale holds using the original field once
the comparison below is made.

\step{Tightness}
M, Proposition 39.1 gives ordinary tightness,
also for the plane at the given cap. For fixed $x$
use the label with contact velocity $v+x n^{-1/3}$
up to rounding. The compact label estimates in
M, (4.8), Lemma 15.1 and Corollary 38.3, give
upper limiting tails of every power for the centered
score at duration one at this label, independently
of fixed $x$. The change of centering divided by
$n^{1/3}$ is $-\lambda x^2+o(1)$ by M, (38.2),
as in the paragraph on units in M, Theorem 40.2.
This gives \eqref{tframe}.

\step{Structure}
In directed steps use Corollary~\ref{tforward} and C,
Proposition 14. For both Poisson rules we give the
direct path check, also covering noninteger times.
For first passage use the open intervals for
independence. The horizontal edges on the end levels
are unused. Time independence and order follow for
all limits by common rounding, M, Lemma 17.1,
and the compact comparison with the interpolations.
Stationarity follows by rounding a common translation.
Composition is exact in the Poisson rules at any
deterministic time. For an open crossing take a first
hit of the intermediate level and bound the two
pieces by the corresponding plane scores. Conversely
concatenate open crossings. The intermediate position
can be restricted to a large compact interval with
arbitrarily small upper limiting failure probability
by the diameter estimate in the first step of M,
Proposition 39.1. There also the plane and open
scores are compared uniformly on these compacts.
This proves composition and superadditivity by the
same compact cutoff argument as in M, Theorem 40.2.

\step{Space}
Use the moving column construction of
Corollary~\ref{tforward} with the actual path restricted
to the moving interval. In continuous space one may
use unit columns after subtracting $v$ times physical
time and take the same physical centers $i m_n$
in these coordinates. Column data are restrictions of
the marked processes, or the edge data indexed by the
left or lower end with a bounded margin. The mark
spaces can be coded by uniforms, for example by sampling
counts and independent positions and rewards on each
finite rectangle. An exiting path reaches the side,
to within $O(1+|v|)$ in original distance in the discrete
rules. Split there and use both extensions of
\eqref{texit} on the two parts whenever the extension
durations exceed the given positive threshold. In the discrete rules
with clock rings allow both conventions at the split,
and for a mark of a continuous action count it on
exactly one part. The comparisons to interpolations
hold in both conventions by M, Proposition 39.1.
For the undirected rule extend in the plane, where
concatenation is allowed even with repeated edges.
Use the comparison to open crossings on the extended
intervals and both extensions, all with durations
bounded below. Apply Lemma~\ref{texits} and the coupling
argument there to get \eqref{tstrip}. On the
original plane field the required uniform comparison
to the capped field follows from
\citet[Section 13, proof of Theorem 13.1]{Apps}
as in M, Corollary 41.1. Only the comparison is
needed. The maximum of the endpoint errors in
that proof is negligible precisely under the indicated
tail bound. The inputs for the capped field used there
are its compact control above and localization by M,
Section 2. This completes the checks of \textup{(S,I)}.

\step{One observation}
The high trial of M, Corollary 11.2, at a retained
duration comparable to $n$ by M, Corollary 38.3,
gives $\PP\{Z_n>c_0\}>c_0$ for sufficiently small
$c_0>0$. M, (37.5) gives $D>0$. Use just \emph{one}
starting station at zero and zero price in M, Lemma
40.1. The expectation of that output tends to zero.
The tested maximum there has uniformly bounded
second moment and its maximizing position is bounded
in probability. For fixed $R$ the restricted maximum
in scaled units has the same limit along any convergent
subsequence as \eqref{tcal}, by the dense grid, the
modulus and Brownian continuity. Any extra low trial
at an unavailable station has vanishing effect in
probability. For fixed $L$ the clipped mean changes
by at most $2L$ times the probability of a maximizing
site beyond $R$, up to a vanishing error. The change
on clipping the unrestricted test is $O(1/L)$.
This proves \eqref{tzeromean}, also on passing to the
uncapped plane field since the compact tests are bounded.
Use Corollary~\ref{tcalibration} to finish.
\end{proof}

\begin{remark}
\proved The first example includes a common vertex
reward $\eta_0=\eta_1$ and also the beta polymer.
For the latter take $(\log B,\log(1-B))$ with
$B$ beta distributed with positive parameters.
A negative moment of both probabilities is finite
at a sufficiently small power by integration of the
beta density. The associated tilted mass
$B+e^m(1-B)$ is constant precisely at $m=0$.
By C, Proposition 14, the excluded velocity for
the log sum is $\E(1-B)$. That proposition also
gives the finite gap test at zero temperature.
\end{remark}

