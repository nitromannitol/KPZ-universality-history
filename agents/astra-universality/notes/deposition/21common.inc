
\section{Common marks}\label{sec:common}
In the transposed rule two paths using a common mark have a common state just before that mark. We now force a common mark for paths with small slack in a single optimization. The proof follows \citet[Proposition \texttt{a:twin} and Lemma \texttt{a:decouple}]{AP}. It also applies in the ordinary rule, with the common state just after the mark.

\begin{lemma}\label{twins}
Let $\gamma$ be as in Lemma~\ref{smallball}. For integers $m$ large and $n\geq C m^2$, consider crossings over duration $n$ satisfying \eqref{controlled} with $H=m^\gamma$. The probability of two such crossings with disjoint sets of used marks staying within $m^{-2}W$ of one another at all times has a stretched exponential bound in $m$.
\end{lemma}
\begin{proof}
The probability is at most that of the corresponding event in two independent fields, dropping disjointness. Indeed first confine to finitely many columns and replace clocks by the independent occupation bits of fine deterministic time cells per column, locating a single point per occupied cell with a fixed rule for breaking simultaneous ties. Separate the two copies of each bit in turn, still requiring disjoint used cells. Given all other bits, each candidate pair uses at most one of these two bits. Thus existence is the union of two increasing one-bit tests and the probability with a shared bit is at most the independent probability. Pass to the limit and exhaust the columns. In a finite box the order of events in either field and jointly between independent fields stabilizes almost surely. The close-pair test uses only the order and the positions at the successive cuts, since the difference at common times cancels the reference line. The face tests and the two centered scores for fixed lists are unchanged. Both states are tested at each jump.

Now work independently and cut into $m$ intervals of duration $l=n/m$. Use \eqref{varbound} in both fields. There are at most $\exp(C_5 m)$ possible index lists for the first path, by summing the exponential of minus total variation over its steps and using polynomially many initial cells. On at least $9m/10$ intervals the first path has index step at most $10B_0$ in absolute value. Thus both paths have both endpoints in windows of fixed radius $D W_l$ about the line through the first entry cell of that interval. Indeed $m^{-2}W\leq W_l/m$. Their middle positions differ by at most $W_l/m$.

The best centered score over duration $n$ from each initial window is at most $C m^\gamma Q$ except with probability $C e^{-c m^\gamma}$ by \eqref{slabupper}. Replacing all short pieces by best paths between their respective endpoints gives a bound $C' m^\gamma Q$ on the sum of their slacks in each field. Hence on at least $m/2$ of the indicated intervals both slacks are at most
\begin{equation*}
 C_6 m^{\gamma-1}Q\leq C_6 m^{\gamma-1/2}Q_l\,.
\end{equation*}
For a fixed first list use Lemma~\ref{nets} on each such interval. Its two independent sets are within $W_l/m$ somewhere with probability at most $p_m\to0$ uniformly since $l\geq C m$. These tests on deterministic windows are independent over the intervals. The bound after summation is $e^{C_5 m}2^m p_m^{m/2}\leq e^{-m}$ for large $m$.
\end{proof}

\begin{proposition}\label{common}
Use the data and restrictions of Lemma~\ref{separation}. Fix a closed band $J'$ of positive length in $J$ and $d>0$. For a fixed $a_0>5/\gamma$, take the two controls
\begin{equation}\label{twocontrol}
 \mathcal B(H,\lceil H^{40}\rceil)\,,\qquad
 \mathcal B(H^{a_0},\lceil H^{40a_0}\rceil)\,.
\end{equation}
For $H$ large, $n\geq H^L$ and $\lambda\leq H^{-L}$ with $L$ sufficiently large, the following failure intersected with these controls has conditional probability at most $H^{-d}$. Failure means that two paths satisfying \eqref{controlled}, of slack at most $\lambda Q$ in the same problem, have no common used mark in $nJ'$.
\end{proposition}
\begin{proof}
Use Lemma~\ref{separation} at $H^{a_0}$, increasing $L$ and the failure exponent. The tested paths qualify also at this parameter. In the restricted setting keep the original stronger wall margin. Thus on the band the distance is at most $W/H^{a_0}$ outside conditional probability $H^{-d}/2$ on the controls. Take $m=\lceil H^{2/\gamma}\rceil$ on the band, of length $n'=n|J'|$. By the first control the endpoints there lie within $C H W$ of the line and the centered scores exceed $-C H Q$. Since $m^\gamma\geq H^2$ and the scales at $n,n'$ are comparable, the hypotheses of Lemma~\ref{twins} are met, including distance at most $m^{-2}W_{n'}$, for large $H$. That lemma costs less than $H^{-d}/2$, also conditionally, since the band clocks alone are used, with independent extension in space if necessary.
\end{proof}

For later use consider an interval of length $n$ with an optimization between the faces allowing all substitutions, with offers independent of the interval. There are constants $L,c>0$ such that for $n\geq H^L$, $H$ large, except with probability $C e^{-cH}$ for the controls and $C H^{-1}$ otherwise, all paths satisfying \eqref{controlled} with slack at most $H^{-L}Q$ have pairwise separation at most $W/H$ on $[n/H,n-n/H]$ and each pair shares a mark on $[n/4,n/3]$. Use $J=(0,1)$ in Lemma~\ref{separation} and Proposition~\ref{common}. For a fixed finite collection of smaller bands strictly inside the tested interval both assertions hold there as well by summation.

