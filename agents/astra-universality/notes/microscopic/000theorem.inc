\medskip
\begin{principal}
Use i.i.d.\ inputs. Fix a velocity $v$ and a score $G$ between points.
\begin{enumerate}
\item \textbf{Directed paths.} On $\Z^2$ take steps $(0,1),(1,1)$ and $0<v<1$. Maximize total reward or take the log sum of its exponentials over paths. Pay on arrival or departure using
\begin{itemize}
\item one nonconstant real reward $\eta$, excluding for maxima the closed percolation cone of top rewards \eqref{badcone}, or
\item a nonconstant positively associated pair $(\eta_0,\eta_1)$ on the two steps, so bounded increasing functions of it have nonnegative covariance. Assume $\E e^{c(|\eta_0|+|\eta_1|)}<\infty$ for some $c>0$. For maxima require the finite test \eqref{finitecheck}.
\end{itemize}
\item \textbf{First passage.} On the square lattice take minus the minimum total edge cost. Costs $\tau$ are finite and nonnegative. The atom at their infimum is below $1/2$ if the infimum is zero and below the oriented bond threshold otherwise. Use any direction, exchanging axes if needed. Put $B$ equal to the minimum of four independent costs, three for paths confined between the endpoint times, one for paths strictly between them except at the ends.
\item \textbf{Deposition.} At each ring of independent rate-one Poisson clocks on $\Z$, take the maximum of the current height plus one and both neighboring heights plus $a$, $0\le a\le1$. Use the height from a single initial site of height zero, all others at $-\infty$. Take $|v|<1$.
\item \textbf{Poisson action.} On $\R^2$ maximize the sum of bounded positive marks visited on an independent homogeneous Poisson process of positive intensity, less half the integral of squared velocity. Take $v\in\R$.
\end{enumerate}
Write $p_n(x,s)=(nvs+A n^{2/3}x,ns)$. Consider convergence in law, locally uniformly on $\{(x,s,y,t)\in\R^4:s<t\}$, for some $b,d\in\R$ and $A,H>0$, to the directed landscape $\DL$,
\[
 \frac{G(p_n(x,s),p_n(y,t))-nb(t-s)-d A n^{2/3}(y-x)}
      {H n^{1/3}} \ \tod\ \DL(x,s;y,t)\,.
\]
Interpolate linearly in each physical coordinate on the unit grid, using zero at unavailable entries.

Convergence holds for both Poisson rules and for the indicated pairs. Log-gamma, strict-weak and inverse-beta work at every $0<v<1$, also in the zero-temperature versions of Section~\ref{sec:solvable}, except that geometric strict-weak needs $v<\PP(\eta_0<0)$. For first passage the exact condition is $u^5\PP(B>u)\to0$ as $u\to\infty$. For a single directed reward convergence requires
\[
     \E[(\eta^+)^5]<\infty,\qquad u^5\PP(\eta<-u)\to0,\qquad
                         0<-f''(v)<\infty ,
\]
where $\eta^+=\max(\eta,0)$ and $f(w)$ is the limit in probability of $G((0,0),(\lfloor nw\rfloor,n))/n$ under the two tail tests. These conditions suffice if $\E[(\eta^+)^{5+\epsilon}]<\infty$ for some $\epsilon>0$. If $\PP(\eta>u)=O(u^{-6})$, the adverse tail test alone suffices. In all cases use $b=f(v)$ and $d=f'(v)$.
\end{principal}
\clearpage
