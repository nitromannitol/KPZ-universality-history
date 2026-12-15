
\section{Continuity from short connections}\label{sec:cont}
For now use time, moving space and height units $T,a_T^2,a_T$. Write $L$ for the resulting field formed from $\bar K$. All estimates on a compact interval of layers and moving stations are first for lattice points in a fixed bounded box $\mathcal B$ in these coordinates. Use $x,y$ for scaled stations. Two estimates for individual sites follow from \eqref{tails} and \eqref{implied}. For the second estimate only, restrict the maximum to any bounded number of deterministic layers, allowed to vary with $T$. Then
\begin{equation}\label{sites}
 \frac1{a_T}\max_{z\in\mathcal B}P_+(z)\pto0\,,\qquad
 \frac1{a_T}\max_{z\text{ on the selected layers in }\mathcal B}N_2(z)\pto0\,.
\end{equation}
There are $O(Ta_T^2)$ sites for the first test and $O(a_T^2)$ for the second. Use \eqref{ordstat} and $\sigma>1$. The same estimates apply with every fixed enlargement of $\mathcal B$ and every fixed neighborhood radius, including one that tests both a candidate site and its neighbor at a join.

An upper bound on $\bar K$ follows from the arrival estimate of Lemma~\ref{upper} by cutting three steps at the start and four at the end. This retains exactly the paid layers. Counting the possible removed pieces, and changing centering and moving diameter cost bounded amounts in raw units. This also works for restricted paths. For shorter durations with no paid sites use the bounded deterministic upper bound.

\subsection{Bounds at a prescribed list of scales}
For $j\geq1$ let
\begin{equation*}
 t_j=2^{-j}\,,\qquad n_j=\left\lceil t_j^{-1/2} j^{-3/2}\right\rceil\,,\qquad
 l_j=\left\lfloor t_j T/n_j\right\rfloor\,.
\end{equation*}
For each fixed $j$, by \eqref{rel} for large $T$ we have, with constants independent of $j$,
\begin{equation}\label{gridunits}
 n_j a_{l_j}/a_T\asymp 1/j\,,\qquad
 n_j a_{l_j}^2/a_T^2\asymp \sqrt{t_j/j}\,.
\end{equation}
We use a finite range of these scales, allowing $T$ to be as large as needed for that range.

\begin{lemma}\label{energy}
There are $c,C>0$, and for each $D\geq1$ a $C_D<\infty$, with the following property on $\mathcal B$. For $j_0\leq j\leq J$ and all intervals of duration in $[t_j/4,2t_j]$, we have
\begin{align}
 L&\leq C/j-c |y-x|/\sqrt{j t_j}\,,\label{energup}\\
 L&\geq-C_D/j \qquad\text{if }|y-x|\leq D\sqrt{t_j/j}\,.\label{energlo}
\end{align}
The upper limit in $T$ of the failure probability tends to zero as $j_0\to\infty$, uniformly in the choice of the fixed finite $J\geq j_0$.
\end{lemma}
\begin{proof}
Write $n=n_j$, $l=l_j$. First take $j$ fixed and large so $n\geq100$. All the constants below are uniform in $j$ after taking the upper limit in $T$. The number of $l$-blocks and cells of width $\lceil a_l^2\rceil$ covering $\mathcal B$ is at most $C_{\mathcal B} e^{C j}$ by \eqref{gridunits}.

\step{Upper bound}
By Lemma~\ref{upper} at a fixed multiple of $T$, one may restrict all the upper estimates to paths in a fixed enlargement with failure probability arbitrarily small for a sufficiently large enlargement. More precisely, for each finite range of $j$ the right side of \eqref{energup} has a finite lower bound on the box, so take the diameter cost at the large scale to dominate that bound with a margin of at least one scaled unit. The enlargement may depend on the range. For fixed $j$ use Lemma~\ref{largepen} with basic duration $l$, $N=4n$, $D_1=1$ and window width $2 a_l^2$. In this enlargement no positive ceiling used for the finite range changes a reward except with probability $o(1)$ by \eqref{sites} and \eqref{rel}. Only observations on the original box are needed for the union over initial cells. Use intervals of length $4nl$ starting at multiples of $nl$ to cover the tested intervals, increasing the multiple four to five for rounding. For initial cells and intervals as above, \eqref{highcost} gives
\begin{equation*}
 K^\circ\leq C n a_l-c|\Delta|/a_l
\end{equation*}
for the restricted scores except with probability at most $C_{\mathcal B} e^{Cj-c' n}$ after taking $C$ large. Here $|\Delta|=a_T^2|y-x|$, and the unpaid steps are handled as above. Equation \eqref{gridunits} gives \eqref{energup} with slack for the negligible mass outside the enlargement. The error from preliminary confinement can be taken arbitrarily small in the upper limit at each finite range.

\step{Lower bound}
Partition a tested interval at multiples of $l$ into complete blocks of size $l$ with two outer pieces of lengths in $[l,2l]$. The number of pieces is at most $4n$. Use the rounded straight chord and allow either neighboring station at interior cuts. The displacement of each piece is at most $C_D a_l^2$, by \eqref{gridunits} and the lower duration threshold. Cover the cuts in cells of width $\lceil a_l^2\rceil$, allowing a one-station enlargement. The cell index at each step differs from the preceding one by at most a constant depending on $D$. The number of lists is thus at most $C_{\mathcal B} e^{C_D(j+n)}$.

For each piece pay starting four layers from an original end and one layer from any internal cut, so both incident scores omit a shared cut reward. Apply \eqref{below} to bound these scores from below by minima of $\bar K$ scores. Only endpoints on the internal grid cuts can change. These deterministic layers are finite in number at each fixed $j$, so \eqref{sites} bounds all the additional losses by $o_{\PP}(a_T)$, uniformly in the lists.

For one list take the largest negative part of the compared $\bar K$ scores in units $a_l$ on each prescribed piece, using the enlarged cells and allowing all inward changes in the lemma. At the outer pieces use the supremum over the possible outer times with the grid cut fixed. The time windows for different pieces have disjoint interiors. Proposition~\ref{mesh} gives upper limiting tails $C_D e^{-c_D z}$ and the variables are independent since each compared score omits both endpoint layers and the inward changes never leave the original intervals. For a fixed $j$ the number of variables is bounded. Along every sequence of choices of a list, each joint subsequential limit thus has independent coordinates with exponential moments at a common small parameter bounded by $C_D$. In particular the upper limiting probability that their sum exceeds $A n$ is at most $C_D^{4n} e^{-c'_D A n}$ by applying the closed-set upper bound to the limit. This reasoning avoids any exponential moment requirement on the original scores. Sum over the lists and take $A$ large to obtain a bound $C_{\mathcal B} e^{C_D j-c_D n}$. At every join use the better of the two neighboring rewards in \eqref{sites}. There are at most $4n$ joins with $j$ fixed, so this costs $o_{\PP}(a_T)$ in total. This proves \eqref{energlo}. Summing both failure bounds for $j\geq j_0$ proves the lemma.
\end{proof}


\subsection{A scale at which to change the start}
\begin{proposition}\label{tight}
The laws of the fields $L$ are tight in $C(\D)$.
\end{proposition}
\begin{proof}
Restrict the ends to a compact box, separated in time by at least $d>0$, allowing a fixed margin in space and a reduction to $d/2$ in estimates. With arbitrarily high probability, uniformly at large $T$, all the corresponding values lie in $[-A,A]$ for a fixed $A$ by Lemma~\ref{upper} and Proposition~\ref{mesh}. Moreover one may keep only paths staying in a fixed enlarged box $\mathcal B$, losing at most $\log 2$ in raw units for the polymer and nothing for maxima, simultaneously for all these pairs. This follows by comparing the lower bound with the charged upper estimate outside by more than one scaled unit. Increase $A$ to bound from above all $\bar K$ scores on subintervals with endpoints in $\mathcal B$, by Lemma~\ref{upper}. These bounds remain fixed in choosing short scales.

Take $j_0$ large with $t_{j_0}<d/8$ and fix $J\geq j_0$. For one pair, cut at the time $t_j$ after its start, rounded first to the nearest multiple of $t_j/16$ in scaled time and then to the nearest lattice layer, for $j_0\leq j\leq J$. This choice uses only a bounded number of deterministic layers when $j_0,J$ are fixed. Choose a list of cut stations in $\mathcal B$ with largest aggregate for paths staying there. There are at most $(C_{\mathcal B}T)^J$ lists, so the sum of its piece scores and all junction rewards equals the full score up to a loss $o(a_T)$ uniform for the fixed range. Use restricted scores with index one at internal cuts and four at the two actual ends. The upper comparison \eqref{above} costs $o_{\PP}(a_T)$ on the entire list by the first bound of \eqref{sites}, with no change to the points since the indices are at most four. Write $x_j$ for the scaled moving stations on the list and $x_{J+1}=x$ for the original start. The durations between consecutive cuts, including the initial piece, lie in $[t_j/4,2t_j]$ for all large $T$. Upper bound the piece from $x_{j_0}$ to the end by $A$ in scaled units. On the event in \eqref{energup}, using \eqref{sites} and the full lower bound,
\begin{equation}\label{energycost}
 c\sum_{j=j_0}^J \frac{|x_j-x_{j+1}|}{\sqrt{j t_j}}
 \leq 2A+1+C\sum_{j=j_0}^J\frac1j\,.
\end{equation}
Replacing $x_{j+1}$ by $x$ in the left side of \eqref{energycost} multiplies the bound by at most a numerical constant. Indeed the triangle inequality gives the coefficient of $|x_i-x_{i+1}|$ at most
\begin{equation*}
 \sum_{j=j_0}^i\frac1{\sqrt{j t_j}}
 \leq \frac1{\sqrt{i t_i}}\sum_{k\geq0}2^{-k/2}\sqrt{1+k}\,.
\end{equation*}
Choose $J$ so $\sum_{j=j_0}^J 1/j\geq 2A+1$. For a constant $D$ independent of $j_0,J$ at least one cut then has
\begin{equation}\label{cheapcut}
 |x_j-x|\leq D\sqrt{t_j/j}\,.
\end{equation}
In applying Lemma~\ref{energy}, choose this $D$ from the upper estimate first and impose the lower estimate with $D+2$ at the same scales.

Move the start by at most $t_J/8$ in time and $\sqrt{t_J/J}$ in space, in moving units. Use the cut supplied by \eqref{cheapcut}. The score of the whole prefix on the list, including its inner junctions and using indices four at the start and one at this cut, is at most $C/j+o_{\PP}(1)$ after scaling by \eqref{above} and \eqref{energup}. The new start connects with these same indices to the same cut site for at least $-C_{D+2}/j-o_{\PP}(1)$ by \eqref{below} and \eqref{energlo}. Indeed the bounded changes of this cut keep the new arguments in the indicated space and time ranges at each fixed $J$ for large $T$, and the second bound in \eqref{sites} applies on all the cut layers. For changes at the terminal end use rounded times on the same grids. Keep the cut reward and the whole remaining part. Concatenation bounds the decrease in score by $C'/j_0+o_{\PP}(1)$ uniformly. Interchanging the two starts bounds the absolute difference, and the same proof at the other end treats a change of terminal point. The intervals used in all these comparisons have the required duration margins.

The preliminary exceptional probability can be chosen arbitrarily small. After fixing its box and scores, send $j_0$ to infinity using Lemma~\ref{energy} and choosing the finite $J$ as above at each step. This proves the required modulus in probability. Interpolation uses convex combinations at points of vanishing mesh, with all corners feasible on the compact by \eqref{scale} and $0<v<1$. The bounds and modulus thus give tightness.
\end{proof}
