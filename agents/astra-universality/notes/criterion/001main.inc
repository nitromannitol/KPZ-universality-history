\noindent
Write $\bigoplus$ for a supremum or the log of an integral of
exponentials, with counting measure on $\Z$ or length on $\R$.
Put one random kernel on the two boundary lines of each unit
time strip. Add its scores on successive transitions and take
$\bigoplus$ over all finite walks from $p$ to $q$ to obtain $G(p,q)$.
Use the same kernel on a return. For forward transitions alone
this is ordinary kernel multiplication in the chosen arithmetic.

\begin{principal}[Proposed implication]\label{maintheorem}
Fix an interior speed $v$. Suppose that
\begin{description}
\item[(S)] the kernels satisfy the planar quadrangle inequality,
\item[(I)] they are i.i.d., stationary in space and use finite-range randomness,
\item[(N)] the typical rate $f(v)$ is below the best attainable rate $s(v)$,
\item[(T)] the one-strip size $X$ defined below satisfies $\E X^5<\infty$.
\end{description}
Then for some $A,H>0$ and $c\in\R$, writing
$p_n(x,s)=(nvs+A n^{2/3}x,ns)$, we should have
\begin{equation*}
 \frac{G(p_n(x,s),p_n(y,t))-nf(v)(t-s)-cA n^{2/3}(y-x)}
           {H n^{1/3}}\ \tod\ \DL(x,s;y,t)
\end{equation*}
in law locally uniformly on $s<t$ after interpolation, with
$\DL$ the standard directed landscape.
\end{principal}

\noindent
\textsc{Planarity.}
For two chords $ab,cd$ with four distinct alternating ends in
boundary order require
$K(a,d)+K(c,b)\ge K(a,b)+K(c,d)$.
For forward kernels this reads
$K(x,y)+K(x',y')\ge K(x,y')+K(x',y)$
for $x<x'$, $y<y'$.

\smallskip\noindent
\textsc{One observation.}
At opposite corners $D_x=\{(x,0),(x+1,1)\}$ take the best
penalized score in each orientation. Write $x_p$ for the space
coordinate of $p$ and set
\[
 X=\sup_{\substack{0\le x<1\\ J=K,K^\top}}
 \left|\bigoplus_{\substack{p\in D_x\\q\ne p}}
          \big\{J(p,q)-(x_q-x_p)^2\big\}\right|.
\]
Here $q$ ranges over the two lines. This uses one observation
point in each orientation for forward lattice kernels.

\smallskip\noindent
\textbf{Status. Theorem 1 is false with unrestricted returns.}
A cheap step can stay in a trap even with finite costs on
every edge. More generally, for \emph{any} countable list of
real-valued tests of finite patches, Theorem~\ref{thm:walks}
gives one law passing all their moments with no field limit.
For forward products the implication is open. We prove the
first-order and endpoint statements and give the additional
estimates that suffice.

\smallskip\noindent
\textbf{Applications proved in these manuscripts.}
These include useful i.i.d.\ first passage, ballistic deposition,
Poisson action and, at either temperature, arbitrary i.i.d.\
pairs of directed edge rewards with an exponential moment on
gains, at every speed satisfying (N) and (T). This includes beta.
The fifth moment alone on gains is open for vertices and edges.
The viscous extension uses a project draft.
No independent verification is claimed.
\clearpage
