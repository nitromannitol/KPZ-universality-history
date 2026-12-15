
\section{Covering crossings of a short slab}\label{sec:pack}

Here and in the next sections work at a retained $r$ as in Lemma~\ref{negative}, always including its earlier retained sizes in the tests of Section~\ref{sec:compact} when needed. Take a slab of duration $c_* r$ for fixed positive dyadic rational $c_*$, at cuts, with positions measured about a fixed line of velocity $v$. We use the counting argument of \citet[Theorem \texttt{k:crowd} and Lemma \texttt{k:dual}]{AP}. In our matrices distinct cut stations need not have independent data for their steps. We obtain a cover by small intervals by taking limits in a deterministic argument with paths. This will require no uniform rate for the probability of close positions in two independent samples.

\begin{lemma}\label{packing}
Fix $H\ge1$ and $\epsilon>0$. There exists an integer $k$ independent of $n$ such that with probability at least $1-\epsilon$ there do not exist $k$ pairwise nonmeeting matrix crossings from the initial window of radius $H W_r$ with total score at least $-k H S_r$.
\end{lemma}


\begin{proof}
Take $l$ an earlier retained time and divide into $m=c_* r/l$ equal slabs, choosing $r/l$ as large as needed within fixed bounds by \eqref{between}. In particular $m$ is an integer. By \eqref{grow},
\begin{equation}\label{mshort}
                    m S_l/S_r\ge c m^\eta\,.
\end{equation}
Use \eqref{negmgf} at $l$ with its retention parameters. Decrease $\nu$ for \eqref{cutoffanc} and \eqref{thin} at $l$, choosing the bottom cutoff between $d$ and $l$ if necessary. All constants can be taken uniform as we increase this fixed ratio before taking $n$ large. A crossing using a supplementary move in a realizing sequence cannot contribute to the asserted tuple with rapid error for fixed $k$, by the score bound for such paths and the upper bounds from the prescribed window. Use only paths without these moves for the estimate.

Record the successive cell indices $h_{ij}$, $1\le i\le k$, $0\le j\le m$, using cells of moving width $\delta_* W_l$ about the reference line. For nonmeeting paths each column is ordered by the same labeling of paths. Indeed an inversion between two cuts requires separation at most $2R_0$ at the first, by the step restrictions. Initially $|h_{i0}|\le C_H m$ by \eqref{ratios}. Put
\begin{equation*}
                       V=\sum_{i,j\ge1}|h_{ij}-h_{i,j-1}|\,.
\end{equation*}
For a fixed array use \eqref{negmgf} on each slab with its indicated starting cells. The expectation of the supremum of the product over nonmeeting realizations is bounded by the product of these separate expectations. In fact integrate the simultaneous strict exceedance of factor thresholds as in Proposition~\ref{costwidth}, using Lemma~\ref{disjoint} inside the slabs. Thus with $a_1=\lambda e_0\delta_*<b/4$ the probability of this array attaining the total in the statement is at most
\begin{equation*}
       \exp(-b k m+\lambda k H S_r/S_l+a_1 k m-a_1 V)
                       \le\exp(-b k m/2-a_1 V)
\end{equation*}
for sufficiently large $m$ by \eqref{mshort}.


For $V>C_1 k m$ the sum of $e^{-a_1 V}$ over the arrays is at most
\begin{equation*}
       (C_H m)^k e^{-a_1 C_1 k m/2}
         \left(\sum_{j\in\Z} e^{-a_1|j|/2}\right)^{km}\le1
\end{equation*}
for sufficiently large $C_1$. Otherwise each column has sum of absolute entries bounded by $H_1=(C_H+C_1)km$. As in \citet[Section 19]{BD}, list multiplicities of the positive and negative integers. The count per column is at most
\begin{equation*}
          e^{u H_1}\prod_{j\ge1}(1-e^{-u j})^{-2}
                        \le e^{C\sqrt{H_1}}\,,\qquad u=H_1^{-1/2}\,,
\end{equation*}
since the log of the product is $2\sum_{i\ge1}1/(i(e^{iu}-1))\le C/u$. The multiplicity of zero is then determined. For $k$ sufficiently large relative to the upper bound on $m$, the count over all $m+1$ columns is at most $e^{bkm/4}$. Taking $k$ large for the specified probability and then taking $n$ large proves the claim.
\end{proof}

\subsection{A finite family of curves}

For a continuous function $K(x,s;y,t)$ on ordered pairs with $s<t$ assume
\begin{equation}\label{triangle}
         K(x,s;y,t)\ge K(x,s;z,u)+K(z,u;y,t)
                   \qquad(s<u<t)\,.
\end{equation}
The length of a continuous curve on an interval is the infimum over finite time partitions of the sum of $K$ over its consecutive positions. Lengths add across a fixed cut since the partition sum can only decrease on refinement. The length is upper semicontinuous under uniform convergence since each partition sum is continuous.

\begin{lemma}\label{flow}
Suppose a finite family of continuous curves on the same compact interval of positive duration each has length at least $-H$. Either there is a finite set of points with nonnegative weights of total mass less than $k$ giving each curve weight at least one, or the union of the graphs contains $k$ pairwise disjoint graphs of continuous curves with total length at least $-k H$. Here $k$ is a positive integer.
\end{lemma}


\begin{proof}
For each nonempty incidence set of a point with these curves keep one point. In the absence of the first alternative finite linear programming duality \citep[Section 5.2.4, Lagrange dual of LP]{BV} supplies a packing of the curves with total mass $k$ and mass at most one through every point. Indeed the finite cover and packing are feasible with bounded optimal values and one may scale the packing down to $k$.

For each nonempty subfamily put in one countable list a dense subset of the closed set of times at which all its curves agree, using no times when this set is empty. Include the time faces. Take increasing finite sublists including the faces and exhausting the list. For each sublist build a directed network with vertices the points of the curves at its ordered times, identifying coincident points. Arcs are the intervening pieces of the curves with costs equal to minus their lengths, which are finite by additivity. The packing gives a flow of value $k$ and cost at most $k H$ with unit vertex capacities. Split each vertex with an edge of capacity one, adding a source and sink and taking remaining capacities $k$. An integral minimum cost flow exists \citep[Theorem 4.10.3]{BG}. The network is acyclic, so this gives $k$ curves with total length at least $-k H$ and disjoint graphs at the listed times.

All these routed curves are equicontinuous. On a time interval their endpoints are connected by a chain of original graphs meeting there, and repeated labels may be removed from the chain. The displacement is bounded by the number of original labels times the largest oscillation on the interval. Pass to uniform limits by compactness \citep[p.~1, Theorem]{AA}. Their graphs lie in the union, with total length at least $-kH$ by upper semicontinuity. At each listed time the limits are still disjoint since the available set of positions there is finite.

If two limiting curves meet at any time, let $\mathcal A$ consist of all original labels at that meeting. In some neighborhood of that time the two curves take values only from labels in $\mathcal A$, by continuity and finiteness. A listed time of simultaneous coincidence for all labels in $\mathcal A$ lies in the neighborhood, a contradiction.
\end{proof}


\subsection{Return to the matrices}

\begin{proposition}\label{smallcover}
Fix $H,\epsilon>0$. There is $k<\infty$ such that for every $b>0$, at all sufficiently large $n$, with probability at least $1-\epsilon$ the following cover exists. On the slab of duration $c_* r$ cover all matrix paths with both ends in moving positions of absolute value at most $H W_r$ and scores at least $-H S_r$. The cover places nonnegative weights of total mass less than $k$ on finitely many intervals of radius $b W_r$ at cuts of the slab. Each such path visits weight at least one. The cover can be chosen measurably from the data of the slab.
\end{proposition}
\begin{proof}
Use the units at $r$ with the time interval translated to $[0,c_*]$. The station and time meshes in these coordinates tend to zero. For each fixed window size the compactness estimates of Proposition~\ref{compact} hold with arbitrarily high probability with fixed constants by \eqref{singlefreq}. This may use an independent extension of the slab for the probability estimate. In particular the scores in the slab on pairs in a fixed compact region off the time diagonal are bounded and have the vanishing modulus there. All tested paths stay in a common bounded region and have the movement estimate in that proposition. Impose such bounds also for all larger integer window sizes with error probabilities summing to less than $\epsilon/3$, using only the first $j_n\to\infty$ windows at size $n$. This is possible by taking the thresholds for each fixed size in succession. Impose also the exclusion in Lemma~\ref{packing} for $H+1$ with error $\epsilon/3$, enlarging $H$ to at least one.


If the result fails, choose deterministic realizations along a sequence satisfying these bounds on which no such cover exists for some fixed $b$. Pass to a subsequence on which all best scores converge locally uniformly off the time diagonal to a continuous $K$, in the sense of convergence at all convergent pairs of mesh points with distinct limiting times. Indeed use a diagonal choice on nearest mesh points to a countable dense set, then the common asymptotic modulus. By concatenation $K$ satisfies \eqref{triangle}. It is bounded above on bounded windows including arbitrarily short durations by item 3 of Proposition~\ref{compact}.


Linearly interpolate the cut positions for describing the paths. Their possible subsequential uniform limits form a compact family by the movement estimate and diagonal selection. If the family is empty the assertion is immediate. Each such curve has length at least $-H$ since the score on the path is bounded above by each partition sum of best scores, using nearest cuts and passing to the limit. The initial and final positions lie in $[-H,H]$.

Suppose $k$ disjoint graphs in this union have total length at least $-kH$. Their separation has a strictly positive minimum by compactness. All their individual lengths and the lengths of every subarc have a common finite lower bound, using the upper bound on complementary lengths by one partition step each. On a sufficiently fine fixed time partition, round times and positions to the meshes and connect by paths attaining the best scores. For this fixed partition the total score is at least $-kH-o(1)$. Each connecting piece has a lower score bound independent of the fineness chosen, since its limiting score is at least the corresponding length. Thus by the movement bound for these larger fixed windows the connecting pieces stay within a quarter of the minimum separation of their initial positions, choosing the partition fine enough and then $n$ large enough. They give $k$ crossings without a meeting since $R_0/W_r\to0$, contradicting the exclusion for $H+1$.

Apply Lemma~\ref{flow} to a finite uniform $b/8$-net from the compact family. The resulting weighted points can be rounded in time and space to mesh points. Every tested path is eventually within $b/4$ in uniform distance of a net member, by compactness. Equicontinuity of the net members shows that the intervals of radius $b$ around the rounded points give the required cover. This is the contradiction. In making the choice one can take centers at cut stations. The list of paths and the possible nonempty incidence matrices for these intervals are finite in the matrix problem with the indicated starting window. Fix one feasible solution for each such incidence matrix when available. This proves measurability without using the independent extension.
\end{proof}

