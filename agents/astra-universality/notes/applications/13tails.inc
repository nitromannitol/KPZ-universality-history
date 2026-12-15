
\section{Removing the cutoff in first passage}\label{sec:tails}

Take independent copies of a finite nonnegative random variable $\tau$ on the unoriented edges. Put $S(u)=\PP(\tau>u)$ and let $U_j$ denote the minimum of $j$ independent copies. The index $j$ counts available first edges. It equals $4$ in the plane, $3$ in the closed slab and $1$ in the open slab. In the modified environment retain the costs through $M=\log^2(2+N)$ and replace all larger costs by variables in $[M,M+1]$, using the same rule with independent randomness on each edge.

Suppose Theorem~\ref{und} applies to these modified costs. Use its deterministic $m_N\to m$ and put
\begin{equation*}
 F_N^{(j)}(x,s,y,t)=B^{-1}K^N_{s,t}(Ax,Ay)\,,
\end{equation*}
with that choice of allowed paths and the \textbf{original} costs, keeping the same centering and interpolation. Use $\widehat F_N^{(j)}$ for the modified costs. All three versions use the same environment. A list of evaluations below is a nonempty finite deterministic list of arguments, allowed to depend on $N$ and converging to arguments in $\D$. Use Lebesgue measure in the scaled coordinates for local convergence in measure and local $L^p$.

\begin{theorem}\label{endpoint}
For the three rules jointly, $F_N^{(j)}$ converges in distribution to $\DL$ for local convergence in measure and for lists of evaluations at their respective limiting arguments. For each rule and each of the following topologies, tightness is equivalent to convergence in law to $\DL$, and to the indicated tail test.
\begin{center}
\begin{tabular}{ll}
\toprule
Space & Test as $u\to\infty$\\
\midrule
$c^\alpha_{\rm loc}$, $0\leq\alpha<1$
 & $S(u)^j=o(u^{-5/(1-\alpha)})$\\
$L^p_{\rm loc}$, $1\leq p<\infty$
 & $S(u)^j=o(u^{-5p/(p+5)})$\\
\bottomrule
\end{tabular}
\end{center}
All the asserted convergences hold jointly for finite collections, using the same landscape.

For a nonempty compact $K\subset\D$, consider $\|\cdot\|_{\alpha,K}$ under its tail test. Also consider the $L^p(K)$ norm under its test when $K$ is a product of two closed rectangles of positive area in $\D$, and the maximum norm on a list of evaluations without a tail test. For every $q>0$ convergence of the $q$-th moments of the respective norms to the finite limiting moment holds exactly when
\begin{equation}\label{uj}
 \E U_j^q<\infty\,.
\end{equation}
If \eqref{uj} fails then the moments are infinite for every sufficiently large $N$. For $q\geq1$ the same condition characterizes convergence in Wasserstein distance of order $q$ in each of these normed spaces, under the same tests.
\end{theorem}

With $\alpha=0$ this gives local uniform convergence, with the respective powers $5/4$, $5/3$ and $5$. For the costs in Section~\ref{sec:first} with a moment above one, the $L^1_{\rm loc}$ and evaluation conclusions always apply and the $L^p_{\rm loc}$ and uniform tests agree with \citet[Sections F1 and F9]{U}. We use their endpoint tests and arms. The change for H\"older convergence is that a neighboring jump has to be small at a lower threshold. Theorem~\ref{holder} allows that change, and a comparison using crossings at a fixed cost will need no moment assumption beyond the stated hypotheses on the modified environment. We include also moment orders different from $p$ in $L^p$.

\subsection{The endpoint comparison}

Write $a=N^{1/3}$, $Q=N^{5/3}=a^5$. A compact set of endpoints is covered by finitely many products of rectangles with a fixed positive time gap. Use one such product and allow fixed enlargements retaining a positive gap. Use the interiors for the finite cover, so every pair of arguments in the compact sufficiently close to one another lies in a common product. For the other pairs the supremum bound controls the quotients. Each rectangle has $O(Q)$ sites. At the nodes of the interpolation grid the vertices of one pair will be called $z,z'$. All probability bounds are uniform over the product, with constants allowed to depend on it, the cost law, fixed compact parameter intervals and the indicated exponents.

\begin{lemma}\label{arm}
There are nonnegative variables $J_z^-,J_{z'}^+$ depending on a single endpoint and its role, such that with rapid error at all nodes,
\begin{equation}\label{detour}
 |F_N^{(j)}-\widehat F_N^{(j)}|(z,z')\leq
 \frac{C}{a}(M+J_z^-+J_{z'}^+)\,.
\end{equation}
Each variable $J$ on the right divided by $a$ tends uniformly in law to zero, in the sense that $\sup_J\PP(J>\epsilon a)\to0$ for every $\epsilon>0$. For every $\gamma>0$, all large $N$ and all $u\geq a^\gamma$,
\begin{equation}\label{armtail}
 \PP(J>u)\leq C S(cu)^j+C\{M S(cu/M)\}^{2j}\,.
\end{equation}
\end{lemma}
\begin{proof}
\step{A path for the lower truncation}
Both costs dominate $\tau\wedge M$. With rapid error all the infima in this lower truncation are attained in a polynomial box. To see this, a trial for each pair costs at most $C M N$. The modified cost along every path is at most $(1+1/M)$ times its cost in the lower truncation. For the modified environment, with rapid error, the plane cost from each start to every vertex on the square of radius $N^4$ about that start in maximum norm is at least $cN^4$. Indeed fix a nonzero label $m_*$ of Theorem~\ref{und}. By lattice symmetries take the station displacement with sign of $m_*$ and magnitude $N^4$, and the time displacement $h$ with $hP(m_*)\leq0$. By dominance the plane cost is at least
\begin{equation*}
 |m_*|N^4-hP(m_*)-|S_{m_*}(z,V)|\,,
\end{equation*}
for the corresponding transformed endpoints in the transformed medium, which has the original law. The last term has $p$-norm at most $C_p N^2$ at each such endpoint for every $p\geq1$. Use Lemma~\ref{usharp} at height $|h|$, with reversal of the difference for negative $h$, and then \eqref{momrow} for the remaining displacement of at most $C N^4$ steps, using the cap for fewer than $N$ steps. A union bound gives the assertion. No competitive path in the lower truncation can reach the square. Erasure of loops in the finite graph now gives attainment.

\step{Paths of bounded edge cost}
Choose a finite $L$ such that $\PP(\tau\leq L)$ exceeds the critical probability for bond percolation on the square lattice. For rectangles with integer side lengths between $r/2$ and $10r$, with probability at least $1-Ce^{-cr}$ there is a path crossing in the specified direction of length at most $C r$ with every cost at most $L$. Indeed \citet[(4.15)]{BR}, quoting Kesten, give at least $c r$ vertex-disjoint crossings except on the indicated event, and the rectangle contains only $O(r^2)$ vertices.

In the open case remove the two mandatory edges for purposes of constructing the middle of a path. Work in the induced graph on the interior rows, in the closed graph, or in the plane, respectively. For a center in the graph, also allowing an original endpoint just outside it in the open case, construct a connected union of such paths between radii $r$ and $2r$ in maximum norm. Assume that the height of the graph exceeds $5r$. The union is to meet every path in the graph from distance less than $r$ to distance greater than $2r$. In center coordinates cross the two vertical bands
\begin{equation*}
 r\leq |i|\leq 2r\,,\qquad |s|\leq2r\,,
\end{equation*}
vertically, clipping them to the graph. Cross the two horizontal bands given by interchanging $s,i$ horizontally, omitting a horizontal band if it is clipped by the boundary. There remains at least one horizontal crossing. The vertical bands have height at least $2r-1$. Crossings of adjacent bands meet since they cross their common square in opposite coordinate directions. A path leaving the large square has to cross one of the retained bands transversally before exit. Figure~\ref{fig:arcs} illustrates this construction. Thus with failure probability at most $Ce^{-cr}$ we obtain the desired connected set of total cost at most $C_* r$ in all three costs when $L<M$.


\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=1cm,y=.9cm]
 \begin{scope}
 \fill[gray!12] (-2,-2) rectangle (2,2);
 \fill[white] (-1,-1) rectangle (1,1);
 \draw[gray] (-2,-2) rectangle (2,2);
 \foreach \a in {-1,1}{
  \draw[gray,dashed] (\a,-2)--(\a,2) (-2,\a)--(2,\a);}
 \draw[very thick,blue!65!black]
    (-2,1.52)--(-1.28,1.52)--(-1.28,1.25)--(.65,1.25)--(.65,1.6)--(2,1.6)
    (-2,-1.6)--(-.25,-1.6)--(-.25,-1.25)--(1.55,-1.25)--(1.55,-1.6)--(2,-1.6);
 \draw[very thick,orange!80!black]
    (-1.6,2)--(-1.6,-.2)--(-1.35,-.2)--(-1.35,-2)
    (1.35,2)--(1.35,.43)--(1.7,.43)--(1.7,-.45)--(1.38,-.45)--(1.38,-2);
 \fill (0,0) circle (1.7pt);
 \node[below] at (0,0) {$z$};
 \node[below] at (0,-2.05) {plane};
 \end{scope}
 \begin{scope}[xshift=5.6cm]
 \fill[gray!12] (-2,-.72) rectangle (2,2);
 \fill[white] (-1,-.72) rectangle (1,1);
 \draw[gray] (-2,-.72)--(-2,2)--(2,2)--(2,-.72);
 \draw[gray,dashed] (-1,-.72)--(-1,2) (1,-.72)--(1,2) (-2,1)--(2,1);
 \draw[black] (-2.3,-.72)--(2.3,-.72);
 \draw[very thick,blue!65!black]
    (-2,1.52)--(-1.28,1.52)--(-1.28,1.25)--(.65,1.25)--(.65,1.6)--(2,1.6);
 \draw[very thick,orange!80!black]
    (-1.6,2)--(-1.6,-.2)--(-1.35,-.2)--(-1.35,-.72)
    (1.35,2)--(1.35,.43)--(1.7,.43)--(1.7,-.72);
 \fill (0,0) circle (1.7pt);
 \node[below] at (0,0) {$z$};
 \node[below] at (0,-.75) {boundary row};
 \end{scope}
\end{tikzpicture}
\caption{Four short crossings separate the inner square from the exterior. When a horizontal band extends beyond the allowed rows, the two vertical paths run to the boundary. The remaining three paths still separate the two regions inside the graph.}\label{fig:arcs}
\end{figure}

\step{Detours}
Take $r=\lfloor M/(20(C_*+1))\rfloor$. Require this construction at radii $r$ and $5r$ for all relevant centers in the polynomial box and all pairs of rows in use. This costs a rapid error by the union bound. At distance at least $4r$ from both endpoints a minimizing path in the lower truncation cannot use an incident edge with original cost above $M$. Indeed it would cost $M$ there, and the connected set at radius $r$ could replace the part through this edge at cost less than $M$. The two visits used are on the path in the induced graph, including in the open case.

Use the connected sets at radius $5r$ about the endpoints. Take the last visit to the first set and the next first visit to the second one. They exist since the sets separate and their squares are disjoint. The part between these visits stays at distance at least $5r$ from both ends, again by separation. All its costs therefore agree with both other laws.

For $J_z^-$ take the infimum of the cost with weights $\tau+1$ of a path from $z$ reaching radius $11r$ in the plane, in the closed upper half-plane from $z$, or in the strict upper half-plane after the first step, as appropriate. Stop on first reaching this radius. Define $J_{z'}^+$ using the opposite half-plane. The two paths to this radius meet the respective connected sets. Join to the retained middle part within those sets. This gives trials for both original and modified costs, adding at most $10 C_* r+J_z^-+J_{z'}^+$ to the lower truncation. This proves \eqref{detour}.

\step{A fixed endpoint}
To check convergence in probability of $J/a$ without a tail condition, fix a large integer $d$. At a lower endpoint require the connected sets above at distances $b=d,2d,4d,\ldots$ through the first $b>11r$. For this test use just the plane or the respective half-plane. For successive distances $b,2b$ require also a short vertical crossing on edges of cost at most $L$, in the rectangle of horizontal radius $\lfloor b/2\rfloor$ about the endpoint, from the initial row to height $5b$ above the endpoint. In the open case begin one row higher. This crossing meets both sets by separation. Summing the failure probabilities costs at most $Ce^{-cd}$. The initial set can be reached along the vertical line from the endpoint by $2d+1$ steps. Their total cost is a finite random variable with a law independent of $N$. The remaining trial, with weights $\tau+1$, costs at most $C r$ by the length bounds and geometric summation. The argument at an upper endpoint is reflected. Take $N\to\infty$ and then $d\to\infty$.

\step{Arms with a tail bound}
Use the construction of \citet[Section F1, proof of the sharp endpoint thresholds]{U}. In each of the $j$ available directions first use three straight edges. Continue straight or take one step to the side and continue parallel until radius $11r$. At a lower endpoint move right from a vertical arm and up from a horizontal one. Reflect vertically at an upper endpoint. The edge sets are disjoint for different directions. The two continuations within one direction are also edge-disjoint. Thus failure to find a path of cost at most $u$ in one direction has probability at most
\begin{equation*}
 3\PP(\tau+1>u/6)+\{12r\PP(\tau+1>u/(24r))\}^2\,.
\end{equation*}
Take the $j$-th power. As $u\geq a^\gamma$, the additive ones fit within half of each threshold for large $N$, giving \eqref{armtail}.
\end{proof}


\subsection{Convergence and the converse tests}

\begin{proof}[Proof of Theorem~\ref{endpoint} for convergence in law]
\step{Sufficiency}
By Theorems~\ref{und} and~\ref{holder} we have all the asserted convergences for the modified fields. Lemma~\ref{arm} transfers evaluations. In fact the probability that the error at one point exceeds a fixed positive threshold tends to zero uniformly in that point on the product of rectangles, since interpolation uses at most 16 nodes. Integrating the error truncated at one proves the assertion for local convergence in measure.

For the two function spaces put
\begin{equation*}
 (b,\theta)=
 \begin{cases}
 (a^{1-\alpha},5/(1-\alpha))&\text{for } c^\alpha_{\rm loc}\,,\\
 (a Q^{1/p},5p/(p+5))&\text{for } L^p_{\rm loc}\,.
 \end{cases}
\end{equation*}
In both cases $b^\theta=Q$. Under the corresponding test, uniformly over arms,
\begin{equation}\label{smalltail}
 \PP(J>u)=o(u^{-\theta})\qquad(u\geq a^\gamma)\,,
\end{equation}
for every fixed $\gamma>0$, where the ratio tends to zero uniformly in this range as $N\to\infty$. Indeed the second term of \eqref{armtail} is at most $C M^{2j+2\theta}u^{-2\theta}$. In particular $\max J/b\pto0$ by a union over $O(Q)$ endpoints.

The $\alpha$-norm of a multilinear interpolant on the product is bounded by $C a^\alpha$ times the maximum absolute nodal value in a fixed enlargement. This follows from the interpolation estimate at the end of Section~\ref{sec:modulus} using twice the maximum for the difference across an edge. Hence \eqref{detour} and $M/b\to0$ suffice in $c^\alpha_{\rm loc}$.

In $L^p$ a cell has volume $A^{-2} Q^{-2}$ with $A$ from \eqref{AB}. Each endpoint occurs at most $C Q$ times among the nodes, each node in at most 16 cells. Convex interpolation gives the upper bound on the successful event
\begin{equation}\label{massbound}
 \|F_N^{(j)}-\widehat F_N^{(j)}\|_{L^p}^p
 \leq C\big((M/a)^p+b^{-p}\sum_J J^p\big)\,.
\end{equation}
Here $\theta<p$. Taking $\gamma=1/2$, we have
\begin{equation}\label{smallpart}
 b^{-p}\sum_J\E(J\wedge b)^p
 \leq C Q b^{-p}\left(a^{p/2}+\int_{a^{1/2}}^b p u^{p-1}o(u^{-\theta})\dd u\right)
 =o(1)\,.
\end{equation}
This and the maximum estimate prove the transfer. For each local topology the calculation applies on every member of a countable compact exhaustion. All the joint claims follow since the approximations use one coupling.

\step{Necessity}
Take a smaller start rectangle of positive area. At a start $z$ require that all $j$ possible first costs exceed $b$. In the slab cases require in addition that two edges have cost at most a fixed $L$ with $\PP(\tau\leq L)>0$. These are the two edges from the right neighbor of $z$ going up one step and then left to the vertex above $z$. They do not include a first edge. On the subgrid of spacing four in each original index the tests are independent, with probability at least $c S(b)^j$ each. There are at least $c' Q$ tests since the shear has bounded velocity and the smaller rectangle has a positive fixed width and height.

On success, for every terminal node in a smaller terminal rectangle there is a neighbor of $z$ with cost to this terminal at least $b-2L$ less than the cost from $z$. In the plane take a possible first step along paths approaching the infimum, passing to a subsequence with fixed step. This works also for a horizontal first step in the closed slab. For a vertical first step in a slab use the right neighbor, the two additional edges and the rest of that path. In the open slab the first interior row is allowed for the horizontal edge. The argument uses nonnegative costs and remains valid on erasing loops. The centering changes by a bounded amount at a neighboring start. For large $N$ the difference between the scaled values is therefore at least $c b/a$.

For $c^\alpha_{\rm loc}$ the neighbor distance is at most $C/a$. Thus the quotient is bounded below by a fixed positive constant, including the absolute difference when $\alpha=0$. Tightness precludes this with nonvanishing probability. On each compact family the small-distance quotients vanish uniformly on the rectangles, by a finite net in the corresponding norm.

For $L^p_{\rm loc}$ at least one of the values at these nearby starts has absolute value at least $c b/a$. In each cell touching such a node, the integral of the absolute $p$-th power is bounded below by $c_p Q^{-2}(b/a)^p$, by equivalence of norms on the multilinear polynomials on the unit cube. Summing over at least $c Q$ target nodes and using bounded cell multiplicity gives mass at least $c'Q^{-1}(b/a)^p=c'$ on a set of volume $O(Q^{-1})$. Indeed the first pair of indices belongs to only a bounded number of cells, even if the neighbor varies with the target. All the cells lie in a fixed larger product. A compact family in $L^p$ there has uniformly small integrals of absolute $p$-th powers on sets of sufficiently small volume, again by a finite net. Thus tightness precludes this event as well.

In both cases $1-(1-c S(b)^j)^{\lfloor c' Q\rfloor}\to0$, hence $Q S(b)^j\to0$. Monotonicity between consecutive thresholds, whose ratio tends to one, proves the required test for all $u$. Convergence implies tightness here since the spaces are Polish. In the little H\"older case use the closed embedding given by the function and its continuous quotient $(g(u)-g(v))/\mathfrak d(u,v)^\alpha$, extended by zero on the diagonal, into the product of continuous function spaces on the compact windows and their squares. This applies also to the individual compact norm spaces.
\end{proof}


\subsection{Transfer of moments}

\begin{proof}[Proof of the remaining assertions of Theorem~\ref{endpoint}]
First suppose $\E U_j^q=\infty$. At a node the nonnegative distance dominates the least initial cost. At an interpolated evaluation at least one node has weight at least $1/16$. Every corner distance is nonnegative and the centering at fixed $N$ is deterministic and finite. Thus this evaluation has infinite absolute $q$-th moment. This applies to the $\alpha$-norm too. For $L^p$ use a cell in the interior and the lower bound by the value at a vertex from the preceding proof.

Suppose now that \eqref{uj} holds. We will prove convergence to zero in $q$-th mean of the norm of the difference from the modified field. The modified norms have convergence of every positive moment by Theorem~\ref{holder}, using a compact enlargement for moving evaluations. This will prove the claim for moments, using the triangle inequality for $q\geq1$ and the subadditivity of the power for $q<1$. The Wasserstein assertion then follows by \citet[Definition 6.8 and Theorem 6.9]{Vill}, which give convergence in this distance from weak convergence and convergence of the corresponding moment in a Polish space.

\step{Integrating the arm bounds}
Each $J$ has $q$-th moment bounded by a fixed power of $M$. Indeed use just the $j$ straight trials of length $s=11r$. The probability that their minimum with weights $\tau+1$ exceeds $s(1+u)$ is at most $s^j S(u)^j$ by independence. Integrate this bound using \eqref{uj}. This proves that the comparison error in \eqref{detour} tends to zero in $q$-th mean on success for each finite list.

For the function spaces use $b,\theta$ as before. For each $\epsilon>0$ we have
\begin{equation}\label{bigpart}
 b^{-q}\sum_J \E\big[J^q\ind_{\{J>\epsilon b\}}\big]\longrightarrow0\,.
\end{equation}
For $q<\theta$, integrate \eqref{smalltail} above $\epsilon b$, including the boundary term, and use $Q=b^\theta$. For $q\geq\theta$ the first term of \eqref{armtail} contributes at most
\begin{equation*}
 C b^{\theta-q}\E\big[U_j^q\ind_{\{U_j>c\epsilon b\}}\big]=o(1)\,.
\end{equation*}
For the second use $S(u)^j\leq C u^{-q}$ for $u>0$. Its contribution is at most $C_\epsilon M^{2j+2q} b^{\theta-2q}=o(1)$.

For the $\alpha$-norm, \eqref{bigpart} gives $\E(\max_J J/b)^q\to0$ by letting $\epsilon$ decrease to zero. For $L^p$ with $q\leq p$ use \eqref{massbound}. Raise the sum truncated at $b$ to the power $q/p$ using Jensen and \eqref{smallpart}. For the terms above $b$ use subadditivity and \eqref{bigpart}. For $q>p$ use
\begin{equation*}
 \E\big(b^{-p}\sum_J J^p\big)^{q/p}
 \leq C a^{-q}\max_J \E J^q=o(1)\,,
\end{equation*}
by the single arm estimate. This finishes the estimates on the successful event.

\step{Exceptional events}
We use the fixed-length trials of \citet[Section F9, proof of the Wasserstein proposition]{U}, giving the details since no higher moment than \eqref{uj} is available. Fix an integer $k>2j$. In the appropriate induced graph about each endpoint use the cheapest square perimeter of radius $2k,2k+1,\ldots,3k$ intersected with the graph. In a slab this is a connected arc, beginning on the boundary of the induced graph, which separates the endpoint neighborhood from the exterior within that graph. Take the least of the $j$ straight arm costs to distance $3k$, including the mandatory edge in the open case. Denote this least cost by $J_z^0$ at the initial end, with the corresponding notation at the other end. It bounds the cost of reaching the selected perimeter.

The arcs have disjoint edge sets for different radii. By $S(u)^j\leq C u^{-q}$ the cheapest arc has a bounded moment of order $2q$. Indeed the tail above $u\geq1$ is at most $C_k u^{-q(k+1)/j}$. Connect the two selected arcs using one of $k$ trials. For trial $i=1,\ldots,k$ use vertical lines displaced $i$ to the right of the two endpoints and join them on distinct rows near mid-height. Take the joining rows decreasing in $i$ for displacement of the terminal to the right and increasing for displacement to the left. Start and end the trial at the respective inward faces of the arcs. Bound each trial by extending the vertical lines all the way to the endpoint levels before choosing the arcs. These extended paths have disjoint edge sets for distinct $i$. Indeed, for displacement to the right a common vertical line from opposite ends has larger index from the initial end and so stops lower there. The other sign works by the opposite ordering. At zero displacement use the $k$ separate vertical lines.

Lengths are bounded by $C N$. The cheapest extended trial has tail at most
\begin{equation*}
 \big(CN S(u/(CN))\big)^k\leq C N^{k(1+q/j)} u^{-kq/j}\,,
\end{equation*}
for $u>0$, hence has a moment of order $2q$ polynomial in $N$. Consequently at every pair the absolute unscaled discrepancy is bounded by
\begin{equation*}
 J_z^0 + J_{z'}^0 + Z_N\,,
\end{equation*}
where $\E Z_N^{2q}$ grows at most polynomially. Here $Z_N$ includes maxima of the arc costs and the connecting costs over a polynomial number of pairs, and the deterministic bound on the modified costs of coordinate trials.

The fixed arms have tails at most $C_k S(c_k u)^j$ for $u$ large. Therefore their contributions tend to zero by the preceding arm integrations, without restricting to the exceptional event. For $Z_N$ use Cauchy--Schwarz with the rapid error. This absorbs all polynomial factors, including the interpolation factor for the $\alpha$-norm. The comparison in $q$-th mean follows on each product of rectangles and thus on the stated sets.
\end{proof}

\begin{remark}
The upper endpoint $\alpha=1$ of the regularity estimate cannot hold for local little H\"older convergence to the landscape. For example, use a model of Theorem~\ref{directed} with a Brownian limiting profile, as in Theorem~\ref{twelve}. If the limiting kernel had this regularity, then maximizing the sum with an independent Brownian input at time zero would give a little H\"older function of exponent $1/2$ in the spatial argument at time one. Indeed, the maximizing starts for a compact interval of terminals lie in a common finite random interval by the bounds in the proof of Theorem~\ref{directed}. The output increments have the Brownian law by condition 3, and even the increment from $0$ to $h$ divided by $\sqrt h$ has a nondegenerate fixed law for $h>0$. This contradicts the property. Positive changes of the space and height units preserve it.
\end{remark}

