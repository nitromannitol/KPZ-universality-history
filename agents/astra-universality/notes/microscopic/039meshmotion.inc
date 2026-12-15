
\subsection{Consequences for the matrices}

Use the same mesh and $n,d$ as in Proposition~\ref{approxcut}. At any retained $r\in[d,n]$, possibly from another one of the fixed parameter choices, put $s_r=S_r$ and use units $r,W_r,s_r$. In particular $u_r\le C u_d$. Statements in a polynomial spatial range below use stations of magnitude at most $n^3$, allowing all paths from them and additional shifts of order $O(n)$.

\begin{corollary}\label{meshang}
Simultaneously with rapid error the following hold for each such $r$.
\begin{enumerate}
\item Take any matrix path from a prescribed station with score within $E s_r$ of the free value, $0\leq E s_r\leq n^3$. The same estimates hold for such a path between prescribed stations if the whole duration is at least one in these units and the whole chord velocity in these units is bounded by a fixed constant. Every subarc of duration $j$ has moving displacement and score bounded in absolute value by
\begin{equation}\label{allmove}
                  C(j+E+\Lambda)
\end{equation}
in the indicated units. If $j\geq C(E+\Lambda)$ the bound is $C j$. For prescribed ends this second bound has a constant allowed to depend on the whole velocity bound.
\item The free value in original units changes by at most $\Lambda S_r$ on changing the prescribed station by at most $W_r\log^{C_0}(2+n)$, for each fixed $C_0>0$. It also changes by at most $\Lambda S_r$ on an independent redraw of any prescribed consecutive portion of duration at most $4r$ with endpoints at cuts. These statements hold at both orientations of the free value. They hold also on maximizing against any fixed initial offers.
\end{enumerate}
\end{corollary}


\begin{proof}
In these units use \eqref{lineupper} and \eqref{shapelower} with $H=\Lambda$ as in the preceding proof. For a piece between cuts its score is at most the true score between its ends. The lower bound required of this piece follows by substitution when its velocity is in any fixed compact range and its length at least one. Indeed its matrix optimum is within $(n/d)\Lambda$ in original units of the true value by \eqref{meshnear}, since $u_r\leq C u_d$. This error is $o(S_d)$ because $S_d\ge c d^{1/5}$ and $d\ge n^{31/32}$. Use \eqref{meshfree} for the free trial. The possible additional moves in the clock case are excluded by Proposition~\ref{approxcut} and these lower bounds at the whole duration. For whole durations less than $r$ use \eqref{charge} and \eqref{pointtail} at the preferred displacement for free values.


Apply Lemma~\ref{descent} with the stated $E$ and gap at most four. For prescribed ends when the whole duration lies between one and $C(E+\Lambda)$, use \eqref{lowerchord} on the whole and the short-arc argument there. This proves item 1.

If the free experiment has duration at most a fixed power of $\log n$ in these units, use the two free bounds \eqref{charge} and \eqref{pointtail} with \eqref{grow} and \eqref{meshfree}, giving absolute values bounded by $\Lambda$. Otherwise use a piece from a maximizing path covering the changed portion, or starting at the changed endpoint. Take its duration between $L$ and $2L$ for a sufficiently large fixed power $L$ of $\log(2+n)$, depending also on $C_0$. Such a piece is available if the free experiment has duration at least $3L$, with fine gaps at most four. Its displacement and score are $O(L)$ by item 1, so after the possible shift we can use a new matrix connection at loss at most $\Lambda$ by \eqref{shapelower} and \eqref{meshnear}, allowing the redrawn field where relevant. Reverse the comparison. The bounds are simultaneous over grid points, so maximizing with offers preserves them. All the estimates hold for polynomial lists of individual redraws by a union bound.
\end{proof}

We record explicitly a second consequence. A matrix score on a piece between cuts separated by at most $4r$, at or above $-H S_r$ in original units, with $1\leq H\leq n^2$, has moving displacement at most
\begin{equation}\label{pathrange}
                      C(H+\Lambda) W_r
\end{equation}
simultaneously with rapid error. Indeed use \eqref{charge} in a slab of length $4r$, with the displacement test for the undirected walk. This also bounds every intermediate fine-cut displacement of that piece at the same order. To see this, upper bound the two subpieces separately and use their sum. Every entry used can therefore be computed within another $R_0$ of this range, by \eqref{starttube}. Estimates of the form \eqref{pathrange} require only $d\leq r\leq n$ without retention at $r$.

