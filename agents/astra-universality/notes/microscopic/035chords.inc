
\section{Scores about a chord}\label{sec:chords}

From \eqref{volume}, \eqref{dwidth}, \eqref{cwidth} and \eqref{Wcost} we have $S_T\geq T^{1/5}$ for large $T$ in all the lattice rules and for clocks. For Poisson points we have $S_T\geq c T^{1/5}$. We may now use Proposition~\ref{mark} on every interval beginning at a sufficiently large dyadic index of admissibility.

At a retained time $t$ use units $t,w,s$ of duration, moving displacement and score as in Proposition~\ref{gradient}. Denote a duration, displacement and score in these units by $j,x,R$ respectively, using ratios also when $j$ is nonintegral. A box in these units specifies time and moving position. We seek bounds uniform over whole boxes, with no logarithm of the original scale. They will also control paths on scales much larger than the selected one.

\subsection{Uniform lower estimates at bounded ratios}

\begin{lemma}\label{allcuts}
Take a fixed bounded box and $0<c_0<C_0<\infty$. With probability at least $1-C e^{-c z^\theta}$ up to rapid error at $t$, each pair of ends there at duration in $[c_0,C_0]$ has score at least $-C z$ in the indicated units, using only the box enlarged spatially by $C z$. This holds for $z\geq1$, in either orientation. For Poisson rules allow both one-sided states at marks.
\end{lemma}
\begin{proof}
It is enough to connect arbitrary cuts to fixed interior time faces. Use faces on a grid with fixed dyadic time spacing less than $c_0/10$ in these units. Choose for each end a face towards the other end at distance between one and two spacings. For Poisson times first round inward to integer times in original units by waiting, losing $O(1/s)$.


In original time units let $d_0$ be as in the proof of Proposition~\ref{boost}. Decompose each connection to a chosen face into maximal aligned dyadic blocks. There are at most two blocks of each length, since among the children of any consecutive set of aligned parents only the two extreme parents can be partly covered. On the union of the short blocks of lengths below $d_0$, of total length less than $2d_0$, stay at the current station. Waiting or taking the vertical path costs at most $C(1+B+\log^2 t)d_0$ in original units with rapid error, using \eqref{earlytail} on the lattice rewards. This also bounds the displacement in original units.

On each block of size $d\geq d_0$ use the initial chain of Proposition~\ref{boost} to traverse the entire block, taking last step of size $d/2$, or just the first step when $d=d_0$. Each step lands on its grid and starts within a fixed enlarged spatial range by the following sum. A length $l$ occurs at most $C\log(2+t/l)$ times, and
\begin{equation*}
       \sum_{l\geq d_0\ {\rm dyadic},\,l\leq C_0 t}
               \log(2+t/l)(l/t)^{\kappa/2}\leq C\,.
\end{equation*}
Thus \eqref{geosum} bounds the total of absolute moving displacements of the chosen links by a constant in the selected units. The first steps work for arbitrary starts with rapid error as before. For every later step of length $l$ use the same thresholds as in Proposition~\ref{boost}. There are polynomially many tests in $1+t/l$, since there are at most $C(1+t/l)$ choices of aligned containing block of size at least $l$ in the box, and a step starts on the preceding grid. The displayed sum bounds the total cost and confinement radius by $C z$ in the selected units, with the same failure bound by exponential summation. At the fixed faces all landing positions are within a fixed enlarged spatial range. Apply Proposition~\ref{boost} there to the finitely many pairs of faces. This proves the assertion.
\end{proof}


\subsection{A deterministic pair over many selected units}

\begin{lemma}\label{longpair}
Fix $D<\infty$. For prescribed ends at integer cuts in original time with $j\geq1$ and $|x|\leq D j$, the score $R$ in the selected units satisfies
\begin{equation}\label{chordtail}
     \PP\{|R+j F(x/j)|>z j^{1-\eta}\}\leq C_D e^{-c_D z^\theta}
                                  + C_D e^{-c_D jt}\quad (z\geq1)\,.
\end{equation}
The last term accounts for absence in the clock rule.
\end{lemma}


\begin{proof}
For a fixed compact range of $j$ use Corollary~\ref{regular}, \eqref{pointtail} and \eqref{charge}, since $F$ is bounded on $[-D,D]$ by \eqref{locgrad} and $F(0)=0$. For larger $j$ set $h=jt$. Consider the convex function of moving displacement $y$ in $w$ units
\begin{equation*}
                G_j(y)=-\E\widehat K_h(vh+w y)/s\,,
\end{equation*}
linearly interpolated on the lattice and taken as $+\infty$ outside its domain. For clocks restrict to velocities in $[-v_0,v_0]$ and add a nonnegative quadratic of size at most $C e^{-ch}/s$ to make this function convex, as in the proof of Lemma~\ref{shortboth}. Convexity for the other cases was proved there. Since $G_j(y)\geq j F(y/j)$, for each fixed $J$ its conjugate satisfies
\begin{equation}\label{dualg}
       jF^*(p)-C_J j^{1-\eta}\leq G_j^*(p)\leq j F^*(p)
                                            \qquad(|p|\leq J)\,.
\end{equation}
For the lower bound use the preferred displacement at $m+a_t p$, whose loss in original units at that label is at most $C_J j^{1-\eta}s$ by \eqref{movetilt} and \eqref{qtop}. The deterministic change of score gives the formula.

Choose $J$ by \eqref{qbottom} so $F^*(\pm J)\geq(D+2)J$. For $j$ sufficiently large, the concave function $px-G_j^*(p)$ is negative at these two arguments and nonnegative at zero. Hence a supporting slope at $x$ must lie between them. A support exists by interiority and convexity, and at a support $G_j(x)=px-G_j^*(p)$. Thus $G_j(x)\leq jF(x/j)+C_J j^{1-\eta}$.

Set $p_0=F'(x/j)$. The centered value at $m+a_t p_0$ in $s$ units is exactly $R+j F(x/j)$. Its mean with the clock convention is at least $-C_D j^{1-\eta}$ by the preceding inequality. The positive tail at this label has the desired bound by \eqref{charge} and \eqref{movetilt}. Thus its expected negative part is at most $C_D' j^{1-\eta}$. Markov's inequality and \eqref{pointtail} give \eqref{chordtail}.
\end{proof}


\subsection{Uniform estimates on a larger box}

\begin{proposition}\label{bigbox}
Fix $D\geq2$ and $D_1>0$. At a retained time use the indicated units. Let $1\leq J\leq t^{D_1}$ and a prescribed box of time length at most $D J$ and width at most $D J$. For $z\geq1$ the following assertions hold simultaneously except with probability
\begin{equation}\label{boxfail}
               C\exp(-c (z J^{\eta/2})^\theta)
                   \quad\text{up to rapid error at }t\,.
\end{equation}
Here $C,c,\theta$ may depend on $D,D_1$.
\begin{enumerate}
\item For every piece within the time interval with either end in the box, as in Proposition~\ref{charged}, and all $|p|\leq D$,
\begin{equation}\label{lineupper}
                 R\leq -p x + j F^*(p)+C z J^{1-\eta/2}\,.
\end{equation}
\item At every pair in the box with $J/D\leq j\leq D J$, $|x|\leq D j$, the score satisfies
\begin{equation}\label{shapelower}
                 R\geq -j F(x/j)- C z J^{1-\eta/2}\,.
\end{equation}
\end{enumerate}
\end{proposition}
\begin{proof}
Test \eqref{lineupper} on a mesh of spacing at most $1/J$ including both ends of $[-D,D]$. It suffices to change $p$ so $px$ increases, using that $F^*$ is Lipschitz on this interval by \eqref{qtop} at $D+1$ and convexity. At each tested $p$ use \eqref{charge} at label $m+a_t p$ over an integer duration covering the box, of order $Jt$. In the new frame its width is $O_D(Jw)$ in original units by \eqref{change}. The new height is at most $C_D J^{1-\eta}s$ and the new width is at least $c_D w$. Hence a polynomial in $J$ of such tests with threshold at least $c z J^{\eta/2}$ suffices. This proves the first assertion by a union bound and the change of centering.


On any fixed bounded range of $J$, Lemma~\ref{allcuts} gives the second assertion. For large $J$ take a net with bounded spacing using integer multiples of $t$ for times and a grid of spacing $w$ rounded to stations, in moving coordinates. Connect each end inward to a prescribed net point at time distance between one and two units with displacement at most two units. All these connections cost at most $C z J^{\eta/2}$ by Lemma~\ref{allcuts} in polynomially many unit boxes. Use \eqref{chordtail} at every pair of net points that can result. Its center differs from the requested center by at most a constant since the two displacements and durations change by bounded amounts and $F$ is Lipschitz on a fixed enlargement by \eqref{locgrad}. These bounds and concatenation imply \eqref{shapelower}. We take $\eta\leq1/2$ throughout, decreasing the one in \eqref{grow} if necessary. Polynomials in $J$ are absorbed in the exponential estimates by decreasing constants. The cap remains admissible at the tested scales since $J\geq1$.
\end{proof}

