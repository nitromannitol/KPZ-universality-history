
\section{Upper bounds on a slab}\label{sec:strip}
Constants $C,c$ in the proof can change from one occurrence to the next. They depend on the law, the operation, the row and the fixed parameters of the tests at $m,v$. Other dependences are given where used. Fix $1<\sigma<\min(6/5,p/2)$, so $\E|\eta|^\sigma<\infty$ by \eqref{tails} and \eqref{implied}. All bounds with an unspecified lower cutoff on a lattice scale hold for every sufficiently large value of that scale.

\subsection{Free ends and a window of displacements}
For every $l$ the expectations in \eqref{press} are superadditive before division by $h$. Indeed, choose the maximizing endpoint in the first slab or sample it with the exponential weights determining the first free score. In the second case the conditional mean of the next free score is bounded above by the logarithm of the weighted mean of its exponential. Independence proves superadditivity in both cases. Also
\begin{equation}\label{count}
 \PP\{\text{some path from zero in $h$ steps sees at least $k$ rewards above $u$}\}
 \leq (C h\sqrt{\PP(\eta>u)}/k)^{2k}
\end{equation}
for $1\leq k\leq h$ counted sites. Order the sites and list each of their two nondecreasing lattice coordinates, giving at most $\binom{h+k}{k}^2$ possibilities. Summing the lesser of the bound and one in $k$ gives $C h\sqrt{\PP(\eta>u)}$, including when the latter is below one. Integrate for $u\geq0$ and add $h(\log 2+|l|)$ to see that $P(l)$ is finite.

For later use, lower bounds on the asymptotic free score hold in probability. More precisely, as the length goes to infinity the probability of a free score per step above $P(l)-\eps$ tends to one. It suffices here and below to take multiples of a block length $h$ at which the expected rate exceeds $P(l)-\eps/2$. Iterate the endpoint sampling just used. The successive sampled free scores are independent copies by conditioning on earlier slabs, and are integrable since $h$ is fixed. Their averages converge in first mean to their expectation by truncation at a fixed level, the variance bound for the truncated averages and then removal of the truncation. Conditional expectation given the environment preserves this convergence and the conditional averages are lower bounds for the score per block. A final incomplete block of bounded length makes a vanishing change in first mean to this lower bound.

Write $U_h(i)$ for the free score $\agg_j K([0,i],[h,j])$ and $U_h=U_h(0)$. The analogous score with a free start and fixed end also has nonpositive expectation. Indeed reversal and reflection change this to the departure convention. For departures the same superadditivity holds and the limiting rate is unchanged. Replacing the initial reward by the terminal reward costs at most $|\eta_{[0,0]}|+\max_{0\leq j\leq h}|\eta_{[h,j]}|$ in absolute value, of mean $O((1+h)^{1/\sigma})$. At prescribed ends the score has the same law in both conventions. We have
\begin{equation}\label{free}
 \E (U_h)_+\leq \E (U_h)_-\leq b_h
\end{equation}
in both orientations. At zero duration put all three quantities equal to zero. With $c_h$ the first minimizing displacement in \eqref{height}, $c_0=0$, concatenating two trials shows $b_{h+j}\leq b_h+b_j$. In particular $a_T$ is nondecreasing, subadditive and $a_T\leq CT$.

For fixed $T$ put $a=a_T$. In the notation of \citet[Section with label \texttt{pc:scale}]{U} define
\begin{equation*}
 I=\{0\leq j\leq T:\PP(K_T(j)\geq-Ma)\geq p_0\}\,,\qquad W=1+\max I-\min I\,.
\end{equation*}
We choose $p_0\in(0,1/8)$ small, then $M$ large depending on $p_0$. These choices will be the same for all $T$. Take $M p_0\geq16$. The sum of up to three preferred displacements $c_h$ for lengths adding to $T$ belongs to $I$, by Markov's inequality. Comparing two such sums with a common remainder shows $|c_{h+j}-c_h-c_j|\leq W$ for $h+j\leq T$. On the cyclic group of order $T$ the function $h\mapsto c_h-hc_T/T$ is additive up to $2W$, by splitting at $T$ in case of a wrap. Averaging in the second argument gives
\begin{equation}\label{cline}
 |c_h-hc_T/T|\leq2W\quad (0\leq h\leq T)\,.
\end{equation}

For use with the row, write $Z_t(i)=H_t(i)-mi+tP(m)$. Only differences are needed. Iteration gives
\begin{equation}\label{opt}
 Z_s(i)-Z_t(y)=\agg_j\{K([s,i],[t,j])+Z_t(j)-Z_t(y)\}\,.
\end{equation}
The sign of $tP(m)$ makes every difference centered. On every interval of $k$ lattice spacings the $p$-norm of the maximum absolute difference on a row is at most $C\sqrt{k}$. Round up to a power of two and sum the norms of the largest dyadic increments at depths $j\geq0$, bounded by $C\sqrt{k}\,2^{j(1/p-1/2)}$ by \eqref{moment}. This estimate and the same sum starting at a large depth give tightness of $X_r$.

\begin{lemma}\label{window}
There are constants $c,C>0$ such that $c a\leq W\leq C a^2$. For every integer $j$ between the two extremes of $I$,
\begin{equation}\label{hull}
 \PP(K_T(j)\geq-2M a)\geq p_0/2\,.
\end{equation}
\end{lemma}
\begin{proof}
Append $\lfloor c a\rfloor$ steps of one kind or the other to a preferred displacement on the remaining interval, taking $c$ small so this fits. The expected loss of either appended trial is at most $C c a$, proving the first inequality. For the second, both extreme tests hold with probability at least $p_0^2$ by positive association \citep[Theorem 6.3]{Her}. Average \eqref{opt} with $s=i=0$, $t=T$, over the independent terminal row given the rewards in the slab. The result $Y$ has mean zero, independent of the deterministic pin $y$. It dominates $K_T(c_T)$, so $\E Y_+\leq a$. On the simultaneous event it is at least
\begin{equation*}
 -M a+\frac12\E|Z_T(\max I)-Z_T(\min I)|\,.
\end{equation*}
Now use the lower bound of \eqref{moment}.

For $i\leq i'$ and $j\leq j'$ on two rows write $K(i,j)$ for the score between them. Switching paths at their first meeting gives
\begin{equation}\label{order}
 K(i,j)+K(i',j')\geq K(i,j')+K(i',j)\,.
\end{equation}
The switch preserves total weight and is injective since the first meeting is unchanged. If $c_T\leq j\leq\max I$ then use the crossing pair from zero to $\max I$ and from $j-c_T$ to $j$. Subtract the free score from $j-c_T$ for the unused output. The negative part of the preferred trial and the positive part of this free score have sum of means at most $2a$. This proves \eqref{hull} by Markov's inequality. For $j<c_T$ use $\min I$ and the same comparison with the two starts interchanged.
\end{proof}

\subsection{A bound with a cost for diameter}
Use the coordinate $i-\rho s$ with $\rho=c_T/T$. A cell is a half-open interval of length $W$ in this coordinate. The diameter of a path is the range of the coordinate along it. For a deterministic restriction on paths the score refers to the same aggregation over that family.

\begin{lemma}\label{upper}
For the scores with rewards replaced by $\eta\wedge a$, keeping all centering terms, the following upper bound holds on every subinterval of $[0,T]$, with either end in a given cell. For some $\delta,c,C>0$, outside an event of probability $Ce^{-cz}$,
\begin{equation}\label{charge}
 K(\diam\geq J W)/a\leq z-\delta J\qquad(J\geq0)\,,
\end{equation}
simultaneously for all such intervals, endpoints and restrictions, for $z\geq1$. With the original rewards the exceptional probability is at most $C e^{-cz}+e_T z^{-3}$ with $e_T\to0$.
\end{lemma}
\begin{proof}
We first use the original rewards. The chance that $U_T(i)>(2M+b)a$ for some $i$ in one cell is at most $4/(p_0 b)$ for $b>0$. Indeed prepend a fresh $T$-slab from a single start with translates of the hull in \eqref{hull} covering the cell. For a selected $i$ this costs at most $2Ma$ with probability at least $p_0/2$. Apply \eqref{free} and $b_{2T}\leq2a$.

\step{Two tests}
Fix a large absolute integer $D$, and set $H=MDa/8$. For every fixed small $\epsilon>0$ the choices of $p_0,M$ can be made so that, in a window of length $12DW$ for the initial coordinate, the following event has probability at most $\epsilon$. Some connection on a subinterval has
\begin{equation}\label{fail}
 K>H/125\qquad\text{or}\qquad
 |\Delta|\geq DW\ \text{ and }\ K>-H\,,
\end{equation}
where $\Delta$ denotes the moving displacement. To test this, stop at the first feasible end time for each test and sign. Append a preferred displacement to time $T$ at loss at most $2a$ with conditional probability at least $1/2$. The change in moving displacement is at most $2W$ by \eqref{cline}. Test the resulting relaxed event ending at $T$ and stop backwards at its latest feasible start time. Prepending the corresponding preferred connection gives the same bounds. Both stopping arguments use disjoint paid layers. Thus it suffices to treat the full duration with a factor four in probability, a window enlarged by $2W$ on both sides, thresholds lowered by $4a$ and displacement reduced by $4W$. For the high score test use the preceding cell bound on $O(D)$ cells at cost $C/(p_0 M)$, choosing $D$ sufficiently large first.

For a large right displacement, round its start $x$ to the next grid point $x'$ on a grid of step $\lfloor DW/8\rfloor$. There are boundedly many choices. With $l=\lfloor 3D/4\rfloor$, $z_i=x'+iW$, the end $y$ is to the right of $z_l+c_T$. Applying \eqref{order} successively gives
\begin{align*}
 K(x,y)&\leq U_T(x)-K(x',x'+c_T)+K(x',y)\,,\\
 K(x',y)&\leq U_T(z_l)+\sum_{i<l,\, i\geq0}
        \big(K(z_i,z_{i+1}+c_T)-K(z_{i+1},z_{i+1}+c_T)\big)\,.
\end{align*}
All terms needed on the right are feasible when the proposed displacement is feasible. Since $c_T+W>\max I$, more than $l/4$ of the first terms in the sum exceed $-Ma$ with probability at most $4p_0$. Their positive parts and all remaining positive errors except $U_T(x)$ have total expectation at most $C D a$ for each grid point. Require their sum at most $H$, and the maximum over $x$ of $U_T(x)$ at most $H$. The two errors cost $C/M+C/(p_0 M)$ and the resulting bound excludes $K>-H-4a$. Use the grid point just to the left and $z_i=x'-iW$ for a left displacement. This proves the tests. One can require the same two tests with the terminal coordinate in a given window. The stopping argument is unchanged and \eqref{order}, \eqref{hull} and \eqref{free} hold also for the reversed arrays, as shown above.

\step{Disjoint intervals}
Lower every reward above $a$ to $a$. Both tests only decrease. On a strip of length $8DW$ in moving space let $V$ be the maximum of zero and the supremum of scores over all pairs and subintervals for paths inside the strip. Then for all integers $k\geq1$,
\begin{equation}\label{disjoint}
 \PP(V>kH/8)\leq\epsilon^k\,.
\end{equation}
Indeed, from a given start stop at the first row where some restricted score exceeds $H/125$. At that row every score from this start in the strip is bounded by $H/125+a+|m|+|P(m)|+\log 2$. Splitting the high connection at that time costs at most a further $\log(T+1)$ in the aggregation. For large $T$ the sum of these bounds is below $H/8$, so a remaining connection has score above $(k-1)H/8$. Iterating gives $k$ certificates for the high test on disjoint sets of layers.

Here we use the product bound for disjoint occurrences of increasing tests on independent coordinates \citep[Lemma with label \texttt{le:paired}]{U}. For strict high score tests, apply the binary version to monotone quantiles of independent uniforms rounded down to binary meshes. At argument zero allow the essential infimum, possibly $-\infty$, with zero exponential weight. For certifying a high score use just the coordinates in the proposed subinterval and strip. The inequalities persist under approximation almost surely by continuity at almost every quantile argument, and the individual event probabilities can only decrease at finite meshes. This gives the asserted bound including for laws with atoms. We will also use the bound for decreasing tests by reversing the coordinates.

\step{Crossing the strips}
Start in a cell of width $DW$ and cut each path whenever it first moves distance at least $DW$ from its preceding cut position, including its starting position as a cut. A piece stays in a strip of width $8DW$ fixed by its initial cell, and the next cut lies in one of at most five cells. For a completed piece let $F$ be the larger of $e^{-\theta}$ and the supremum of $\exp(\theta K/H)$ for connections in that strip of absolute moving displacement at least $DW$. Use $F'=e^{\theta V/H}$ for the remainder. For each fixed $\theta>0$, \eqref{fail} and \eqref{disjoint} give
\begin{equation*}
 \E F\leq e^{-\theta}+o_\epsilon(1)\,,\qquad \E F'\leq 2e^{\theta/8}
\end{equation*}
as $\epsilon\downarrow0$. Indeed $F>e^{-\theta}$ costs at most $\epsilon$, and the higher integer multiples of $H/8$ give a geometric series. For a specified sequence of cells the expected supremum of the products for disjoint choices of pieces is bounded by the product of these expectations. Integrate the simultaneous disjoint exceedance tests in positive thresholds. Each proposed product is the volume of a threshold rectangle contained in this event. The bound follows from the product inequality, allowing an empty certificate for a constant alternative.

For $l$ completed pieces the probability that some such sum of piece scores exceeds $H(z-l/2)$ is therefore at most
\begin{equation*}
 2 e^{\theta/8}\cdot 5^{l+1}e^{-\theta z}
       \left(e^{\theta/2}(e^{-\theta}+o_\epsilon(1))\right)^l\,.
\end{equation*}
Choose $\theta$ large and then $\epsilon$ small so the series in $l$ converges. For fixed outer ends and cut data the log sum is bounded by the sum of the separate log sums. Counting all cut times and positions costs at most $C(l+1)\log(2T)$, less than $H(l+1)/8$ at large $T$. The diameter is at most $(l+2)(DW+1)$. Summing over $l$ with the remaining linear cost proves \eqref{charge}, after changing constants. Reversing the cut order proves it for a terminal cell. The same argument allows an additional payment of $\delta a$ per unit of diameter in cells inside the aggregation, by decreasing $\delta$.

\step{Restoration}
In cells of $T$ rows by $W$ columns let $Y$ be the sum of the excesses $(\eta-a)_+$ divided by $a$. The cells are disjoint, using the frame of speed $\rho$ and half-open intervals on both axes, with paid layers $(0,T]$ for the first slab. The number of sites per cell is at most $C T W\leq C a^5$ by Lemma~\ref{window}. For every fixed $b>0$,
\begin{equation}\label{excess}
 \PP(Y>u)\leq e_T(b)u^{-5}\quad(u\geq b)\,,\qquad e_T(b)\to0\,.
\end{equation}
To see this, for each $k\geq1$ the chance of $k$ or more rewards above $a\max(1,c u/k^2)$ is at most
\begin{equation*}
 \left(\frac{d_T}{k}\min(1,C k^{10}u^{-5})\right)^k
\end{equation*}
with $d_T\to0$ by the positive tail. Use the $u^{-5}$ bound for one factor and the bound one on the minimum for the rest. Sum in $k$ and choose $c$ so that $\sum_{k\geq1}c/k^2<1$. If none of the events occurs then the ordered excesses have sum at most $u a$.

For later use, on the lattice of these cells, all walks of at most $J$ unit steps from one given cell satisfy
\begin{equation}\label{walk}
 \sum_{\text{distinct cells visited}}Y\leq bJ
 \quad\text{except with probability at most }e'_T(b)J^{-3}\,,\qquad e'_T(b)\to0\,,
\end{equation}
for integers $J\geq1$ and each fixed $b\in(0,1)$. We give the count from \citet[proof of Proposition with label \texttt{tails:global}]{U}. Ignore values below $b/8$, contributing at most $bJ/4$. Exclude values above $J$ by \eqref{excess} over $O(J^2)$ cells. Use dyadic ranges $[u,2u)$ starting at $b/8$ up to $J$. Allow $c_b(J u^{-3/2}+\sqrt{J/u})$ visits in each, enough for the total bound with $c_b$ small by geometric summation. For $k$ the next integer the number of ordered lists of $k$ distinct cells is at most $(CJ/k)^{2k}$ by listing absolute coordinate changes of total at most $J$ and their signs. We need only $k\leq J+1$. By independence and \eqref{excess}, their combined probability is at most
\begin{equation*}
 \left(C (J/k)^2 e_T(b/8) u^{-5}\right)^k\leq
 C e_T(b/8)J^2 u^{-5}2^{-k}
\end{equation*}
for large $T$, since $(J/k)^2u^{-5}\leq C_b u^{-2}$. Sum using $k\geq c_b\sqrt{J/u}$ to get \eqref{walk}.

The cells of a path in the slab are covered by a walk of length at most $C(1+\diam/W)$ from the given cell. Use \eqref{walk} for dyadic lengths from $\lceil z\rceil$ upwards, with $b$ small compared with the diameter coefficient. The restored error is bounded by $C b a(z+1+\diam/W)$ simultaneously for all paths. Absorb it in the charged bound, proving the lemma.
\end{proof}


\subsection{Repeating the bound for the pressure}
We record a version that also permits a tilt and a change in the upper cutoff.

\begin{lemma}\label{repeat}
Take slabs of $T$ steps, integer cell width $w$, height $s\geq T^\gamma$ with fixed $\gamma>0$, and bounded moving speed $v'$. Use a ceiling $a'$ on $\eta$. Suppose the sum of ceiling excesses per cell divided by $s$ satisfies \eqref{walk} with $e'_T(b)$ bounded for each $b$ and all sufficiently large $T$ depending on $b$. For each initial cell $i$ take the supremum $Y_i$ of the following over initial sites in that cell and all endpoints on the other face,
\begin{equation*}
 \agg_{\pi}\left\{K^{a'}(\pi)+s z\,\Delta/w+s d\,\diam(\pi)/w\right\}/s\,.
\end{equation*}
Here $K^{a'}(\pi)$ is the additive centered score with the ceiling, and $\Delta,\diam$ use speed $v'$. Suppose $d,\theta>0$, $z\in\R$ are fixed and $\sup_i\E e^{\theta Y_i}\leq L$. The bound on expectations must hold uniformly for all translates of the slabs and cells. Then for all sufficiently large $T$,
\begin{equation}\label{repeatbd}
 \frac T s\left(P(m+sz/w)-P(m)-v'sz/w\right)
 \leq\frac1\theta\log\left(2 L\sum_{j\in\Z}e^{-\theta d(|j|-1)_+/2}\right)
      +\frac{C\log(2+w)}s\,.
\end{equation}
\end{lemma}
\begin{proof}
Use $n$ consecutive slabs from one start. Put $J_0=\sum\diam(\pi_i)/w$ over the pieces. Cells visited are covered by a walk of length at most $C(n+J_0)$, by traversing each interval of spatial cells and returning to the exit before changing layers. A bounded shift from one slab to the next can be allowed here if cells are placed by rounding. Use \eqref{walk} at dyadic lengths beginning at $n$. With probability tending to one as $n\to\infty$, the restoration costs at most $s(\eps n+dJ_0/2)$ for each $\eps>0$ and all sufficiently large $T$ depending on $\eps,d$. For given cut cells $(i_0,\ldots,i_n)$ the remaining upper bound in units $s$ is
\begin{equation*}
 \eps n+\sum_{r=0}^{n-1}(Y_{r,i_r}-d(|i_{r+1}-i_r|-1)_+/2)
\end{equation*}
before counting sites, with $Y_{r,i}$ the variables in slab $r$. Exponentiate at $\theta$ and sum over cell lists. Independence gives the product in \eqref{repeatbd} without the factor two, to the power $n$, times $e^{\theta\eps n}$. The sum includes the final cell. For the polymer first group the sum of the original exponentials by cell lists. In each group the choices of cut sites give a factor at most $(1+w)^n$. Raising to the power $\theta/s\leq1$ and summing the separate bounds gives the same product estimate times $(1+w)^{n\theta/s}$. Markov's inequality and the free lower bound following \eqref{count} prove \eqref{repeatbd} with $\eps=(\log 2)/(2\theta)$, using the other half of the slack to make the error decay in $n$.
\end{proof}

Apply this lemma with $s=a$, $w=W$, $a'=a$, $v'=\rho$, $|z|\leq\delta/4$ and $d=\delta/4$ from Lemma~\ref{upper}, taking $\theta$ small and $L$ a fixed constant. Since $q\geq0$, using both signs gives
\begin{equation}\label{pbd}
 |Tv-c_T|\leq C W\,,\qquad T\big(q(\delta a/(4W))+q(-\delta a/(4W))\big)\leq C a\,.
\end{equation}
All preceding diameter estimates therefore hold with $v$ in place of $\rho$, by changing constants. In particular $|c_h-vh|\leq CW$ for $h\leq T$. Under \eqref{sym}, decrease $\delta$ using $W\geq ca$ if needed. Then
\begin{equation}\label{pressurewidth}
 W\geq c\sqrt{T a}\,.
\end{equation}

