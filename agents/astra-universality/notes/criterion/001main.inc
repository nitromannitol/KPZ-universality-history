{\small
\noindent\textbf{Proved here.} A local criterion, using our companion papers.
\par\noindent\textbf{Draft inputs.} The Gaussian extension is conditional on Yang's unverified draft.
\par\noindent\textbf{Independent checks.} None. A whole-proof check by the author accompanies this paper.\par}

\medskip
\begin{principal}[Planar growth with isolated events]\label{maintheorem}
Add rewards on paths. Combine competing scores by $\oplus$, the
maximum or, on directed lattices, the log sum of exponentials.
Use independent inputs of the same law throughout. Let $G$ be the
resulting score and $v$ an interior velocity (space per time).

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
\textbf{Nondegeneracy.} On reversible edges the atom at the minimum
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
\textbf{Conclusion.} Put $B=\max(-\eta,0)$ for a common reward,
$B=\min_{1\le i\le4}\tau_i$ for independent incident costs, and $B=0$
otherwise. Exactly when $u^5\PP(B>u)\to0$, for some $A,H>0$ and
$p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
\[
 \frac{G(p_n(x,s),p_n(y,t))-nf(v)(t-s)-f'(v)A n^{2/3}(y-x)}
           {H n^{1/3}}\ \tod\ \DL(x,s;y,t)
\]
in law locally uniformly on $\D=\{(x,s,y,t)\in\R^4:s<t\}$ after grid
interpolation. Here $\DL$ is the standard directed landscape. Under
the test the limiting score per time $f$ exists and $0<-f''(v)<\infty$.
\end{principal}
\noindent\small
For a common reward a finite fifth moment of the positive part is
necessary. With a moment strictly above five, the endpoint test together
with $0<-f''(v)<\infty$ is exact. The twelve solvable pairs, including
beta, are in Section~\ref{sec:twelve}. See Section~\ref{sec:guide} for the full comparison.
\normalsize
\clearpage
