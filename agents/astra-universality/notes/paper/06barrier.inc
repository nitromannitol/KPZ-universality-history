
\section{The comparison integral}\label{sec:barrier}
Fix $T>0$. In this section let $S$ denote $P$ or $Q$. Choose $d>0$ so small that $d(T+1)^{1/3}$ is below a quarter of the two linear loss coefficients in Lemmas~\ref{standard} and \ref{ref} for durations up to $T+1$. Let $L=L_0+c_1$ and $V=V_0+c_2$, independently. The laws of $L_0,V_0$ have bounded densities relative to the law of $B(x)-d|x|$. The random variable $c_1$ is independent with bounded compactly supported density, and $c_2$ is a fixed real number. Use independent kernels on the separate intervals and take all initial data and the Brownian input independent. Constants in this section may depend on $T,d$, the bounds on the densities and offsets, and the fixed field laws.

For two barriers $A,U$ define
\begin{equation*}
 \ell_{A,U}(Y,X)=
 \left(\inf_{\R}(U-Y)-\sup_{\R}(A-X)\right)^+\,.
\end{equation*}
This is the length of the interval of heights $c$ satisfying $X+c\geq A$ and $Y+c\leq U$ on the line, counting the empty set as length zero. Set
\begin{equation}\label{integral}
 J_S(s)=\E \ell_{Q_{T-s}L,-S_s^\top V}(B,B)
 \qquad (0\leq s\leq T)\,.
\end{equation}

\begin{proposition}\label{exchange}
Uniformly in $0\leq s\leq T-h$,
\begin{equation}\label{stepbound}
 |J_S(s+h)-J_S(s)|=O(h^{21/20})\,.
\end{equation}
Consequently
\begin{equation}\label{testlaw}
 \E \ell_{L,-V}(P_T B,B)=\E \ell_{L,-V}(Q_T B,B)\,.
\end{equation}
\end{proposition}

For the step set
\begin{equation*}
 A=Q_{T-s-h}L=A_0+c_1\,,\qquad U=-S_s^\top V\,.
\end{equation*}
Here $A_0=Q_{T-s-h}L_0$. By \eqref{mc}, $J_S(s+h)$ is the expectation of $\ell_{A,U}(Y,X)$ in experiment $(+)$ of \eqref{signs} with $\Pi=S$, and $J_S(s)$ is its expectation in experiment $(-)$ with $\Pi'=Q^\top$. Indeed, a supremum of the sum of an input, a kernel and a terminal profile can be taken first over either spatial variable. The same interchange moves the entire slab to the Brownian input at $s=T$ in \eqref{integral}. Thus \eqref{stepbound}, summed with $h=T/n$, implies \eqref{testlaw} since $J_S(0)$ is common.

\subsection{Estimates uniform up to the endpoints in time}
By Lemma~\ref{cost}, for $0<w\leq T+1$ and inputs $B+\phi$ of deterministic drift Lipschitz constant at most $d$, the absolute height change on a given length-two interval under each of the maps or transposes has tail at $w^{1/3}z$ bounded by $C_m(1+w^{-2/3})z^{-m}$ for all $m\geq1$, $z\geq1$. This uses a cover by unit intervals in coordinates at time $w$. At unscaled levels at least one the resulting random variable has uniform moments of every order, by using sufficiently large $m$. These estimates extend to bounded changes of the input density and to the identity at zero time. They imply sublinear changes on the whole line by summation over integer intervals. In particular the extrema defining the lengths are finite. Tests including zero bound each admissible $|c|$, and half the length, by
\begin{equation}\label{dominating}
 W=1+|A(0)|+|U(0)|+|X(0)|+|Y(0)|\,,
\end{equation}
with all moments uniformly bounded. The same bound works with noisy levels by adding the two absolute errors at zero.

We need one local comparison for $A_0$. On $[x-1,x+1]$ let $E$ be an event of its increments and independent auxiliary variables. Let $p$ be the probability when these increments are replaced by independent variance-two Brownian increments, with the auxiliary variables unchanged. Then
\begin{equation}\label{holder}
 \PP(E)\leq h^{-o(1)}p^{5/6}+\os\,.
\end{equation}
Here $h^{-o(1)}$ is bounded by $C_\epsilon h^{-\epsilon}$ for every $\epsilon>0$. The bound is uniform in $x$ and the event. The density bound for $L_0$ also holds for any window of its increments by conditional expectation. Bound the input density first, including on the exit event, so the exit estimate for the deterministic drift applies. Restrict starts to $[x-D,x+D]$ with $D=(\log(1/h))^{2/3}$ at cost $\os$ by Lemma~\ref{ref}. The shift $-d|\cdot|$ of the input increments on this interval has Gaussian density relative to zero drift of sixth norm at most $\exp(Cd^2 D)$, by the Cameron--Martin formula on the intervals of constant slope \citep[Theorem 4.44]{Hai}. Subtracting the common input value removes the absolute level. Apply H\"older, undo the restriction for zero drift and use Brownian invariance of $Q$. The exit errors remain $\os$ after taking the power $5/6$. At zero duration only the input calculation is needed. In particular \eqref{holder} is valid conditionally on $U$, including for a center chosen from $U$.

With $\delta$ as in Section~\ref{sec:observations} let
\begin{equation*}
 D_h=h^{-1/100}\,,\qquad M=\delta\lceil D_h/\delta\rceil\,,\qquad
 J=[-M,M]\,,\qquad \eta=h^{1/3}D_h\,.
\end{equation*}
All the following bounds hold together outside probability $\os$ in either experiment.
\begin{enumerate}
\item On $J$ each of $B,X,Y,A$ oscillates by at most $\eta/4$ over distances at most $\delta$, and by at most $h^3$ over distances at most $h^{10}$.
\item On $J$ we have $\sup|Y-X|\leq\eta/4$.
\item The shifts admissible on $J$ are the same as on the line. At $-M$ we have $A(-M)\leq-dM/2$, $|Y(-M)|\leq dM/8$ and $W\leq dM/8$.
\end{enumerate}
For the first assertion use the reflection principle \citep[Theorem 4.9]{Eth} on intervals of twice the tested distance, with centers separated by that distance. For $A$ use \eqref{holder}. The Gaussian exponents are at least constant multiples of $\eta^2/\delta=h^{-1/300}$ and $h^{-4}$. For the second use the height change estimate at duration $h$ on $O(M)$ intervals. For the third, outside $J$ bound each Brownian term, change and initial constant by $d|x|/8$ by the Gaussian bounds and the unscaled moment estimates summed over the exterior unit intervals. This gives $A(x)\leq-5d|x|/8$, $U(x)\geq5d|x|/8$ and $|X(x)|,|Y(x)|\leq d|x|/4$ there. Use \eqref{dominating} and at $-M$ apply the same estimates with halved thresholds. Polynomially many independent level errors as in Lemma~\ref{alternate} are all bounded by $h^4$ outside probability $\os$. The cost of all discarded events in expected lengths is $\os$ by the second moment bound.

\subsection{An estimate for a small gap}
The following argument uses the arbitrary upper barrier estimate of \citet[Lemma 65.5]{SP}. Only the lower barrier is compared locally to Brownian motion.

\begin{lemma}\label{smallgap}
In either experiment, uniformly in $s$,
\begin{equation*}
 \E\left[\ell_{A,U}(Y,X)\ind_{\{\inf_J(U-A)<40\eta\}}\right]
 \leq h^{-o(1)} C D_h\eta^{16/3}/\delta+\os=O(h^{21/20})\,.
\end{equation*}
\end{lemma}
\begin{proof}
Divide $J$ into cells of length $\delta$, grouping them consecutively into blocks of at most $\lfloor 1/\delta\rfloor$ cells, full except perhaps the last. Condition on $U$. Choose the leftmost minimizer $x_i$ of $U$ in each closed cell. These are measurable since an initial closed part of a cell contains a minimizer precisely when its minimum is the cell minimum.

Suppose the gap event holds and the shift interval is nonempty, on the good event just established. At some such site
\begin{equation*}
 -\eta\leq U(x_i)-A_0(x_i)-c_1\leq41\eta\,.
\end{equation*}
Use admissibility for the lower bound and the oscillation of $A$ for the upper bound, taking the cell containing a point of small gap. The length is at most $42\eta$. Since one of $X,Y$ equals $B$, admissibility implies $B+c\geq A-\eta$ and $B+c\leq U+\eta$ on $J$. For the next lower test on the full interval $|x-x_i|\leq1$, extend the second good bound on $|Y-X|$ to $[-M-1,M+1]$ by the same estimate and use admissibility on the line. This gives both of the events
\begin{align*}
 E_i^-&=\left\{\inf_{|x-x_i|\leq1}(B-A_0)(x)\geq(B-A_0)(x_i)-44\eta\right\}\,,\\
 E_i^+&=\left\{(B-U)(x_i)\geq\max_{j\ {\rm in\ the\ block}}(B-U)(x_j)-44\eta\right\}\,.
\end{align*}
Neither depends on $c_1$. Integrating $c_1$ over the displayed gap condition costs $C\eta$. Thus we need to sum $C\eta^2\PP(E_i^-\cap E_i^+\mid U)$.

Let $p_i=\PP(E_i^+\mid U)$. With independent Brownian increments substituted for those of $A_0$, the joint event has probability at most $C\eta^2 p_i$. A block has length at most $\lfloor 1/\delta\rfloor\delta\leq1$. Thus all its candidates belong to $[x_i-1,x_i+1]$, the same interval used for $E_i^-$. On either side orient the increments of $B$ outward from $x_i$. Conditional on the replacement path the first event increases and the second decreases in these independent increments. Use the product Harris inequality \citep[Theorem 6.3]{Her} on finite meshes containing all candidates in the block, then increase to a dense mesh by continuity. For the first event alone, the difference has the law of two independent sides of a variance-four Brownian motion. By reflection \citep[Theorem 4.9]{Eth}, its probability is $\PP\{|\mathcal N(0,4)|\leq44\eta\}^2\leq C\eta^2$. Applying \eqref{holder} gives
\begin{equation*}
 \PP(E_i^-\cap E_i^+\mid U)\leq h^{-o(1)} C\eta^{5/3}p_i^{5/6}+\os\,.
\end{equation*}

For each block color the cells cyclically with $\lceil 3\eta^2/\delta\rceil+3$ colors. In a color distinct candidates are farther apart than $2\eta^2$. Add to $B$ a triangular function of height $45\eta$ centered at $x_i$ and radius $\eta^2$, subtracting its value at zero. On $E_i^+$ the shifted candidate is a strict winner in its color. The integral of the squared derivative is $2\cdot45^2$, so the shift density has $L^b$ norm at most $e^{Cb}$ for $b\geq2$ by \citet[Theorem 4.44]{Hai} on the linear pieces. If $w_i$ is the unshifted probability of a strict win in the color, then $p_i\leq e^{Cb} w_i^{1-1/b}$. In a color $\sum_i w_i\leq1$. Taking $b=\sqrt{\log(1/h)}$ and using at most $1/\delta$ cells per block gives $\sum_i p_i\leq h^{-o(1)}\eta^2/\delta$ per block. H\"older therefore gives
\begin{equation*}
 \sum_i p_i^{5/6}\leq h^{-o(1)} \delta^{-1/6}(\eta^2/\delta)^{5/6}\,.
\end{equation*}
Multiplying by $C\eta^{2+5/3}$ and summing over $O(D_h)$ blocks proves the bound, since $D_h\eta^{16/3}/\delta=h^{479/450}$.
\end{proof}

\begin{proof}[Proof of Proposition~\ref{exchange}]
Retain only $U\geq A+40\eta$ on $J$, an event of the barriers alone. The discarded cost is $O(h^{21/20})$ by Lemma~\ref{smallgap}. Subdivide each cell into equal intervals of length at most $h^{10}$, using the least possible number, and observe a grid comprising their endpoints and a minimizer of $U$ on each. This includes zero and uses at most $h^{-12}$ sites for small $h$. The grid depends only on the barriers. Passing to these sites costs at most $3h^3$ in the length on the good event. For the lower test use the oscillations of $A,X$. For the upper test use the oscillation of $Y$ and the choice of minimizers. Adding the errors of Lemma~\ref{alternate} changes the length by at most twice the largest error. The exceptional costs are $\os$ by \eqref{dominating}.

Write $p=-M$, and for a given height $z$ put
\begin{equation*}
 X_z=\widetilde X-\widetilde Y(p)+z\,,\qquad
 Y_z=\widetilde Y-\widetilde Y(p)+z\,.
\end{equation*}
We test $X_z\geq A$ and $Y_z\leq U$ on the grid using only one process at a time. Start with $Y$ and define the two quantities
\begin{equation*}
 m_Y=Y_z-A\,,\qquad m_X=A+40\eta-X_z\,.
\end{equation*}
Record failure if $m_Y(p)\leq10\eta$. On a cell observing $Y$ test $Y_z\leq U$, and on a cell observing $X$ test $X_z\geq A$. Record every failure. At the right endpoint continue with the same process on the next cell if its corresponding $m$ exceeds $10\eta$. Otherwise skip one cell and switch. Continue until no selected cell remains and accept if no failure was recorded.

On the good event this is equivalent to the simultaneous tests. Indeed, for a feasible height $|z-\widetilde Y(p)|$ is at most $W$ plus the two errors at zero, so the initial margin exceeds $10\eta$ by the bounds at $p$. Conversely, $|Y_z-X_z|\leq\eta$ and the two margins sum to at least $39\eta$. Each margin oscillates by at most $2\eta$ in a cell. Starting above $10\eta$ the observed margin stays above $8\eta$ and guarantees the unobserved inequality, using $A+40\eta\leq U$ when observing $X$. At a switch the old margin ends in $(8\eta,10\eta]$, hence throughout the skipped cell it lies in $(6\eta,12\eta]$. The other margin there is at least $27\eta$. This proves both tests on the skip, and the induction on the next observed cell, including a final skip without a further observation. The use of $A+40\eta$ in $m_X$ avoids a modulus assumption on $U$.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[scale=.88]
\fill[blue!5] (0,0) rectangle (10,2.8);
\foreach \x in {0,2,...,10} {\draw[gray!60] (\x,-.18)--(\x,3.1);}
\draw[thick] (0,0)--(10,0) node[right] {$A$};
\draw[dashed] (0,2.8)--(10,2.8) node[right] {$A+40\eta$};
\draw (0,3.2)--(1,3.4)--(2,3.05)--(3,3.68)--(4,3.1)--(4.5,3.2)--(6,3.45)--(8,3.22)--(8.6,3.55)--(10,3.37) node[right] {$U$};
\draw[densely dotted] (0,.7)--(10,.7) node[right] {$A+10\eta$};
\draw[blue!65!black,line width=1.3pt] (0,.85)--(1,.84)--(2,.77)--(3,.73)--(4,.68);
\draw[gray,dashed,thick] (4,.68)--(5,.62)--(6,.7);
\draw[green!45!black,line width=1.3pt] (6,.71)--(7,.75)--(8,.81)--(9,.78)--(10,.89);
\node[below] at (2,-.2) {observe $Y$};
\node[below] at (5,-.2) {skip};
\node[below] at (8,-.2) {observe $X$};
\end{tikzpicture}
\caption{The switch near the lower barrier, after subtracting $A$. The gap is tested against a parallel curve, while the observations of $Y$ are tested against the actual upper barrier.}
\end{figure}

The change of height $z=c+\widetilde Y(p)$ preserves Lebesgue length sample by sample. Restricting to $|z|\leq h^{-1}$ loses expected length $\os$ by \eqref{dominating}, the Gaussian bound at $p$ and the change estimate. On this interval the expected error of substituting acceptance for feasibility is at most $2h^{-1}$ times the probability of the bad event. At each fixed $z$, conditional only on the barriers, the two acceptance probabilities differ by $O(h^{60})$ by Lemma~\ref{alternate}. Integrating and averaging with the retained barrier event gives an error $O(h^{59})$. Combining the bounds proves \eqref{stepbound} and hence \eqref{testlaw}.
\end{proof}
