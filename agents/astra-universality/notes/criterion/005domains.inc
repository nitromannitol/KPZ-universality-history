\section*{What the proof needs from the scores}\label{sec:needs}

We now give a field implication which also applies outside the
product setting. Use a translation-invariant family of planar
paths closed under concatenation and exchange of tails at
crossings, with additive scores depending on i.i.d.\ cells within
fixed range of the trace. Use the aggregation of page one with
Markov reference weights in the integral case. Exchanges preserve
the combined score and reference weight. A comparison of fields at
cuts will suffice even when disjoint time intervals use common inputs.

For paths we use two tests, refilling the interior (R) and the
tail test (E) at exits from squares. Their exact definitions are
below. In the forward applications they agree with (N) and ($\mathrm T_0$).
The distinction allows for paths which return to a level.

\begin{theorem}[Passage from ordinary stations to all stations]\label{thm:field}
Assume the local cut comparison \eqref{localcut}.
Then the weak part of \textup{(E)}, $u^5\PP(|W|>u)\to0$, is necessary
for tightness with continuous limits. Under this weak test, for
any affine centering, the modulus of continuity need only be
proved on pairs of ordinary stations. One may drop all other
pairs. Each specified station is ordinary with probability
tending to one.

\smallskip
\noindent\emph{Sufficiency.}
At a velocity passing \textup{(R)}, assume \textup{(E)}. The
landscape limit follows from the following estimates.
\begin{enumerate}
\item On ordinary pairs, the centered scores have a tight modulus
on compact sets. At a fixed pair the error about a parabola
has upper limiting tails of every power, in the units of its duration.
\item One can cut a path at a time or on leaving a strip, and
use ordered scores in disjoint time intervals up to vanishing errors.
\item Moving a group of prices on one remote score profile
has, to first order in distance, the effect of adding one centered
Gaussian price to that group, with positive variance per distance.
\end{enumerate}
The exact tests are \eqref{onemod}--\eqref{lagmean}. No profile
with a specified law or invariance property is assumed.

\smallskip
\noindent\emph{Converse.}
For the full converse it suffices that the probability of a
through score above $2^i$ in \emph{both} copies, after refreshing
the exterior of the first experiment, be $O(2^{-(5+\delta)i})$
for some $\delta>0$. See \eqref{twin}. For a common vertex
reward this restriction is unnecessary by \citet[Theorem 51.1]{M}.
\end{theorem}

\noindent
\textsc{What remains.}
The use of (R) is in proving the estimates. Once given those
estimates, the implication no longer needs (R). In particular
we have no general deduction of a positive response from
a possible improvement in the interior.
Theorem~\ref{thm:refill} proves necessity of (R) under a cut assumption. The two-copy bound is an extra restriction
on gains for the converse. It has no part in sufficiency.
We do not know a general proof of fifth-moment necessity on
the favorable side.

\smallskip
\noindent
\textsc{Origin of the tests.}
The Neon and Astra adviser notes in \texttt{criterion-search}
(15 December, 18:41 Eastern time) proposed the path axiom,
the change of law in probability and the clipped form of (E).
The fixed-box variables proposed there fail even with
nonpositive scores, as shown in Section~\ref{sec:barriers}.
\clearpage
