
\section{Power tails and the first width bound}\label{sec:powerlaw}

For vertex rewards we now allow
\begin{equation}\label{tailpower}
       \PP(\eta>u)\le C u^{-r}\quad(u\ge1)\,,\qquad
       \E(\eta^-)^p<\infty\,,\qquad r>5\,,\quad p>4\,.
\end{equation}
We use the same two aggregations. The relation of the upper exponent to the pressure test is the one studied in \citet[Section \texttt{tails:pressure}]{U} and, for last passage, \citet[Theorem \texttt{th:r5main}]{YV}. We derive it without assuming estimates on a stationary profile. In particular we do not use the conditional application in \citet[Section 15]{Tails}.

We begin on compact label intervals for a nonconstant law, with \eqref{sat} for maxima. The shape, including the checks of axis and saturation in Section~\ref{sec:floor}, is well defined as before. To see this first clip at $\pm M$. The upper clipping error in mean per step for fixed and free ends is at most $C M^{1-r/2}$, by integrating the visit bound in Section~\ref{sec:projection}. For the lower clipping use \eqref{roughfloor}. Thus the limiting shape and pressure formulas pass uniformly. In fact the convergence of prescribed scores to the shape holds in first mean uniformly over displacements, by using the bounds at fixed clipping and then sending $M$ to infinity. Upper deviations on the linear scale tend to zero in probability simultaneously over displacements from one start, since the floor increases the values and the estimate on the upper excess controls the supremum as well. The assertions of \citet[Theorem 2.10 and Remark 2.11]{GRS} are needed only for finite upper endpoint.

Use the scales in \eqref{height} and \eqref{firstwidth} on the original law, with $t^\xi$ replaced throughout by $t^\beta$, where
\begin{equation}\label{betareg}
       \max\{1/p,1/(r-2)\}<\beta<1/3\,.
\end{equation}
The proof of Lemma~\ref{firstcosts} is unchanged. We first prove the negative tail of a fixed-end score without using an exponential estimate on positive excursions. This order allows us to bound the number of sites in a strip before restoring large positive rewards.

\subsection{A lower tail without a strip estimate}

\begin{lemma}\label{powerlow}
Let $s\ge S_t$ and $\PP(K_t(y)\ge-s)\ge p_0>0$ for a feasible $y$. For any $\epsilon\in(0,1/4)$,
\begin{equation}\label{lowpower}
      \PP\{K_t(y)<-us\}
          \le C e^{-c u^\epsilon}
                        + C t s^{-p}u^{-p(1-\epsilon)}
                        \qquad (u\ge1)\,.
\end{equation}
Here and below the constants can depend on the fixed success probability and on $\epsilon$. The estimate holds also for the maximum over two windows under the hypothesis of Lemma~\ref{windowtail}, with $s$ denoting its threshold and $s\ge c_0 t^\beta$ for fixed $c_0>0$. The constants in the conclusion are independent of $c_0$ at sufficiently large $t$ depending on $c_0$.
\end{lemma}
\begin{proof}
Use a floor at $-b$ where $b=s u^{1-\epsilon}$, keeping the original centering. For any fixed family of segments of duration at most $t$ in a finite box, the expected change of the maximum over endpoint pairs of their aggregate is at most $Ct b^{1-p}$. Indeed at the floor use the first maximizing pair with a fixed order and, for sums, the conditional Gibbs weights for that pair. The mass at each site is a subgradient in the coordinate of that site of the maximum of the aggregates. It is nondecreasing in that coordinate by convexity. The proof of \eqref{roughfloor} therefore applies. This argument includes maxima over different durations.

For fixed ends the original prefix supremum from the start is at most $C_{p_0}s$ except with probability at most $p_0/16$. On an exceedance stop at the first such time, select the endpoint, append a preferred continuation losing at most $2S_t$ with conditional probability at least $1/2$, and use $\E U_t^+\le S_t$. Use the same argument for suffixes by reversal. For a window use the simultaneous test in its hypothesis. In either case the expected change of each tested supremum is $o(s)$ uniformly for $u\ge1$, since $t s^{-p}=o(1)$. Thus in the floored problem with probability bounded below there is a successful pair and the needed prefix and suffix upper bounds hold with an extra allowance $s$. Apply Lemma~\ref{lowergraph} exactly as in Lemma~\ref{windowtail} at threshold $C b$, since all upward jumps of the negative prefix value are at most $b+C$. This gives the first term for failure at $-us/2$. The change of the tested score in restoring the original rewards exceeds $us/2$ with probability at most $Ct b^{1-p}/(us)$. This proves \eqref{lowpower}.
\end{proof}

In particular at the ends of the hull of $I_t$ and on the intervening interval the negative parts have second norms at most $C S_t$. The proof of \eqref{dwidth} gives, without any upper tail test,
\begin{equation}\label{wwfirst}
                         w_t\le C S_t^2\,.
\end{equation}
Here \eqref{boxmean} still holds. Clip at fixed $M$ for the deviations of the bounded variables over the whole target box. For the upper excess use the common cone from the fixed starts. For lower deviations at many targets one needs a uniform bound also on the loss from a floor. We justify this next.


In fact with clipping at $\pm N^{2/5}$, the expected sum of both absolute excesses over the whole box and its cones of size $O(N^2)$ is $O(N^2 N^{-6/5})$. Both exponents in \eqref{tailpower} exceed four. The expected maximum deviation at the clipped law from the individual means is $O(N^{9/10}\sqrt{\log(2+N)})$ by bounded differences on layers and integration of the union bound over the targets. Thus the uniform shape approximation gives \eqref{boxmean} as stated. All other limits in the box argument use fixed lengths before the box goes to infinity, as in the proof of \eqref{farabs}. The return to the prescribed slab needs just \eqref{lowpower}.

\subsection{Restoring the upper tail}

Take a width $w\le C S_t^2$, $w\ge1$, in a moving frame of bounded speed. Partition space-time into disjoint cells with $t$ successive paid layers and a moving interval of length $w$, indexed by the square lattice. Let $B\le S_t$ be such that
\begin{equation}\label{pastloss}
                       t w B^{-r}\le t^{-\chi}
\end{equation}
for a fixed $\chi>0$. Write $Y$ for the sum of the excesses above $B$ in one cell, divided by $B$. Then for $J\ge1$ and a given initial cell,
\begin{equation}\label{walkpower}
 \PP\left\{\max_{\text{walks of length}\le J}
                \sum_{\text{distinct cells visited}}Y>J\right\}
              \le C t^{-\chi} J^{-3}\,,
\end{equation}
with nearest-neighbor walks starting from that cell. We use the count of \citet[Section 2, (2.10)--(2.11)]{Tails}, which we recall with its power of the volume factor. For $z\ge1/8$ the cell tail at $z$ is at most $Ct^{-\chi} z^{-5}$. Indeed if the sum exceeds $z$, for some $k\ge1$ at least $k$ rewards exceed $B\max(1,c z/k^2)$ by ordering and summing $c/k^2$. The probability is at most
\[
            \left((C t^{-\chi}/k)\min(1,k^{10}C z^{-5})\right)^k\,.
\]
Use the second bound on just one factor and sum.

For the walk, exclude values above $J$ among $O(J^2)$ cells. The values below $1/8$ contribute at most $J/4$. For dyadic $1/8\le z\le J$ allow $c(Jz^{-3/2}+\sqrt{J/z})$ visits in $[z,2z)$, with $c$ small, which suffices by geometric summation. For $k$ the next integer, $k\le J+1$, list the ordered displacements to $k$ distinct cells, of total length at most $J$. There are at most $(C J/k)^{2k}$ lists by counting absolute coordinate increments and signs. By independence the probability bound for a violation in this class is
\[
       \left(C (J/k)^2 t^{-\chi} z^{-5}\right)^k
                      \le C J^2 t^{-\chi} z^{-5} 2^{-k}\,,
\]
since $(J/k)^2 z^{-5}\le C z^{-2}$. Sum using $k\ge c\sqrt{J/z}$ to obtain \eqref{walkpower}.

In a sequence of $l$ slabs a path with sum $D$ of the moving diameters in cell units visits cells covered by a walk of length at most $C(l+D)$. Traverse the spatial intervals and return to the exit before advancing time. The same holds on one slab for pieces in either orientation. Thus, for $u\ge1$, except with probability $C t^{-\chi} u^{-3}$, every such path from a given cell pays in upper excess at most
\begin{equation}\label{pathpower}
                         C B(u+l+D)\,.
\end{equation}
Use dyadic $J$ from $\lceil u\rceil$ upwards. This estimate is for the total on individual paths and can be used inside either aggregation.

\begin{proposition}\label{powerstrip}
There is $\chi>0$ such that \eqref{charge} holds on replacing its probability bound by
\begin{equation}\label{chargepower}
                   C e^{-c u}+ C t^{-\chi} u^{-3}\,.
\end{equation}
With the rewards clipped above at $S_t$ and the original centering, the purely exponential bound holds. Moreover \eqref{widthtrue}, \eqref{centerwidth}, \eqref{ratios}, \eqref{volume} and \eqref{grow} hold.
\end{proposition}
\begin{proof}
Take $w=w_t$. By \eqref{wwfirst} and \eqref{betareg}, \eqref{pastloss} holds with $B=S_t t^{-\epsilon_0}$ for some $\epsilon_0>0$. Lemma~\ref{badstrip} uses only first means and the hull. For Proposition~\ref{charged} take any upper ceiling at most $S_t$. The overshoot and backward sampling estimates there apply since $H/S_t$ can be chosen larger than $100$. This gives the exponential bound. Apply it at the smaller ceiling $B$ and use \eqref{pathpower}. In a logarithmic sum partition into integer parts of the diameters, using the penalty in \eqref{charge} to absorb the geometric sum. The $B D$ cost is absorbed by the same penalty. This gives \eqref{chargepower}.


To justify repetition at fixed $t$, on a path of length $lt$ first pay rewards clipped above at $B$ and add a bonus $\lambda S_t$ times the sum $D$ of its slab diameters in $w_t$ units. With sufficiently small constant $\lambda>0$, the transition bound \eqref{celltrans} and thus \eqref{highslabs} hold for this aggregate. For one slab this follows directly from \eqref{charge} for the clipped rewards by summing over integer parts of the diameter, reserving a fixed fraction of its penalty for the end displacement. The moments then multiply as before. By \eqref{pathpower} at $u=l$, outside probability $O(t^{-\chi} l^{-3})$ the true score is at most this aggregate plus $C l B$ when $t$ is large. We can now send $l$ to infinity exactly as in Proposition~\ref{costwidth}. This gives \eqref{centerwidth}, also for the new sublevels. Use \eqref{lowpower} for the opposite inequality and conclude \eqref{widthtrue} and \eqref{ratios}. Apply the projection proof of \eqref{volume} to true scores. Its second moments and confinement test follow from \eqref{chargepower}, \eqref{lowpower}, and the visit integral converges for each of our tails.

We explain also the iteration used to prove \eqref{grow}. Replace $\xi$ by $\beta$ in Proposition~\ref{growth}. The argument to \eqref{freeconstant} and to the all-start bound at $qs$ uses only first and second moments, tightness of positions from \eqref{chargepower} and the fixed-probability tests. For the row sum now clip at $B=S_s s^{-\epsilon_0}$ and use the same bonus on each $s$-slab with coefficient $\lambda_s=s^{-\epsilon_0/2}$. Thus the repeated bound at $2\alpha$ with factor $C^q$ and the cell penalty is uniform at large $s$. For fixed $q$ the transition still satisfies the high-probability upper bound $-dq/3$ in units $H$. Indeed paths with $D\leq s^{\epsilon_0/4}$ have total bonus $o(H)$, and on the rest one can use a fixed larger bonus in the repeated bound, subtracting at least $c s^{\epsilon_0/4}$ in these units. For sums add $o(1)$ for the cell entropy and the combination of the two classes. The row sum is therefore at most $e^{-c'q}$, as there. Fix $q$ large and then $s$ large. Apply \eqref{pathpower} over $Nq$ slabs, taking $u=Nq$. The bonus dominates the diameter cost, while $C Nq B=o_s(1) NqH$ is less than half the asserted linear loss. This again contradicts the shape theorem as $N\to\infty$.
\end{proof}

\subsection{Selection with power tails}

We use the expressions \eqref{3logs}--\eqref{negligible} with $\beta$ in place of $\xi$.

\begin{lemma}\label{powermark}
The conclusions of Lemma~\ref{postrial} and all scale selection results through Corollary~\ref{regular} remain valid on this convention.
\end{lemma}
\begin{proof}
For any fixed number of slabs of durations comparable with $t$, the positive tails \eqref{chargepower} and the negative tails \eqref{lowpower} give bounded moments of some fixed order strictly above two in the tests there. In particular in \eqref{nocells} use \eqref{lowpower} on the windows at height $e s$ with $e>0$ fixed before $t\to\infty$, which gives the required negative mean bound uniformly as $e$ decreases in this order.

We specify two uses of exponential estimates. In counting lists at the end of Lemma~\ref{postrial}, bound high total variation by \eqref{highslabs} with half the cell penalty retained, using the above bonus and the ceiling at the slab length $h$. For fixed $n$ the probability of failure of \eqref{pathpower} tends to zero, the remaining cost in $s$ units tends to zero and we get the claimed exponential bound in $n$ in the limit. All other list tests there use independence at deterministic lists. In Lemma~\ref{signs} for \eqref{Vpositive}, the limits are again first at fixed $n$. At this $n$ replace the upper bounds for all the specified lists of variation at most $\lambda n$ by the ones with rewards clipped above at $S_l$. This changes the bounds raised to $-M$ by $o_{\PP}(1)$ in the units used there. Indeed outside any sufficiently large moving tube, \eqref{chargepower} makes all contributions smaller than the lower truncation with arbitrarily high probability, exponentially smaller in the partition functions. Inside, the probability of any such clipping tends to zero by \eqref{pastloss}. The number of lists is fixed in this argument. There is convergence of the mean differences by uniform integrability. Hence the exponential Markov argument applies to the clipped upper bounds with uniform constants and gives the same conclusion for the original tests.


After \eqref{Vpositive}, in taking the two translates one needs uniform integrability of the squares, available from the moments strictly above two. In place of fourth moments for the sum, use symmetrization. Write $D_i$ for the centered independent differences at successive pairs of translates, and $D'_i$ for independent copies. Then
\[
       2\E|\textstyle\sum_i D_i|
       \ge \E|\textstyle\sum_i(D_i-D'_i)|
       \ge c\,\E\sqrt{\textstyle\sum_i(D_i-D'_i)^2}
       \ge c'\sqrt j\,.
\]
For the second inequality insert independent random signs and use the same fourth moment argument conditionally on the absolute values. For the third use the sum of the absolute values divided by $\sqrt j$, and the lower bound on each first norm by the lower variance and uniform integrability of squares. The rest of the proof of Lemma~\ref{signs} uses only first and second moments and the fixed-window tests. The profile arguments for \eqref{perdist}, \eqref{linearq}, \eqref{anycost} and \eqref{highreturn} then apply verbatim, since each confinement uses a fixed large radius with arbitrarily small probability of failure. This proves Proposition~\ref{mark} and the record conclusions, including Corollary~\ref{regular}.
\end{proof}

