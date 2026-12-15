
\section{Translation and the location of the paths}\label{sec:utrans}

We now use minimum prices to check the comparison leading to (M10.11). We follow M9--M12 and Section F13.2 of \citet{U}. The cap $B$ is admissible at $n$ throughout. For clarity, if $h\geq n^\delta$ for an arbitrarily small fixed $\delta>0$, then $B\leq\log^{P_0+1}(2+h)$ eventually. Thus exponents and constants for the scale comparisons at such heights can be fixed independently of $\delta$, with the threshold in $n$ allowed to depend on it. This applies also to Section~\ref{sec:uinterval}.

\subsection{The marked measure}

Set $e=-d$ at a fixed positive label margin and let $T$ be the launch depth in a polynomial range $n^\sigma\leq T\leq n^K$, $0<\sigma<K$. A path pays $e r$ at station $r$ on row zero, takes a vertical step and then moves in rows $1,\ldots,T$. Denote the minimum price at $(j,T)$ by $H_j$. Take the product space of M9.3, indexing each vertical edge by its upper endpoint. In addition to independent costs put independent uniform secondary lengths in $[1,2]$ on the edges including the launch steps. Minimize first the primary price and then the sum of secondary lengths. An optimum is simple and this rule is consistent on subpaths. Costs and lengths at an address are shared between the experiments. The secondary lengths only choose paths.

At a center $p=(x,m)$, $1\leq m\leq T$, shift the lower endpoints of the links from $(r,m)$ downwards by one station to the right for $r<x$. The link at $x$ is absent, unshifted or shifted, in graphs $0,c,d'$ respectively. This is the seam of M11, shown in Figure~\ref{fig:useam}. The three other possible edges from the center are the left, right and upper edges $a,b,u$. If $m=T$ take $u$ to a leaf representing the observation there with original cost zero. Use edge names also for their costs. Denote the price profile in one of these graphs by $Q$. For $i<j$ let $D^{ij}_{yz}$ denote the determinant with rows indexed by these two observations and columns by $y,z$, with entries the indicators of using the indicated edge on the selected path.

\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=.78cm,y=.85cm,>=Stealth]
\foreach \q/\lab in {0/0,5.6/c,11.2/{d'}}{
 \begin{scope}[shift={(\q,0)}]
  \foreach \x in {-2,-1,0,1,2}{
   \draw[gray!75] (\x,1)--(\x,1.65) (\x,0)--(\x,-.5);
   \foreach \y in {0,1}{\fill[gray!85!black] (\x,\y) circle (1.25pt);}
  }
  \draw[gray!85] (-2,0)--(2,0) (-2,1)--(2,1);
  \draw[thick,blue!65!black] (-2,1)--(-1,0) (-1,1)--(0,0)
                  (1,1)--(1,0) (2,1)--(2,0);
  \fill (0,1) circle(2.2pt);
  \node at (0,-.88) {$\lab$};
 \end{scope}
}
\draw[orange!75!black,line width=1.5pt] (5.6,1)--(5.6,0) (11.2,1)--(12.2,0);
\node[above] at (0,1.65) {$u$};
\node[above] at (-.5,1) {$a$};
\node[above] at (.5,1) {$b$};
\end{tikzpicture}
\caption{The seam in the three graphs. The orange link at the center is varied, with its lower endpoint on the same vertical line in $c$ and one station to the right in $d'$.}\label{fig:useam}
\end{figure}

Write $\lambda$ for the cost law at this cap and $F_\lambda,S_\lambda$ for its distribution and survival functions. For a bounded cylinder function $g$, define $A_{ij}(g)$ by summing over centers and the following options, integrating $g(Q)$ times the indicated determinant with its sign against
\begin{equation*}
 S_\lambda(y) F_\lambda(z)\dd y\dd z\,,
\end{equation*}
and the remaining product law,
\begin{equation*}
\begin{array}{c|c|c}
\text{graph} & (y,z) & \text{multiplier}\\ \hline
 0,\ m<T &(a,u),(b,u)&D^{ij}_{au},-D^{ij}_{bu}\\
 c &(a,c)&D^{ij}_{ac}\\
 d' &(b,d')&-D^{ij}_{bd'}
\end{array}\,.
\end{equation*}
The costs vary on the positive quadrant. Add also the paired leaf integral (M9.3) at $x=i,j$ on the top row. In graph zero delete the leaf, use the two orders of the horizontal costs $a,b$ and write $h,h'$ for the corresponding base prices. Write $J$ for the indicator of transit through the base on the path to the other terminal. For $\varsigma=-1$ at $x=i$ and $\varsigma=1$ at $x=j$ integrate
\begin{equation*}
 \frac{\varsigma J}{2}
 \int_h^{h'}g(Q_{\ne x},t)\dd t
 \left(S_\lambda(a)\dd a\,\lambda(\dd b)
              -\lambda(\dd a) S_\lambda(b)\dd b\right)\,,
\end{equation*}
against the remaining product law, inserting $t$ at $x$.

Realize each non-leaf option by independent uniforms on $[0,5B]$ at its two addresses with the corresponding density ratio. For the paired leaf use the product of two copies of $(\lambda+\operatorname{Unif}[0,5B])/2$, the Radon--Nikodym derivative of the signed horizontal measure and a uniform fraction of the oriented interval, including its signed length in the multiplier. Use separate independent auxiliary data for each option and center, as in M9.3. Thus, including the option in $p$, we have
\begin{equation}\label{uareas}
 A_{ij}(g)=\E\sum_p W_p g(Q^p)\,,\qquad
 A_{ij}^+(g)=\E\sum_p |W_p| g(Q^p)\,,\qquad
 |W_p|\leq C B^2\,.
\end{equation}
The second formula defines the absolute measure before cancellation. The bound follows from $|h-h'|\leq5B$ and the bounds $2,10B$ on the two density ratios for $\lambda$ and $S_\lambda(a)\dd a$. For the first formula the restriction to $[0,5B]$ in the non-leaf options is justified below. A nonzero weight will be called a mark.

\begin{proposition}\label{uidentity}
The measures in \eqref{uareas} have finite mass in absolute value. Let $\phi$ be a continuously differentiable cylinder function invariant under addition of a common constant, with bounded first derivatives. Put $J_j=H_{j+1}-H_j$ and
\begin{equation*}
 Q^{j,t}_l=H_l+J_l\ind_{\{l<j\}}+tJ_j\ind_{\{l=j\}}\,.
\end{equation*}
Write $I_j(\phi)$ for the expected integral of $\phi(Q)\dd Q_j$ along the output prices as each initial price $e r$ moves linearly to $e(r+1)$ in increasing order of $r$. Then
\begin{equation}\label{utranslate}
 \E J_j\int_0^1\phi(Q^{j,t})\dd t-I_j(\phi)
 =\sum_{l\ne j}\operatorname{sgn}(l-j) A_{\min(j,l),\max(j,l)}(\partial_l\phi)\,,
\end{equation}
where the expectation acts on the product. A mark in a non-leaf option requires the last common vertex of the two paths to be its center. For $\phi$ supported on $[-N,N]$, $|j|\leq N$, cap admissible at $N$ and $T=\lceil N^b\rceil$ for every sufficiently large fixed $b$,
\begin{align}
 |I_j(\phi)-e\E\phi(H)|&\leq C N^{-2}\Lip_\infty(\phi)\,,\label{ubottom}\\
 \left\|\max_{|i|\leq N}
   |H_i-H_0-ei+ Z^{B,d}(i)|\right\|_2&\leq C B\log(2+N)\,.\label{ustriprow}
\end{align}
\end{proposition}

\begin{proof}
\step{Localization}
For a fixed terminal $v$ in the ordinary or displaced graph we have, allowing a bounded number of costs set to zero,
\begin{equation}\label{upricecone}
 \PP\{\text{some simple path from }w\text{ to }v\text{ of length }l\geq l_0
       \text{ costs less than }e(v_1-w_1)+cl\}
       \leq C e^{-cl_0}\,.
\end{equation}
Here $w$ is free, costs exclude initial prices, and only the first step may be a launch. This is (M9.1). The proof there for many complete displacement pieces applies by \eqref{lowuniform} and the label margin, using disjoint occurrence of strict inequalities for piece costs. In the case of few pieces use \eqref{longcheap} on the displaced graph as in Section F13 of \citet{U}. To see this, in the good tile proof of Lemma~\ref{capsall} omit triples within ten tile sizes of the center or exceptional addresses. Elsewhere the local graph is a subgraph of the ordinary lattice after a possible translation of the lower rows by one. Separated tests still use independent edges. Thus the same connected set count gives the exponential length bound since only boundedly many tiles are omitted. The two possible endpoint corrections are bounded.

For localization uniform in two varied costs use the coordinate trial of M9.1 avoiding those edges, up to the base for a varied leaf. It costs $O(B(T+1))$ plus the initial price. Hence winners exist and lengths beyond $C B(T+1)$ have exponential tails uniformly, also for bounded changes to initial prices. This suffices for all finite reductions and polynomial counts with rapid error. In particular a mark at distance $r>C B(T+1)$ from one of its two observations requires a winner of length at least $r/2$ up to bounded changes, by the last common vertex property proved below or the leaf transit. Summing over the possible centers gives a rapid error in expected absolute mass. The same bound holds in every fixed moment for the sum of absolute weights there by Minkowski's inequality. We use no cap-independent estimate on the cost of a single prescribed step.

\step{Integrals}
Apply the cut motions of Proposition M9.1 with the primary prices. As in that proof, clipping the observations first permits the deletion of a link at infinite cost. Contraction and the cancellation of the two corrections at consecutive stations use equality of laws of the primary costs. The four rectangles of integration have orientations clockwise, counterclockwise, clockwise, counterclockwise in the displayed order. Their two-dimensional integrals are with respect to Lebesgue measure even at jumps of $F_\lambda$. On the finite affine cells all tied candidates have identical usage indicators in the two varied variables almost everywhere, since their affine functions agree on a set of positive area. Thus the selected paths give exactly the derivatives needed in that proof. A nonzero determinant forces both paths to visit $p$. Their prefixes agree there by uniqueness in the secondary rule, and if they have another common vertex later their usage rows coincide, a contradiction. Also both varied edges must be used. The bypass in M9.2 of the edge with cost $z$ gives $z\leq y+3B\leq4B$ on this part of the integral. This proves the support assertion used in \eqref{uareas} and permits removal of the clips by the preceding tail bound.

For the leaf transit the path to the other observation either uses both horizontals or neither, in graph zero. Exchanging their costs preserves both primary cost and secondary length for each such path. Hence $J$ and the other observations are unchanged, including at ties, and the antisymmetry calculation of (M9.3) gives exactly the paired integral above. The integral over the interval between $h,h'$ is bounded by $5B\|g\|_\infty$. These checks give \eqref{utranslate} by the same boundary integral, including its signs.

Finally \eqref{ustriprow} follows from \eqref{uapprox} and \eqref{utrim} by translation and negation. For \eqref{ubottom} apply the proof of (M10.7) at labels corresponding to $e\pm N^{-4}$. Proposition~\ref{urow} gives the gradient comparison on all perturbed launches, with error $o(N^{-4})$ for large $b$. The launch locations for the two slopes bracket those for all motions, since $T N^{-4/\omega}\gg N$. The ordered crossing inequalities of M10.2 therefore bound every price increment between the two affine ones. The width of this bracket on the whole window has mean $4 N^{-3}$ by translation, and on the rapid exceptional event an absolute bound $C B N$ suffices. Integrating along the monotone output motion of total signed displacement $e$ proves the bound.
\end{proof}

