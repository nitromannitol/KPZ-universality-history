{\small
\noindent\textbf{Proved here.} The criterion below in the range specified on page two, using the companion papers.
\par\noindent\textbf{Also proved.} No bounded number of observations suffices for a tail test in general (Theorem~\ref{thm:wall}). The Gaussian extension uses Yang's unverified draft.
\par\noindent\textbf{Independent checks.} None. A whole-proof check by the author accompanies this paper.\par}

\medskip
\begin{principal}[Local passages]\label{maintheorem}
Fix an interior velocity $v$ and write $G$ for the score.
\begin{description}
\item[(S)] A homogeneous planar rule adds scores along paths and takes the maximum or log sum of exponentials over alternatives.
\item[(I)] Disjoint cells carry independent copies of one input.
\item[(N)] With probability tending to one, refilling the interior with allowed inputs can improve the score by a positive amount per unit length.
\item[(T)] The signed local passage $Z$ satisfies
\[
 \lim_{u\to\infty}\E\big[(Z^+)^5\ind_{\{Z>u\}}+u^5\ind_{\{Z<-u\}}\big]=0 ,
 \qquad Z^+=\max(Z,0).
\]
\end{description}
Under \textup{(S,I,N)}, the following convergence holds if and only if
\textup{(T)} holds. For some $A,H>0$ and $p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
\[
 \frac{G(p_n(x,s),p_n(y,t))-nf(v)(t-s)-f'(v)A n^{2/3}(y-x)}
           {H n^{1/3}}\ \tod\ \DL(x,s;y,t)
\]
in law locally uniformly on $\D=\{(x,s,y,t)\in\R^4:s<t\}$ after grid
interpolation. Here $\DL$ is the standard directed landscape and $f$ the
limiting score per time, which exists under the tests.
\end{principal}

\noindent
\textsc{Two experiments with the input law.}
In (N) keep the inputs within fixed distance of the two ends.
Compare the original score from the origin to $(nv,n)$, rounded on
the grid, with its conditional essential supremum over fresh copies
of all remaining inputs. The difference, best minus original, must
exceed $\epsilon n$ for some $\epsilon>0$ for every sufficiently
large fixed distance. Equivalently, test one finite product of the
input law by \eqref{oneblock} in the range on page two.

\smallskip
\noindent
For (T) take two squares of fixed radii $r$ and $2r$ about a
station, with $r=3$ for the elementary rules. Toss a fair coin for
passage out of or into the station with the other end free on the
inner boundary. Cap this score by the best score between points on the
outer boundary, allowing zero there. The result
is $Z$. A gain must survive continuation. A debt at an end is
charged even if it can be avoided in the interior.

\smallskip
\noindent
\textsc{Scope.}
The same test (N) detects percolation and conservation of probability.
Neither curvature nor a trial of the fluctuation scale enters the tests.
Outside the range on page two, two laws with likelihood ratio
between $1/2$ and $2$ can give opposite answers despite (N)
and the same shape. Theorem~\ref{prop:circuit} gives a sharp test
there with a random sample size. A bare favorable fifth moment
at vertices remains open. See Section~\ref{sec:guide} for the applications.
\clearpage
