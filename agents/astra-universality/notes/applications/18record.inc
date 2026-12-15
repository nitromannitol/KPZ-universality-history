\subsection{Loss and slope estimates at selected heights}

Use the records of M8.3. At a height $H$, put $A=A_H$ and $W=w_H$. For fixed $0<\alpha\leq1/8$ and $C_0\geq1$, $H$ is a \textbf{record} if
\begin{equation}\label{urecord}
 A_h\leq C_0 A(w_h/W)^\alpha\qquad(2\leq h\leq H)\,.
\end{equation}

\begin{lemma}\label{uloss}
At sufficiently large records with $B$ admissible at $H$, uniformly at a fixed label margin,
\begin{align}
 d_H&\geq c A\,,\label{udlarge}\\
 \PP\{\max_{i\in I} U_i^H\leq -F A\}&\geq c_{R,F}>0
       &&(\# I\leq R W,\ I\text{ an interval})\,,\label{ulossprob}\\
 H\psi_d(x)\leq D A\quad&\Longrightarrow\quad |f'(x)-d|\leq C_D A/W\,.\label{urecslope}
\end{align}
Here $F,R,D$ are arbitrary fixed positive constants.
\end{lemma}

\begin{proof}
For very early heights the record condition is automatic, since for $2\leq h\leq H^{1/100}$,
\begin{equation}\label{utrivial}
 A_h/w_h^\alpha\leq C B H^{1/100}
        =o(A/W^\alpha)\,,
\end{equation}
by \eqref{uaexp} and $W\geq c H^{1/3}$. Thus changing a record height by a bounded factor retains a record with a bounded change of constant, using \eqref{uratio} on the other heights. The same holds for label changes $\leq c A/W$ at $H$ by (M8.2) at all polynomially related earlier heights.

For small fixed $\epsilon>0$ take the first dyadic $s$ with $A_s\geq\epsilon A$. It is larger than $H^{1/100}$ and at most $H/2$ by \eqref{utrivial} and \eqref{uratio} at the last dyadic before $H/2$. We have $A_s\leq4\epsilon A$ by \eqref{usubadd} and $w_s\geq c_\epsilon W$ by the record condition. Thus $d_H=o(A)$ on a sequence is impossible by the short strip argument of Proposition~\ref{uscale} since $H^\xi=o(A)$. This proves \eqref{udlarge}.


By the bound on $d_H$ we have $\E(U_0^H)^-\geq c A$, and \eqref{ulow} bounds the second moment by $C A^2$. Thus $\PP\{U_0^H\leq -2\gamma_0 A\}\geq2\tau_0$ for fixed $\gamma_0,\tau_0>0$. Now follow the proof of (M8.8), beginning with the preliminary loss at $m=H$ as in Section F12 of \citet{U}. The small dyadic $u$ used to prepend the independent connector is obtained in just the same way as $s$. Its width is comparable to $W$, and the height $H-u$ has comparable scales. The argument of M8.3 on accumulating losses first finds a dyadic height $m_0$ with width of order $W/K$ for fixed large $K$, then maximizes $A_m/w_m^{\alpha/2}$ on dyadic heights up to $m_0$. Both are at least $H^{1/100}$ for large $H$ at fixed $K$, since $W/K\geq c_K H^{1/3}$ and $A_{m_0}\geq c K^{-\beta}A$ by \eqref{uaexp}. Here one uses \eqref{smallcap} at very early heights. To see that the maximizing height is a record with constant independent of $K$, first compare all heights at least $m^{1/100}$ by rounding to comparable dyadic heights using \eqref{uratio}, and use \eqref{utrivial} below that cutoff. Admissibility here follows with fixed enlarged constants, since $m\geq H^{1/100}$.


The calculation in M8.3 then gives $c_K W\leq w_m\leq C W/K$ and $A_m\geq c(w_m/W)^\beta A$. A fixed multiple of $W/w_m$ consecutive losses of size at least a constant times $A_m$ yield total loss at least $c K^{1-\beta}A$ as required there. The simultaneous exclusions of paths exiting a tube and of high paths in the last strip use \eqref{udiam} on comparable widths. All these events and the loss events increase with costs, so positive association applies. For the last repair at the fixed number of cuts, a violating path in the tube has normalized support deficit $o(1)$ by \eqref{adequate} and the upper bound on $A$ in \eqref{uwidth}. Use \eqref{gdef} and the multiple-cut statement in the proof of Proposition~\ref{urow}. The gaps are at least $c_K W\geq c'_K H^{1/3}$. This proves \eqref{ulossprob}.

For \eqref{urecslope} we may assume $D\geq1$. Use (M8.11)--(M8.12) with $e=(d+f'(x))/2$. In choosing the last dyadic height $h$ with $|e-d|\leq c_1\Delta_h(d)$ the cited proof can start at the first dyadic height at least $H^{\gamma/4}$. Indeed by coercivity $x$ is bounded, and
\begin{equation*}
 |e-d|\leq C_D (A/H)^\gamma\leq C_D' H^{-\gamma/3}\,,
\end{equation*}
by \eqref{gdef} at $x$ and a contact, whereas $\Delta_h\geq c/h$ by \eqref{uwidth} there. The cap is thus admissible at all needed heights. The comparison of scales at $d,e$ uses (M8.2) and \eqref{uaexp}, increasing $\beta<1$ to apply to both labels with these admissibility constants. The argument by the tangent at $x$ gives, when $L'=|e-d|W/A\geq1$,
\begin{equation*}
 A_H(e)/A\leq C_D(1+L')^{-\alpha(1-\beta)/(1-\alpha)}\,.
\end{equation*}
If $L'\to\infty$ at fixed $D$, the comparison of the two scores at $j_H(e)$ in the proof of (M8.9) now gives $U_0^H>-(4D+2)A$ with probability tending to one. This contradicts \eqref{ulossprob}. Strict convexity was not used.
\end{proof}


