
\subsection{Useful laws}

Let $a$ be the essential infimum of $\tau$. A useful law, as in Section~\ref{sec:compcost}, has mass at $a$ less than $1/2$ if $a=0$, and less than the critical probability of oriented bond percolation if $a>0$.

The test of the entire argument on a law with zero costs, ties and infinite mean is in Section~\ref{sec:stress}.

\begin{theorem}[Conditional on the project inputs in Sections 14--25]\label{ufpp}
For every useful law the time constant is twice continuously differentiable away from zero, with locally H\"older second derivatives and strictly positive curvature of its unit circle. For every deterministic sequence of velocities $v_N\to v\in\R$, take $m_N=-f'(v_N)$, $m=-f'(v)$, and use \eqref{AB} with $D=D(m)$ from \eqref{uDlimit} and $\lambda=-f''(v)/2$. With $\tau$ capped at $M=\log^2(2+N)$, the joint convergence of Theorem~\ref{und} to one directed landscape holds for the plane and the two slab conventions, with the regularity and moments of Theorem~\ref{holder}. For the original costs all conclusions of Theorem~\ref{endpoint} hold. In particular plane convergence is locally uniform in law exactly when $\PP(\tau>u)=o(u^{-5/4})$. Even without this test the field converges locally in measure in law and on every finite list of converging deterministic arguments with limiting times strictly ordered.
\end{theorem}

\begin{proof}
Use \eqref{probmean} for the time constant in probability, \eqref{capsdiff} for the change of norm, and Theorem~\ref{utightvar} for the initial gradient regularity and \eqref{momrow}. Proposition~\ref{urow} in Section~\ref{sec:ubuse} gives the potential in \eqref{reflectpot} with the hard cap $B=M$. At every polynomial range of station distances $k$ the cap lies between two fixed positive multiples of $\log^2(2+k)$. Theorem~\ref{ubrownian} at those radii gives \eqref{pricepower} since a maximum with fixed additive prices is $1$-Lipschitz for the supremum norm. Thus all hypotheses of Theorem~\ref{und} hold on $|m|<A_0$. The computation after \eqref{reflectpot} gives the parametrization and $f''(v)=-1/P''(m)$. Homogeneity of the norm gives the asserted regularity off the origin, using rotations as well. For positive second coordinate $t$, its Hessian on a vector $(h,k)$ has quadratic form
\begin{equation*}
 \frac{-f''(x/t)}{t}(h-(x/t)k)^2\,,
\end{equation*}
strictly positive in each nonzero tangent direction. This gives the curvature assertion. Theorems~\ref{holder} and \ref{endpoint} now apply directly.
\end{proof}

