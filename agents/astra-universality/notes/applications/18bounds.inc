
\section{The variance, the width and the norm}\label{sec:improve}

We show that the additional hypotheses of Proposition~\ref{uvariance} follow from its first conclusion. In the proof, the lower bound with the loss in \eqref{prevariance} is used first to show that the artificial term $h^{1/16}$ can be neglected and then to locate enough heights at which a velocity sublevel contracts by a definite factor.

\begin{theorem}\label{utightvar}
For every useful distribution of finite nonnegative costs, $\mu_B$ for $B\in[B_0,\infty]$ have uniformly $1/2$-H\"older gradients on the unit circle and satisfy \eqref{straighttest}. For $B$ admissible at $h$ and $|d|\leq \mu_B(1,0)-\rho_*$, $\rho_*>0$, we have uniformly for $h$ sufficiently large
\begin{equation}\label{uallvar}
 c h\leq\E |Z^{B,d}(h)|^2\,,\qquad
 \left\|\max_{|i|\leq h}|Z^{B,d}(i)|\right\|_p\leq C_p\sqrt h
 \quad(1\leq p<\infty)\,,\qquad
 A_h^2\asymp w_h\,.
\end{equation}
\end{theorem}

\subsection{Spatial moments before comparing the scales}

Write $\Delta_h=A_h/w_h$, $s_h=A_h/h$ and $m(k)$ for the first dyadic height at least two with $w_{m(k)}\geq 2k+1$. For finite $B$ the scales are defined even below the range of admissible heights. There we can always use
\begin{equation}\label{smallcap}
 A_h\leq C B h\,,\qquad 1\leq w_h\leq C(h+A_h)\,,
\end{equation}
by \eqref{usubadd} and coercivity. We use $S(h)$ from \eqref{prevariance}.

\begin{lemma}\label{upropagate}
For $B$ admissible at $k$ and labels at fixed positive margin, $ck\leq m(k)\leq C k^3$, $w_{m(k)}\asymp k$ and
\begin{equation}\label{upropmom}
 \|Z^{B,d}(k)\|_p\leq C_p A_{m(k)}\qquad (1\leq p<\infty)\,.
\end{equation}
For $B$ admissible at $h$ and $N\geq h$, there is $1/2<\beta<1$ such that
\begin{equation}\label{uaexp}
 A_h^2\geq c w_h\exp(-C S(h))\,,\quad
 A_h\geq c w_h^{9/20}\geq c' h^{3/20}\,,\quad
 A_N/A_h\leq C (w_N/w_h)^\beta\,.
\end{equation}
\end{lemma}


\begin{proof}
\step{Relative growth}
We verify that M8.1 through (M8.6) apply, with the changes for atoms in Section F12 of \citet{U}. We give the details on the ranges because the probability estimates have been proved only with the admissibility condition. First, for $N\geq h$ with $B$ admissible at $h$, there is a $\zeta_1>0$ such that
\begin{equation}\label{urel}
 \Delta_h/\Delta_N\geq c
       \big(A_N/\max(A_h,N^\xi)\big)^{\zeta_1}\,.
\end{equation}
To use the contradiction proving (M8.1), if $h<N^{\xi/2}$ raise it to $\lfloor N^{\xi/2}\rfloor$. The denominator inside parentheses remains $N^\xi$ by \eqref{uwidth}, and the new ratio is at most a constant times the old one by \eqref{uratio}. There is no further change of law. At the levels
\begin{equation*}
 D r^{1/3}\leq K^j\leq D r^{2/3}\,,\qquad
 D=\max(A_h,N^\xi)\,,\qquad r=A_N/D\to\infty\,,
\end{equation*}
choose first dyadic heights with $A\geq K^j$. They exceed $h$, since for all heights below $N^{\xi/2}$ the cost scale is at most $C B N^{\xi/2}=o(N^\xi)$, and on the remaining range through $h$ it is at most $C A_h$. They are at most $N$ by \eqref{uratio} at the last dyadic height. Thus all fixed shifts in the block chosen in M8.1 use admissible heights, as do heights comparable to one of them. The proof of (M8.1) then uses exactly \eqref{uwidth}--\eqref{uratio} and the contradiction from (M5.2)--(M5.7) verified in the proof of Proposition~\ref{uscale}. In particular for the short strip the width ratio at a fixed earlier shift $-a$ is comparable to $K^{-a}$, and $N^\xi/A\leq r^{-1/3}$ on the block. This proves \eqref{urel}.


\step{Propagation to larger intervals}
Take $B$ admissible at $k$. By \eqref{smallcap} a width of order at least $k$ requires height at least $c k/B\geq k^{1/2}$ for large $k$, hence is in the admissible range. Now \eqref{uwidth} and \eqref{uratio} give the claims about $m(k)$, including comparison with the preceding dyadic height. The same holds for threshold $16r$ with $r\geq k$ in place of $2k+1$ and a label $e$ in the enlarged margin.

Use the proof of (M8.2)--(M8.3) at these heights. The comparison (M8.2) under $|e-d|\leq c A_h/w_h$ comes from \eqref{ucenter}, the affine change in score, the nonpositive free mean, and contraction of the convex mean sublevel. It applies uniformly at every earlier admissible height as there. In (M8.3), set $B_1=A_{m(k)}+k^{3\xi}=o(k)$. A constant times $B_1$ dominates all cost scales through $m(k)$, by \eqref{smallcap} up to $k^\xi$ and \eqref{uratio} afterwards. At this budget the first dyadic height with width $\geq2k+1$ is at least $ck$, since the number of stations is bounded by $C$ times the sum of height and budget. Thus the estimate at this height and the use of \eqref{urel} up to the first height $h_e(r)$ with width $\geq16r$ are at admissible caps. The conclusion is
\begin{equation*}
 A_{h_e(r)}(e)\leq C B_1(r/k)^{1-\delta}
 \quad\text{for}\quad |e-d|\leq c B_1/k\,,\quad r\geq k\,,
\end{equation*}
for some $0<\delta<1/2$. The proof gives exponent $(1+3\xi\zeta_1)/(1+\zeta_1)$ or each larger exponent less than one.

The propagation argument of M8.1 following (M8.3) now gives $\|Z^{B,d}(k)\|_p\leq C_p B_1$. To check its probabilistic inputs, reflect the calibrated rays of Proposition~\ref{urow} in the origin to visit later rows. At each tested height $h_e(r)$ the first hit has bounded speed and chord gradient close to the gradient for $d$ with rapid error by Corollary~\ref{angsum}. Open repair as in Proposition~\ref{urow} costs at most a power of $\log(2+r)$ for the $O(r)$ starts, hence $o(A_{h_e(r)}(e))$. The inequalities between values and the ordered crossing at the two extreme affordable displacements require only calibration. For the simultaneous score upper bound use \eqref{udiam} on a single interval, and for the two fixed lower bounds use \eqref{ulow}. Thus the implication there has failure at most
\begin{equation*}
 C\exp\big(-c z/A_{h_e(r)}(e)\big)+C_Jr^{-J}\,,
\end{equation*}
at threshold $3z$ for $z\geq C A_{h_e(r)}(e)$. The specified endpoint at the next step is shifted by a deterministic extreme displacement, so the count of at most $2^i$ choices in class $r=2^i k$ is unchanged. At every scale $r\geq k$ the cap stays admissible. For fixed $k$ the impossibility of indefinite propagation follows by \eqref{ubeta} and a polynomial union bound. This verifies the iteration, giving a tail at $uB_1$ bounded by $C e^{-cu^{\delta/8}}+C_J k^{-J}$ for $u\geq1$. Use the deterministic bound $C B k$ on the variable in integrating it.

\step{Removing the extra term}
At height $h$ choose $k=\lfloor c_0 w_h\rfloor$ with $c_0$ small so $m(k)\leq h$, by \eqref{uratio} at the last dyadic height. The cap is admissible at $k\geq c h^{1/3}$. By \eqref{prevariance} and the preceding bound,
\begin{equation*}
 \sqrt{k}\,e^{-C S(k)}
      \leq C(A_{m(k)}+k^{3\xi})\leq C'(A_h+k^{3\xi})\,.
\end{equation*}
Since $3\xi<9/20<1/2$ and $S(k)=o(\log k)$, this yields both lower bounds of \eqref{uaexp}, using $S(k)\leq C S(h)$. At $h=m(k)$ they absorb the extra term in $B_1$, giving \eqref{upropmom}. Finally $N^\xi\leq C A_N^{5/12}$, so $\max(A_h,N^\xi)\leq C A_h (A_N/A_h)^{5/12}$. Insert this in \eqref{urel} for the last assertion of \eqref{uaexp}, increasing $\beta$ toward one if needed.
\end{proof}


