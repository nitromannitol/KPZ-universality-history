
\subsection{All pairs on the two faces}

\begin{proposition}\label{boost}
At the retained indices as in Corollary~\ref{regular}, fix $D,H>0$ and an integer duration $h$ in a fixed compact range in $t$ units. Use moving windows of radius $D w$ around the same moving position on the two faces. The following bounds hold with constants depending also on this range, $D,H$.
\begin{enumerate}
\item With probability at least $1-Ce^{-c z^\theta}$ up to rapid error at $t$, every pair has score at least $-C z s$ in the strip of radius $C z w$ about this moving position, for $z\geq1$.
\item With probability at least $p>0$ every pair has score at least $H s$ in the strip of radius $C w$. The event can be chosen increasing in the favorable order, using only data in the strip.
\end{enumerate}
\end{proposition}
\begin{proof}
Use a chain of hull links as in \citet[Lemma \texttt{tails:chain}]{U}. We make the first and last steps long enough for clocks and growing caps. Fix $\sigma=\xi/4$ and take a power of two $d_0$ in $[t^\sigma,2t^\sigma]$. On the initial part use successive durations
\begin{equation*}
                   d_0,\ d_0,\ 2d_0,\ 4d_0,\ldots,d_*\,,
\end{equation*}
where $d_*$ is the largest power of two at most $h/16$. End each step of length $d$ on a fixed spatial grid of spacing $c_3 W_d$, rounded down to an integer in discrete space. For small fixed $c_3>0$ the hull at $d$ permits this from any start, by \eqref{widthtrue}. Always use the first grid point available in this way. Use the reversed construction from the other face.


All chosen grid points stay within $C_D w$ of the common moving position. Indeed each step moves by at most $C W_d$ in this frame and
\begin{equation}\label{geosum}
    S_d/s+W_d/w\leq C(d/t)^\kappa\qquad(t^\sigma\le d\le h)
\end{equation}
with a possibly decreased exponent, by \eqref{pastpower}, \eqref{ratios} and doubling. Every step except the very first in each direction thus has at most $C_D(1+t/d)$ possible pairs by \eqref{ratios}. At the end of each chain the number of possible stations is bounded.

On the first step every chosen pair can be joined at cost at most $C(1+B)d_0$ and moving radius $C d_0$ relative to its start, except for rapid error. Here put $B=0$ outside first passage. For lattice rewards take a prescribed path and use \eqref{earlytail}, and for costs use a coordinate path, allowing horizontal travel on an interior row. For clocks use the interior reach estimate, choosing the monotone path to its target, and then waiting. These bounds permit a polynomial union. For points the straight trial works simultaneously. The first cost and radius are $o(s)$ and $o(w)$ respectively.

For every other step require a score at least $-C z(t/d)^{\kappa/2} S_d$ within moving radius $C' z(t/d)^{\kappa/2}W_d$ from its start, choosing $C'$ large. By \eqref{pointtail} and \eqref{charge} the probability of failure over all these tests is at most
\begin{equation*}
          \sum_d C_D(1+t/d)
           \exp\{-c[z(t/d)^{\kappa/2}]^\theta\}
                        \leq C e^{-c' z^\theta}
\end{equation*}
up to rapid error. This uses the exponential absence bound on the hull for clocks. For sums the log contribution outside the tube is smaller than the threshold by at least one by increasing $C'$ and we allow a further unit of loss. Both chains have total loss and moving radius at most $C_D z s$ and $C_D z w$ by \eqref{geosum}.

It remains to connect the bounded lists in the middle slab. For item 1 use \eqref{anycost} and \eqref{pointtail}, confining in the same way. For item 2 take fixed $z$ giving success of the two outer chains with probability at least $1/2$. Use Corollary~\ref{regular} for each middle pair, increasing the gain to cover both outer losses. The simultaneous event has probability bounded below by positive association, and the outer tests are independent of this slab. All required confined tests are increasing and use only data in the indicated strip. In continuous space one can use directly the event of simultaneous success for the designated finite grid pairs and the deterministic first links. Concatenation is valid also for sums since each connection fixes the successive cut positions.
\end{proof}

