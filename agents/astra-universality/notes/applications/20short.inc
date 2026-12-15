
\subsection{Short intervals}

\begin{proposition}\label{uint}
Fix $0<\epsilon<\sigma/16$. For some $\gamma>0$ and $C,P<\infty$ the open maximum with prices satisfies
\begin{align}
 |\E e^{\mathrm i\lambda X}|&\leq C D^P(1+|\lambda| A)^{-\gamma}
             &&(|\lambda|\leq n^{-\epsilon/2})\,,\label{ufour}\\
 \sup_y\PP\{y\leq X\leq y+r\}&\leq C D^P r/A
             &&(r\geq n^\epsilon)\,.\label{ushort}
\end{align}
\end{proposition}

\begin{proof}
Use the proof of Proposition L7.1 with the changes of Proposition F13.4 of \citet{U}. We verify the steps for this cap. We can take $T$ larger than each required fixed power of $D$ times a constant by enlarging the final power. All actual optimizers can be selected simple, with ties determined by independent secondary lengths uniform in $[1,2]$ on each edge. For prescribed finite lists, different simple open paths have different sets of edges. Conditional on primary values, the secondary optima are thus unique almost surely. In estimates for nearly optimal paths we allow walks.

\step{Meetings}
For $0<d_0<1$, some $\eta>0$ and $C D^{P'}\leq R\leq T$, except on probability $O(R^{-\eta})$ every two paths scoring within $A R^{-d_0}$ of $X$, prices included, meet on a prescribed interval of levels of length at least $T/(C_0 R^\eta)$ for fixed $C_0$. Use the exponents in the argument for intersections in Section L7,
\begin{equation*}
 0<e<\min(d_0,1/4)\,,\quad 0<b<e\kappa/20\,,\quad
 0<a<b\theta/8\,,
\end{equation*}
with $\theta<1$ from \eqref{upiece}, then $\eta$ sufficiently small and $P'$ sufficiently large. By \eqref{uallends}, \eqref{upiece} and nonpositive prices, except with probability smaller than every power of $R^{-1}$, all these paths have moving diameter at most $R^{2\eta}W$ and every subwalk scores at least $-R^{3\eta}A$. Use the best priced ends for a lower bound. By \eqref{uback} each nonpositive segment has diameter at most $C(R^{3\eta} A+\log^2 n)=o(T R^{-b})$. Thus the levels of a portion between visits at heights within $3T R^{-b}$ range over at most $4T R^{-b}$ levels for large $T$. By \eqref{upiece} the moving displacement is at most $C R^{3\eta-b\theta}W$.

Set $H=\lfloor TR^{-a}\rfloor$. For fixed small $\delta>0$, a separation exceeding $\delta w_H/2$ at a common level from an actual winner gives a mesh interval of length comparable to $T R^{-b}$ where this winner stays in a moving strip and the other path avoids it. Indeed $w_H\geq c W R^{-a}$. Use spatial mesh $\delta w_H/32$ and strip radius $\delta w_H/8$ centered near the winner. All visits obey the oscillation bound. Take $s=\lfloor T R^{-e}\rfloor$ and $l\asymp R^{e-b}$ whole slabs on the interval. The maximum avoiding the strip is exterior measurable. Use Lemma~\ref{uclip} on the winner against it, since
\begin{equation*}
 w_s=o(w_H)\,,\quad A R^{-d_0}=o(A_s)\,,\quad
 R^{3\eta}A=o(lA_s)\,,\quad N_0\leq C R^{e(1-\kappa)}\,,
\end{equation*}
by \eqref{upower} and \eqref{uallvar}. There are $O(R^{2b})$ tests by the diameter bound. Impose \eqref{uback} unconditionally. This gives a total error $O(R^{-\eta})$.

For paths now close but disjoint on the prescribed interval, extract the two lists of crossings on $l'\geq cR^{a-\eta}$ whole slabs of height $H$. Their total score before discarding returns is at least $-2R^{3\eta}A$, with $R^{3\eta}A=o(l' A_H)$. As in \eqref{ulists} the two lists have total variation $O(l')$ and sum of upper multipliers at most $C' l'$, with exponentially small error times a polynomial in $R$. Dependence of the two multipliers within a slab costs only a factor two on the moment parameter. Thus on at least half the slabs the endpoints lie in bounded windows in local units, and Lemma~\ref{uthin} forces a total score below $-(2C'+4)A_H$ there, by choosing $\delta$ small for the binomial bound over lists. Closeness of all visits follows from the preceding separation test against the actual winner, with the tolerance halved there. The discarded scores add at most $O(l'\log^2 n)$ from above. This contradicts the lower bound. This proves the meeting assertion.

\step{Changes on separated slabs}
Take a dyadic height $h$ with
\begin{equation*}
 c_6\leq|\lambda| A_h\leq c_7\,,
\end{equation*}
for fixed small $c_7$ and smaller $c_6$ from the bounded dyadic ratios. When $|\lambda|A$ is sufficiently large, take the first crossing of the lower threshold starting at a dyadic height of order $n^{\epsilon/2}$. There $|\lambda|A_h=o(1)$ by $A_h\leq C\sqrt h$, so the chosen $h\geq c n^\epsilon$. Write $R=T/h$. It is enough to consider $R\geq C D^{P'}$, since $|\lambda|A\leq C\sqrt R$.

Apply the preceding meeting assertion with $d_0=\kappa/4$. Choose $d>0$ with $d(P_1+1)<\kappa/8$ where $P_1$ is the power in \eqref{uallends}. Take $m_0=\lfloor R^\zeta\rfloor$ with $0<\zeta<\min(d,\eta,\kappa)/10$. As in Section L7, choose one uniform index independently in each of $m_0$ disjoint groups of $\lfloor R/(3m_0)\rfloor$ consecutive $h$-slabs separated by gaps at least as long, also at the ends. For a subset $S$ of the selected indices let $X_S$ be the value when the indicated slabs are redrawn independently, sharing the same redraw in all subsets. Use disjoint open edge sets. Write $S_j$ for the first $j$ indices. We claim that with failure probability $O(R^{-c})$,
\begin{equation}\label{usepadd}
 X_{S_{m_0}}=X+\sum_{j=1}^{m_0}(X_{\{j\}}-X)\,,
\end{equation}
where $\{j\}$ refers to position $j$ in the selected list.

For the $O(m_0)$ arrays involved, conditional on the positions each marginal is product. Thus the list bound \eqref{ulists} for a selected winner on the full run of $\lfloor R\rfloor$ slabs gives at most $C R^{1-d}$ positions with changes above $R^d$ in absolute value. Its lower score test follows from the subwalk bound and $A/A_h\leq C\sqrt R$. Counting also the intervening returns, this costs $O(m_0^2 R^{-d})$ in sampled errors, besides errors smaller than every power of $R^{-1}$. Here use a fixed selection rule in each full array, so its conditional distribution is independent of the sampled indices. Between the first bottom and last top visits at each chosen position replace the path by an open crossing in the other array. By \eqref{uvisit} with $\nu<\epsilon/10$ the station changes at the trims are $o(w_h)$, and by \eqref{uback} their scores are at most $o(A_h)$ from above. The endpoints of the full winner have bounded speed since $D W/T$ is bounded. Uniformly on these positions the loss is at most
\begin{equation*}
 C R^{d(P_1+1)} A_h\,,
\end{equation*}
except on arbitrarily small inverse powers of $R$, by \eqref{uallends} on the polynomially many relevant $w_h$ cells in $R$. Use order high enough after fixing $d$. No estimate at a scale below a power of $n$ is used. The replacements are disjoint and preserve the middle halves of the gaps by \eqref{uvisit}. Apply the cost comparison in both directions with the original array. Thus the modified winners are within $A R^{-d_0}$ of $X$ by \eqref{usmall}, including the factor $2m_0$.

\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=.95cm,y=.83cm,>=Stealth]
 \foreach \a/\lab in {1/1,5/j,9/m_0}{
   \fill[orange!12] (\a,0) rectangle +(1.3,3);
   \draw[gray!60] (\a,0)--+(0,3) (\a+1.3,0)--+(0,3);
   \node at (\a+.65,3.3) {$\lab$};
 }
 \draw[->] (-.1,-.22)--(11.8,-.22) node[right] {level};
 \draw[dash pattern=on 2pt off 2pt,gray] (3.55,0)--+(0,2.85) (7.7,0)--+(0,2.85);
 \draw[very thick,blue!60!black] (0,2.45)--(.75,2.33)--(1.6,2.7)--(1.4,2.23)--(2.72,2.05)--(3.55,1.57)
 --(4.65,1.16)--(5.35,.57)--(6.3,1.02)--(6.78,.7)--(7.7,1.5)
 --(8.4,1.81)--(8.96,1.78)--(9.52,2.27)--(9.36,2.47)--(10.2,2.58)--(11.5,2.17);
 \draw[thick,teal!70!black] (0,.6)--(1.08,.98)--(1.6,.46)--(2.73,.96)--(3.55,1.57)
 --(4.58,2.18)--(5.29,2.34)--(5.2,2.65)--(6.3,2.06)--(7,1.9)--(7.7,1.5)
 --(8.74,.73)--(9.45,1.12)--(10.5,.51)--(11.5,.83);
 \fill (3.55,1.57) circle (2.6pt) (7.7,1.5) circle (2.6pt);
 \node[left,blue!60!black] at (0,2.45) {$S_j$};
 \node[left,teal!70!black] at (0,.6) {$\varnothing$};
\end{tikzpicture}
\caption{The shaded slabs are those selected for resampling. The two meetings in the unchanged gaps allow an exchange of the pieces containing all traversals of slab $j$.}\label{fig:sepswitch}
\end{figure}

The meeting assertion at the middle halves of the gaps gives actual meetings there for each required pair in the unchanged portions. Switch the two paths of $X_{S_j}$ and $X$ between such meetings bracketing position $j$ as in Figure~\ref{fig:sepswitch}, using walks and additive end prices. All visits to the changed slabs are in their required order relative to the two switches, by \eqref{uvisit}. Hence $X_{S_j}+X\leq X_{S_{j-1}}+X_{\{j\}}$. Switching the latter pair proves equality. This yields \eqref{usepadd}.


\step{One phase}
For each potential position $i$ let $p_i$ be the conditional probability given the exterior of this open slab that a chosen actual winner has bounded cell change there and passes the following tests. Record its first bottom and last top visits. Use the old upper and link tests of Lemma~\ref{uthin} on one array for the cell of its lower station, with constants chosen after the bound on the cell change. The upper bound on the entire removed portion follows by extraction and \eqref{uback}. As there, one can prescribe an increasing event of a return scoring at least $(3C_0+4)A_h$ inside a fixed central region within one cell width of the starting line. Use a sequence of sufficiently many fixed short slices, choosing the number after $C_0$. Its probability is at least $p_*>0$.

Couple the old law to the law conditioned on this event by increasing the edge rewards only inside the region. The two links remain available, so on a pass the value increases by at least $A_h$. With conditional probability at least $1/2$ given the old array on the tests we can impose an upper bound $C_5 A_h$ on the gain as well. Here are details. Impose an upper bound on all new open subintervals with endpoints in the region, by \eqref{upiece}. Given the old array require conditional probability at least $3/4$ for this, possible with arbitrarily small failure on the old product law by the density bound $1/p_*$ and Markov. This is an old test on a single open slab. Also include the global return and box bounds in the old requirements and require conditional probability at least $3/4$ for them in the new array. For these additional tests the errors on the old product law are rapid by the same density argument and polynomial count. For the new winner use its first and last traversals of changed edges. In the old array splice its unchanged prefix to the old suffix, and the old prefix to its unchanged suffix, at the respective outer ends of these traversals using the two link bounds. Subtract the score bound for the old exteriors as in \eqref{ufreepair}. For the intervening new score use the new open upper test after extraction if the gain in level is positive, and \eqref{uback} otherwise. This proves the asserted upper bound on the gain, with fixed $C_5$.

Conditionally on the exterior of the slab this gives a coupling of mass at least $p_i/2$. The first marginal is dominated by product measure on the slab. The second is bounded by a constant times product measure by the same bounded multiplicity argument as in \eqref{ufreepair}. Indeed restoring a far region leaves the entire improved trial intact since it stays in a fixed enlargement between the first bottom and last top visits. The rest of the trial never enters the changed region. Choose $c_7 C_5<1$. The coupled phases differ by a fixed positive distance, so integrating their squared distances from a common unit number and minimizing gives
\begin{equation*}
 \left|\E(e^{\mathrm i\lambda X}\mid\text{exterior of slab }i)\right|
       \leq 1-cp_i\,.
\end{equation*}
Here $X$ denotes the original full maximum. These conditional expectations are the phase factors for the single redraws in \eqref{usepadd} when conditioning on the old array and the indices.

By \eqref{ulists}, \eqref{uvisit} and the preceding tests all but an arbitrarily small fraction of the positions pass in the old array, except with errors smaller than every power of $R^{-1}$. Thus at least half the sampled positions pass except with an additional exponentially small error in $m_0$, by the independent choices and the group sizes. Among passing sampled positions the expected number with $p_i<m_0^{-1/2}$ is at most $\sqrt{m_0}$ by conditioning on each exterior. The product of the moduli is at most $\exp(-c\sqrt{m_0})$ except with probability $O(m_0^{-1/2})$. Together with \eqref{usepadd} and equality in law of $X_{S_{m_0}}$ and $X$, this proves \eqref{ufour}.

\step{Intervals}
Apply the last argument of Proposition L7.1. Split into $2k-1$ nearly equal blocks, alternating $k$ ordinary blocks with $k-1$ connectors, $(k-1)\gamma>1$. In an internal window of radius $L W$ the maximum over concatenated open crossings is, conditionally on the connectors, the maximum of at most $\prod(1+r_i)$ sums of independent priced maxima plus constants, by Lemma~\ref{urank}. Its proof applies also with prices subsequently fixed by these data. For each sum use \eqref{ufour} in at least $k-1$ blocks, even fixing one ordinary block. The bound on an interval of length $2r$ is $C L^{P'}r/A$ since the Fourier product has integral $O(L^{P'}/A)$ on $[-1/r,1/r]$. As in the cited proof use a translate of a constant times $(\sin(x/(2r))/(x/(2r)))^2$.

Take dyadic radii starting at $L_0=(C D)^{P_2}$ for large fixed constants. Use the first window containing all first hits of the chosen original winner at the cuts. The concatenated value differs from $X$ by at most $O_k(n^\nu)=o(r)$ with rapid error by \eqref{uvisit}. If $L>L_0$, the need for this window forces failure of a test in one of the blocks, with probability $O_b(L^{-b})$ for every fixed $b$. Indeed use a trial through points of a rounded chord joining the best priced ends. Its sum exceeds $-\delta L A$ by \eqref{uallends} off such failures for small fixed $\delta$ and sufficiently large $P_2$. But a concatenation through the first hits has at least one block displacement greater than $c_k L W$. Use \eqref{upiece} in each block with multiplier bounded by $L^{1/2}$ to contradict the trial, since the whole upper bound is $A(C_k L^{1/2}\log(2+L)-c_k' L)$. All tests are on the disjoint open blocks, using only open pieces for the upper tests. Condition also on the failing block, and apply Cauchy--Schwarz with the connector moments. This gives a summable series after the first radius. All estimates are available at fixed fractions of the full duration by originally using a slightly smaller $\sigma$. This proves \eqref{ushort}.
\end{proof}

\begin{corollary}\label{usumint}
For independent open maxima with arbitrary prices at comparable durations and bounded end windows, use $X_i^\pm$ for $k$ pairs and let $S_j$ be the sum up to $j$ of their differences each centered at its mean. For fixed $D_0$, all sufficiently large fixed $k$, $|z|\leq D_0\sqrt k A$ and $n^\epsilon\leq r\leq A$,
\begin{equation*}
 c_k r/A\leq
 \PP\{|S_k-z|\leq r,\ \max_{j\leq k}|S_j|\leq C\sqrt k A\}
 \leq C_k r/A\,.
\end{equation*}
The upper bound holds for all $z$ without the partial sum test. For the lower one we can impose on each variable an event of sufficiently high probability using just its own data.
\end{corollary}
\begin{proof}
Use Lemma P10.6 of \citet{U} with resolution one on the variables divided by $n^{\epsilon/2}$. The unit concentration estimate follows from \eqref{ushort} with exponent $\epsilon/2$, and the centered third moment bound from \eqref{uallends}. Thus the lemma applies with scale comparable to $A/n^{\epsilon/2}\to\infty$. Pack disjoint intervals of its fixed width in the required one, taking the range constant $D_0+2$ for the lower test. This gives the conclusion of Corollary F13.5.
\end{proof}

