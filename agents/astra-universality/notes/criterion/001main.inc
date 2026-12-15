
\smallskip
\begin{principal}[Planar growth with isolated events]\label{maintheorem}
Use a stationary planar path rule on a line, with independent inputs.
Add rewards along a path and take the maximum over paths, or on a
directed lattice take the log sum of their exponentials. Denote the
score by $G$. Impose the following local restrictions.

\smallskip\noindent
\textbf{Geometry.} On $\Z^2$ use a connected simple translation-invariant
straight-line planar graph without triangles. Edges either advance time or are all
reversible. In continuous time use independent homogeneous Poisson
events of positive intensity. Between events wait on integer lanes,
or on the real line pay the integral of a strictly convex cost of
velocity whose translates differ from it by affine functions.
At an event update just its station by a maximum. Read that station
and, on lanes, allow entry from both sides without crossing a waiting
path. Use an interior velocity $v$ of the reachable range.

\smallskip\noindent
\textbf{Law.} Use the same law everywhere. A point reward is positive
bounded. On lanes the three gains are constants with central gain
positive and mean lateral gain between zero and the central gain.
On reversible edges use minus a finite nonnegative cost $\tau$.
On directed edges use i.i.d.\ pairs $(\eta_0,\eta_1)$ at departures
or arrivals in the two generating directions. Assume an absolute exponential
moment, relaxed for $\eta_i=\eta+c_i$ with constants $c_i$ to
$\PP(\eta>u)=O(u^{-6})$. Require association (nonnegative covariance
of increasing bounded functions) or the local balance condition below.

\smallskip\noindent
\textbf{Nondegeneracy.} Exclude saturation at $v$, in all directions
for reversible motion. Write $w$ for the fraction of steps of type one giving velocity $v$ on directed edges. For maxima with finite upper endpoints $b_i$, require some $\epsilon>0$ such that the chance of a path from zero of $h$ steps with $\lfloor hw\rfloor$ steps of type one and total loss $\sum (b_i-\eta_i)\le\epsilon h$ tends to zero. For sums exclude an identity $e^{\eta_0}+e^{m+\eta_1}=c$ a.s.\ with $\E e^{m+\eta_1}=cw$ for constants $m,c$. For reversible motion
the atom at the minimum must be below $1/2$ if the minimum is zero
and below the oriented bond threshold otherwise. Events in continuous
time pass automatically.

\smallskip\noindent
\textbf{Local balance if needed.} A common independent shift with an absolute exponential moment makes the pair entries independent. For independent nonconstant $I,J$ with absolute exponential moments independent of the pair, let $X=I-J$ and $T=\eta_0\oplus(\eta_1+X)$, using the chosen operation $\oplus$. Require $(T,T-X)\law(I,J)$ and $w=\Var I/\Var X$.

\smallskip\noindent
\textbf{Conclusion.} Put $B=\max(-\eta,0)$ for the common reward,
$B=\min_{1\le i\le4}\tau_i$ for independent incident costs, and $B=0$
otherwise. Then the following convergence in law holds exactly when
$u^5\PP(B>u)\to0$ as $u\to\infty$. With $f$ the limiting score
per unit time, some $A,H>0$ and $p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
\[
 \frac{G(p_n(x,s),p_n(y,t))-nf(v)(t-s)-f'(v)A n^{2/3}(y-x)}
           {H n^{1/3}}\ \tod\ \DL(x,s;y,t)
\]
locally uniformly on $\D=\{(x,s,y,t)\in\R^4:s<t\}$.
Here $\DL$ is the standard directed landscape. Use grid interpolation
as below. The shape and its strictly negative second derivative at
$v$ follow under the test.
\end{principal}
\clearpage
