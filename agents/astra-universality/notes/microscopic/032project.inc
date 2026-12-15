
\section{Projection at a retained time}\label{sec:move}

The same local replacement works at nearby labels, including for arbitrarily long paths. For undirected paths our replacement uses monotonicity on pieces that can visit the changed box again. For logarithmic sums it preserves the contributions of all the other endpoint pairs. We need no approximation of an entire long path by a product of short matrices here.

\begin{proposition}\label{longproject}
Take a retained time $t$ with the conventions of Corollary~\ref{regular}. Put $m'=m+z$ with $|z|\leq D a_t$ and add a prime to denote scales and contacts at $m'$. For every fixed $D$ and all sufficiently large $t$,
\begin{align}
             |v'-v|&\leq C_D w/t\,,&
             S'_t&\asymp_D s\,,&
             W'_t&\asymp_D w\,,\label{change}\\
          T/t&\leq C_D \frac{W'_T}{w}\frac{\Var U'_T(0)}{s^2}
             \leq C_D' \frac{W'_T}{w}\left(\frac{S'_T}{s}\right)^2
                     &&(T\geq t)\,.\label{S1}
\end{align}
\end{proposition}
\begin{proof}
The new label is in the enlarged interval since $a_t=o(1)$. By \eqref{qtop} and \eqref{movetilt}, $S'_t\leq C_D s$. Every velocity $x$ at new deficit at most $C_D s/t$ satisfies $|x-v|\leq C_D' w/t$. Indeed test $x$ at the two labels $m'\pm a_t$ using \eqref{qtop} for $D+1$. This proves the contact bound and $W'_t\leq C_D' w$.

\step{A positive fraction of ordinary crossings}
Set $q_0=\lfloor T/t\rfloor$ and divide $T$ into $q_0$ prescribed integer durations in $[t,2t]$. Take $X=U'_T(0)$. For maxima use a maximizing path, simple for undirected steps. For logarithmic sums use the probability measure on all paths proportional to their exponential weights at $m'$. In the undirected case use successive open crossings and same-face pieces as in Proposition~\ref{costwidth}. In particular the crossing over a block begins at the last bottom visit before the first top visit. For each block we test
\begin{enumerate}
\item the crossing entry lies within $C W'_T$ of the line at speed $v'$ from zero,
\item the crossing displacement in the $v'$ frame is at most $C W'_t$ in absolute value,
\item its centered score at $m'$ is at most $C S'_t$, using the full log partition function between its ends in that block for sums.
\end{enumerate}
With probability at least $1/2$, the sum over blocks of the mass of passing crossings is at least $q_0/4$, where the chosen maximizing path has mass one. All constants can be chosen independently of $T\geq t$.


To verify the assertion use cells of width $W'_t$ moving at speed $v'$. Modify each piece score $R$ in this frame, between cells $i,j$, to
\begin{equation*}
                 R+\epsilon R^++\epsilon S'_t |i-j|
\end{equation*}
for a small fixed $\epsilon>0$. In the sum case take $R$ at specified cut stations, and take the logarithmic sum over the cut stations including the last. For maxima take the best modified sum over all feasible decompositions with disjoint edges for undirected steps. The modified total exceeds $C q_0 S'_t$ with probability at most $1/100$ for a sufficiently large $C$. This follows from \eqref{celltrans}--\eqref{highslabs} summing also the final cell. Namely use \eqref{charge} and the same-face estimate at the primed label. Each piece still has a bounded exponential moment in $S'_t$ units with exponential decay in $|i-j|$, by taking the smaller moment parameter and $\epsilon$ small. In the sum case the number of station choices in two cells costs only $O(\log t)$ in the piece logarithm. For disjoint occurrence apply the same integral argument since the modified score is increasing in $R$.

The unmodified $X$ is at least $-C q_0 S'_t$ with the same high probability by \eqref{grow} and the second norm bound of Proposition~\ref{projection}. Thus except on mass at most $1/10$ the sum of $|i-j|+R^+/S'_t$ is at most $C' q_0$ on this event. For sums this follows since the ratio of partition functions is the exponential moment of the total penalty under the old path measure. The first test is satisfied at every crossing except on mass at most $1/10$ with probability at least $9/10$ by the confinement in the proof of \eqref{volume}. Choosing the constants of the other two tests sufficiently large now proves the assertion.

\step{Local replacements}
Use entry cells of width $w$ in the window of the first test at each block. Their total number is at most $C q_0(1+W'_T/w)$. By the upper bounds proved above, the pairs passing all three tests in any cell are within moving distance $C_D w$ of its center at the two faces, in the original frame, and have primed score at most $C_D s$. On these positions the label change costs at most $C_D' s$ by \eqref{qdef} and \eqref{qtop}. Use Proposition~\ref{boost} to require in the corresponding strip that every such pair have primed score at least $(C_D+1)s$. The boxes have bounded overlap in the sense of \eqref{project}. Use the increasing couplings there. After each change the old crossing can be replaced, keeping its exact ends. For undirected paths all costs even on other visits to the changed region can only decrease, and the concatenation is allowed as a walk in the full open strip. For logarithmic sums use the decomposition at just these two faces. If the old passing mass in a cell is $p_0$, its contribution increases by a factor at least $e^s$ and the remainder cannot decrease. The log gain is at least $\log(1+p_0(e^s-1))\geq p_0 s$.

Consequently the lower bound for the sum of expected gains is $c q_0 s$, and \eqref{project} gives
\begin{equation*}
               q_0 s^2\leq C_D(1+W'_T/w)\Var X\,.
\end{equation*}
At $T=t$ this proves $S'_t\geq c_D s$ by the second norm bound. The original sublevel at depth $s/t$ lies in the new one at depth $C_D s/t$ by \eqref{qtop} and \eqref{qdef}. Now \eqref{dilate} gives $W'_t\geq c_D w$, hence also $W'_T\geq c'_D w$ by \eqref{ratios}. This proves both conclusions.
\end{proof}

