{\small
\noindent\textbf{Proved here.} The implication on page two and the applications marked P in Section~\ref{sec:guide}, using the companion proofs. \textbf{Open.} Deducing the estimates on page two from the four lines alone.
\par\noindent\textbf{Draft input.} The viscous application uses Yang's unverified work.
\par\noindent\textbf{Independent checks.} None. An author's check accompanies this paper.\par}

\begin{principal}[One law, one direction]\label{maintheorem}
Fix an interior velocity $v$. Write $z_n=(\lfloor nv\rfloor,n)$.
\begin{description}
\item[(S)] Aggregate additive finite-range scores over translation-invariant planar paths closed under concatenation and exchange of tails at crossings.
\item[(I)] Disjoint unit cells carry independent inputs of the same law $P$.
\item[(N)] For some $\epsilon>0$ and every fixed $l$,
$\PP\{G^{[l]}(0,z_n)>G(0,z_n)+\epsilon n\}\to1$.
\item[(T)] $\displaystyle\lim_{u\to\infty}\E\big[|W\vee(-u)|^5\ind_{\{|W|>u\}}\big]=0.$
\end{description}
Under \textup{(S,I,N)}, the following convergence holds if and only if
\textup{(T)} holds, subject to the estimates on page two. For some
$b,c\in\R$ and $A,H>0$, writing $p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
\[
 \frac{G(p_n(x,s),p_n(y,t))-nb(t-s)-cA n^{2/3}(y-x)}
           {H n^{1/3}}\ \tod\ \DL(x,s;y,t)
\]
in law locally uniformly on $\{(x,s,y,t)\in\R^4:s<t\}$ after grid
interpolation. Here $\DL$ is the standard directed landscape.
\end{principal}

\noindent
$G=G^P$ is the supremum or log integral of the exponential of the path
score. A segment reads only cells within fixed distance of its trace.
Exchanges preserve total score and the product of reference weights,
with a Markov reference for the integral. In $G^{[l]}$ take the
conditional essential supremum given all inputs within distance
$l$ of either endpoint. Thus (N) tests possible improvement in
the interior.
Interior means that scores per time stay tight in $\R$ at all nearby
velocities, allowing missing paths with probability tending to zero.

\smallskip
\noindent
\textsc{One signed observation.}
Draw $i\ge1$ with probability proportional to $i^{-4}$,
put $r=i^2$, $h=2^i$, and use concentric squares. Test free passage
in both directions between each station of the $r$-square and the
boundary at $2r$. If all scores lie in $[-h,h]$, set $W=0$.
Otherwise set $W=h$ if a passage between two distinct points of the
boundary at $4r$ scores above $h$, and $W=-h$ if none does.
All trials stay inside their square. Here $\vee$ denotes maximum.

\smallskip
\noindent
\textsc{Sharpness.}
A change of law on one cell can miss (N)
(Proposition~\ref{prop:bits}). No bounded sample works in general
(Theorem~\ref{thm:wall}). Only the losses are clipped in (T).
For i.i.d.\ paid vertex rewards the exact tests in a nonsaturated
direction are (T) and $0<-f''(v)<\infty$, where $f$ is the
limiting score per time. Automatic curvature at the fifth moment
is open.
\clearpage
