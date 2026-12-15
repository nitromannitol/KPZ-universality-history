
\subsection{A test using only scores}\label{sec:past}

There is no need to find a stationary row separately in conditions 3 and 4. Under conditions 1 and 2 we can use differences from a common start far in the past. For fixed $t$ and $h>0$ let
\begin{equation*}
 Q_{t,h}^a(y)=K_{t-h,t}(a,y)-K_{t-h,t}(a,0)\,,\qquad
 V_{t,h}U(y)=\sup_x\{U(x)+K_{t-h,t}(x,y)\}\,.
\end{equation*}
Write $\|g\|_{[R]}=\sup_{|y|\leq R}|g(y)|$. We also allow a random initial profile depending on the kernel. This will matter for undirected distances.

\begin{proposition}\label{past}
Assume condition 1 and the composition assertion of condition 2. At each fixed $t$ there is a continuous pinned random profile $X_t$ such that for every $R>0$, $h\geq R^{3/2}$ and $|a|\leq h^{2/3}$,
\begin{equation}\label{pastbounds}
 \E\|X_t\|_{[R]}\leq C\sqrt R\,,\qquad
 \E\|Q_{t,h}^a-X_t\|_{[R]}\leq C\sqrt R\,(h/R^{3/2})^{-1/6}\,.
\end{equation}
The law of $X_t$ is independent of $t$. It has stationary increments of mean zero, and $X_t$ is independent of $K_{t,t+h}$ for each $h>0$. For fixed $t,h$, almost surely,
\begin{equation}\label{canonical}
 X_t=\pin V_{t,h}X_{t-h}\,.
\end{equation}
For every $C_0<\infty$, if $U_h$ is continuous and pinned with
\begin{equation}\label{Ucost}
 \E\|U_h\|_{[R]}\leq C_0\sqrt R\qquad(R\geq1)\,,
\end{equation}
then $\pin V_{t,h}U_h-X_t\to0$ in probability locally uniformly as $h\to\infty$, uniformly in all couplings of $U_h$ and $K$ subject to \eqref{Ucost}.
\end{proposition}

This argument concerns possible limits before knowing their law. For the directed landscape, uniqueness and attraction for stationary data are known in greater generality, including several slopes \citep[Theorem~2.1]{Bus}. Here the main estimate is the mean gap between two increments at the same terminal interval with different starts. The ordering gives a sign, so a bound on the mean function suffices.

\begin{proof}
Fix $t$ and write $g_h(w)=\E K_{t-h,t}(0,w)$. By spatial stationarity and the order inequality, $2g_h(w)\geq g_h(w-d)+g_h(w+d)$ for $d>0$. The function is continuous by Lemma~\ref{legs} and is therefore concave. For $h\geq1$, set $L=h^{5/6}$. On $[-3L,3L]$, \eqref{one} bounds $|g_h|$ by $C h^{2/3}$. Comparison to secants ending at $\pm 3L$ shows that $g_h$ is $C h^{-1/6}$-Lipschitz on $[-2L,2L]$. Consequently the nonnegative variable
\begin{equation*}
 Z_h=Q_{t,h}^{L}(1)-Q_{t,h}^{L}(-1)
       -Q_{t,h}^{-L}(1)+Q_{t,h}^{-L}(-1)\,,
\end{equation*}
has expectation at most $C h^{-1/6}$.

\step{A common cut}
Every function obtained by maximizing $K_{t-h,t}(x,\cdot)$ with arbitrary prices on $[-L,L]$ has its increments on $[-1,1]$ between the increments from $-L$ and $L$, provided it is finite. Indeed for an upper bound subtract from the value at the second terminal the competitor from the same start at the first. Every difference inside this supremum is at most the difference from $L$. Use the other terminal for the lower bound. In particular after pinning the distance between two such functions in $\|\cdot\|_{[1]}$ is at most $Z_h$. The difference of the two bounding profiles is nondecreasing and zero at the pin.


\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=.96cm,y=.9cm,>=Latex]
 \draw[gray] (-4.4,-1.6)--(-4.4,1.6) (-3,-1.6)--(-3,1.6) (0,-1.65)--(0,1.65) (3,-1.65)--(3,1.65);
 \draw[very thick] (0,-1.35)--(0,1.35) (3,-.52)--(3,.52);
 \draw[blue!70!black,very thick] (-4.4,0)--(-3.75,.25)--(-1.7,-.22)--(0,.71)--(.55,.26)--(1.25,.44)--(3,.49);
 \draw[orange!85!black,very thick] (-3,0)--(-2.3,-.45)--(-.65,-.38)--(0,-.74)--(1,-.22)--(2.3,-.65)--(3,-.43);
 \foreach \p in {(-4.4,0),(-3,0),(0,.71),(0,-.74),(0,1.35),(0,-1.35),(3,.49),(3,-.43)}
 \fill \p circle (1.8pt);
 \node[above left] at (-4.4,0) {$a$};
 \node[above right] at (-3,0) {$a'$};
 \node[right] at (0,1.35) {$L$};
 \node[right] at (0,-1.35) {$-L$};
 \node[right] at (3,.49) {$1$};
 \node[right] at (3,-.43) {$-1$};
 \foreach \s/\lab in {-4.4/{t-H'},-3/{t-H},0/{t-h},3/{t}}
 \node[below] at (\s,-1.65) {$\lab$};
\end{tikzpicture}
\caption{The two durations use the same last interval. When all maximizing splits on the intermediate line are in $[-L,L]$, increments over the right segment are bounded by the increments from the two ends of the thick middle segment.}\label{fig:commoncut}
\end{figure}

Take two durations $H,H'\in[2h,4h]$ and starts $|a|,|a'|\leq(4h)^{2/3}$. Compose at $t-h$ as in Figure~\ref{fig:commoncut}. With probability at least $1-C_m h^{-m}$ for each $m\geq1$, both compositions for $|y|\leq1$ can be restricted to $[-L,L]$. To see this, cover the intermediate line by intervals $[j,j+1]h^{2/3}$ for $j\in\Z$. Both durations on each side of the cut are comparable to $h$. The absolute errors from the parabolas on one such interval have $p$-norm at most $C_p h^{1/3}$ by \eqref{boxes}, uniformly also in the indicated terminals. The trial $x=0$ has deterministic loss at most $Ch^{1/3}$. For a split on an interval meeting the complement of $[-L,L]$ and $h$ large, $|j|\geq h^{1/6}/2$ and the deterministic loss is at least $c j^2 h^{1/3}$. Thus the failure bound follows by summing $C_p|j|^{-2p}$ with $p>3m+1$. The same argument at infinity implies attainment on compact sets of terminals in a common finite random window, so composition passes from fixed terminals in a countable dense set to the entire interval by continuity.

The two profiles $Q_{t,H}^a,Q_{t,H'}^{a'}$ therefore differ by at most $Z_h$ in $\|\cdot\|_{[1]}$ on the success event. On the full space their norms have second moments at most $Ch^{2/3}$ by \eqref{boxes}. Using Cauchy--Schwarz on the exceptional event gives
\begin{equation*}
 \E\|Q_{t,H}^a-Q_{t,H'}^{a'}\|_{[1]}\leq C h^{-1/6}\,.
\end{equation*}
The same bound with a larger constant holds for $1/2\leq h\leq1$.

\step{The limit of the profiles}
The bound sums on doubling the duration. Thus $Q^0_{t,H}$ converges in first mean on $[-1,1]$, first along powers of two and then along all durations tending to infinity. The estimate relative to this limit is $C H^{-1/6}$ for $H\geq1$ and $|a|\leq H^{2/3}$. The limiting supremum has expectation at most $C$, by the estimate at $H=1$. For $[-R,R]$ repeat this argument with the field $M^{[R^{3/2}]}$. It satisfies the same hypotheses with identical constants. This gives a consistent continuous limit $X_t$ on the line and proves \eqref{pastbounds}. Translation in time preserves the law. Translating the terminal window and repinning changes the start relative to that window by a bounded amount, which leaves the limiting law unchanged by the estimate for $a$. Hence the increments are stationary. Their mean is zero by the Lipschitz bound on $g_h$ on expanding intervals. Independence from $K_{t,t+h}$ follows by taking the limit from each fixed past interval.


\step{Evolution}
For every $R>0$ and $H>0$,
\begin{equation}\label{pastpositive}
 \E\sup_{|x|\leq R}(Q_{t,H}^0(x))^+\leq C\sqrt R\,.
\end{equation}
For $H\geq R^{3/2}$ use \eqref{pastbounds}. Otherwise cover the interval by at most $C R/H^{2/3}$ intervals of length $H^{2/3}$. By \eqref{boxes}, dropping the nonpositive parabola and bounding the maximum in second norm by the square root of the sum of the second moments gives \eqref{pastpositive}.

For fixed $h>0$ compose the profile from start zero at $t-h-H$ through $t-h$. On a fixed compact interval of terminals, sites outside $[-R,R]$ can be discarded with probability tending to one uniformly in $H$ as $R$ increases. Indeed on dyadic annuli of radius $S\geq R$ the last kernel has loss at least $c_h S^2$, except with summably small probability by \eqref{boxes} and the covering there. The positive part of the incoming profile costs at most half that loss except with probability $C_h S^{-3/2}$ by \eqref{pastpositive}. The trial at zero gives a common finite lower bound. These arguments give the same assertion and continuity of the output with input $X_{t-h}$ by \eqref{pastbounds}. We can thus pass to the limit in probability in the pinned compact maxima and then increase $R$. This proves \eqref{canonical}.

\step{Coupled inputs}
For $h$ large and terminals $|y|\leq1$ compare $\pin V_{t,h}U_h$ to $Q^0_{t,h}$. On dyadic annuli of radius $S\geq L=h^{5/6}$ the cost of the kernel is at least $cS^2/h$ in absolute value with negative sign, except with probability tending to zero by the same sum over $j$ as for the common cut. By \eqref{Ucost} the chance of an offset above half this cost anywhere in the annuli is at most
\begin{equation*}
 C C_0\sum_{i\geq0}h(2^iL)^{-3/2}=O_{C_0}(h^{-1/4})\,.
\end{equation*}
The trial at zero has supremum of its absolute score of order $h^{1/3}$ in first norm, whereas $L^2/h=h^{2/3}$. Thus both maxima can be taken in $[-L,L]$ with probability tending to one. Their distance after pinning is at most $Z_h$ there. This proves the comparison on $[-1,1]$. Scaling by fixed $R\geq1$ preserves \eqref{Ucost} and extends it to every compact interval.
\end{proof}

\begin{corollary}\label{pasttest}
In Theorem~\ref{ct} conditions 3 and 4 may be replaced by the following tests at every subsequential limit $K$. With $Q_h=Q^0_{0,h}$ require
\begin{equation*}
 \liminf_{h\to\infty}\E(1\wedge|Q_h(1)|)>0\,,
\end{equation*}
and for every list of condition 4 require
\begin{equation*}
 \lim_{h\to\infty}
 \E\left[(Q_h(z)-Q_h(y))(G_c(Q_h)-G_d(Q_h))\right]=0\,,
\end{equation*}
where $G_c(Q_h)$ uses $Q_h$ in place of $X$. Then the variance parameter is $D=-2\log\lim_{h\to\infty}\E\cos Q_h(1)$.
\end{corollary}
\begin{proof}
By Proposition~\ref{past} the law of $X_0$ satisfies the invariance requirement. The first test gives nonconstancy since the mean is zero. The second passes to $X_0$ by first-mean convergence and boundedness by $|c-d|$ of the difference of maxima. Apply Theorem~\ref{ct} and the characteristic function of a centered Gaussian.
\end{proof}

Both tests can be checked directly on the original scores. Use the corresponding $Q_h$ with $K^n$ in place of $K$, clipping the increment at $\pm M$ in the second test. For fixed $h,M$ these are bounded continuous tests. It suffices to have a strictly positive successive lower limit in $n$ and then $h$ for the first test, and a vanishing successive upper limit in $n$, then $M$, then $h$ for the absolute expectation in the second. Indeed on passing to each limiting field one removes the clipping by integrability for fixed $h$.

