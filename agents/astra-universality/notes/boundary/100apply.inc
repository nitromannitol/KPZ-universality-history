
\section{Products and other scores}\label{models}

\begin{corollary}\label{forward}
Let $G$ be a product of i.i.d.\ stationary inverse
Monge kernels on $\Z$ or $\R$, with maximum or
logarithmic aggregation, i.i.d.\ local inputs
and the interpolation conventions of T, Section 8.2.
Then only \textup{(N,T)} are needed for the
equivalence of Theorem~\ref{main}. The statement
about the two measurements also holds.
\end{corollary}

Here the product at positive temperature integrates
exponentials against counting or length measure and
takes the logarithm. Locality means i.i.d.\ marks in
unit columns of each layer. For every $a,C\ge1$,
entries in a square over an interval of length at
most $C h$ must be computable to accuracy $h^{-a}$
except with probability $O_{C,a}(h^{-a})$, using
the columns within $h$ of the interval and the
same rule on integer translates. Missing entries
must be matched. A finite dependence radius for
the inputs suffices. Test actual scores on compacts
in the open domain, requiring reality and agreement
with the continuous versions up to vanishing errors
in probability as in T.

\begin{proof}
Assume \textup{(N,T)}. In T, proof of Corollary 8.2,
order, stationarity, superadditivity and time
independence use just ordinary tightness and the
stated conventions. Time independence holds for
restrictions to entire intervals by common rounding,
first for finite lists with all the endpoints in
the corresponding intervals. Hence Lemma~\ref{jump}
and \eqref{far} apply. The probes against an exiting
path, including uncrossing a jump and the integral
comparisons there, use the same original hypotheses.
For composition at a fixed cut use \eqref{far} for the
two extended terms at a remote side. The subtractions
are bounded in probability uniformly in exit time
by stationarity and tightness on translated compact
sets. This proves \eqref{comp} by the compact cutoff
there. T, Lemma 8.1, now applies by the optimal path
property and Lemma~\ref{jump}. Thus we have
\eqref{strip} by the same moving columns and rounding
construction of T, Section 8.2. Theorem~\ref{main}
gives the result.

Conversely the asserted convergence gives local
tightness. Its limiting laws, by passing to limits
of the units, are landscapes with parameters in
a compact subset of $(0,\infty)^2$. Thus
Lemma~\ref{jump}'s conclusion follows already by
T, Lemma 2.1, applied to the standard landscape and
a bounded change of units. Indeed its one-point
hypothesis follows by skew stationarity, and
spatial locality is not used there. The same
probes and construction as above now prove
\eqref{strip}. Apply the necessity part of
Theorem~\ref{main}.
\end{proof}

\begin{lemma}\label{checkpeak}
To verify \textup{(N)} given \textup{(S,I,T)}, it
suffices to check \eqref{pos} and, for every
limiting law,
\[
           K(0,0;\pm1,h)\longrightarrow-\infty
                 \quad\text{in probability as }h\downarrow0 .
\]
The same holds in Corollary~\ref{forward} under
\textup{(T)} alone.
\end{lemma}

\begin{proof}
For $M>0$ the probability of
$K(0,0;0,h)>K(0,0;\pm1,h)+M$ for \emph{both}
signs exceeds $1/2$ with some fixed $h>0$,
uniformly over the family, if the displayed
convergence is uniform. The vertical term tends
to zero uniformly by closure under rescaling and
tightness. Without uniformity select a finite list
of such $h$ so at least one works for each law.
This follows by compactness and the strict
inequalities. Now in the proof of Lemma~\ref{jump},
look back by $h |y-x|^{3/2}$ for a duration chosen
from this list in the scaled law with
$M=(D+1)/\sqrt\delta$. The choice is deterministic
for each of the finitely many selected pairs.
The gap has a common positive lower bound. Thus
\eqref{fast} and \eqref{far} follow and in the
product case the proof of Corollary~\ref{forward}
supplies \textup{(S,I)}. Section~\ref{rough}
then gives the required condition.
\end{proof}

