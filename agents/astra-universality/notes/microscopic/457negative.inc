
\section{Upper bound on the same integral}\label{sec:upperarea}

We now work in the direction of sufficiency. Assume \eqref{fifth} and a quadratic contact, with an unbounded positive part. In particular \eqref{weakfive} holds. This section uses \eqref{fivegrowth} but no upper bound on $\Gamma(T)$ or convergence of fields. Use the experiments and notation of Section~\ref{sec:adjacent}. Write
\[
 \B_b=\{(\xi,\zeta):b\le\max(|\xi|,|\zeta|)<2b\},\qquad
 \B_b^-=\B_b\cap\{\min(\xi,\zeta)\le-b\}.
\]

\begin{theorem}\label{absolutearea}
Uniformly for the specified pairs and terminals,
\begin{equation}\label{marktotal}
                   \sum_{t,k}\E\int_{\R^2} W J\dd\xi\dd\zeta\le C .
\end{equation}
The part outside $[-b,b]^2$ tends to zero uniformly as $b\to\infty$. In fact for some $\kappa>0$,
\begin{align}
          \sum_{t,k}\E\int_{\B_b}J\dd\xi\dd\zeta&\le C b^5,
          &
          \sum_{t,k}\E\int_{\B_b^-}J\dd\xi\dd\zeta&\le C b^{5-\kappa}
                         \qquad(b\ge1).\label{twobands}
\end{align}
\end{theorem}

The first bound in \eqref{twobands} counts rows and integrates over a price difference. The saving in the second comes from a competitor to a large negative mark. It need only offer the better of the two continuations in the mixed row. We give the probability estimate for this argument first.

\subsection{The last part of a prefix}

Consider the ordinary experiment of duration $n=T-1$ with terminal $a-1$ obtained in Section~\ref{sec:adjacent}. Use coordinates in this shorter experiment through row $t$, and offer $y_{z+1}$ at station $z$ on that row. Thus $x\in\{k-1,k\}$ with $y_{x+1}=y_*=\max(y_k,y_{k+1})$ is a station at which the two disjoint prefixes can come together by the extra move. Break a tie in favor of the first. Use $\widehat d_{t,k}$ as in that section, with this $x$. All the events in the next lemma use only this shorter array, so they can be counted on a common sample for all $t$.

Take $b$ large and $\ell=\lceil b^{6/5}\rceil$. At $t\ge\ell$ call a prefix ending on row $t$ axial if among the preceding $\ell$ steps one of the two steps occurs at most once. Write $\widehat d^{\rm ax}_{t,k}$ for the normalized score restricted to at least one such prefix. For each $t,k$ let $\mathcal H_{t,k}$ be the following local test. For every path segment of length at most $\ell$ ending on row $t$ within three stations of $k$, with at most two steps different from some one step, the sum of its departure rewards differs from its length times $\E\eta$ by at most $b/16$. Only the rows strictly before $t$ occur in this test.

\begin{lemma}\label{axcount}
Fix $C_0<\infty$. The expected number of rows $t$ with some $\widehat d_{t,k}\ge-C_0 b$ and with
\begin{equation}\label{axexcept}
       t<\ell,\qquad\text{or}\qquad
       \mathcal H_{t,k}^c,\qquad\text{or}\qquad
       \widehat d^{\rm ax}_{t,k}\ge-C_0 b
\end{equation}
for that same $k$ is at most $C b^{3-\kappa}$ for some $\kappa>0$. Interpret the last two tests only at $t\ge\ell$.
\end{lemma}
\begin{proof}
Count the first $\ell$ rows directly. For a deterministic row $t$ and any interval of $O(b^{2.1})$ possible $k$, the probability of any failure of $\mathcal H_{t,k}$ there is at most $C b^{-1.6}$. In the enlarged interval through the last $\ell$ rows, the probability of any reward of absolute value above $b/\log^2 b$ is bounded by
\[
                 C b^{2.1}\ell b^{-5}\log^{10} b\le C' b^{-1.6}.
\]
Use \eqref{weakfive}. For clipped variables the total change in mean on a segment is $O(\ell(b/\log^2 b)^{-4})$. The bounded exponential inequality for centered independent sums gives probability $C\exp(-c\log^2 b)$ per segment at threshold $b/32$, since the variance sum is $O(\ell)$. Indeed at exponential parameter $\pm c\log^2 b/b$ each log moment is at most a constant times the squared parameter by the bounded exponential remainder and the second moment. There are only polynomially many such segments by the restriction to two deviations. This proves the estimate. We count the rows separately before taking expectations.

If $\mathcal H_{t,k}$ holds, the last $\ell$ steps of an axial prefix have centered score at most $-c\ell$. Indeed both $\psi_m(0)$ and $\psi_m(1)$ are positive by convexity and the local quadratic bound. The two axial shape values equal $\E\eta$. The deterministic terms of at most one exceptional step cost $O(1)$. This strict loss is larger than the errors in comparisons below.

\step{A short experiment}
If $n<b^{2.9}$ no probability estimate is needed. First consider $n\ge b^{2.9}$ with $S_n\le b^{1.01}$. In particular $n\le C b^{3.03}$. Except with probability $O(b^{-.15})$, all prefix scores from the two starts and suffix scores to the terminal, in centered units, are bounded above by $b^{.06}S_n$, retaining a penalty $c S_n$ times moving diameter in $w(n)$ units. Both full scores are at least $-b^{.06}S_n$ with this same exception bound. Use \eqref{fifthcharge} and \eqref{lowpower} with $p=9/2$, $\epsilon=1/10$ and the one-pair success from \eqref{meanangle}. It follows that every meeting station of a counted pair lies within $C b^{.06}w(n)\le C' b^{2.08}$ of moving position zero, since $b=O(b^{1/30}S_n)$. For this inference split at the extra move and use the diameter penalty on either prefix. For the axial test split off the last $\ell$ steps of a prefix and apply the same upper bounds before and after. The number of such segments is polynomial in $b$. The loss $c\ell$ contradicts the required normalized score since $b^{.06} S_n=o(\ell)$. The extra move changes the deterministic terms by at most $|m|$. Thus the expected number from these rows is at most $C n(b^{-.15}+b^{-1.6})$ by the one-row test. This proves the claim in this case.


\step{Choices at longer durations}
Now $S_n>b^{1.01}$. Use \eqref{descentunits} with $n$ in place of $T$. Let $N$ be the last index with $h_N\ge (C_0+1)b$. If $t_N<b^{2.9}$ the claim follows by counting at most $C t_N$ rows per final cell and using Proposition~\ref{nearcount}. Otherwise take
\[
                     l=\lfloor .003\log_R b\rfloor.
\]
For large $b$ we have $N>l$ and throughout $N-l\le i\le N$,
\begin{equation}\label{axrange}
      h_i\le b^{1.01},\quad b^{2.9}\le t_i\le C b^{3.03},\quad
                     b^{1.9}\le w_i\le C b^{2.02}.
\end{equation}
Indeed the heights grow by at most $R^2$ going back one step of the list. If $N\le l$ this would contradict the bound on $S_n$. Use \eqref{fivevol} and $w_i^2=t_i h_i$.

If the local test fails use the full family witnessing $\widehat d_{t,k}$. Otherwise take the axial subfamily witnessing $\widehat d^{\rm ax}_{t,k}$. For any such near subfamily the expected number of rows without either comparison on $N-l\le i<N$ is at most $C b^3 e^{-c l}$ by Proposition~\ref{nearcount}, since $t_N\le C b^3$. This gives a power saving. We check the rows with comparisons.

\step{Ordinary comparison}
For each $i$ in that range use the grid of Corollary~\ref{ordinarytransfer}. The tested position and all sites used by $\mathcal H_{t,k}$ are inside $E$. Indeed the rounding of the center costs at most $\tau t_i/10,w_i/100$ in the two coordinates. The final cell costs at most $t_N/100,w_N/100$ and the test a further $O(\ell)$ in each direction. Use $i<N$, \eqref{axrange} and $R^{-2}<\tau/10$. For each fixed $t$ in the smaller central time interval, the probability of any of the local failures in this central range of positions is at most $C b^{-1.6}$ by the one-row estimate. This is a test on $E$ itself. Multiplication by the sum of exterior probabilities costs just a constant, by Corollary~\ref{ordinarytransfer}. Thus the expected number of such rows is at most $C t_i b^{-1.6}$ at this level. We have not conditioned on a row selected by the paths.

If the local test passes, use integer cuts nearest to $t_P\pm .6t_i$. Fix the four stations there of a family of fitted pairs. All such stations and the intervening paths lie in the inner box. The upper estimates of the comparison at zero tilt give a bound $C h_i$ on every ordinary piece, including payment of the possible exceptional site, since $L\in\mathcal I_M$ is bounded. Split off an axial segment, which is strictly inside the cuts by \eqref{axrange}. Each of the two paths has an ordinary competing link with those fixed endpoints of centered score at least $-C h_i$ by the lower test and \eqref{weakquad}. Thus the normalized score of the axial subfamily subject to the fit is at most
\[
                      -c\ell+C h_i+C\log b<-2 h_N.
\]
Here the logarithmic allowance includes the choices of cuts, the arm containing the segment, its polynomial list of step sequences and the possible splits for the extra move. The unrestricted exterior contributions with the same cuts can be used for the lower comparison. Cut rewards can be kept with the same pieces for both estimates. The displayed bound contradicts the comparison.

\step{Boundary comparison}
Here the meeting station and both fitted paths during the tested interval are within $C w_i$ of a prescribed outside endpoint in moving coordinates. There are boundedly many such intervals of positions at this level. Count the local failures by the same one-row estimate without any conditioning. For the remaining rows take the nearer time boundary for one cut and a time on the opposite side of $t_P$ at distance between $.5 t_i$ and $.8 t_i$ for the other. We may use a bounded deterministic list for that cut by taking a grid with spacing $t_i/10$ based at the time boundary, rounded to integers. Both cuts are inside the fit interval. Its part inside the experiment can meet only one time boundary since $i\ge1$.

For each of these deterministic choices the following hold off probability $C b^{-.1}$. Every piece in the indicated window between the cuts has centered score at most $C b^{.06}h_i$. Also all ordinary links between the cuts in these windows have score at least $-C b^{.06}h_i$. Use the departure convention throughout, so splitting requires no additional payments. The first claim follows by \eqref{fifthcharge} on a fixed multiple of $t_i$, covering boundedly many spatial windows. The second follows by Lemma~\ref{fivereg} at this duration and Markov's inequality. The axial segment is again inside the cuts, possibly starting exactly at the initial cut. At the final boundary the extra move may occur at the very end. The actual position after the move is then the prescribed terminal, and there is no payment there. Thus the same comparison gives $-c\ell+C b^{.06} h_i+C\log b<-2h_N$. This leaves expected count at most $C t_i(b^{-.1}+b^{-1.6})$ at this level. By \eqref{axrange} summing over $O(\log b)$ levels gives the required saving.
\end{proof}

