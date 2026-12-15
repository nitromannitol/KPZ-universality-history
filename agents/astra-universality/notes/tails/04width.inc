
\section{The height and the width}\label{sec:width}
By a fixed positive probability trial at level $-C a$ at a deterministic pair we mean that the probability of this lower bound is at least some $p'>0$ independent of the scale. The following conclusions apply for durations $h\leq T$.
\begin{enumerate}
\item Such a trial implies \eqref{neglaw} with $\eps=1$ and constants depending on $C,p'$. Indeed the two outer uppers of Lemma~\ref{lower} can be imposed at a constant multiple of $a$ with failure probability less than $p'/2$ by Lemma~\ref{upper}. In particular this holds at $c_h$ and all displacements in \eqref{hull} at time $T$. Thus the negative parts divided by $a$ are uniformly integrable, even with the tube restriction. The positive parts of the free scores divided by $a$ are uniformly integrable by Lemma~\ref{upper}, summing over at most $T+1$ endpoints.
\item There is an exponential bound in the limit in both assertions. More precisely, for $z\geq1$ a scaled negative part above $z$ costs at most
\begin{equation}\label{link}
 C e^{-cz}+C a^{-\nu}/z\,,
\end{equation}
with $\nu$ from Lemma~\ref{lower}. The positive part of a free score or the supremum in \eqref{charge} after adding the diameter cost has tail $C e^{-cz}+e_T z^{-3}$ with $e_T\to0$.
\end{enumerate}

\begin{proposition}\label{squares}
In both tests \textbf{I} and \textbf{II} there is comparability $W\asymp a^2$. Under \textbf{II}, $a\asymp T^{1/3}$.
\end{proposition}
\begin{proof}
Assume $W/a^2\to0$ along a sequence. The width bound \eqref{pressurewidth} when \eqref{sym} holds forces $T^{1/3}=o(a)$. In either alternative in \textbf{I}, or in \textbf{II}, we thus have $b_T^*\geq c a$.

\step{The free end}
Uniformly in $0\leq h\leq T$,
\begin{equation}\label{freezero}
 \E|U_h|=o(a)\,.
\end{equation}
To see this put $J_h=Z_0(0)-Z_h(c_h)$ in \eqref{opt}. For a fixed $R$ the terminal row oscillation within $R W$ of $c_h$ divided by $a$ tends to zero in $p$-norm. On the dyadic ranges beyond this window the row also permits the linear penalty in Lemma~\ref{upper}. In fact for each fixed $b>0$ and $z\geq1$ the probability that somewhere
\begin{equation*}
 |Z_h(j)-Z_h(c_h)|/a> z+b|j-c_h|/W
\end{equation*}
is at most $C_b(\sqrt W/a)^p z^{-p/2}$, by summing the oscillation estimates on doubled intervals starting at radius $\lceil zW\rceil$. Since $p/2>1$, this proves uniform integrability for the positive parts of $J_h/a$ by the upper estimate and $|c_h-vh|\leq CW$. The trial at $c_h$ handles the negative parts. Moreover, for either $J_h$ or $U_h$ one may restrict to paths in a tube of radius $RW$ about the moving origin with scaled error tending to zero in probability as first $T$ and then $R$ tend to infinity. Indeed paths leaving the tube have diameter at least $RW$ and the penalty dominates the row, leaving a linear cost. A log sum over endpoints costs at most $\log(T+1)=o(a)$. This proves $(J_h-U_h)/a\to0$ in probability.

Translate the starting point and the pin together by $\lceil 3RW\rceil$. The difference of the two $J_h$'s divided by $a$ tends to zero in $p$-norm at fixed $R$ by \eqref{moment}. The two restricted free scores are independent copies. Therefore each subsequential law of $U_h/a$, allowing arbitrary $h=h(T)$, has two independent copies equal almost surely. Indeed compare their joint laws to the translated pair on bounded Lipschitz tests and let $R\to\infty$. The common constant must be zero since $\E J_h=0$ and both sequences are uniformly integrable. This proves \eqref{freezero}.

\step{The fixed end}
For each fixed start all positive prefix scores over durations up to $h$ are $o_{\PP}(a)$. Stop at the first value above $\gamma a$ and continue from its chosen end with the independent free score for the remaining duration. Equation \eqref{freezero} gives the assertion for each $\gamma>0$. For suffixes to a fixed end we need the reversed free score. The free score with departures and $U_h$ with arrivals differ by $o(a)$ in first norm. For the upper change from departures to arrivals, use the starting reward and the maximum positive part on the last row over $h+1$ sites, of first norm $O((h+1)^{1/5})=o(a)$. For the lower change use the maximizing site or sample the terminal site with the departure weights. Its reward has the original law, since the choice precedes the last row. For the polymer the logarithmic change is bounded below by the conditional weighted mean of the change, whose negative part has bounded first moment. This proves the suffix assertion by the same stopping argument.


Choose $h$ attaining $b_T^*$. Let $j_0$ be a median of a maximizing terminal site for the departure scores $K^{0,1}([0,0],[h,j])$, with fixed tie order. On either side of $j_0$, including it, the event of some score at least $-\gamma a$ within $R W$ of $c_h$ has probability at least $1/3$ for large fixed $R$ and large $T$, by the free estimate, confinement for departures by reversing the terminal version of Lemma~\ref{upper} and the loss at most $\log(h+1)$ for choosing the largest term. This also puts $j_0$ in that window. Use the right event and reverse and reflect the left event to end at $j_0$. The left event after reversal uses arrivals. Change the right event from departures to arrivals at cost at most $\gamma a$ outside probability $o(1)$ by selecting before looking at the final row. We obtain a connection from some $i\in[0,2RW]$ to $j_0$ of score at least $-\gamma a$ with probability at least $1/3$. The right trial with arrivals has score at least $-2\gamma a$ with probability at least $1/4$. These two existence events are increasing. By positive association and \eqref{order}, with probability at least $1/12$,
\begin{equation*}
 K_h(j_0)+\max_{\substack{0\leq i\leq2RW\\ |j-c_h|\leq R W}}K([0,i],[h,j])\geq-3\gamma a\,.
\end{equation*}
The maximum is $o_{\PP}(a)$ from above by \eqref{opt}, $J_h=o_{\PP}(a)$ and the oscillations of the two rows about the two pins. Together with the prefix and suffix assertions this gives Lemma~\ref{lower} at $s=\gamma a$, $B=4$, $\beta=1/24$, for each fixed $0<\gamma<1$. Thus $\limsup b_T^*/a\leq C\gamma$ with $C$ independent of $\gamma$, a contradiction.

Finally under \textbf{II}, at the two extremes $j$ of $I$ the mean score is at least $-C a$ by \eqref{neglaw}. The definition of the pressure gives
\begin{equation}\label{dual}
 b(j-vT)\leq C a+T q(b)\qquad(b\in\R)\,.
\end{equation}
Apply \eqref{dual} to the two extremes with opposite signs, taking $b=\pm D/a$ for each fixed $D>0$ and large $T$. By \eqref{bilat},
\begin{equation*}
 W-1\leq \frac{2C a^2}{D}+\frac{C' DT}{a}\,.
\end{equation*}
Fix $D$ to absorb the first term using $W\geq c a^2$. This proves $a^3\leq C T$. For the reverse inequality use \eqref{pressurewidth} and $W\leq C a^2$.
\end{proof}

