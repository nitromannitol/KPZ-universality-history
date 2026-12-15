
\subsection{An upper bound on the ordinary density}

Write $\mathcal H_i$ for the information in the ordinary report at level $i$, with the flag unchanged at every step. Denote the ordinary density off the flag by $a_i$. We prove that except for a prescribed small fraction of principal indices, on passing ordinary reports
\begin{equation}\label{urepupper}
 a_i\leq C\lambda_i\,,
\end{equation}
outside probability $O(n^{-\eta_0})$ for some $\eta_0>0$ independent of the fine list. Here positivity of $a_i$ holds almost surely off the flag. We follow M17 with a change in the choice of the earlier height and in the probability estimate in the upper band.

\step{One larger width}
At level $i$ choose the latest earlier level $j$ with $W_j\geq D W_i$. Only a bounded number of initial indices lack one, for fixed $D>1$. Then
\begin{equation}\label{uprevious}
 DW_i\leq W_j\leq C_{\rm step}DW_i\,,\qquad
 A_j\leq C \sqrt D\,A_i\,.
\end{equation}
Each $j$ occurs at most $2+\log_8 C_{\rm step}$ times, independently of $D$. Thus in using the arm and repeated test bounds at these earlier levels we allocate an accordingly smaller failure fraction before fixing $D$.


The old array in this argument is ordinary. Use its arms and repeated tests at $j$ in the bounded windows of (M17.2). Every vertex $p''$ of the enlarged current parent has $|X_j|\leq4$ and $|t_j|\leq2T_j$ by \eqref{uprevious} and the offsets from the same site. For $p_-,q_Y$ at the earlier level, the old trial from $p_-$ to $p''$ and the old upper bound from $p_-$ to $q_Y$ imply
\begin{equation*}
 E^\circ(p'',Y)\leq E^\circ(q_Y,Y)+C A_j\,.
\end{equation*}
Use also an open trial from the central station $q_0$ of the current upper face to $q_Y$ of score at least $-C A_j$. The old tail from $q_Y$ stays above the current parent by the return bound.

Use $H^-,H^+$ of Section~\ref{sec:ucompare} in the current box. Require the repeated tests for trials from every boundary vertex $p'$ of $H^+$ to $q_0$ avoiding $H^-$ at score at least $-C A_i$, exactly the side connections at $15h/16,-13h/16$ of M17. Choose $R_0$ covering their confinement margins before imposing the central connection bounds. Require \eqref{uordinary} on the current larger interval $[-8T_i,8T_i]$. All constants through this point are independent of $D$, which will be sufficiently large.


Take a new ordinary fill agreeing outside a descendant mask at lag $l$ and giving a last meeting in that descendant. Its paths must have their own return bounds. The last contacts $p'$ with $H^+$ and $p''$ with the enlarged parent on each path are after its meeting and in that order. The continuation from $p'$ uses unchanged data and admits the trial through $q_0,q_Y$. Its portion after $p''$ scores at most $E^\circ(p'',Y)$. Subtracting gives
\begin{equation*}
 R(p'\text{ to }p'')\geq-C(A_i+A_j)\geq-C'(1+\sqrt D)A_i\,.
\end{equation*}
The tested segment is within $[-8T_i,8T_i]$ by the returns. Apply the old upper estimate with endpoint $p'$ to obtain
\begin{equation}\label{uoldpath}
 |X|\leq C_*\sqrt D\,,
\end{equation}
throughout the segment, with $C_*$ independent of $D$. Take $L_0\geq\max(C_*\sqrt D,L_*)$ with $L_0+6<D$ by taking $D$ sufficiently large, then fix the lag $l$ as in the partitions. By \eqref{uoldpath} the segment cannot leave through a lateral side, so $p''$ is on the upper face. Every visit to $[T_i,3T_i/2]$ is between $p'$ and $p''$ by the return bound. All visits of the two paths there are disjoint. See Figure~\ref{fig:uband}. Furthermore the raw difference of their terminal rewards lies in the exterior interval between the two extreme continuation differences of \eqref{uextwidth}, by the prefix trials at the two last departures.


\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=1cm,y=1cm,>=Stealth]
 \fill[gray!14] (-4,1.6) rectangle (4,2.6);
 \draw (-4,-1.15)--(-4,3.5)--(4,3.5)--(4,-1.15);
 \draw[blue!60!black] (-1.3,-.64) rectangle (1.3,.64);
 \filldraw[draw=blue!60!black,fill=blue!12] (-.8,-.45) rectangle (.8,.45);
 \fill[blue!25] (-.35,-.29) rectangle (.2,.17);
 \node at (1.65,.47) {$H^+$};
 \node at (0,-.85) {$H^-$};
 \filldraw[draw=orange!70!black,fill=orange!18] (-1.92,1.88) rectangle (-1.33,2.35);
 \foreach \y/\t in {1.6/{T_i},2.6/{3T_i/2},3.5/{2T_i}}{
  \draw[dashed,gray!80] (-4,\y)--(4,\y);
  \node[right] at (4,\y) {$\t$};
 }
 \draw[very thick] (-.3,-1.17)--(-.45,-.62)--(0,0)--(-.58,.64)
  --(-1.35,1.12)--(-1.23,1.68)--(-1.55,1.88)--(-1.66,2.28)
  --(-1.54,2.7)--(-2.1,3.5)--(-1.87,4.12);
 \draw[very thick] (0,0)--(.39,.93)--(1.17,1.59)--(1.98,2)--(1.74,2.64)--(2.5,3.5)--(2.65,4.12);
 \draw[thick,teal!80!black,->] (-.58,.64)--(-.18,1.3)--(-.49,2.05)--(.2,2.65)--(0,3.5)--(-.32,4.05)--(-1.25,4.7);
 \foreach \x/\y in {0/0,-.58/.64,-2.1/3.5,0/3.5,-1.25/4.7}{\fill (\x,\y) circle(2.15pt);}
 \node[above left] at (-.58,.64) {$p'$};
 \node[above left] at (-2.1,3.5) {$p''$};
 \node[above right] at (0,3.5) {$q_0$};
 \node[above] at (-1.25,4.7) {$q_Y$};
 \node[left] at (-2,2.1) {strip};
\end{tikzpicture}
\caption{The trial from $p'$ to the earlier scale's $q_Y$ avoids all possible changed coordinates. The upper band lies between the last visits to $H^+$ and to the parent. Its open edges are visible at every refinement at the chosen lag.}\label{fig:uband}
\end{figure}

\step{A strip in the old band}
In this band use the open lower trial with loss $M_0 A_i$ for all pairs within $|X|\leq D-2$. The two open portions from the last lower visits before first upper hits of the new paths score at least $-M_0 A_i$ by replacement. The band is unchanged. We require on its open edges the following tests, with arbitrarily small fixed failure after fixing $D$, then $M_0$. By Lemma~\ref{uthin} at height $T_i/2$, for some fixed $\delta_1>0$ there is a level with first visits on the two disjoint portions separated by at least $\delta_1 W_i$. This is a simultaneous requirement on all such portions at the score bound. Also require \eqref{upiece} on the open graph of the band with sufficiently large fixed multiplier. Endpoints in the windows and the full lower score bound imply bounded diameter of each path there. Every subpiece scores at least $-C A_i$, by the upper bound on both complementary pieces using the two original endpoints.

In particular a subpiece ranging over at most $\xi T_i$ levels has diameter at most $C'\xi^\theta$ in parent units by \eqref{upiece}. For the actual paths, endpoints within $\xi T_i/2$ levels give this range for large $n$ by their own returns. Take $\xi$ small enough that the diameter bound is less than $\delta_1/100$. There is a mesh interval of length $\lfloor\xi T_i/16\rfloor$ within this distance of the separated level, inset by at least that length from the ends of the band. All visits there lie on the two open portions by the returns. Consequently a strip of radius $\delta_1 W_i/8$ in moving lattice units centered on mesh $\delta_1 W_i/100$ contains every visit of the first path there within its inner half and no visit of the second. Take $\delta_1<1$. There are only a bounded number of choices, all strictly inside the parent. All tests just made use the old band only. At a fixed candidate the bands for the different heights are disjoint, so they cost at most a prescribed small fraction of levels with arbitrarily high polynomial accuracy, as in the separated band estimate.

\step{Conditional probability}
For each $i$ let $\mathcal T_i$ be ordinary eligibility and success of the old tests just used, with $\mathcal T_i$ empty at the discarded indices, including the last $l$. At available indices put
\begin{equation*}
 \mathcal E_i=\{\PP(\mathcal T_i\mid\mathcal H_{i+l})>0\}\,,
\end{equation*}
off the flag and on descendants of positive ordinary density. Take $\mathcal E_i$ empty elsewhere. Up to null sets this includes $\mathcal T_i$. At a prescribed parent with $a_i>0$ the integral on the fresh product law of the indicator of this parent meeting and $\mathcal E_i$ equals
\begin{equation*}
 a_i\PP(\mathcal E_i\mid\mathcal H_i)\,.
\end{equation*}
Every filling contributing here has an old witness agreeing with it off the descendant mask. Except on failure of its own return bound it therefore admits one of the strips just constructed. We detail the order of sampling. The integral is over the unconditioned product law inside a fixed mask, with the parent and its exterior specified. Having a meeting in the parent is an indicator in this integral. Sum over the deterministic finite mesh of strips $\mathcal S$ just described. For a single summand expose every remaining address off the open edges of $\mathcal S$. This includes the horizontal edges at its end cuts. One can also fix all the independent secondary lengths. The graph, cap, label, launch prices, terminals, mask, strip and exterior costs are now fixed. So are the two extreme values of $D$ in \eqref{uextwidth}, since they use only last departures above the parent, and the best negative price $V_G^{\rm out}$ to $G$ avoiding those open edges. Discard this summand if avoidance is impossible.

Write $V_F$ for the unrestricted best negative price to $F$. On the event to be bounded the winner to $G$ avoids the open strip and therefore
\begin{equation}\label{freshinterval}
 V_F\in V_G^{\rm out}+[D(L_0W_i),D(-L_0W_i)]\,.
\end{equation}
The interval is fixed and has length $B_i$. It uses raw negative prices, with no pin from a witness. There must be an attaining path to $F$ in the inner half of the strip on its levels, obeying its return bounds. We bound the probability of these necessary conditions alone. In particular we impose no old test, report, choice of mesh by a path, last meeting or avoidance event as a condition on the fresh draw.

The open edges of $\mathcal S$ still have independent costs at cap $B$. For $V_F$ the optimizations to first hits and from last visits outside any subinterval do not use its open edges and all splices in Lemma~\ref{uinside} are allowed. The bounds on return length and cost suffice, with $\nu$ less than a tenth the resolution exponent. The strip height is a fixed fraction of $T_i$, so its relative radius is bounded above and away from zero by \eqref{upower}. The proof of the lemma is uniform on this range. Choose resolution exponent less than $\delta$ on parents with $B_i\ge n^\delta$. Thus the conditional bound for this summand is $C\min(1,B_i/A_i)$, after taking also the bound one. After summing the strip choices this proves
\begin{equation}\label{ufresha}
 a_i\PP(\mathcal E_i\mid\mathcal H_i)\leq C\lambda_i+O(n^{-M})\,,
\end{equation}
on these parents with sufficiently small conditional return errors, using also the bound one. Here $M$ is as large as needed, by the exterior tests, so the last term is absorbed.

The frequency estimate of M13.3 applied at lag $l$ gives $\PP(\mathcal E_i\mid\mathcal H_i)\geq1/2$ at all but a prescribed fraction of the indices off the flag, outside probability $O(n^{-\eta_0})$. Indeed within residue classes the observed failures minus their conditional probabilities are bounded martingale differences. The probability of error larger than $\eta J$ in the total is at most $2l\exp(-\eta^2 J/(4l))$ for fixed $\eta>0$ and large $n$. Use the ordinary old frequency estimate with small enough initial fraction. With \eqref{ufresha} this proves \eqref{urepupper}.

