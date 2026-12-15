
\section{Meetings within one optimization}\label{sec:common}

\subsection{Midpoints from a whole window}

For a full matrix slab of duration $r$ let $\mathcal Y_r(D,\lambda)$ be the set of moving positions at the middle cut of paths between its faces with both end positions of magnitude at most $D W_r$, and slack at most $\lambda S_r$ between their own ends. Here use all stations, with no spatial restriction. The reference line of velocity $v$ is fixed. The matrix scale $d$ divides $r/2$.

\begin{lemma}\label{nets}
For each $D,\epsilon>0$ there is $K$ such that, for every $b>0$, at large enough $n$ and sufficiently small $\lambda\ge0$, with probability at least $1-\epsilon$ this set is covered by $K$ intervals of length $b W_r$. For two independent samples the probability that the two sets have points within distance $b W_r$ of each other tends to zero uniformly as $n\to\infty$, $b,\lambda\to0$.
\end{lemma}
\begin{proof}
This is the averaging argument from \citet[Lemma \texttt{a:net} and Corollary \texttt{a:ind}]{AP} with intervals instead of vertices of a graph. Use $r$ units throughout the first part of the proof. On a control event of probability at least $1-\epsilon/4$ every path tested with $\lambda\le1$ stays in a bounded window and has absolute scores of all pieces bounded by a fixed $C_1$. This follows from \eqref{singlefreq} and both bounds of Proposition~\ref{compact}, first applying the lower bound on the endpoint pair. Use the same control for the endpoint modulus of best scores between any two positions of magnitude at most $C_1+2$ at durations between $1/4$ and one, increasing the modulus constant if needed. Indeed choose a fixed level $Z$ and apply that proposition twice in succession.

On the two slabs $[1/8,1/4]$, $[3/4,7/8]$ apply Proposition~\ref{smallcover} to the paths with the indicated endpoint and score bounds. Each cover uses intervals of radius $\alpha$ to be chosen. Off an exception of probability $\epsilon/4$ their product mass is below a fixed $K_1$ independent of $\alpha$ and $b$. Use the measurable covers, taking zero weights on failure.


Fix the data outside $J=[3/8,5/8]$. For every pair of intervals of the two covers optimize between their cuts with endpoints anywhere in those two intervals. This is a problem as in Proposition~\ref{separate} on $J$ since the optimal outer portions give offers at its faces determined by the exterior. For pairs visited by tested paths on the control event, those paths on the intervening interval have slack for this optimization at most
\begin{equation*}
                     \lambda+C(2\alpha+L_0/r)^\varrho\,.
\end{equation*}
Indeed use substitution for their own ends and then the endpoint modulus for all other choices in the intervals. The slack on restricting to $J$ and using best outer parts is no larger. Their endpoints on $J$ and crossing scores meet the tests for any sufficiently large $H$.

Use Proposition~\ref{separate} with $D$ there equal to two. Choose $H$ larger than the fixed control constants, so $2/H<b$ and $2K_1 H^{-2}<\epsilon/4$. Then choose $\alpha,\lambda$ small and $n$ large for the preceding slack bound to be at most $H^{-L}$. The conditional expected product mass of pairs failing the separation conclusion is at most $K_1 H^{-2}$. In this estimate use the full failure test of the proposition, without conditioning on the control event. Thus off another exception of probability $\epsilon/4$ the failing mass is less than $1/2$.

Take a maximal family of middle positions separated by more than $1/H$ and one path for each. Each visits pairs of product mass at least one. All shared pairs must fail the separation conclusion. After removing these failures the paths therefore visit disjoint sets of mass at least $1/2$ each. There are at most $2K_1$ positions in the family, proving the first assertion.


For an interval of length $3b W_r$, translate it and the entire search by every integer between zero and $\lfloor W_r\rfloor$. All translated endpoint windows are included in the ones for $D+1$ in the same field. On the covering event there at most $K(D+1,\epsilon)(4b W_r+2)$ translates hit. Divide the expectation of this count by the number of translates. By stationarity the probability of a hit is at most $\epsilon+K(D+1,\epsilon)(4b+2/W_r)$, uniformly in the interval. Send $b,\lambda$ to zero and $n$ to infinity, then $\epsilon$ to zero. Cover the first sample at any fixed error and condition on it. The result for one interval in the independent field now proves the second assertion, taking measurable covers for example by taking each leftmost uncovered point as a left endpoint.
\end{proof}

\subsection{Two paths that do not meet}

\begin{proposition}\label{common}
Under the assumptions of Proposition~\ref{separate}, fix also a closed band $J'$ of positive length strictly inside $J$. With a possibly larger $L$ the same conclusion holds with the additional requirement that every pair of tested paths has a meeting in $J'$.
\end{proposition}
\begin{proof}
Use the argument with two copies from \citet[Proposition \texttt{a:twin} and Lemma \texttt{a:decouple}]{AP}. Take a subinterval of $J'$ of fixed positive dyadic length times $r$ in physical units, on cuts. Call its physical length $t$. Let $l$ be retained with
\begin{equation}\label{twosmall}
                     H^{A_1}\le r/l\le H^{A_2}
\end{equation}
for $A_1$ large enough below and $A_2$ fixed by \eqref{between}. The quotient $m=t/l$ is an integer at large $H$. As before take $L$ large so the conditions for the estimates at $l$ hold with $\nu/2$ in place of $\nu$, allowing a new bottom cutoff, and include earlier retained scales with halved parameter there.


By \eqref{control} we need only crossings on this band starting within $C H W_r$ and of score at least $-C H S_r$ there. Use Proposition~\ref{separate} with parameter $H^{2A_2+2}$ and a sufficiently large failure exponent, enlarging $L$ for the size and slack hypotheses. Our paths also satisfy its tests at the larger parameter. Therefore we need only consider two such crossings with distance at most $H^{-2A_2-2} W_r$ throughout the band, and with no meeting there. The probability of this event is at most that of the same event in two independent fields, dropping the meeting restriction. Indeed use Lemma~\ref{disjoint} with the pair of cut sequences as the allowed tuple, and the two score requirements as increasing tests. Their sets of data are disjoint by the definition of meeting. For a spatial restriction we ask for the two crossings inside it and may extend the two independent copies afterwards. Thus this upper bound applies conditionally on the original exterior.


Use \eqref{variation} in both copies with $M\le C H W_r/W_l\le C H^{A_2+1}$. Take $A_1$ so large that $H S_r/(m S_l)\le C H^{-2}$ by \eqref{mshort}. Thus the score requirement there holds and the exception is smaller than every fixed power of $1/H$. The number of possible first lists of cells satisfying the sum bound is at most $e^{C_5 m}$. Indeed sum the exponential of minus the total variation over index steps and use the polynomial bound for the starting cell. In at least $9m/10$ intervals the first list's index steps are at most $10 C_0$. On each such interval both crossings have both ends in windows of fixed radius $D_1 W_l$ about the line at the first entry cell. Their middle positions differ by at most
\begin{equation*}
                H^{-2 A_2-2} W_r\le C H^{-A_2-2} W_l\,.
\end{equation*}

In each independent field all scores on the band from the specified initial window are bounded above by $C' H S_r$ except with probability $C e^{-cH}$ up to rapid error by \eqref{diamcharge}. Optimizing separately between each crossing's own cut positions and adding the scores shows that the sum of its $m$ slacks is at most $C'' H S_r$. Thus on at least $m/2$ of the indicated intervals both slacks are at most $10 C'' H S_r/m\le C H^{-2}S_l$. For each fixed first list, in each such interval the corresponding test of two independent sets in Lemma~\ref{nets} has probability at most $p_H\to0$ uniformly, since $l\to\infty$ and all the size margins hold. The tests use only the two fields in that interval and are independent over intervals. Consequently their union over all indicated choices costs at most
\begin{equation*}
                      e^{C_5 m} 2^m p_H^{m/2}\le e^{-m}
\end{equation*}
at sufficiently large $H$. Together with the preceding exceptions, using larger failure exponents in Proposition~\ref{separate} to allow for addition, this proves the assertion.
\end{proof}

