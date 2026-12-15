
\section{Separation of two paths with small slack}\label{sec:compare}
We use the box comparison and averaging over two covers from \citet[Proposition \texttt{a:compare}, Lemmas \texttt{a:box}, \texttt{a:separate} and \texttt{a:net}, Corollary \texttt{a:ind}]{AP}. We obtain the comparison by a covariance with the event of exceeding one fixed level.

For each fixed $B\geq1$, with probability at least $p_B>0$ uniformly at large $l$, every pair of stations on the faces of a slab of length $l$ with $|P|\leq(B+2)W_l$ has a crossing with
\begin{equation}\label{goodbox}
 A\geq(B+1)Q_l\,,\qquad |P|\leq L_0 W_l\ \text{throughout}\,,
\end{equation}
for fixed $L_0=L_0(B)$. Indeed use the first and last quarters to join to the rounded center line. By Proposition~\ref{moving}, \eqref{Dpower} and \eqref{timepower}, all these connections are present and cost at most $C_B Q_l$ with probability at least $3/4$ each for the two quarters. Use \eqref{beat} with sufficiently large fixed gain on the middle half, independently. The rounding error in the middle displacement is at most one. Finally \eqref{slabupper} bounds the probability that some crossing with the stated gain leaves the large window by less than half the probability just obtained for $L_0$ large. The event \eqref{goodbox} uses only clocks in its stated region because the ringing station on a used transition is one of its two states.

Consider an optimization of $A$ plus offers fixed by data outside a deterministic box of duration $s$ and transverse radius $2R W_s$. We allow arbitrary offers on permitted pairs of endpoints, including earlier and later continuations. Inside the box each route and its value use only the marks it traverses. Adding or removing unused marks preserves the route and its value. Between two of its states one may substitute every crossing of that time subinterval inside the box. Use measurable problems with finite attained maxima $U$ on existence of a route, putting $U=-\infty$ otherwise. We only use the paths, cuts and restrictions in the finite clock diagrams described above, or their almost surely finite searches by \eqref{word}. The data conditioned upon leave independent rate-one clocks in the box.

\begin{lemma}\label{smallball}
There exist $\gamma\in(0,1/8)$ and $C_0$ such that for all large integers $m$, $s\geq C_0m$, $1\leq R\leq m^\gamma$, $0\leq d\leq Q_s/(20\sqrt m)$ and real $Z$ fixed by the exterior, the following event has conditional probability at most $C m^{-\gamma}$.
\begin{enumerate}
\item The maximum satisfies $|U-Z|\leq d$.
\item Some path with slack at most $d$ crosses the slab inside $|P|\leq R W_s$ with $A\geq-R Q_s$ on its crossing.
\end{enumerate}
\end{lemma}
\begin{proof}
Take $\gamma<\min(1/8,(1-2\beta_+)/4)$ and condition as stated. Divide the slab into $m$ parts of length $l=s/m$. Use in each part all boxes of transverse radius $L_0 W_l$ centered at multiples of $W_l$ and contained in the original box. Take $B$ from \eqref{varbound} and let $G_j$ be \eqref{goodbox} for box $j$ about its center. Their number is at most $C m R W_s/W_l\leq C m^{1+2\beta_++\gamma}$. For the centered random variable
\begin{equation*}
 V_0=\sum_j\left(\frac{\ind_{G_j}}{\PP(G_j)}-1\right)\,,
\end{equation*}
the variance is at most $C m^{1+2\beta_++\gamma}$, since the number of neighbors of a box meeting it is bounded. Let $T=\{U>Z+d\}$. Given the exterior of box $j$, its summand has nonnegative covariance with $\ind_T$ by positive association \citep[Theorem 20.4]{LP}. On exteriors where $G_j$ forces $T$ this conditional covariance equals the conditional probability of $T^c$.

On the event of the lemma with success of the internal test \eqref{varbound}, take a witness. In at least half the parts its endpoints are within $(B+2)W_l$ of a retained center with old piece score at most $B Q_l$. This uses $W_s/W_l\geq c m^{2\rho}$ to fit the boxes. In each such box $G_j$ forces $T$ given the exterior. The path outside this part is unchanged and the new crossing gains at least $Q_l\geq Q_s/\sqrt m$ starting from a total at least $Z-2d$. Hence, writing $E$ for the tested event and recalling $E\subset T^c$,
\begin{equation*}
 (m/2)\big(\PP(E)-Ce^{-cm}\big)
 \leq\E[V_0\ind_T]\leq C m^{(1+2\beta_++\gamma)/2}\,.
\end{equation*}
This gives the assertion with the chosen $\gamma$.
\end{proof}

\subsection{Diameter at interior times}
Take an interval of times $[0,n]$ and a deterministic open subinterval $J$ in units of $n$. Condition on the exterior of $nJ$ leaving its clocks independent. Consider such an optimization with paths starting before and ending after this open interval, allowing all substitutions inside. We also allow restriction to a transverse tube in $nJ$, using just its internal clocks. In that case assume the paths being compared in the next assertion stay at least $W/H$ from the walls throughout $nJ$. The condition concerns only the tested paths. Substitution is allowed everywhere in the tube.

\begin{lemma}\label{separation}
For every $d>0$ there is $L=L(d)$ such that for all sufficiently large $H$, $n\geq H^L$ and $0\leq\lambda\leq H^{-L}$, the following failure intersected with $\mathcal B(H,\lceil H^{40}\rceil)$ has conditional probability at most $H^{-d}$. Failure means that there are two paths satisfying \eqref{controlled}, each with slack at most $\lambda Q$, having transverse separation greater than $W/H$ at some time of $nJ$ at distance at least $n/H$ from its boundary. For a tube restriction one may use an independent full extension for $\mathcal B$.
\end{lemma}
\begin{proof}
Put $M=\lceil H^{40}\rceil$. Use $O(M)$ deterministic bands of length $s=n/M$ inside $nJ$ covering the tested times. Under the stated control the two paths on a band containing a failure stay within $C H M^{-\rho}W\leq W/(100H)$ of their respective positions at the failure. Take a center near the first position on a transverse grid of step $W/(100H)$, among $O(H^2)$ choices. Put $R W_s=W/(10H)$. By \eqref{timepower},
\begin{equation*}
 1\leq R\leq C M\,,\qquad R Q_s=\frac{Q^2}{10H Q_s}\geq c M^\rho Q/H\,.
\end{equation*}
The first path crosses the inner box with $A\geq-R Q_s$, and the second avoids the outer box. In a restricted problem this outer box lies inside the tube. Set $Z$ equal to the best total avoiding use of clocks in that outer box, using zero if there is no such route. This is determined by its exterior, and $U-\lambda Q\leq Z\leq U$ on failure.

Apply Lemma~\ref{smallball} with $m=\lceil H^{D_1}\rceil$ and $d$ there equal to $Q_s/(20\sqrt m)$. First take $D_1$ large enough for $R\leq m^\gamma$ and summation over $O(M H^2)$ boxes with the required error, then $L$ large enough for $s\geq C_0m$ and $\lambda Q\leq Q_s/(20\sqrt m)$. The bounds hold given each box exterior, so taking conditional expectations gives the claim.
\end{proof}

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1cm,y=.82cm,>=Stealth]
\fill[blue!10] (4,.68) rectangle (5.5,1.42);
\draw[blue!60!black] (4,.68) rectangle (5.5,1.42);
\draw[dashed] (4,.86) rectangle (5.5,1.24);
\draw[gray] (4,-1.35)--(4,1.65) (5.5,-1.35)--(5.5,1.65);
\draw[thick,->] (0,0)--(1,.8)--(2.8,.4)--(4,1.04)--(5.5,1.07)--(7,1.3)--(9.5,.2);
\draw[thick,->] (0,0)--(1,-.6)--(2.8,-.5)--(4,-.87)--(5.5,-.85)--(7,-.52)--(9.5,.2);
\node[below] at (4.75,-1.39) {$s$};
\node[above] at (4.75,1.55) {comparison box};
\end{tikzpicture}
\caption{Two paths separated in one band. The second path gives a competing total using only clocks outside the box.}
\end{figure}

\subsection{All endpoint pairs}
Let $\Y_n(D,\lambda)$ be the transverse positions at time $n/2$ of paths between the two fixed faces with $|P|\leq D W$ at both ends and slack at most $\lambda Q$ for their own endpoints.
\begin{lemma}\label{nets}
For fixed $D,\delta>0$ there is $K=K(D,\delta)$ such that for each $r>0$, all sufficiently large $n$ and sufficiently small $\lambda\geq0$, with probability at least $1-\delta$ the set $\Y_n(D,\lambda)$ is covered by $K$ intervals of length $r W$. For two independent copies the chance of a pair of positions within $r W$ tends uniformly to zero as $n\to\infty$, $r,\lambda\to0$.
\end{lemma}
\begin{proof}
Take two subslabs in proportions $[1/8,1/5]$ and $[4/5,7/8]$. Outside probability $\delta/4$ all paths in question for $\lambda\leq1$ stay in $|P|\leq C_*W$ and every subpath has $A'\geq-C_* Q$ for fixed $C_*$. This follows by Proposition~\ref{moving} including connectivity on the two face windows, \eqref{Dpower} and the bound following \eqref{controlled}. In each subslab cover all crossings meeting these position and lower score bounds, using only its clocks and a finite spatial window containing the specified range. By Proposition~\ref{pack} and \eqref{timepower}, outside probability $\delta/4$ the product mass is at most a fixed integer $K_1$.

Given the exterior of the open middle half, consider every pair of vertices of the two covers. Between the two specified vertices apply Lemma~\ref{separation} for paths connecting them, with the indicated convention at a mark, and with $d=2$. On $\mathcal B(H,\lceil H^{40}\rceil)$ the exceptional pairs with a failure have conditional expected mass at most $K_1 H^{-2}$ on the product mass bound. More precisely count failures intersected with this single control event. Take $H>C_*$ large with $2/H<r$, control failure probability below $\delta/4$ and $2K_1 H^{-2}<\delta/4$. Take $n$ large and $\lambda$ small as in the lemma. By Markov's inequality outside the listed exceptions the exceptional mass is below $1/2$.

For a maximal family of middle positions separated by more than $W/H$ take one path per position. The pairs visited on each path have product mass at least one. Every two such paths sharing a pair have their intervening parts satisfying \eqref{controlled} with slack at most $\lambda Q$ for that pair by substitution. Thus their shared pairs are exceptional. Removing these leaves disjoint supports with mass at least $1/2$ each. There are at most $2K_1$ such positions.

For an interval of length $3rW$ the probability of a hit in one sample tends to zero uniformly in its location. Translate the line and interval together in physical space by each integer from zero to $\lfloor W\rfloor$. All the translated endpoint windows belong to those for parameter $D+1$ about the old line. On the covering event for $D+1$, at most $K(D+1,\delta)(4rW+2)$ translates can hit. Divide by $\lfloor W\rfloor+1$, using translation invariance, and then let $\delta$ decrease. Covering the first sample at fixed $\delta$ and conditioning now proves the independent comparison. Covers can be chosen measurably by starting each interval at the leftmost uncovered point.
\end{proof}

