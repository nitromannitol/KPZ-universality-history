
\section{All pieces of paths in a slab}\label{sec:pieces}
Write $w=w_L(h,d)$, $W=L\sqrt w$ as in \eqref{Lwidth} for large $h$. Let $\bar v$ be the midpoint of the sublevel in that definition and take $v_d\in I_d$. For a path $\pi$ write $X(s)$ for its column, $\tau$ for its duration and $z$ for its displacement. Include both states of every used mark in oscillations. Put
\begin{equation*}
 A_d(\pi)=S(\pi)-b(d)\tau-dz\,,\qquad
 D_v(\pi)=\osc_{s\in\pi}(X(s)-vs)\,.
\end{equation*}

\begin{lemma}\label{pieces}
Suppose at every $s\in[h,4h]$ for every displacement $z$ with $|z-s\bar v|\leq w/8$,
\begin{equation}\label{cheap}
 \E|\capK_s(0,z)-F(s,z)|\leq K_0 W\,,
\end{equation}
where $K_0$ is fixed. In an interval of time of length $h$, for a specified interval of transverse positions $x-v_d s$ of length $w$, and $B\geq1$,
\begin{equation}\label{piecesbd}
 \PP\{\exists \pi:\ A_d(\pi)/W+c D_{v_d}(\pi)/w>B\}
 \leq C e^{-cB}\,.
\end{equation}
The test is over all paths contained in the time interval with their first transverse position in the specified interval. One may instead restrict the last transverse position. Moreover
\begin{equation}\label{freeexp}
 \PP\{|U_h^d(0)-hb(d)|+|H_h^d(0)-hb(d)|>B W\}
 \leq C e^{-cB}\,.
\end{equation}
Constants may depend on $K_0$. These conclusions hold for either rule.
\end{lemma}
\begin{proof}
The division into subpaths below uses the disjoint tests in \citet[proofs of \texttt{eq:tube} and \texttt{eq:basicpiece}]{Uref}. Here Proposition~\ref{spatial} gives the first bound for a whole interval of starting stations directly. Use $\bar v$ as transverse velocity since $|\bar v-v_d|\leq w/h$, enlarging the initial interval by $2w$ after centering the time origin. Reflection and reversal give the last-position version from the first since \eqref{cheap} holds also for the transposed score at the same displacement in law. Reversing and reflecting a path preserves its slope.

\step{One interval of starts}
For $e=d,d\pm c_0 W/w$, with $c_0$ fixed small, \eqref{nearwidth} with the new budget shows that in the range of \eqref{cheap}, the difference of $sb(e)+ez$ from $F(s,z)$ is at most $C W$. Thus a prescribed connection in this range has $A_e\geq-C' W$ with probability at least $3/4$. Testing also a central displacement at time $s$ shows
\begin{equation*}
 \E|U_s^e(0)-s b(e)|\leq C W\qquad (h\leq s\leq4h)\,.
\end{equation*}
Indeed the centered mean is nonpositive by \eqref{dual} for ordinary scores and by the affine mean comparison in the proof of Proposition~\ref{affwidth} after reversal for the other rule. On absence one can stay, and the cap in \eqref{cheap} costs at least that much. Therefore by \eqref{spatialmax} the expected positive part of the largest centered free score at duration $3h$ on an interval of at most $D w+4$ starting stations is at most
\begin{equation}\label{manyfree}
 C\sqrt D\, W\qquad (D\geq1)\,.
\end{equation}

For starts in a transverse interval of length $D w$ in $[0,h]$, we claim for $x\geq1$ that
\begin{equation}\label{freetimes}
 \PP\{\exists\pi:\ A_d(\pi)+c_0(W/w)|z-\bar v\tau|>xW\}
 \leq C\sqrt D/x\,.
\end{equation}
Use the two perturbed slopes, absorbing $O(W)$ for the intercept by \eqref{nearwidth} with the new budget. It suffices to bound the probability of $A_e>xW$ for large $x$. Use a finite time grid first. Select a witness with latest starting time, breaking ties by a fixed rule using only the future at that time. Prepend from time $-h$ from the nearest station to the selected start minus $\bar v$ times the connecting duration. This earlier station lies in a fixed interval of length $Dw+2$. Conditional on each selection, the connection has $A_e\geq-C'W$ with probability at least $3/4$. For the resulting test from this earlier interval and time to an end by time $h$, with threshold $(x-C')W$, choose the earliest successful end using only its past. Append a nearest central connection to time $2h$ with the same conditional lower bound. The probability of the resulting $3h$ test is at least $(3/4)^2$ times the original probability. Now apply \eqref{manyfree} and Markov. Exhaust finite spatial boxes and increase the time grids. Every strict witness can be approximated preserving its marks since endpoints can be moved by arbitrarily small amounts, with either convention for marks at a cut. For transverse interval boundaries allow one extra column on each side. This gives \eqref{freetimes}.

\step{An exponential bound inside a tube}
For a fixed transverse tube of width $D w$, $D\geq1$, let $Z$ be the supremum of $A_d$ over paths staying in it in $[0,h]$, allowing zero. On first exceeding a level, a prefix overshoots by at most $1+|d|$. Thus a score above $2x+1+|d|$ implies two disjoint witnesses above $x$ inside the tube, by cutting just after first passage, or by using an arbitrarily small increase of $x$. Use \eqref{freetimes} at a fixed large multiple of $\sqrt D\, W$ and the disjoint occurrence bound of Section~\ref{sec:fast}. Iterating squaring at thresholds $x_{j+1}=2x_j+1+|d|$ gives
\begin{equation}\label{tubetop}
 \PP\{Z>B\sqrt D\,W\}\leq C e^{-c B}\quad(B\geq1)\,.
\end{equation}

\step{Leaving the tube}
Take a starting interval of width $w$. In transverse coordinates put lines at signed distances $j R w$, $j\in\Z$, from its center, with $R$ fixed large. Start at index zero. Cut successively at the first passage of either adjacent line and change the index by the corresponding sign. An overshoot is at most one. Use the state on the reached side at a jump. There are finitely many cuts for every path since its variation is finite. For each completed piece with given index and sign the start is within $w$ of the current line, the piece stays in the tube of width $3R w$ about it, and $|z-\bar v\tau|\geq(R-2)w$. For the supremum $M$ of $A_d/W$ over all such pieces, taking $-\infty$ on absence, \eqref{freetimes} gives
\begin{equation*}
 \PP\{M>-c_0 R/2\}\leq C/R\,.
\end{equation*}
By \eqref{tubetop} and Cauchy--Schwarz, for small fixed $\theta>0$,
\begin{equation*}
 \E\exp(\theta M/\sqrt R)\leq e^{-c_0\theta\sqrt R/2}+C/\sqrt R\,.
\end{equation*}
The last incomplete piece has this moment bounded by $C$ by \eqref{tubetop} alone. Choose $R$ large so the bound for a completed piece is at most $1/4$.

For a prescribed list of signs, the expected supremum of the product of the exponential factors over decompositions is bounded by the product of these separate moments. Indeed integrate in the positive thresholds of all factors the indicator of disjoint occurrence of their individual tests. It bounds the product for every one decomposition by the volume of its threshold rectangle, and its expectation has the required bound by Section~\ref{sec:fast}. All tests require only lists of marks since adding marks may be ignored. With $k$ completed pieces the oscillation in units of $w$ is at most $C R(k+1)$. Summing over at most $2^k$ sign lists therefore still gives a geometric series with a sufficiently small positive coefficient on this oscillation inside the exponential. This proves \eqref{piecesbd} by exponential Markov.

\step{Lower tail of a free score}
Monitor $U_s^d(0)-sb(d)$ for $s\in[0,h]$. Its downward motion is continuous, since waiting is free and a bounded diagram suffices almost surely. Consider its first drop to $-B W$ before $h$. At that time all centered scores from zero are at most $-B W$. Moreover at transverse cell $j$ of width $w$, numbered from zero, they are at most $(B-c|j|+C)W$ outside a single event of probability $C e^{-cB}$ by \eqref{piecesbd} from zero. From the stopping cut the remaining field is fresh by the strong Markov property. Apply \eqref{piecesbd} for paths starting in each cell, with thresholds a small multiple of $B+|j|$. Outside another failure of probability $C e^{-c'B}$, no continuation brings the score above $-B W/2$ at $h$, by taking the smaller of the two bounds on each prefix. The earlier exceptional event can be subtracted without conditioning on its complement. The first moment bound at $h$ thus bounds the drop probability by $C/B+C e^{-c' B}$. Fix $B$ making this at most $1/2$. After a drop, restart from a maximizing station. A further drop by $B W$ requires such a drop from that station within a fresh time horizon at most $h$. Iteration gives the exponential lower tail. The upper bound is \eqref{piecesbd}, and reversal gives \eqref{freeexp} for affine heights.
\end{proof}

