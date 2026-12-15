
\section{Estimates from disjoint time intervals}\label{sec:intervals}
For a fixed site $o=(t_o,x_o)$ write $P_o(x,t)=x-x_o-v(t-t_o)$ and at radius $r\in\D_n$ use coordinates
\begin{equation}\label{coord}
 u=(t-t_o)/r\,,\qquad y=P_o(x,t)/W_r\,,\qquad
 \text{score}=A/Q_r\,.
\end{equation}
These units use the actual time and position, with no rounding unless specified. The estimates in this section follow the nested intervals and contraction arguments of \citet[Lemmas \texttt{l:joined}, \texttt{l:freq}, \texttt{l:center}, \texttt{x:freq} and Proposition \texttt{l:compact}]{AP}. We detail how to join the estimates when short connections need not exist.

Write $\chi(s,r)=\max(s/r,r/s)$. Choose
\begin{equation*}
 \zeta<\zeta_2<\zeta_3<1\,,\qquad
 0<\kappa<\rho/(20(\alpha_++2))\,,\qquad 2^{2\kappa}\zeta_3<1\,,
\end{equation*}
with $\zeta$ as in Proposition~\ref{doubling}. Put $L=2^{\lfloor0.9\log_2 n\rfloor}$ and $l_0=n^{1/100}$. On each side of $t_o$ take the intervals in absolute time distance
\begin{equation}\label{shells}
 [0,L]\,,\quad [L,2L]\,,\quad [2L,4L]\,,\quad\ldots\,,
\end{equation}
up to and including the first that reaches $16n^{1.01}$. Extend the clocks independently as needed. At fixed deterministic cuts use the almost sure absence of marks. The length of an interval $I$ is $h_I$.

In each interval take the tests of Proposition~\ref{moving} with small fixed relative error $\eps_1$, origin $P_o$, and include the presence test for $l\geq l_0$, $|P_o|\leq 2n^5$ at both ends. At radius $r$ require presence and
\begin{equation*}
 Z_I\leq Z\chi(h_I,r)^{\lambda_0}\,,
\end{equation*}
for all intervals and a parameter $Z\geq1$. Take $\lambda_0>0$ sufficiently small below. We refer to these requirements as the interval tests at level $Z$. They are defined also for modified samples using the least integer bound in Proposition~\ref{moving}.

\begin{lemma}\label{joined}
For each fixed $\eps>0$ we can choose $\eps_1,\lambda_0$ so that on the interval tests the following holds. Let $L\leq s\leq8n^{1.01}$ and $L\leq l\leq 2s$. For states $X,Y$ within time distance $s$ of $o$, put
\begin{equation*}
 H_s=2+(|P_o(X)|+|P_o(Y)|)/W_s\,,\qquad
 V_0=\chi(s,r)^\kappa(1+s/l)^\kappa\,,\qquad
 E=C(Z+\log H_s)^C V_0 Q_l\,.
\end{equation*}
The bounds \eqref{movelinear} and \eqref{moveupper} hold with this error $E$, centering $P_o$ and relative error $\eps$. The bound \eqref{movelower} holds with an actual path for $|w|\leq u_*l/2$ and $|P_o(X)|,|P_o(Y)|\leq n^5$.
\end{lemma}
\begin{proof}
Cut at interval boundaries. Only the two end pieces can be partial. For piece durations $l_i$ write $b_i=\max(1,l_i)$. Then $\sum_i(b_i/l)^\nu\leq C_\nu$ for each fixed $\nu>0$ by geometric summation. Use the mark count at one for the cost upper estimate on durations below one. Indeed both the score and $D(l_i,w_i)$ for transverse increment $w_i$ are bounded in absolute value by $C$ times one plus the mark count, since the extended derivative is bounded. Use the linear estimate at one for the linear bound on these pieces.

Put $T=\sum_i |w_i|/W_l$. Intermediate offsets are at most $C(H_s+T)W_s$. We have $h_{I_i}\leq s$, $W_s/W_{b_i}\leq C s/b_i$, $Q_{b_i}/Q_l\leq C(b_i/l)^\rho$ and $Z_{I_i}\leq Z(\chi(s,r)s/b_i)^{\lambda_0}$. Hence for each fixed $\theta>0$ the sum of the errors is at most
\begin{align*}
 C(Z+\log(H_s+T))^C V_0^{1/3}Q_l
 &\leq\theta T Q_l+C_\theta(Z+\log H_s)^{C_\theta}V_0 Q_l\,.
\end{align*}
Indeed choose $\lambda_0$ so its product with the exponent in Proposition~\ref{moving} is below $\kappa/4$. Bound the logarithmic factors in $s/b_i$ by a power $\kappa/12$ with a constant and sum $(b_i/l)^{\rho-\kappa/3}$. For the last inequality use $(\log(2+T))^C\leq C'(1+\sqrt T)$.

The linear penalties control both $c T Q_l$ and $c D_v(\pi)/Q_l$ by summing spans. For the second estimate convexity gives $\sum_i D(l_i,w_i)\geq D(l,w)$, including zero durations by limits. Also
\begin{equation*}
 \sum_i D(l_i,w_i)\geq c T Q_l-C Q_l\,,
\end{equation*}
since $e(z)\geq c|z|/Q_l$ for $|z|\geq u_l$ by \eqref{bothcost} and convexity. Increments with smaller relative velocity sum in absolute value to at most $W_l$. Choose $\eps_1<\eps/4$, using a small fraction of this last bound to absorb the term with $\theta$.

For the lower bound wait on end pieces shorter than $l_0$ and follow the chord of the remaining duration, rounding columns at cuts. At least $l-2l_0$ time remains and all chord velocities differ from $v$ by at most $u_*$ after rounding since $l_0/L\to0$. The intermediate offsets are within $2 n^5$ and at most $C(H_s+1)W_s$. The change of the sum of costs, including the waiting loss, is at most $C(l_0+1+\log n)$ by bounded cost derivatives and the number of cuts. This is absorbed by $Q_l\geq c L^\rho$. The preceding error summation applies without $T$ and all required connections are present.
\end{proof}

\begin{proposition}\label{frequency}
Fix $\theta,D'>0$. There is $Z$ such that except with probability $C n^{-D'}$ every site in \eqref{retained} passes the interval tests at at least a fraction $1-\theta$ of the radii in $\D_n$. The following two versions also hold.
\begin{enumerate}
\item Use two independent fields and all pairs of retained sites, identifying the coordinates by translation. For fixed $D>0$ at each radius $r$ require the tests in both fields even after every subset of interchanges of the regions
\begin{equation}\label{swapbox}
 \mathcal C_{r'}=\{|t-t_o|\leq r',\ |P_o|\leq D W_{r'}\}
 \qquad(r'\leq r,\ r'\in\D_n)\,,
\end{equation}
between fields. Interchanges include all secondary rewards at the marks. The same $Z$ suffices independently of the chosen $D$.
\item For each site and each radius one can require conditional probability at least $9/10$ of passing after independently refreshing a specified deterministic region of its field. Here the refreshed region may depend on the site and the radius. Count failures of this conditional test among the radii as above.
\end{enumerate}
\end{proposition}
\begin{proof}
The number of radii is at least $c\log n$ and the number of intervals is at most $C\log n$. Apart from connectivity, the number of failures due to a single interval is at most
\begin{equation*}
 \ind_{\{Z_I>Z\}}\big(2+2\lambda_0^{-1}\log_2(Z_I/Z)\big)\,,
\end{equation*}
where each failure is counted at its own radius. Every fixed positive exponential moment of this count bound tends uniformly to one as $Z\to\infty$ by the stretched exponential tail. Use independence of the intervals, exponential Markov at a sufficiently large fixed parameter, then $Z$ sufficiently large, allowing for summation over polynomially many sites. The presence tests cost less than every power by Proposition~\ref{moving}.

For the first version, the exchanges commute because at each coordinate they are either the identity or the same transposition. Each fixed arrangement has the product law. On an interval only radii at least $h_I$ can affect its interior, so at most $C(1+r/h_I)$ arrangements occur there. Consider the variables
\begin{equation}\label{VI}
 V_I=\max_{r\in\D_n}\ \chi(h_I,r)^{-\lambda_0/2}
          \max_{\text{fields and arrangements at }r} Z_I\,,
\end{equation}
which are independent across intervals. They have a uniform stretched exponential tail by summation over dyadic $r$ of
\begin{equation*}
 C(1+r/h_I)\exp\big(-c z^\omega\chi(h_I,r)^{\lambda_0\omega/2}\big)\,.
\end{equation*}
Use the preceding proof with $V_I$ and exponent $\lambda_0/2$. The polynomial union bound for presence applies to all the arrangements per interval.

For the second version take the replacements from a single independent copy at the same coordinates for all radii. Each marginal retains the original law and the same proof using \eqref{VI} applies since the data are read at the same times. Use failure fraction $\theta/20$ for the replaced tests. If more than a fraction $\theta$ have conditional failure probability above $1/10$, the conditional expected failure fraction exceeds $\theta/10$, so the realized fraction exceeds $\theta/20$ with conditional probability at least $\theta/20$. This gives the bound for the conditional tests.
\end{proof}

