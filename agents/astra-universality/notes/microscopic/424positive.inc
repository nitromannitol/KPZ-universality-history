\subsection{Bounds for the variance coefficient}

\begin{proposition}\label{gpos}
Uniformly on the given compact label intervals and in first passage with the fixed horizontal margin,
\begin{align}
      c\le\varsigma(m)&\le C\,,\label{sigmapos}\\
         R_t&\ge c\quad\text{at every large size}\,,\qquad
         R_t\le C\quad\text{at retained sizes}\,.\label{Rbounded}
\end{align}
The coefficient bounds include all caps, with $\varsigma_\infty=\sqrt{2\Gamma_\infty}$. The scale bounds use admissible caps.
\end{proposition}

\begin{proof}
At zero tilt, \eqref{jointilt} gives $J_t(0)=O(t^{-\chi})$. Choose two stations at distance at least $c w$ with $|Y_y|\le C$ and $\E(\widehat K_t(y))^-\le C s$. Take the extremes of $I_t$ by \eqref{preferhull}, \eqref{pointtail} and \eqref{widthtrue}, rounding to the nearest grid points for Poisson points, which costs $O(s)$ by shear and $w^2=8ts$. With probability at least $1/2$ both $H_y$ exceed $-C'$ for a fixed $C'$, since the absence probability in the clock case is exponentially small. Conditional on this event, the expected maximum is at least $c' g_t-C'$, by taking the two choices and using half the expected absolute normal difference. On the complementary event use the one trial of item 1 above and take expectation over $\B$ first. This gives
\begin{equation}\label{gup}
                          0\le g_t\le C\,.
\end{equation}

At retained $t$, Lemma~\ref{negative} and \eqref{meshfree} give $\E U_t(0)\le -c s$. Indeed we can take $d$ from \eqref{threecuts} at $m$ and $L_0$ dyadic comparable to $n^{1-1/128}$, satisfying \eqref{cutoffanc} and \eqref{thin} by \eqref{sratios}. Choose $\sigma$ sufficiently small. Thus $\E V_\infty(0,0)\le -c+o(1)$, since the grid can only decrease the supremum, the sum rule dominates its maximum, and the extra candidate has negligible effect by the lower trial. By \eqref{JGlocal} and \eqref{gup}, restrict both expectations to a large fixed $L$ at total cost below $c/4$. The difference in the two expectations with this restriction is at most $C\sqrt L g_t$. Consequently
\begin{equation}\label{gdown}
                          g_t\ge c\quad\text{at retained sizes}\,.
\end{equation}


For a large fixed $H$ replace a cap $B$ provisionally by $B'=\min(B,\log^2(2+H))$, allowing $B=\infty$. Use common constants with half the horizontal margin. At this cap or for rules without a cap, choose a retained $t$ between $H^{1/2}$ and $H$ by \eqref{manyret}. Equations \eqref{gdown} and \eqref{bothR} give $\Gamma(m)\ge c_\epsilon H^{-\epsilon}$ for every fixed $\epsilon>0$ at this choice. The error in undoing a change of cap is at most $C H^{-c'}$ by \eqref{gcap}. Take $\epsilon<c'$ and then one sufficiently large fixed $H$. This proves \eqref{sigmapos} uniformly, and \eqref{gup}, \eqref{gdown} now prove \eqref{Rbounded}.
\end{proof}

