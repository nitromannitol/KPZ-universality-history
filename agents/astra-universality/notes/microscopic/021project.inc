
\section{Changing disjoint boxes}\label{sec:projection}

At maxima in directed steps let $b_i^+=\operatorname{ess\,sup}\eta_i$. Restrict to labels satisfying \eqref{labelsteps} and
\begin{equation}\label{sat}
         f(v)<(1-v)b_0^++vb_1^+
                    \qquad\text{at every contact }v\,.
\end{equation}
This is an open condition by the closed contact graph, with the right side infinite if either supremum is infinite. For directed logarithmic sums require that at least one reward is nonconstant. These restrictions do not apply to the other rules.

\subsection{Covariance with a local event}

In a product of independent regions let $X$ be an increasing square integrable value, and consider finitely many boxes $Q$. They may overlap. Suppose each $Q$ has an increasing event $E_Q$ on its data with probability at least $p>0$, and each intersects at most $d$ other boxes. Write $X^{(Q)}$ for the value after replacing that box by data with the conditional law given $E_Q$, without changing the exterior. Each replacement can be made separately. Then
\begin{equation}\label{project}
 0\leq\sum_Q\E[X^{(Q)}-X]
     \leq \sqrt{(1+d)\#\{Q\}/p}\,\sqrt{\Var X}\,.
\end{equation}
Indeed the sum is the covariance of $X$ with the sum of indicators divided individually by their probabilities. Use association and Cauchy--Schwarz, bounding the variance of the latter sum by counting intersections. All quantities here are computed for replacements preserving the exterior with the usual conditional law, so each new box has the indicated law independent of its exterior.

We will use replacements coupled to increase each coordinate. To justify this, by association the conditional law dominates the starting law on all bounded increasing functions. Apply \citet[Section 1, (2)]{Lin} for closed partial orders on Polish spaces and use conditional probabilities \citep[Theorems 2.1.22 and 4.1.18]{Dur}. For lattice rewards use coordinate order, with the order reversed on costs. For Poisson configurations on a bounded set include the possible marks in the space and order by inclusion. Take the disjoint union over counts of finite symmetric powers of a compact rectangle containing this set, with multiplicities allowed. Each component is compact metrizable by minimum over matchings of the maximum point distance. Inclusion is closed by finiteness of matchings at fixed counts. Use \citet[Theorem 20.4]{LP} for association. Thus an increasing test can be imposed by additions only. The resulting law has density at most $1/p$. These observations will also be used for boxes at larger scales.

\begin{proposition}\label{projection}
Uniformly at large $t$,
\begin{equation}\label{volume}
               t\leq C W_t\Var U_t(0)\leq C' W_t S_t^2\,.
\end{equation}
\end{proposition}
\begin{proof}
Take $X=U_t(0)$. The upper bound on its second norm follows from \eqref{charge} and \eqref{pointtail} at $c_t$. On absence for clocks, staying always achieves at least the capped trial. For large fixed $D$, with probability at least $0.99$, some optimizer stays in the tube
\begin{equation}\label{basicframe}
             |x-vh|\leq D W_t\qquad(0\leq h\leq t)
\end{equation}
about a fixed contact speed. In logarithmic sums, except with the same probability the normalized free path measure assigns at least $0.99$ to this tube. Use \eqref{charge}, summing over endpoints at cost $\log(t+1)$ in the logarithmic case, and the lower trial. We use at most $C t W_t$ boxes of fixed diameter and bounded overlap, and show that the sum of the expected gains is at least $ct$. This suffices by \eqref{project}.


\step{Directed steps}
Use the departure rule. The endpoint of the maximizing path lies with probability tending to one in every fixed neighborhood of the contact set in velocity, by \eqref{lshape}, the concentration argument after \eqref{lshape2} and $S_t=o(t)$. More precisely, for labels that vary, every limit of the pairs of label and velocity lies in the contact graph in probability. In logarithmic sums the path measure of the complement of a fixed neighborhood of that graph tends to zero by the same bounds and the endpoint count. For each $\delta>0$, with probability at least $0.99$, simultaneously for every directed path of $t$ steps from zero, the sum of absolute rewards it uses at sites with $\max_i|\eta_i|>M$ is at most $\delta t$, for $M$ sufficiently large. Indeed for sites of probability $p$ the chance of $k$ distinct such visits is at most $(Ct\sqrt p/k)^{2k}$. In the original square lattice both coordinate lists are nondecreasing, with at most $\binom{t+k}k$ possibilities each. Summing for $1\leq k\leq t$ gives expected maximum count at most $Ct\sqrt p$, using a geometric sum for $t\sqrt p$ small. Integrate the bound from $M$ up, adding $M$ times the bound at $M$, and apply \eqref{earlytail}.

For maxima take finite thresholds $b_i'$ with $\PP(\eta_i\geq b_i')>0$ and
\begin{equation*}
               (1-v)b_0'+v b_1'\geq f(v)+4\delta_0
\end{equation*}
at every contact in the compact label range, for some $\delta_0>0$. This is possible by \eqref{sat} and the interior margin. With probability tending to one the sum along an optimal path of the thresholds minus the rewards exceeds $2\delta_0 t$, by the free score and contact estimates. Removing sites with large absolute rewards still leaves $\delta_0t$ with probability at least $0.98$, by the preceding count with a sufficiently small $\delta$ and large $M$. Thus on this event at least $ct$ used edges have reward at most $b_i'-\delta_0/2$ in their corresponding direction. Use a box consisting of one pair at each site in \eqref{basicframe}. Require both rewards at least their respective thresholds, an event of fixed positive probability by association. At every counted site on the optimizer the improvement is at least $\delta_0/2$.

For sums fix a nonconstant direction $i$. Take a real threshold $b'$ and $\delta_0>0$ such that both $\PP(\eta_i\geq b')$ and $\PP(\eta_i\leq b'-\delta_0)$ are positive. Require $\eta_i\geq b'$ in each of the one-site tests. Fix the exterior of that site. With $p_i$ the old path probability of using its $i$-edge, the coupled increase on $\{\eta_i\leq b'-\delta_0\}$ is at least
\begin{equation*}
        \log(1+(e^{\delta_0}-1)p_i)\geq\delta_0 p_i\,.
\end{equation*}
On comparing two pairs in $[-M,M]^2$, $p_i$ at the first is at least $e^{-4M}$ times its value at the second, by comparing the numerator and denominator separately. Take $M$ large enough that $\{\eta_i\leq b'-\delta_0\}$ has positive probability within this square. Thus conditionally the expected gain is at least $c_M$ times the conditional expectation of $p_i\ind_{\{\max_j|\eta_j|\leq M\}}$. The interior margin gives at least $ct$ edges of this direction for paths with endpoint in a small fixed neighborhood of the contact graph. The large-reward count permits taking $M$ so large that at most half of these uses are discarded except with probability at most $0.01$. Sum the estimates using also the tube and terminal tests on the old path measure. Pointwise reversal is not required for this calculation. For the arrival rule use the pair upon entering the site, increasing the tube by two and applying the same count to the visited arrival sites.


\step{Undirected steps}
Use the good tiles of Lemma~\ref{boundedcost}. Except with probability $Ce^{-ct}$, the simple optimizer visits at least $ct$ such tiles since its length is at least $t$. Discard triples containing either endpoint. Use all triples with tile meeting the tube as boxes, testing on all their edges for cost at most $a+\delta/2$. This has fixed positive probability since the number of edges is bounded. At a good tile use a visit and the last vertex before leaving the triple after this visit. The old subpath between them costs at least $(a+\delta)$ times the sum norm of their displacement, which is at least $l/2$. Both vertices are on interior rows, so they can be joined in the triple at the sum norm length within the interior rows. This saves at least $\delta l/4$ on success, since under the coupling all other costs can only decrease.

\step{Poisson rules}
Use time intervals of length one and initial cells of width one meeting the tube at their bottom time. Except with probability tending to zero, on an optimizer from zero the number of used marks is at most $C_1t$ by the word bound or \eqref{wordpoints}, using shear for the continuous space rule. In that rule the energy in the moving frame is also at most $b C_1t$ by the horizontal trial in that frame. Thus on at least half the intervals the centered score, in absolute value, and the ordinary displacement are at most a fixed $C_2$. For energy use Cauchy--Schwarz to bound each displacement on an interval of bounded energy. For clocks use the bound by the number of used marks and bounded centering constants. The argument is unchanged in the reversed orientation.

Around each time interval and its starting cell take a box of fixed width covering all the indicated endpoints with a margin of two. Require a connection of centered score at least $C_2+1$ inside the box for every such pair. With clocks a fixed finite word in the interval suffices. For example use the first third to send each possible starting station to the center, the last third to reach each possible destination, and many stays at the center in between. The different routes can use separate subintervals, with waiting allowed. With Poisson points require visits of large enough marks in each of finitely many boxes near the middle, with positive time separation and with positions in a sufficiently small common interval. Indeed some positive size of mark has positive probability, so first choose the count to pay for the two outer links of duration at least $1/4$, the centering and an extra two units. Then choose the spatial interval small enough for the sum of internal energies to be at most one. Each test is increasing of probability bounded below, and replacing an interval at its indicated cell improves the old winner by at least one on every counted visit.
\end{proof}

The inequality \eqref{volume} and $W_t\geq c S_t$ give $W_t\geq c t^{1/3}$. For Poisson points, $W_t=2\sqrt{2tS_t}$ gives $S_t\geq c t^{1/5}$. For the other rules we next compare width and height or first work on bands of scales where the height has grown.

