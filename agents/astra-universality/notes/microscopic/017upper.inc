
\subsection{Disjoint occurrence}

For finite independent coordinates with associated entries we use Lemma~\ref{disjoint} below. This comparison with independent copies follows \citet[Lemma \texttt{a:decouple}]{AP}. In particular if the witnesses are disjoint then the probability is bounded by the product of the separate test probabilities. For decreasing tests reverse the order on every coordinate. For Poisson processes we also use the inequality for increasing tests witnessed by disjoint finite lists of marks \citep[Theorem, (4)]{vdB}. Apply it successively since disjoint occurrence of increasing events is increasing. For clocks on a finite set of columns use time as the base space and the column as mark, by \citet[Proposition 3.8]{LP}. Unbounded searches with finite witnesses are obtained by exhaustion.

For clarity, all the piece tests in a bounded box are measurable. With clock marks fixed, the finitely many possible lists give linear inequalities for positions and times at cuts. For Poisson points one may take endpoints and further prescribed intermediate visits at free times and positions in compact boxes. Between designated positions straighten the path, keeping all designated marks. Intersections with the sides of a strip can be included among these positions. On a piece in a strip this straightening preserves confinement since the strip is convex. To require a given span insert also two visits witnessing the span. The inequalities on energies, times and positions of the finite list are continuous off equal times. They can be tested on a countable union of compact sets by requiring positive time gaps and strict margins to be at least $1/k$ and increasing $k$, treating coincident cuts separately. This gives Borel tests by compact projection on each fixed bounded set of the data. The same reasoning applies to bounded marks by using their whole compact range. All Poisson tests of strict exceedance may ignore additional marks on their witnesses.

\begin{proposition}\label{charged}
There are constants $c,C>0$ such that at every large $t$, every interval of initial or final moving positions of length $w$ and $u\geq1$,
\begin{equation}\label{charge}
 \PP\left\{\sup\left(\frac{R}{A}+cL\right)>u\right\}\leq Ce^{-cu}\,.
\end{equation}
Use a supremum over all pieces of path in the time slab $[0,t]$, with the specified end in the interval, and $L\geq0$. In this expression $R$ uses only paths of moving diameter at least $Lw$, with the same two ends for a logarithmic sum. The bound holds in either orientation. For undirected steps it suffices to use simple paths, and we assert the estimate with diameter only for these. For arbitrary walks the estimate holds with absolute moving displacement in place of diameter.
\end{proposition}
\begin{proof}
We give the argument since it must allow steps with shared randomness, logarithmic sums and excursions backwards in time. It adapts \citet[Section \texttt{pc:strip}]{U}. Take $\epsilon$ small below and use Lemma~\ref{badstrip} with $H=\rho K_* D A$. For directed steps first clip both rewards from above at $t^{\xi/2}$. This only decreases the scores. On removing the clipping the error is at most the sum of the two upper excesses at every site that can be visited. For an initial or final moving interval of width $w$ there are at most $Ct^2$ such sites. By \eqref{earlytail} the exponential moment of this sum at a small fixed parameter is at most $(1+C e^{-c t^{\xi/2}})^{Ct^2}$, bounded uniformly. This suffices even for sums over paths.

\step{Large positive scores in a strip}
In a fixed strip of width $10D w$ in moving coordinates let $V$ be the supremum of scores with both ends and the path restricted to the strip, including pieces on arbitrary subintervals and the empty path of value zero. For every integer $j\geq1$,
\begin{equation}\label{bandhigh}
                        \PP(V>jH)\leq\epsilon^j\,.
\end{equation}
For maxima, use a simple path in the undirected case. Cut at each successive gain of $H/3$ from the previous cut. The overshoot is less than $H/3$ for large $t$, by the clipping, bounded positive marks and bounded positive contribution of one undirected step. In the continuous rules gains can be attained at marks or by continuous motion. Each of $j$ pieces gives an upper violation with disjoint witnesses. In the undirected case use the cost variables on the edges of each piece. In the directed case the witnesses use disjoint layers.


For logarithmic sums fix the two ends of a violating sum in the strip. For each reachable vertex $x$ write $L_x$ for the centered logarithmic sum of prefixes to $x$ within the strip. From the final vertex choose successive predecessors with probabilities $\exp(L_x+f_{xy}-L_y)$ where $x$ precedes $y$ and $f_{xy}$ includes the centering. The chance of ever using an edge with $L_y-L_x>H/16$ is at most $2t\exp(-H/16+O(t^{\xi/2}))<1/2$. Thus with probability at least half, on this backward sample read forwards, each band
\begin{equation*}
                   iH\leq L\leq(i+3/4)H\,,\qquad 0\leq i<j\,,
\end{equation*}
contains a segment gaining at least $H/4$. Use the last visit below $(i+1/4)H$ before the first one above $(i+1/2)H$. All its vertices lie in the band. For each band some pair of ends has probability at least $t^{-C}$ of this traversal. The probability is bounded by $e^{-H/4}$ times the exponential sum over segments with these ends in the band, by telescoping the backward probabilities. Hence that sum has logarithm at least $H/4-C\log t>H/100$. The sets of allowed edges are fixed in each witness, with no need to recompute the bands for other completions of the data. The random pair for a site can occur in only one such witness, since its two steps share the departing vertex, or in the arrival rule the arriving vertex. This proves \eqref{bandhigh} by disjoint occurrence.

\step{Crossing from one strip to the next}
Put parallel lines at spacing $(D+1)w+4+2|\bar v|$ in moving coordinates with line zero at the center of the starting interval. From index zero cut successively upon reaching or passing an adjacent line, changing index by its sign relative to the current one. After the first completed step, the overshoot is at most $1+|\bar v|$. For the first step use instead the initial distance at most $w/2$ from line zero. Each completed piece then lies in a strip of width $10 D w$ about the departing line, has absolute moving displacement at least $D w$, and the last piece lies in such a strip without the displacement condition. A continuous path of finite energy has finitely many cuts by Cauchy--Schwarz.

For fixed index and sign take the supremum $V_1$ of these completed piece scores using just the strip, end and displacement requirements, and use $V$ for the last piece. In directed sums take a sum at each specified pair of ends and allow all paths inside the strip there. Define integer charges
\begin{equation*}
 j_1=\lceil (V_1+H)^+/(2H)\rceil\,,\qquad j_2=\lceil V/(2H)\rceil\,.
\end{equation*}
The tail of $j_1$ at integers $k\geq1$ is at most $\epsilon^{\max(1,k-1)}$ by \eqref{tests} and \eqref{bandhigh}. That of $j_2$ is at most $\epsilon^{k-1}$. For an actual decomposition take the charges for its actual pieces (including the option of value zero in the last supremum), using the restricted logarithmic sum at each pair of cut stations in the directed sum case. If these charges attain prescribed positive lower bounds then the corresponding tests on the suprema occur disjointly. In the sum case each restricted sum uses only its own layers.

For $l$ completed pieces and charges $j_i$ including the last charge, each list has value divided by $H$ at most $-l+2\sum_i j_i$. Take $\lambda>0$ with $2e^{-\lambda/2}<1/4$, then $\epsilon$ so small that
\begin{equation*}
     2e^{-\lambda/2}
       \left(1+\sum_{k\geq1}e^{2\lambda k}\epsilon^{\max(1,k-1)}\right)<1/2\,.
\end{equation*}
Summing over $2^l$ sign lists, charges and $l$ shows that the supremum of $-l/2+2\sum_i j_i$ has exponential moment at $\lambda$, as the last charge costs only a fixed factor. For logarithmic sums partition by the full cut list. For each $l$ summing over all times and stations costs at most $C(l+1)\log(2+t)$ in the logarithm, absorbed by $H(l+1)/8$. The diameter is at most $C(l+2)D w$. Use part of the remaining negative linear term for this penalty and sum the resulting geometric series of weights in $l$. For maxima the same bound follows without entropy costs. Reversal proves the assertion at an end interval. Loop erasure proves the displacement version.
\end{proof}

