
\section{Paths in a moving window}\label{sec:escape}

In preliminary units take a fixed compact set of endpoints with the time gap bounded away from zero. Equivalently we can take all grid pairs satisfying
\[
 |u_z|,|u_{z'}|\le C,\qquad |j|,|j'|\le Cn,\qquad j'-j\ge n/C .
\]
Use $C>1$. Every possible path lies in $B_n(C_1)$ for a fixed $C_1$. We use the centered aggregate of a family of paths with specified endpoints, with value $-\infty$ on the empty set. The logarithmic aggregate of a union of $k$ families is at most the largest aggregate plus $\log k$. We use this also as an upper bound for maxima.

\subsection{A consequence of convergence}

\begin{lemma}\label{escapeconverse}
For any real arrival array with the field limit in the array theorem, and any $M<\infty$, the probability that some grid pair as above has paths leaving $|u|\le R$ with centered aggregate above $-Ma$ tends to zero as $n\to\infty$ and then $R\to\infty$, in the sense of an upper limit. In particular with arbitrarily high probability restricting to this window changes no maximum, and changes each logarithmic sum by at most $e^{-a}$ for sufficiently large $n$ and fixed sufficiently large $R$.
\end{lemma}
\begin{proof}
Take two extra grid points on the moving axis by rounding, at times nearest to $-(C+2)n$ and $(C+2)n$. Write $P,Q$ for them. The centered scores $K(P,z)$ and $K(z',Q)$ are bounded below by $-La$ simultaneously except with arbitrarily small probability for large fixed $L$, by tightness. The same holds for all the original pairs.

At first exit a path visits a vertex $w$ with $R<|u_w|\le R+1/a^2$. Its contribution, aggregated with those having the same exit for this pair, is at most
\[
               K(P,w)+K(w,Q)-K(P,z)-K(z',Q).
\]
Indeed append arbitrary paths over the two extra intervals, and cut at $w$. The affine centering cancels exactly. In a logarithmic sum the appendings multiply the partition function and count distinct paths since the cuts are fixed. The possible exit vertices cost only $O(\log n)$ in the logarithm. At each fixed $R$ the two upper scores involve only compact sets away from equal times. By convergence and continuity their normalized sum is bounded above in the limit by the supremum of the corresponding landscape sum over $|u_w|=R$ and the compact time interval. Formally use the closed event inequality with $R\le |u_w|\le R+1$ and slightly enlarged time intervals. This upper bound tends to $-\infty$ almost surely as $R$ grows, by the parabolic bound of \citet[Corollary 10.7]{DOV}. Thus the asserted probability tends to zero. Taking $M>L+2$ proves also the restriction assertion, since a proportion at most $e^{-2a}$ can be discarded.
\end{proof}

This argument uses no estimate on scores at a time gap tending to zero. A split at first exit without the two extensions would require just such an estimate.

\begin{corollary}\label{tinyescape}
Under the same convergence assumption, take any one grid pair in a fixed bounded moving window of duration in $[\delta n/2,\delta n]$ and with moving positions tending to a common $u$, allowing the same varying $u$ at both ends up to $o(1)$. For fixed $\rho>0$, restricting to moving distance at most $\rho$ from $u$ changes the normalized score by at most $e^{-a}$ except with upper limiting probability at most $C_{m,\rho}\delta^m$ for every $m>0$. The upper limit is in $n$ at each fixed small $\delta$, uniformly over the indicated deterministic choices.
\end{corollary}
\begin{proof}
Extend the two faces as in the lemma, now by $\lfloor\delta n\rfloor$ layers each and at moving positions nearest $u$. The endpoints, times and scaled duration have convergent subsequences at fixed $\delta$. On such a subsequence each of the two exit scores, in the limit in preliminary units, has a parabolic term at most $-c\rho^2/\delta$ uniformly over possible exit times. For either join and for the whole pair the limiting parabolic term is zero. By \citet[Corollary 10.7]{DOV} the remaining terms are bounded by $Z C\delta^{1/3}(1+|\log\delta|)^2$ simultaneously, where $Z$ has all positive moments. Thus outside an event of probability $O_{m,\rho}(\delta^m)$ there is a gap greater than four for small enough $\delta$. Use the closed event inequality as before, leaving a gap of two, then absorb the entropy of the possible exit vertices. This proves the assertion also for moving choices, by subsequences. Constants may depend on the fixed window and the units.
\end{proof}

\subsection{Bounds for the fixed law}

Assume \eqref{basetest}. Use the basic scores of $\xi$ centered at $b=f(v), d=f'(v)$ and call them $K^0$. Thus $m=-d$. The homogeneous theorem applies. In fact \eqref{tailpower} holds with $r=6$ and $4<p<5$. We use the results of Sections~\ref{sec:powerlaw}--\ref{sec:powerfield}, in particular the uniform quadratic expansion and the bounds in a neighborhood of this label. They give the following estimates.
\begin{lemma}\label{paydistance}
With the grid pairs above the following hold.
\begin{enumerate}
\item There is $c_C>0$ such that, except with arbitrarily small upper limiting probability as $R_0\to\infty$, simultaneously for all dyadic $R\ge R_0$, paths reaching $|u|\ge R$ have centered aggregate at most $-c_C a R^2$ at every pair.
\item For fixed $M>0,\rho>0$ the aggregate of paths having two positions at most $\delta n$ time steps apart and at distance at least $\rho$ in moving coordinates is at most $-Ma$ at all pairs, with upper limiting failure probability tending to zero as $\delta\downarrow0$.
\end{enumerate}
\end{lemma}

\begin{proof}
\step{Excursions over the whole duration}
For $R>2C+2$ and $R\le C_2 a$, split at a first visit with $|u|\ge R$. Distances larger than $C_2 a$ are impossible for large fixed $C_2$ by bounded steps. At a positive visit tilt the prefix by $z=\kappa R/a$ with small fixed $\kappa>0$, and at a negative visit use $z=-\kappa R/a$. Uniformly for these changes the new label stays in the enlarged regular interval. Its velocity differs from $v$ by at most $C_3|z|$. Returning to the original label subtracts at least
\[
        |z|(R-C)a^2-C_4 n z^2\ \ge c_C a R^2
\]
by \eqref{qdef}, \eqref{curvp} and small enough $\kappa$. The starting interval over the possible times is covered at this tilt by at most $C_5(1+R)$ intervals of width $W_{\lceil 3Cn\rceil}$ at the new label. Indeed the shift of the frame is at most $C_6 R a^2$ and all widths are comparable to $a^2$. Use the upper estimate \eqref{chargepower} for all prefixes, at an allowance of a small fixed fraction of $c_C aR^2$. Use it at the original label for suffixes at their terminal ends. The combined probability of failure at $R$ is at most
\[
              C_7(1+R)\big(e^{-c_7 R^2}+n^{-\chi}R^{-6}\big).
\]
If needed reduce the exponent $\chi$ by a fixed factor. These bounds sum over dyadic $R\ge R_0$, and $O(\log n)$ for the cut is absorbed on decreasing $c_C$. Empty prefixes or suffixes have zero score.

\step{Short movements}
For item 2 first exclude large excursions at level $-(M+1)a$ by item 1, leaving room to combine the two path families. On the remaining fixed window cover time by overlapping slabs of length $\lceil 3\delta n\rceil$ so that every interval in question lies in at least one. Cover the moving positions by intervals of width comparable to $(\delta n)^{2/3}$. This takes $O_{R_0,C}(\delta^{-5/3})$ tests. On a piece with the two given positions, the diameter penalty in \eqref{chargepower} in units of $(\delta n)^{1/3}$ is at least $c\rho\delta^{-2/3}$. Thus in units of $a$ the upper bound is $-c'\rho\delta^{-1/3}$, except with upper limiting probability at most
\[
             C_{R_0,C}\delta^{-5/3}\exp(-c'\rho\delta^{-2/3}) .
\]
Here the polynomial tail term vanishes first at each fixed $\delta$. The two complementary pieces have normalized upper bounds tight from above by the same estimate at the whole duration with one end specified in its window. A union over the positions and times of the cuts costs $O(\log n)$ in the logarithm. This proves item 2.
\end{proof}

