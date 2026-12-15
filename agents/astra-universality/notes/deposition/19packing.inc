
\section{Counting disjoint crossings}\label{sec:count}
A crossing of a slab runs between its two time faces. In a finite spatial window take the directed graph on the columns with a layer just before and after each mark in time order. Include the two faces and any further specified cuts. Include every allowed transition and every silent wait. Paths with a common state can exchange continuations there. Vertex-disjoint paths keep their strict order and use disjoint sets of marks. Exhaustion suffices on the full strip by \eqref{word}. A \textbf{fractional vertex cover} of a family of crossings places nonnegative weights on states with sum at least one along each crossing. Its mass is the sum of its weights.

\begin{proposition}\label{pack}
For a prescribed interval of initial columns of length $W_s$, some $k_0,c,\eps_0>0$, and integers $k_0\leq k\leq\eps_0s$,
\begin{equation}\label{count}
 \PP\Big\{\exists k\text{ vertex-disjoint crossings from the interval with }
                 \sum_i A_i\geq-c k^2 Q_{s/k}\Big\}\leq e^{-c k^2}\,.
\end{equation}
For $H\geq1$, the crossings from a prescribed interval of length $H W_s$ with $A\geq-H Q_s$ have a fractional vertex cover of mass of $q$-norm at most $C_q(1+H)^3$ for each fixed $q\geq1$. This bound applies also to the supremum of minimum masses over finite windows.
\end{proposition}
\begin{proof}
We use the argument of \citet[Theorem \texttt{k:crowd}, Lemma \texttt{k:dual} and Corollary \texttt{k:mass}]{AP}. For some fixed small $\delta,\eta,\lambda,b>0$ and all large $l$, on crossings from a cell of width $\delta W_l$ with unrestricted ends,
\begin{equation}\label{mgf}
 \E\sup_\pi \exp\Big(\lambda\big(A(\pi)/Q_l+\eta|w(\pi)|/W_l\big)\Big)\leq e^{-b}\,,
\end{equation}
where $w$ is the transverse increment and the empty supremum here is zero. Indeed at $\eta=0$ the expected best score in units $Q_l$ on a nonempty cell is at most $-c$ by \eqref{negfree} and \eqref{spatialmax} for small $\delta$. Test one column and pay at most $C\sqrt\delta$ in expectation. For $\eta$ at most half the span coefficient of \eqref{slabupper}, the maximizing displacement in units $W_l$ has bounded first norm by that estimate and the negative bound at the test column. Thus the mean remains strictly negative for fixed small $\eta$. The positive part has a bounded exponential moment at a fixed parameter and the negative part has bounded second moment by the same tests. Taylor's formula with remainder bounded by $u^2 e^{u^+}/2$ proves \eqref{mgf}. We may shrink $\delta$ further.

For these path weights the expectation of the supremum of a product over pieces with disjoint used marks is bounded by the product of the expected separate suprema. Integrate simultaneous strict exceedances of the individual factors and use the disjoint occurrence bound of Section~\ref{sec:fast}. In detail, the product for every witness is the volume of a rectangle of thresholds and the supremum of volumes is at most the volume of their union. Adding marks preserves the old list with its weight.

Cut into $m=\lfloor\gamma k\rfloor$ slabs of length $l=s/m$, with $\gamma>0$ small. Take $k_0$ large and $\eps_0$ small for these choices. Record transverse cell indices $h_{ij}$ at all cuts in units $\delta W_l$ from a line through the middle of the initial interval, with $i$ indexing paths in increasing order. Each column of this array is ordered and initially $|h_{i0}|\leq C_\delta m$ since $W_s/W_l\leq m$ for large $l$. Let $V_1=\sum_{i,j}|h_{ij}-h_{i,j-1}|$. For a fixed array and total score at least $-bkm Q_l/(4\lambda)$, by the product estimate and \eqref{mgf} the probability is at most
\begin{equation*}
 \exp(-bkm/2-a_1 V_1)\,,\qquad a_1=\lambda\eta\delta<b/4\,.
\end{equation*}
Here we kept only the initial cells in the separate suprema, and used $|w|/W_l\geq\delta(|\Delta h|-1)$ for the witnesses.

For $V_1>Bkm$ the sum of $e^{-a_1V_1}$ is at most
\begin{equation*}
 (C_\delta m)^k e^{-a_1Bkm/2}
 \left(\sum_{j\in\Z}e^{-a_1|j|/2}\right)^{km}\leq1
\end{equation*}
for fixed large $B$. Otherwise each column has absolute sum at most $H_0=(C_\delta+B)km$. Listing multiplicities of positive and negative integers bounds its count by
\begin{equation*}
 \exp(uH_0)\prod_{j\geq1}(1-e^{-uj})^{-2}
 \leq \exp(C\sqrt{H_0})\,,\qquad u=H_0^{-1/2}\,,
\end{equation*}
since the logarithm of the product is $2\sum_{l'\geq1}1/(l'(e^{ul'}-1))\leq C/u$. The zero multiplicity is determined by $k$. Thus the logarithm of the count for $m+1$ columns is at most $bkm/4$ by choosing $\gamma$ small, then $k_0$ large. This gives \eqref{count} since $m\asymp k$ and $Q_l\geq Q_{s/k}$.

In the finite graph the minimum cover mass equals the maximum total mass of a fractional packing on the indicated paths with mass at most one through every vertex, by linear programming duality \citep[Section 5.2.4, Lagrange dual of LP]{BV}. Both problems are feasible and bounded in optimal value. For mass at least integer $k$ scale down to $k$. Split each vertex into two with an edge of capacity one, join the faces to a source and sink, and use the negatives of the centered edge scores as costs. Thus we have a flow of value $k$ with cost at most $k H Q_s$. All capacities can be integral and finite. By the integral minimum cost flow theorem \citep[Theorem 4.10.3]{BG}, the acyclic graph has $k$ vertex-disjoint crossings of total centered score at least $-k H Q_s$. Only the sum is preserved as a lower bound.

For one initial interval of length $W_s$ and $k\geq C(1+H)^2$, use $kQ_{s/k}\geq\sqrt k Q_s$ in the range of \eqref{count}. For $k>\eps_0s$ the initial vertices themselves suffice at large $s$ by \eqref{timepower}. At bounded $s$ their number is bounded. The tail bound applies simultaneously to the existence of such a packing in some window by testing the resulting paths in the full diagram. Integrate and sum the norm over at most $H+2$ initial intervals. A minimum cover in a finite graph can be selected measurably, for example by fixing one for each possible finite incidence matrix.
\end{proof}

We will also select individual maximizing paths consistently. Give each marked transition, specified by the mark, source and destination, an independent continuous secondary reward, and give zero to silent waiting. Maximize the total secondary reward among the primary maximizers. If starts vary one can add independent continuous secondary rewards there. Almost surely distinct lists from a given start have distinct sums, simultaneously by countability. Thus selected paths between the same two states agree by substitution. These choices allow ties in the original scores.

\subsection{Bounds on movement and on the sum of changes}
Write $W=W_n$, $Q=Q_n$. In a time slab of length $n$ consider paths satisfying
\begin{equation}\label{controlled}
 |P(X_{\rm start})|,|P(X_{\rm end})|\leq H W\,,\qquad A\geq-H Q\,.
\end{equation}
They may use a subinterval of this time slab. For each prescribed $2\leq M\leq n$ except with probability $Ce^{-cH}$, every such path stays in $|P|\leq C H W$, has $|A'|\leq C H Q$ on every subpath, and satisfies
\begin{equation}\label{shortmovement}
 |P(X)-P(Y)|\leq C H M^{-\rho}W\qquad(|t_X-t_Y|\leq2n/M)\,.
\end{equation}
Indeed use \eqref{slabupper} on $O(H)$ initial and final cells. This bounds the whole span and the upper scores of the two omitted portions of a path, thus giving lower scores on all subpaths. Use \eqref{slabupper} again on the enlarged window for upper scores. For $l=n/M$ at most $C H M^2$ overlapping time and space boxes suffice to test all pieces of duration at most $2l$, at parameter $C_1(H+\log M)$. Thus their transverse changes are at most
\begin{equation*}
 C H Q Q_l+C(H+\log M)W_l\leq C' H M^{-\rho} W
\end{equation*}
by \eqref{timepower}. Denote the event of these simultaneous bounds by $\mathcal B(H,M)$.

For integer $m\geq2$ and $l=s/m$ large, record transverse cell indices $h_j$ in units $W_l$ at the $m+1$ successive cuts of a crossing of length $s$. Outside probability $C e^{-cm}$ every crossing starting in $|P|\leq m^{1/4}W_s$ with $A\geq-m^{1/4}Q_s$ has
\begin{equation}\label{varbound}
 \sum_{j=1}^m \big(|h_j-h_{j-1}|+ A_j^+/Q_l\big)\leq B_0 m
\end{equation}
with $A_j$ the individual centered scores. This follows by the exponential summation in \eqref{indexcount} with \eqref{slabupper}. The number of initial cells is polynomial in $m$, and the allowed loss is at most $m^{3/4}Q_l$. Both are absorbed by taking $B_0$ large. The same failure bound holds if testing only crossings inside a deterministic box using just its clocks, by independent extension of the field. In particular on at least half of the pieces both $|\Delta P_j|\leq B W_l$ and $A_j\leq B Q_l$ for some fixed $B$.

