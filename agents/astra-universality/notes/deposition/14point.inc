
\section{Point scores at the scale of the second difference}\label{sec:point}
\begin{proposition}\label{point}
For large $h$ and $d\in P$, the estimates \eqref{piecesbd} and \eqref{freeexp} hold with $L=1$ without assuming \eqref{cheap}. There is $\omega>0$ such that for either rule, for $t$ large, $v\in V$, $|z-tv|\leq2$ and $B\geq1$,
\begin{equation}\label{pointtail}
 \PP\{|\capK_t(0,z)-tf(v)|>B Q_t(v)\}
 \leq C\exp(-c B^\omega)\,.
\end{equation}
\end{proposition}
\begin{proof}
We compare a hypothetical large point error to affine fluctuations at a larger choice of $L$. At this choice, two independent strip restrictions give asymptotic concentration because the uniform spatial bound is small in the larger units. We also need the mean to have the same accuracy.

\step{Consequences of \eqref{cheap} when $L$ grows}
Consider a sequence in Lemma~\ref{pieces} with $K_0$ fixed, $h,L\to\infty$. Write $Z=U_h^d(0)-hb(d)$ and $m_h=\E Z$. For each fixed finite $p$ we have
\begin{equation}\label{smallstrip}
 \|Z-m_h\|_p=o(W)\,,\qquad 0\leq m_{2h}-2m_h=o(W)\,.
\end{equation}
For the first assertion restrict at two starting stations at distance $\lceil4R w+2\rceil$ to strips of radius $R w$ about lines of velocity $v_d$. By \eqref{piecesbd} and \eqref{freeexp}, the restricted scores agree with the full ones outside probability $C e^{-cR}$, assigning a fixed common finite value on absence. The restricted scores are independent. The difference of the two full scores in the common slab divided by $W$ has first norm $O(\sqrt R/L)$ by \eqref{spatialmax}. The probability of a difference exceeding $\eps W$ between two independent full scores is thus at most $C e^{-cR}+C\sqrt R/(\eps L)$, by comparing both joint laws with the product of restricted laws. Let $L$ and then $R$ tend to infinity. The exponential moment bound \eqref{freeexp} and Jensen give the first conclusion, also over every fixed multiple of $w$ stations in supremum norm by \eqref{spatialmax}.

For the second assertion choose a middle station $Y$ of an optimizer at duration $2h$. We have $\PP\{|Y-hv_d|>R w\}\leq C e^{-cR}$. Indeed concatenate a free optimizer in the first slab with a free optimizer from its end in the next slab for an exponential lower bound on the score. For a path through a distant middle cell, \eqref{piecesbd} on the first slab charges a fixed multiple of the cell distance in units of $W$. The maximum in the second from that cell has the same exponential upper tail without the penalty. Sum over cells. By superadditivity and the upper bound from the free value in the first slab, $m_{2h}-2m_h$ is nonnegative and at most the mean absolute deviation of the second free value from its deterministic-site mean evaluated at $Y$. Over the cells at distance at most $R$ this is $o(W)$ by the first assertion. Over the rest it is at most $C W e^{-cR}$ by Cauchy--Schwarz with the location bound and \eqref{spatialmax}, \eqref{freeexp} in each cell. Let $R\to\infty$. This proves \eqref{smallstrip} without assumptions on a shorter duration. Both results hold for affine heights by reversal.

\step{Select one scale}
It is enough first to prove
\begin{equation}\label{pointone}
 \E|\capK_t(0,z)-F(t,z)|\leq C Q_t(z/t)\,,
\end{equation}
for integer $z$ and $z/t$ in a fixed compact interior interval. Choose a compact slope interval $P'$ in $\bD$ containing the slopes of these velocities in its interior. Use a piecewise linear cutoff $\chi$ equal to one on these slopes, positive inside $P'$, zero off it. The velocities with slopes in $P'$ lie in a compact interval in the interior by Proposition~\ref{barrier}. On this larger set and at sufficiently large times $s$, for $y=z'/s$, $z'$ integral, let $B(s,y)$ be the least $B\geq1$ for which
\begin{equation}\label{wrongscale}
 \E|\capK_s(0,z')-F(s,z')|\leq K_1 Q_B(s,y)\,,
\end{equation}
with $K_1\geq1$ a fixed constant to be chosen. By \eqref{firstpoint} and linear or faster growth in $B$, a bound $C(\log s)^C$ holds uniformly, independently of $K_1$. All these scales are defined for large $s$, and continuity gives equality for $B(s,y)>1$.

Suppose $\chi(f'(y)) B(s,y)$ is unbounded. Choose $T_j\to\infty$ with values diverging along that sequence. For $s\geq T_j$ select $t,v$ attaining within a factor two the supremum of $s^{-\rho}\chi(f'(y)) B(s,y)$, where $\rho=1/100$. Then $B_*=B(t,v)$ satisfies $\chi(f'(v))B_*\to\infty$ and $\chi(f'(v))\geq(\log t)^{-C}$. Therefore
\begin{equation}\label{selection}
 B(s,y)\leq4 B_* (s/t)^\rho
 \quad\text{for }s\geq t\,,\quad |f'(y)-f'(v)|\leq t^{-1/100}\,,
\end{equation}
at the integral displacements. Indeed the cutoff there is at least half its selected value.

For $t\leq h\leq t^4$ set
\begin{equation*}
 L_h=C_1\min\{B_* (h/t)^\rho,\ C_2(\log(2+h))^{C_2}\}\,.
\end{equation*}
Choose fixed constants so $L_t=C_1 B_*$ and $L_h$ dominates $B(s,y)$ throughout \eqref{selection} at $s\in[h,4h]$. Uniformly $L_h\to\infty$ and $L_h/L_t\leq(h/t)^\rho$. For every $|e-f'(v)|\leq t^{-1/80}$ the hypothesis \eqref{cheap} holds at $d=e$, $L=L_h$ with $K_0=C K_1$. Indeed the tested velocities belong to the defining sublevel at $h$, so by \eqref{closecurv} their derivatives differ from $e$ by at most $C(W_{L_h}(h,e)/h)^{1/5}\leq h^{-1/12}$ for large $h$. Also $Q_{L_h}(s,y)\leq C W_{L_h}(h,e)$ by \eqref{closecurv} and time comparison. Now use \eqref{wrongscale}.

\step{Control the affine errors}
For each such $e$ telescope \eqref{smallstrip} in dyadic multiples of $t$ up to the last multiple below $t^4$. The little-oh is uniform by the sequential assertion. The final mean bound $O(\sqrt{h\log h})$ in Proposition~\ref{rough} and the proof of \eqref{afflog} costs $O(t^{-1}\sqrt{\log t})$ after division by the final duration and multiplication by $t$. The ratios satisfy
\begin{equation*}
 \frac{W_{L_h}(h,e)}{W_{L_t}(t,e)}
 \leq (h/t)^{1/2+2\rho}\,,
\end{equation*}
which permits summation after dividing each term by $h/t$. Using also the first assertion in \eqref{smallstrip} gives, uniformly for the indicated $e$ and each fixed finite $p$,
\begin{equation}\label{littleoh}
 \|U_t^e(0)-tb(e)\|_p+\|H_t^e(0)-tb(e)\|_p=o(W_{B_*}(t,e))\,.
\end{equation}
We used the scale comparison for fixed factor $C_1$. The little-oh may depend on $K_1$.

Apply Lemma~\ref{bracket} at $z=tv$ with $Q=Q_{B_*}(t,v)$, $r=tu$ from \eqref{Q}, $d=p_v(u)$ and $1\leq B\leq t^{1/100}$. Every slope there is within $t^{-1/80}$ of $f'(v)$ by \eqref{secant}, \eqref{QW} and the bound in the lemma. By \eqref{littleoh} all six affine errors meet the thresholds except on a set of probability at most $6 B^{-p}$ for sufficiently large $t$. The two spatial suprema in \eqref{pointtransfer} have $p$th norms at most $C p^C\sqrt{B r}$ by \eqref{spatialmax}, which is at most $\sqrt B Q$ for large $t$ at fixed $p$. Thus
\begin{equation*}
 \PP\{|\capK_t(0,z)-F(t,z)|>C_3 B^3 Q\}
 \leq 8 B^{-p}\qquad(1\leq B\leq t^{1/100})\,.
\end{equation*}
Here $C_3$ is independent of $K_1$, using the plane error in \eqref{secant}. Integrate with $p=1000$, bounding the part beyond the displayed range by Cauchy--Schwarz with the second norm $O(t^2)$ from \eqref{word} and the cap. The first moment is at most $C_4 Q$ independently of $K_1$. Taking $K_1>C_4$ contradicts equality in \eqref{wrongscale}. Boundedness of $\chi B$ proves \eqref{pointone} by the fixed-factor comparison.

\step{Tails}
By \eqref{pointone} and \eqref{closecurv}, \eqref{cheap} now holds for $L=1$ with fixed $K_0$ on each compact slope interval. Thus Lemma~\ref{pieces} applies. Repeat \eqref{pointtransfer} at the actual velocity $z/t$, $L=1$. For $1\leq B\leq t^{1/100}$ the six errors have failure probability at most $C e^{-cB}$ by \eqref{freeexp}. The two spatial suprema exceed $C B^2 Q_t(z/t)$ with probability at most $C e^{-c B^{\omega_0}}$ for some $\omega_0>0$, using \eqref{spatialmax} with $p$ a small power of $B$. This gives the stretched exponential bound at level $C B^3 Q_t(z/t)$. Above that range and up to a normalized level $C_5 t^2$ use the last available bound, reducing the tail exponent. Beyond it the negative tail is empty for $C_5$ large by the cap, and the positive tail follows from \eqref{word}. Rounding changes the centering by at most $C$, and \eqref{triangle} compares the two scales in both directions. This proves \eqref{pointtail}.
\end{proof}

