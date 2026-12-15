
\section{Choosing the scales}\label{sec:select}

Here are finite uniform consequences of the profile argument. We keep the same label, cap, contact and definitions on the whole interval. All references to density count dyadic indices, not their corresponding durations.

\begin{proposition}\label{mark}
Fix $0<\lambda<1$. There are integers $L,M$ and $\pi>0$ with the following property. Take an interval $[k_0,k_1]$ of indices with $k_0\geq M$, cap admissible at $2^{k_0}$ and $S_{2^k}\ge M 2^{k\xi}$ throughout. Mark an index $k$ if all the following hold.
\begin{enumerate}
\item At $t=2^k$ the two signs \eqref{twosigns} at $b=v$ and the positive return \eqref{highreturn} hold with $c=p=1/L$ and $C=L$.
\item Each of $X,Y^*,Z^*$ gains at least one from $k$ to $k+L$. Require $k+L\leq k_1$.
\end{enumerate}
In any subinterval $(i,j]$ of length at least $M$ with $X_j-X_i\geq\lambda(j-i)$, at least $\pi(j-i)$ indices are marked. Consequently for some $c>0$,
\begin{equation}\label{threerise}
 X_j-X_i\geq\lambda(j-i)
   \quad\Longrightarrow\quad
           \min(Y_j-Y_i,Z_j-Z_i)\geq c(j-i)-C\,.
\end{equation}
\end{proposition}
\begin{proof}
Otherwise take $L\to\infty$, $M=L^2$ and $\pi\to0$, with violating intervals. Use the empirical laws in Section~\ref{sec:profiles} on those subintervals, keeping $Y^*$ computed from $k_0$. The mean first slope of the limit is at least $\lambda$ by telescoping. Thus some point of its support has positive first slope and satisfies all the almost sure and recurrent conclusions above. At this point all three slopes are positive, so the three required increases hold over a fixed length with strict slack. They persist nearby, and the two further requirements hold in a neighborhood with common constants for sufficiently large indices as proved there. That neighborhood has probability bounded below along the sequence. Discarding a fixed number of indices at the ends does not affect this bound.


Finally discard at most $L$ indices near $k_1$, a vanishing fraction. Since monotone gains persist at larger lengths, all remaining indices in the neighborhood qualify for large $L$. This contradicts the choice of $\pi$. To get \eqref{threerise}, select disjoint length-$L$ intervals starting at marks, losing at most $L$ marks at the end and a factor $L$ elsewhere. Use bounded differences of the monotone versions from the original coordinates.
\end{proof}


\subsection{Records of the count}
Use a choice of marks from Proposition~\ref{mark}. Let $N(k)$ count marks in $(k_0,k]$. For $0<\gamma<\pi$, retain a mark $k$ if it is a strict record of $N(k)-\gamma(k-k_0)$ starting at $k_0$. Equivalently,
\begin{equation}\label{densitypast}
             N(k)-N(i)>\gamma(k-i)\qquad(k_0\leq i<k)\,.
\end{equation}
The families are nested as $\gamma$ decreases. They have the following properties.
\begin{enumerate}
\item For a subinterval as in Proposition~\ref{mark} the number of retained indices in $(i,j]$ is at least $\pi(j-i)-\gamma(j-k_0)$. Indeed this is a lower bound on the increase of the running maximum, whose jumps are at most one.
\item If $k$ is retained, every suffix $(i,k]$ contains at least $(\gamma-\gamma')(k-i)$ indices retained with parameter $0<\gamma'<\gamma$. Use the same running maximum argument for $\gamma'$ and \eqref{densitypast} for each possible earlier maximizer at or before $i$.
\item For some $\kappa>0$ and all $h\in[2^{k_0},t]$ at $t=2^k$ retained,
\begin{equation}\label{pastpower}
          S_h/s+a_t/a_h+u_t/u_h\leq C(h/t)^\kappa\,.
\end{equation}
Select disjoint intervals at marks in \eqref{densitypast} and use \eqref{3mono} and bounded ratios for doubling.
\end{enumerate}

In the estimates below we take retained indices with $k\geq2k_0$ and $k$ sufficiently large. In particular $a_t+u_t\leq C t^{-\kappa/2}$ by \eqref{pastpower}. The same power bounds with a possibly smaller positive exponent hold for all $h\in[t^\sigma,t]$ for each fixed $\sigma>0$. Indeed for $h<2^{k_0}$ use \eqref{ratios} and admissibility at $h$ with changed constants. For $S_h/s$ the bound even holds for all $h\geq1$ up to $t$ by monotonicity.

\begin{corollary}\label{regular}
At every such retained $t$ the following estimates hold. For each fixed $D$,
\begin{align}
               t q(\pm D a_t)&\leq C_D s\,,\label{qtop}\\
               t q(\pm J a_t)&\geq D J s\qquad
                              \text{for some fixed }J\geq1\,.\label{qbottom}
\end{align}
For integer $h$ in any fixed compact range in $t$ units and $|y-vh|\leq D w$, the moment bound \eqref{anycost} holds. With suitable $B,p>0$ there is probability at least $p$ of a score at least $D s$ in a tube of radius $B w$ at that pair. The constants may depend on the range and $D$.
\end{corollary}
\begin{proof}
For \eqref{qtop} choose a sufficiently small fixed dyadic fraction $d/t$ so $c_2a_d\geq D a_t$, and use \eqref{oneq} at $d$. For any sufficiently large fixed $l$ find a mark at an index between $k-\lceil 2l/\gamma\rceil$ and $k-l$ by \eqref{densitypast}. At the corresponding earlier time $d$ the two signs hold and $u_d/u_t$ grows without bound with $l$ by \eqref{pastpower}. Thus Lemma~\ref{shortboth} applies. Testing at duration $t$ and displacements rounded from $vt\pm (2D+2)w$ gives \eqref{qbottom} by \eqref{anycost}, \eqref{qdef} and the point mean upper bound.

At the earlier mark use the trial \eqref{highreturn} repeatedly to fill at least the first third and at most half of the desired duration, taking $l$ large enough. Follow the contact velocity with rounding at each cut. The remaining link to the prescribed endpoint costs at most $C_D s$ with probability at least $1/2$ by \eqref{anycost}, with constant independent of $l$. The gain before it is at least $c(t/d) S_d$, arbitrarily large in $s$ units by \eqref{grow}. Use independence over the bounded number of slabs. Confine by \eqref{charge} as in \eqref{highreturn}.
\end{proof}

