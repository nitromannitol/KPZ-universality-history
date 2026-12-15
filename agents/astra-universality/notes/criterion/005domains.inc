\section*{Range proved and elementary checks}

We first describe the elementary rules covered by the theorem.
Use the plane convention for reversible edges and request every
direction there. For directed motion one may request a single
interior velocity.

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
\textbf{Evaluation of (N) under (T).} On reversible edges the atom at the minimum
is below $1/2$ for minimum zero and below the oriented bond threshold
otherwise. On directed edges let $w$ be the fraction of type one steps
at $v$. For associated maxima with finite upper endpoints $b_i$ require
some $\epsilon>0$ such that the chance of a path from zero with $h$ steps,
$\lfloor hw\rfloor$ of type one, and loss $\sum(b_i-\eta_i)\le\epsilon h$
tends to zero as $h\to\infty$. For associated sums exclude $e^{\eta_0}+e^{m+\eta_1}=c$ almost
surely with $\E e^{m+\eta_1}=cw$ for constants $m,c$.

\smallskip\noindent
\textbf{Local balance if association fails.} Adding a common independent
shift with absolute exponential moment makes the entries independent.
For some independent nonconstant $I,J$ with absolute exponential moments,
independent of the pair, $X=I-J$, $T=\eta_0\oplus(\eta_1+X)$ satisfy
$(T,T-X)\law(I,J)$ and $w=\Var I/\Var X$.


\smallskip\noindent
\textbf{Evaluation of (T).} In this range (T) says $u^5\PP(B>u)\to0$
for $B=\max(-\eta,0)$ with a common reward, $B=\min_{1\le i\le4}\tau_i$
for independent incident costs, and $B=0$ otherwise. When the tests
pass we also obtain $0<-f''(v)<\infty$.

For a common reward a finite fifth moment of the positive part is
necessary. With a moment strictly above five, the endpoint test together
with $0<-f''(v)<\infty$ is exact. The twelve solvable pairs, including
beta, are in Section~\ref{sec:twelve}. The restrictions on the
geometry and on the law, including balance if needed, are hypotheses
of the proof.

\smallskip\noindent
\textbf{Further rules with the same test.} Allow local terms which
telescope and finite entrance networks as in
Corollary~\ref{cor:windowchanges}. On the reversible lattice also allow
arbitrary local increases of useful i.i.d.\ costs inside zero-cost
circuits as in Theorem~\ref{thm:holes}. The two extensions are
proved separately. The latter needs the random-box test. No theorem
for arbitrary planar rules is asserted.
