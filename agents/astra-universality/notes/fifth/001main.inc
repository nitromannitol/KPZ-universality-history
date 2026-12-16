
\noindent
On $\Z^2$ take independent copies of a pair
$(\eta_0,\eta_1)$ of real variables. The step $(i,1)$
earns $\eta_i$ at departure, or throughout at arrival.
Write $G$ for the maximum of the path sums between
specified points or the logarithm of the sum of their
exponentials. Let $f(v)$ be the limiting score per unit
time at speed $v$, and $s(v)$ the corresponding limit
for the essential supremum. We make no assumption on
the dependence of the two rewards at a site.

\begin{principal}\label{fmain}
\proved
Suppose
\[
                      \E\max(|\eta_0|,|\eta_1|)^5<\infty .
\]
At any $0<v<1$ with $f(v)<s(v)$, the following
are equivalent.
\begin{enumerate}
\item There are $A,H>0$ and $c\in\R$ such that, writing
$p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
\begin{equation}\label{fland}
 \frac{G(p_n(x,s),p_n(y,t))-n f(v)(t-s)-cA n^{2/3}(y-x)}
      {H n^{1/3}}\ \tod\ \DL(x,s;y,t)
\end{equation}
in law locally uniformly on $s<t$.
Here $\DL$ is the standard directed landscape.
Use multilinear interpolation on the physical grid.
\item The ordinary second derivative $f''(v)$ exists and
$0<-f''(v)<\infty$.
\end{enumerate}
In that case $c=f'(v)$ and $H/A^2=-f''(v)/2$.
\end{principal}

This gives the same sufficient moment for a single
vertex weight, two independent edge weights and two
competing moves paid by one random input. The proof
uses tightness and identification. In the identification
step a translation by one lattice station produces a
second derivative in price. The coefficient comes from
two areas. For a maximum with identical rewards the
second area vanishes. For unequal rewards it can occur
even for a maximum.

\smallskip\noindent
\textbf{Scope.}
The theorem leaves open whether the strict gap alone
gives the required curvature at this moment. With the
weaker quadratic bounds \eqref{fq} we obtain convergence
with slowly varying units. The converse moment test in
\citet[Theorem 1]{N} only requires a fifth moment of the
positive gains, with separate weak tails on the better
of the available losses at each end.
No independent verification is claimed.
\clearpage

\section{Estimates at a quadratic contact}

We use the companion papers M \citep{M}, P \citep{P},
L \citep{L} and Q \citep{Q}. The direction and pressure
conventions are those of Q, Sections~1--3. In particular
the rates used above exist with displacement $\lfloor nv\rfloor$
over $n$ steps, by C, Theorem~13 \citep{C}, and L and Q.
Take departure rewards. Rotation of both coordinates
and reversal of the paths give the other convention
by the same symmetry of the landscape used in M,
Section~66. For the prediction of the threshold five
see \citet[Section II, (6)--(7) and Table I]{GLBR}.
Only the weak tail test in N uses the same large
rewards. Its full moment bound sums contributions
below the fluctuation scale.

For bounded gains L, Theorem~1, proves
both assertions at every speed with the strict gap.
For the rest of the proof assume $\max_i\eta_i$ unbounded
above. Then $s(v)=\infty$ in the interior by using
one step of the unbounded type on a prescribed path,
with all other rewards bounded.

Write $\oplus$ for our aggregate and $U=\max_i|\eta_i|$.
Use step rewards $\eta_i+mi-P(m)$ with
$P(m)=\sup_y(f(y)+my)$. Denote centered scores by
$K$. We use the estimates at $m$ with
\[
 q(z)=P(m+z)-P(m)-vz,\qquad
                 \psi(y)=P(m)-my-f(y).
\]
The quadratic contact assumption is that, for some
$c_0,C_0>0$,
\begin{equation}\label{fq}
        c_0 z^2\le \min\{q(z),\psi(v+z)\}
        \le\max\{q(z),\psi(v+z)\}\le C_0 z^2
                 \quad (|z|\le c_0).
\end{equation}
It follows by convexity and duality from item 2 of
Theorem~\ref{fmain}, with $m=-f'(v)$.

