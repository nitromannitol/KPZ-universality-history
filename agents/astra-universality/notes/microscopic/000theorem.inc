\noindent\textsc{Homogeneous inputs.} For a fixed law the following statement uses one test at the adverse endpoint. The favorable bound in the first rule is a sufficient restriction. Its sharp replacement is open here.

\medskip
\begin{principal}
Take one of the following scores $G$ between two points of the plane. Use independent identically distributed rewards or costs, or the stated Poisson law. Fix an indicated velocity $v$. Define $B$ as follows.
\begin{enumerate}
\item \textbf{Directed paths.} Take steps $(0,1),(1,1)$ on $\Z^2$. Maximize the sum of the arrival rewards, or take the logarithm of the sum of its exponentials over paths. Use nonconstant real rewards $\eta$ with $\PP(\eta>u)=O(u^{-6})$. Take $0<v<1$, excluding for maxima the oriented percolation cone of maximal rewards, including its boundary \eqref{badcone}. Put $B=\eta^-$.
\item \textbf{First passage.} Take minus the minimum total edge cost on the square lattice, with finite nonnegative costs $\tau$. The atom at the lower endpoint is below $1/2$ for endpoint zero and below the oriented bond threshold otherwise. Use any direction. For unrestricted paths put $B=\min_{1\le i\le4}\tau_i$ with independent copies. Use three copies for a closed strip and one for an open strip.
\item \textbf{Deposition.} At each ring of independent rate-one clocks on $\Z$, replace the height by the maximum of itself plus one and both neighbors plus $a$, $0\le a\le1$. Use the score from a single initial site and $|v|<1$. Put $B=0$.
\item \textbf{Poisson action.} Maximize the sum of bounded positive i.i.d. marks on visited points of an independent homogeneous Poisson process of positive intensity, less half the integral of squared velocity. Take any $v\in\R$ and put $B=0$.
\end{enumerate}
The field converges in law locally uniformly to the directed landscape if and only if
\[
                         u^5\PP(B>u)\longrightarrow0\,.
\]
Precisely, for some real $b,d$ and $A,H>0$, with $p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
\[
  \left(\frac{G(p_n(x,s),p_n(y,t))-nb(t-s)-d A n^{2/3}(y-x)}
      {H n^{1/3}}\right)_{s<t}
                      \ \tod\ (\DL(x,s;y,t))_{s<t}\,.
\]
Use linear interpolation in each physical coordinate on the unit grid. Under the test one can take $b=f(v)$ and $d=f'(v)$ for the asymptotic score $f$, with $f''$ locally H\"older and strictly negative.
\end{principal}
\clearpage

