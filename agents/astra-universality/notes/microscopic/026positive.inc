
\subsection{A strictly positive score}

Write $s=S_t,w=W_t$ at a sequence $t\to\infty$ with admissible parameters. Assume
\begin{equation}\label{shortS}
           t^\xi=o(s)\,,\qquad
           \lim_{\delta\downarrow0}\limsup_{t\to\infty}
                      S_{\lfloor\delta t\rfloor}/s=0\,.
\end{equation}
A tube of radius $B w$ from a prescribed station uses the moving frame at a contact $v$ and is centered at the moving position of that station. By a score in a tube we mean the score using only paths inside it, also for a logarithmic sum.

\begin{lemma}\label{postrial}
Under \eqref{shortS} there exist $p,c>0$ and $B<\infty$ such that at every sufficiently large $t$ in the sequence, for some deterministic integer duration in $[ct,2t]$ and deterministic displacement, the score in the tube of radius $Bw$ is at least $cs$ with probability at least $p$.
\end{lemma}
\begin{proof}
Use the positive trial argument from \citet[proof of \texttt{tails:volume}]{U}. If the assertion fails, take a subsequence on which the unrestricted assertion fails at every fixed $c>0$, with success probabilities tending uniformly to zero. This passage follows from \eqref{charge} at $2t$, by bounding also the contribution to a sum outside a large tube. Take $\tau\leq t$ attaining the maximum in \eqref{height}, so $b_\tau\sim s$ and $\tau\geq c_0t$ by \eqref{shortS}.

\step{All subintervals}
For each fixed $D$ in a moving interval of length $Dw$ the greatest positive score over all pieces in $[0,t]$ with one end in the interval is $o_{\PP}(s)$. Indeed by \eqref{charge} it suffices to consider the other end in a fixed enlargement. For undirected steps \eqref{hit} and the cone bound of Lemma~\ref{trim} reduce the question to open crossings, with $o(s)$ error and an enlargement of bounded size in $w$ units for pieces with positive score. Indeed for a positive walk with ends in the fixed enlargement the uncentered cost is at most $Ct$, so its loop erasure stays in a polynomial box except for rapid error by Lemma~\ref{boundedcost}. For this simple walk allow the same $O(w)$ enlargement with arbitrarily high probability by \eqref{charge} for its whole span before trimming. For Poisson rules round times outwards by waiting, with cost $O(1)$.

For a threshold $\epsilon s$ use a time mesh of length $l=\lfloor\delta t\rfloor$, $\delta$ small depending on $\epsilon$. For each pair of mesh intervals for the two cuts stop at the earliest possible end of a successful piece, using integer cuts. Append a preferred part for the remainder of that mesh interval and then a hull displacement of duration $l$ to one of a bounded number of prescribed stations. Indeed the displacement of the preferred part in moving coordinates is $O(w)$ by \eqref{preferdisp} and \eqref{centerwidth}, and the hull of $I_l$ has length at least $c_\delta w$ by \eqref{ratios} and \eqref{widthtrue}. The fresh links together cost at most $\epsilon s/4$ with conditional probability at least $1/2$, by \eqref{shortS}, Markov's inequality and \eqref{pointtail}. On a short preferred part for clocks count absence separately as in \eqref{height}. Now stop at the latest successful start for the relaxed test with these prescribed ends and prepend in the same way. The independence for these stops was checked in Lemma~\ref{badstrip}. Thus the probability is bounded by four times a sum over boundedly many deterministic pairs with durations between $l$ and $t+4l$. This proves the assertion.


\step{A cell-to-cell score cannot be close to zero too often}
Choose $a=\lfloor\delta_0 t\rfloor$ with $\delta_0$ small and fixed, $h=\tau-2a\geq c_0t/2$. Use cells of width $d=\lfloor c_1\min(w,W_a)\rfloor$ in moving position, where $c_1>0$ is sufficiently small that either end cell can be linked to one prescribed exterior station by a hull displacement at $a$. Here $d\geq c_{\delta_0}w$. For $Z$ between any two such cells over duration $h$,
\begin{equation}\label{nocells}
             \lim_{\epsilon\downarrow0}\limsup_{t\to\infty}
                       \sup_{\rm cells}\PP(Z\geq-\epsilon s)=0\,.
\end{equation}
Otherwise, by \eqref{charge} the two cells differ in moving coordinates by at most $Cw$ on a sequence giving fixed success probability at thresholds $-o(s)$. For clocks the velocity of a successful pair must be in $[-v_0,v_0]$ except with probability tending to zero, by the uniform supporting bound in the proof of Proposition~\ref{tailslow} and the polynomial count. Take $c_1$ small enough that all velocities between these cells then lie in a fixed compact subset of $(-1,1)$. For every fixed small $e>0$ Lemma~\ref{windowtail} applies at $r=e s$, with $C_2=1$ and success probability bounded below independently of $e$ by the all-subinterval estimate. It gives $\E\widehat Z^-=o(s)$ by letting $e$ tend to zero.

Select the best pair for $Z$ and attach the two $a$-links from and to the two prescribed stations using independent slabs. For clocks failure of any required connection has exponentially small probability at these lengths, by the interior margins, even after union over the two cells. Hence the fixed displacement across the whole duration passes the clock restriction in \eqref{height} as well, by the fixed-probability argument of Proposition~\ref{tailslow} at cost $O(s)$. Taking expectations gives $b_\tau\leq C S_a+o(s)$ with a common $C$ by \eqref{pointtail}. By choosing $\delta_0$ sufficiently small in \eqref{shortS} we get a contradiction.

\step{Counting lists}
Take $n$ successive $h$-slabs. With probability tending to one as $n\to\infty$ the free value from zero has normalized loss $o_{\PP}(n)$ in units $s$ by \eqref{grow}. It is bounded above by a sum of successive cell scores $Z$ along some list with total variation of its cell indices at most $C n$, allowing $o_{\PP}(s)$ error in the score at fixed $n$ as $t\to\infty$. To see this, for maxima take the optimizing path and in the undirected case use the alternating decomposition of Proposition~\ref{costwidth}, including the two ends of each same-face piece in the list. For sums take the maximizing list of actual cut stations and pay $O(n\log(nt+1))$ in log entropy. Lists of variation above $C n$ with score at least $-ns$ have probability at most $e^{-cn}$, by the calculation for \eqref{highslabs} at $h$ with cells of width $d\asymp_{\delta_0} W_h$, retaining half the penalty on the total variation. The argument permits summing over the final cell as well. For fixed $n$ each same-face piece contributes at most $o_{\PP}(s)$ by Lemma~\ref{trim} on the resulting bounded range of cells.

The remaining lists number at most $C_4^n$ by compositions and signs. For each list the open scores on its $n$ slabs are independent. Choose $\epsilon>0$ so the probability in \eqref{nocells} is below $(4 C_4)^{-2}$ for all large $t$. Then with probability at least $1-2^{-n}$ every such list has at least half its scores below $-\epsilon s$, by choosing the possible exceptional indices. At fixed $n$ the positive contributions divided by $s$ vanish in probability by the first step. Taking $t$ to infinity and then $n$ to infinity contradicts the free loss bound.
\end{proof}

