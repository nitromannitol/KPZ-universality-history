
\subsection{A simultaneous positive score}

\begin{proposition}\label{uhigh}
For every fixed $D,F>0$ there exist $p>0$ and $C<\infty$ such that at each sufficiently large $T$, with probability at least $p$, every pair of stations satisfying
\begin{equation*}
 |i-b_0|\leq D W\,,\qquad |j-b_0-\rho T|\leq D W\,,
\end{equation*}
admits an open path of score at least $F A$ in $|x|\leq C$. Here the levels are $0,T$, and $b_0$ is a prescribed spatial origin.
\end{proposition}

\begin{proof}
We use the simultaneous modulus twice to simplify the argument of Section F12 of \citet{U}.

\step{Implications of no positive score}
First there must be $c,p>0$ and $D_0<\infty$ such that at each sufficiently large $T$ some deterministic $y$ with $|y-\rho T|\leq D_0 W$ has
\begin{equation}\label{upos}
 \PP\{R_0^T(y)>c A\}\geq p\,.
\end{equation}
Otherwise take a sequence with $T\to\infty$ along which for every fixed $c,D_0$ the probabilities tend uniformly to zero. Work on this sequence. For every fixed positive integer $l$, the same assertion holds at $h=\lfloor T/l\rfloor$ in the same units $A,W$. Indeed $l$ independent successes at the same displacement, followed by fewer than $l$ vertical steps, give a positive score on scale $A$ at one prescribed displacement within a fixed multiple of $W$ from $\rho T$. The vertical steps lose at most $(B+C)l=o(A)$.

For a fixed pair of levels at distance $h$ in a box $|x|\leq K$, the supremum of the positive parts of the open scores is therefore $o_{\PP}(A)$ by \eqref{uallends}. Use a finite mesh of endpoint representatives at fixed spacing in scaled coordinates, taking the spacing small for a prescribed error and failure probability. Here $w_h\asymp_l W$ and $A_h\asymp_l A$.

Consequently on every fixed compact box in the units $T,W$, all subpaths inside the box have scores at most $o_{\PP}(A)$ simultaneously. Indeed nonpositive height gains give upper bounds $o(A)$ by the cone estimate before \eqref{hittransfer}, with rapid error. For positive gains cut at first hits of successive intermediate levels on the mesh of spacing $h$, including the final level. Between each consecutive pair keep the part from the last lower visit before the first upper hit to that hit. All omitted parts have zero height gain. The retained parts on full mesh intervals obey the preceding open bound, since loops may be erased. The at most two partial intervals contribute at most $O_{\PP}(l^{-\theta})A$ by \eqref{upiece} on the whole box, with constant independent of $l$. First take $l$ large and then use the full intervals at this fixed $l$.

\step{A path losing little}
For each fixed $0<\epsilon<1$ we claim that
\begin{equation*}
 \liminf\PP\{\max_{0\leq i<W}U_i^T\geq-\epsilon A\}\geq p_0\,,
\end{equation*}
with $p_0>0$ independent of $\epsilon$. Fix a large integer $n$ after $\epsilon$. With probability at least $3/4$ the open optimum from zero to $j_{nT}$ scores at least $-C_1\sqrt n A$ and stays in a fixed box depending on $n$ in the units $T,W$. Use \eqref{uratio}, \eqref{uallvar}, \eqref{udiam}, \eqref{ulow} and \eqref{ucenter}, with $C_1$ independent of $n$. Extract its $n$ open crossings between multiples of $T$ as before. All actual crossing scores are at most $o_{\PP}(A)$ on this box, as are the omitted scores. The omitted pieces of horizontal displacement $y$ have scores at most $o(A)-c|y|$ with rapid error. Thus for this fixed $n$ the intervening horizontal displacements are $o_{\PP}(W)$ on the event in question.

Record the integer parts of $x$ at the two ends of each extracted crossing with $b_0=0$. Consecutive end and start indices differ by at most two with probability tending to one on this event. For a prescribed list write $j_r$ for the signed index change across strip $r$ and $X_r$ for its unrestricted open maximum between the prescribed cells. By \eqref{udiam} and independence,
\begin{equation*}
 \E\exp\left(c_2\sum_{r=1}^n(X_r/A+c_3|j_r|)\right)\leq C_2^n\,.
\end{equation*}
For the lists with $\sum |j_r|>C_3 n$ the probability is at most $1/8$ that some sum of maxima is at least $-(C_1\sqrt n+1)A$, for large fixed $C_3$. Indeed retain half the exponential penalty, sum the rest over the changes in $\Z$, and allow five choices per join. The first cell is fixed by the starting station. By the same counting bound the other lists number at most $C_4^n$.

Choose $n$ so $\epsilon n>4(C_1\sqrt n+1)$. With probability at least $1/2$ for large $T$, some remaining list then has at least $n/2$ strips with a crossing scoring at least $-\epsilon A$ from its starting cell. Otherwise add the actual scores and use their simultaneous upper bound on the fixed box. If the probability in the claim fell below $p_0$ along a subsequence, independence and translation would bound this probability by $(2C_4\sqrt{p_0})^n$. Each starting cell has exactly $W$ stations. Choosing $p_0$ small proves the claim.

\step{Disjoint occurrence}
Keep only simple crossings from this cell which stay in a sufficiently large fixed box. By \eqref{udiam} a score of at least $-\epsilon A$ there has probability at least $p_0/2$ eventually. By the simultaneous bound, with probability at least $p_0/3$ there is such a path with every segment scoring at least $-3\epsilon A$, by subtracting its prefix and suffix. Apply the band argument used for \eqref{bandlow}, now to the test for a path with this segment property. In the finite open graph let $P$ be the negative maximum score from the starting cell at each reachable site, using only steps into the interior at starts and out of it at ends. There are no positive score cycles. On a directed step the upward jump is at most $B+C<\epsilon A=S$ for large $T$. If every end has $P>A$, every crossing traverses each disjoint band
\begin{equation*}
 [24jS,24(j+1)S)\qquad
 (0\leq j<\lfloor1/(24\epsilon)\rfloor)\,.
\end{equation*}
Between the last point below $24jS+2S$ before the first one above $24jS+8S$ and that point a segment lies in the band and loses more than $3S$ by the increase of $P$. Keeping the costs of the edges with both endpoints in one band certifies failure of the segment test, since every path has such a segment there. The edge sets for different bands are disjoint even with both orientations. As in \eqref{bandlow}, the finite increasing failure event uses strict inequalities. The probability that every end has $P>A$ is thus at most $(1-p_0/3)^{\lfloor1/(24\epsilon)\rfloor}$. This contradicts the lower bound \eqref{ulossprob} of Lemma~\ref{uloss} at $F=2$ for sufficiently small fixed $\epsilon$. This proves \eqref{upos}.


\step{Repetition and all pairs}
Apply \eqref{upos} at $h=\lfloor T/L\rfloor$ for large fixed $L$, and concatenate $k=\lfloor W/w_h\rfloor$ independent trials at that displacement. Then $kh\leq T/2$ by \eqref{upower} and the accumulated moving displacement has modulus at most $D_0 W$. Complete by an independent open crossing to the required station. By \eqref{ulink} this loses at most $C_D A$ with probability at least $1/2$, with constant independent of $L$. Since
\begin{equation*}
 k A_h/A\geq c' \sqrt{W/w_h}\geq c'' L^{\kappa/2}\,,
\end{equation*}
and $k$ is bounded at fixed $L$, this proves a uniform positive probability for score at least $(F+1)A$ at each prescribed pair in the proposition.

Partition the two windows into a bounded number of cells of sufficiently small fixed width in units $W$. For each nonempty cell pair use the last assertion at one representative. By \eqref{uallends}, with failure probability smaller than half that success probability, every score within the cell pair differs by at most $A$ from the representative. The events that all pairs in a cell pair score at least $FA$ are decreasing in costs. Positive association therefore gives a positive uniform lower bound on their intersection. Finally use \eqref{udiam} on a bounded cover of the starting window to impose confinement with smaller failure probability. This proves the proposition.
\end{proof}

