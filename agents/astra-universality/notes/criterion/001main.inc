{\small
\noindent\textbf{Proved here.} The criterion below in the range specified on page two, using the companion papers.
\par\noindent\textbf{Open.} The extension to general planar rules. The Gaussian application is conditional on Yang's unverified draft.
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
large fixed distance. Test each direction requested.

\smallskip
\noindent
For (T) take a box of independent radius $r\ge1$ of probability
$2^{-r}$, with ordinary inputs and bounded exterior data. Toss a
fair coin. Record the largest positive score through the box
between exterior stations, or minus the largest absolute score
of escape from its center in either orientation with a free exit.
The conventions below make both experiments precise.

\smallskip
\noindent
\textsc{Scope.}
The same test (N) detects percolation and conservation of probability.
Neither curvature nor a trial of the fluctuation scale enters the tests.
The proof requires the restrictions on the next page. In particular it
does not settle sufficiency at a bare fifth moment of a favorable
vertex reward. Section~\ref{sec:guide} lists the applications.
\clearpage
