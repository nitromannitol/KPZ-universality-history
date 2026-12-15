
\section{Which data determine a site weight}\label{sec:transfer}
For a given class and site allow, besides the original problem, the following options. Choose a mark of that site and permit a displacement by $e\in\{-1,0,1\}$ immediately after it, at any station, for zero centered score. Keep the same earlier and later rules and offers. The option is allowed without a label test. Call a route \textbf{relevant} if its total before lag in the original or one of these option problems is at least $M_J-4L_*$. This includes option values above the original maximum.

\subsection{An exact comparison}
Take two problems with the same $n,v$ and identify sites by translation of time and space. Suppose their time cells lie strictly inside the experiments. Use two common cuts bracketing these cells in relative coordinates, with corresponding nonempty finite windows of stations. The next observation is the analogue of \citet[Lemma \texttt{i:transfer}, Proposition \texttt{i:equal}]{AP} for the two weights in \eqref{pathmass}.

\begin{lemma}\label{transfer}
Suppose all relevant paths in both problems visit both windows and between them use a common region of identified states and clocks, including both states of each displacement. Assume the clocks and secondary data there and at the sites agree. Suppose in the earlier windows the best prefix values of each class in the second problem equal those in the first plus $a_J$, and in the later windows the best continuations equal those in the first plus a single $a_H$. Require finite values, the same assertion with separate constants for the secondary values among the primary maximizers, and uniqueness of selected paths. Then, with bars denoting the second problem,
\begin{equation}\label{exactweights}
 \bar M_J=M_J+a_J+a_H\,,\qquad
 (\bar X_{\bar o},\bar Y_{\bar o})=(X_o,Y_o)\,.
\end{equation}
\end{lemma}
\begin{proof}
For each fixed intervening piece with the required window ends and common data, using the best exterior portions gives a total difference of $a_J+a_H$. Applying this in both directions to optimizers proves the equality on $M_J$ and identifies the selected intervening pieces by the secondary comparison. Since selected paths continue identically from a common state, the first meeting test inside the site is determined by these pieces. This proves the equality for $Y_o$.

For the original or any option problem, under a constraint on its intervening part, if the best total reaches $M_J-4L_*$ in either sample relative to its own maximum, the two excesses over their respective $M_J$ agree. Indeed a maximizing constrained route transfers using the windows, so the reverse transfer applies too. Use constraints specifying an instantaneous step with source and destination, followed by one prescribed displacement. Compare $l=\Delta+u$ with $\bar l=\bar\Delta+u$ for $|u|\leq L_*$. The transferred lagged values differ by the same $a_A+a_H$ for both classes.

A candidate in \eqref{prepost} at or above $M-L_*$ has value before lag at least $M_J-L_*$. To test its pre-mark label allow the rival at the same source to take exactly the same step and displacement. If it ties or beats that value, it too transfers. Thus eligibility for $P_J$ is identical up to null lags. For $T$, take the best incoming step of a class at the specified destination and test the rival there with the same displacement. This tests just the post-mark label, since the winning prefix necessarily had the same pre-mark label. Consequently both truncated maxima defining each $\widehat R^J$ transfer up to the common constant. This also covers an empty test above the truncation. Integrating in $u$ gives the equality for $X_o$.
\end{proof}

\subsection{Removing the ends of the experiment}
In this section a logarithmic bound $L_n$ is allowed to increase as in Section~\ref{sec:shift}, while $L_*$ stays fixed. All the following simultaneous tests with logarithmic tolerances have failure probability smaller than every power of $n^{-1}$, for each specified problem.

By \eqref{logincrement} on the polynomial box $[-n^4,n^4]$ the continuation changes over one column by at most $L_n$, simultaneously at every time, including the two sides of marks. We also impose \eqref{Gmom} with $G\leq L_*/10$ and the word bound ensuring all reachable stations, also with one extra displacement, lie inside the box. For the latter, a jump splits a path into two searches, each bounded by \eqref{word} on a deterministic interval of length $N$ from each possible starting station in the box. Thus permitting the displacement at even an arbitrary time gives total at most $M_J+L_n$. Repair a relevant route by keeping the prefix before its displacement and using a best continuation without that displacement. This gives an original route of slack at most $4L_*+L_n$ for its own class, hence also for its own start. Its former suffix from the displaced state has at most that slack relative to a free continuation there. Use Corollary~\ref{coarse} for the repaired route and separately for the displaced suffix. The bounds apply also to all original paths with slack $L_n Q_{s_0}$ at scales $s\geq s_0\geq n^{1/4}$, using an arbitrary fixed input power of $\log n$.

For fixed $\vartheta>0$ there is $h_\vartheta>0$, independent of $\xi,\tau_0$ in the initial ranges, such that except with probability $C n^{-h_\vartheta}$ all original paths of slack at most $n^{-\vartheta} Q_N$ in one class have pairwise separation at most $n^{-h_\vartheta} W_N$ at every time at distance at least $N n^{-h_\vartheta}$ from the ends. Each pair shares a mark between $N/4$ and $N/3$. This also holds within the combined problem at lag zero with normalized offers. Indeed all starts are in $|P|\leq W_N$ about the line from zero for large $n$ by \eqref{timepower} since $\tau_0<\rho\xi$. The best free score from a zero-offer column is at least $-L_n Q_N$ by \eqref{slabupper}. Since offers are nonpositive, the tested paths have $A\geq-L_n Q_N$ and stay within $L_n W_N$ by that same bound. Apply the conclusion of Section~\ref{sec:common} with $H=n^{h_\vartheta}$, taking $h_\vartheta$ small enough that $H^L\leq\min(n^\vartheta,N)$.

Fix the parameters and the retained sites by
\begin{align}
 0<h_0&<\min(10^{-4},h_{1/1000})\,,\qquad
 \xi=h_0/100\,,\qquad \tau_0=\xi/200\,,\nonumber\\
 \mathcal O&=\{(j,i): n^{1-h_0/16}\leq j<N/2,\ |i|\leq n^3\}\,.\label{retained}
\end{align}
For radii use the dyadic list
\begin{equation}\label{radii}
 \D_n=\{2^j:n^{1-h_0/4}\leq2^j\leq n^{1-h_0/8},\ j\in\Z\}\,.
\end{equation}

\begin{proposition}\label{keep}
For some $c>0$,
\begin{align}
 \rr(\phi)&=\sum_{o\in\mathcal O}\E[X_o\phi(\Delta/Q)]+O(n^{-c})\,,\nonumber\\
 \E\phi(\Delta/Q)&=\sum_{o\in\mathcal O}\E[Y_o\phi(\Delta/Q)]+O(n^{-c})\,.\label{reduction}
\end{align}
Outside probability $C n^{-c}$, simultaneously at all retained sites with $X_o+Y_o>0$ and all $r\in\D_n$, every relevant option route is within $n^{-h_0/2}W_r$ of the column of $o$ at both states of its displacement. Every relevant original route is within this distance at each mark of the site.
\end{proposition}
\begin{proof}
By \eqref{spatialmax} on the initial window, $|\Delta|\leq L_n n^{\tau_0/2}Q$ outside an error smaller than every power, testing the zero offers. Hence the two paths supplied by a positive weight have slack at most $G+|\Delta|< n^{-\xi/40}Q_N$ in the combined problem by \eqref{timepower}. For $j\geq N/2$ this contradicts the common mark just proved with $\vartheta=\xi/40$, except on its error event, since their prefixes are disjoint. The same test gives a meeting of the two selected optimizers before $N/2$. For $j<n^{1-h_0/16}$ the transverse changes up to the contributing mark are at most
\begin{equation*}
 L_n W_{2 n^{1-h_0/16}}\leq C L_n n^{-h_0/80} W
\end{equation*}
by \eqref{coarsebd} at duration $2 n^{1-h_0/16}$ including its span. This precludes adjacent positions by \eqref{groups}. The word bound excludes $|i|>n^3$. Thus \eqref{fullresponse} and \eqref{totalmass} give \eqref{reduction} by Cauchy--Schwarz, decreasing the power to absorb logarithms.

For each class separately use the separation estimate with $\vartheta=1/1000$ on repaired routes and the two supplied paths. The relevant times are in the required range by \eqref{retained}, and positions change by at most $L_n$ columns during a unit interval by the word bound uniformly in the box. The comparison follows from $W_N/W_r\leq C n^{\xi+h_0/4}$ by \eqref{growthQ}. Rounding and the displacement of one column are absorbed by $n^{-h_0/2}W_r$ by \eqref{timepower}.
\end{proof}

\subsection{Reduction to two independent samples}
Take an independent barred experiment at the same $n,v$, with $\bar N=n^{1+\xi}$, starts $0,\lfloor W\rfloor$ and zero offers. Put
\begin{equation}\label{Gamman}
 \Gamma_{n,v}=\sum_{\bar o\in\bar{\mathcal O}}\E\bar X_{\bar o}\,.
\end{equation}
By \eqref{totalmass} and \eqref{reduction}, Theorem~\ref{response} follows once we prove, for some $c>0$,
\begin{equation}\label{toswap}
 \left|\sum_{o\in\mathcal O,\ \bar o\in\bar{\mathcal O}}
 \E\big[\phi(\Delta/Q)(X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o})\big]\right|
 \leq C n^{-c}\,.
\end{equation}
Indeed multiply out the independent sums using \eqref{reduction} also for the constant test in the barred problem. All logarithmic factors are absorbed by reducing the exponent.

