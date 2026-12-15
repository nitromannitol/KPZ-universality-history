{\small
\noindent\textbf{Proved here.} The criterion below in the range specified on page two, using the companion papers.
\par\noindent\textbf{Also proved.} No bounded sample suffices for (T) in general (Theorem~\ref{thm:wall}). The Gaussian extension uses Yang's unverified draft.
\par\noindent\textbf{Independent checks.} None. A whole-proof check by the author accompanies this paper.\par}

\medskip
\begin{principal}[Local passages]\label{maintheorem}
Fix an interior velocity $v$ and write $G$ for the score.
\begin{description}
\item[(S)] A homogeneous planar rule adds scores along paths and takes the maximum or log sum of exponentials over alternatives.
\item[(I)] Disjoint cells carry independent copies of one input.
\item[(N)] With probability tending to one, refilling the interior with allowed inputs can improve the score by a positive amount per unit length.
\item[(T)] The signed local observation $W$ satisfies
\[
 \lim_{u\to\infty}\E\big[(W^+)^5\ind_{\{W>u\}}+u^5\ind_{\{W<-u\}}\big]=0 ,
 \qquad W^+=\max(W,0).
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
input law by \eqref{oneblock} for the elementary rules.

\smallskip
\noindent
For (T) draw $i\ge1$ with probability proportional to $i^{-4}$,
put $r=i^2$, $h=2^i$, and use concentric squares. Test free
passage in both directions between each station of the $r$-square
and the boundary at $2r$. If all these scores are in $[-h,h]$
set $W=0$. Otherwise set $W=h$ if a passage between two points
of the boundary at $4r$ scores above $h$, and $W=-h$ if none does.

\smallskip
\noindent
\textsc{Scope.}
For the elementary rules the test reduces to one fixed box.
Theorem~\ref{thm:wall} gives a rule with opposite answers for two
input laws of likelihood ratio between $1/2$ and $2$. The random
box test is exact there too. For arbitrary i.i.d.\ vertex rewards,
(T) and $0<-f''(v)<\infty$ together are exact. See Section~\ref{sec:guide}.
\clearpage
