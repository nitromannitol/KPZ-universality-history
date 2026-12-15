
\subsection{Which directions have been covered?}

The pressure test is a test on the law. It can be written with only deterministic finite-dimensional integrals. For example let $P_l^0(m)$ be $l^{-1}$ times the mean \emph{uncentered} free score after adding $m$ times the displacement. It is an integral over the finite triangle of reachable sites. Then $P(m)=\sup_{l\ge1}P_l^0(m)$ by Section~\ref{sec:pressure} and the convergence at the start of Section~\ref{sec:powerlaw}. In \eqref{symmpower} it is enough to test $h=2^{-i}$ for all sufficiently large $i$, by convexity. This is still an infinite test. The next result separates the case where it can be dropped.

\begin{corollary}\label{poweriff}
Under \eqref{tailpower} with nonconstant rewards, use either aggregation and take the nonsaturated interior velocities (all interior velocities for sums). Each has a unique supporting label $m=-f'(v)$, with no other contacts at this label. If $r\ge6$, Theorem~\ref{powerresult} holds throughout. If $5<r<6$, the following are equivalent:
\begin{enumerate}
\item \eqref{symmpower} holds for some $1\le\sigma<r-4$.
\item $f''(v)$ exists, is finite and is strictly negative.
\item The convergence in \eqref{fieldresult} holds on finite lists of converging arguments in some fixed positive units with the plane of this contact.
\end{enumerate}
They hold on an open set of full Lebesgue measure in these velocities. The exceptional set has Hausdorff dimension at most $1/(r-4)$. On the open set we have the full Theorem~\ref{powerresult}. The maximum case can be compared to \citet[Theorem \texttt{th:r5main}]{YV}.
\end{corollary}
\begin{proof}
At each of the stated velocities all supporting labels have interior contacts and pass the saturation test, as discussed in Section~\ref{sec:floor}. Proposition~\ref{powerchange} gives uniqueness of the label. Any two distinct contacts at the same label would give a lower bound linear in $h$ on the symmetric pressure difference by testing these contacts at the two shifted labels. Then \eqref{symmpower} holds with $\sigma=1$, which implies \eqref{room} for a suitable $\beta$ by Section~\ref{sec:finitepower}, so Proposition~\ref{extendroom} gives unique contact, a contradiction.


Section~\ref{sec:finitepower} now gives the assertion for $r\ge6$ and the implications from item 1. Conversely, given item 2 test $P(m\pm h)$ at $v\pm c h$ with $c>0$ small. The second-order expansion of $f$ gives item 1 with $\sigma=1$.

\step{Two sequences of pairs suffice}
For the implication from item 3 take the arrival convention. At prescribed pairs, a bounded change in the number of paid layers costs $o_{\PP}(t^{1/3})$, since the sites that can occur in these layers form a list of bounded length. We only need tightness of the negative parts of $K_t(y)/t^{1/3}$ at $y$ nearest to $vt$ and $vt+t^{2/3}$. First,
\begin{equation}\label{twoneed}
                           S_t\le C t^{1/3}\,.
\end{equation}
Otherwise take $S_t/t^{1/3}\to\infty$ and $l\le t$ attaining the running maximum in \eqref{height}. Thus $b_l\sim S_t$ and $l\to\infty$. At the first pair with duration $l$, $K_l(y)^-/S_t\to0$ in probability by the assumed tightness. It is uniformly integrable by \eqref{lowpower} with $s=S_t$ and $p_0=1/2$. This contradicts the definition of $b_l$.


At the second pair use \eqref{lowpower} with $s=C' t^{1/3}$ by \eqref{twoneed} and tightness. Thus $\E K_t(y)\ge -C'' t^{1/3}$. By the mean shape bound and \eqref{qdef},
\[
                   t q(h)\ge h(t^{2/3}-1)-C'' t^{1/3}\,.
\]
For small $h>0$ take $t=\lceil (2(C''+1)/h)^3\rceil$ to obtain $q(h)\ge c h^2$. This gives item 1 since $q(-h)\ge0$. In particular the proof also covers an assumption of convergence on the arrival field with its usual interpolation, by taking the prescribed grid arguments within the converging lists.

\step{Exceptional directions}
Openness follows from Proposition~\ref{extendroom} and local inversion using \eqref{curvp}. On any compact interval of admissible labels let $v(m)$ denote the contact. It is continuous by the closed contact graph and increasing by the supporting inequalities. For $1<\sigma<r-4$, failure of item 1 implies that at infinitely many $h=2^{-i}$ the symmetric pressure difference at distance $2h$ is less than $h^{1+\sigma}$. This difference is at least $h(v(m+h)-v(m-h))$ by the supporting inequalities. Hence each failing $m$ lies infinitely often in a dyadic interval of length $h$ whose image has length at most $h^\sigma$. On each compact interval only $O(1/h)$ intervals are needed at that scale. The sum over all large $i$ of the $d$-th powers of the image lengths is finite for $\sigma d>1$. Cover by countably many compact intervals in the open label range and increase $\sigma$ to $r-4$ to conclude.
\end{proof}

