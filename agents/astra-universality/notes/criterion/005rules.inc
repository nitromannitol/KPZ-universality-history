
\section*{Application guide}\label{sec:elementary}
We call the following examples elementary. The proof for each
uses only its original rule and law. The table in
Section~\ref{sec:guide} records the larger family, including
extensions and open problems.

\smallskip\noindent
\textbf{Geometry.} On $\Z^2$ take a connected simple translation-invariant
straight-line planar graph without triangles. Either all edges advance
time or all are reversible. In continuous time use homogeneous Poisson
events of positive intensity. Between events wait on integer lanes,
or on the line pay the integral of a finite strictly convex velocity cost
whose translates differ from it by affine functions. At an event update
only its station, reading that station and, on lanes, admitting entry
from each side without crossing a waiting path.

\smallskip\noindent
\textbf{Law.} Point marks are positive bounded. Lane gains are constants
with central gain positive and average lateral gain between zero and the
central gain. Reversible rewards are minus finite nonnegative costs $\tau$.
On directed edges use pairs $(\eta_0,\eta_1)$ in order of increasing
velocity, at departures or at arrivals. Require an absolute exponential
moment and either association (nonnegative covariances of bounded
increasing functions) or the local balance below. For $\eta_i=\eta+c_i$
with constant $c_i$ require only $\PP(\eta>u)=O(u^{-6})$.

\smallskip\noindent
\textbf{Example with local balance.}
Write $w$ for the fraction of type one steps at $v$.
Adding a common independent
shift with absolute exponential moment makes the entries independent.
For some independent nonconstant $I,J$ with absolute exponential moments,
independent of the pair, $X=I-J$, $T=\eta_0\oplus(\eta_1+X)$ satisfy
$(T,T-X)\law(I,J)$ and $w=\Var I/\Var X$.



\begin{corollary}[Elementary applications]\label{cor:elementary}
In each elementary example, subject to \textup{(N)}, the field
limit on page one is equivalent to \textup{(T)}. For reversible
edges take independent costs, the plane convention and request
all directions in (N). The limit then holds in all directions.
Otherwise one interior velocity suffices. In all cases of
convergence here $b=f(v),c=f'(v)$ and $0<-f''(v)<\infty$.
\end{corollary}

The finite tests of the next pages check (N) and (T) in these
examples. The proof of Corollary~\ref{cor:elementary} follows them.
In the common reward case without the upper envelope, (T)
together with $0<-f''(v)<\infty$ is exact away from saturation.
The twelve solvable pairs, including beta, are in
Section~\ref{sec:twelve}. For local terms which telescope,
finite entrance networks, and arbitrary local increases of costs
inside zero circuits see Corollary~\ref{cor:windowchanges} and
Theorem~\ref{thm:holes}. The last example needs the variable
sample size.
