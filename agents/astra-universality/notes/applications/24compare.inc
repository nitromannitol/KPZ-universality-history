
\section{One signed coefficient on an observation window}\label{sec:uwindow}

Return to the strip of Section~\ref{sec:utrans}. Fix even $N$, $n=\lceil\sqrt{2N}\rceil$, a cap $B$ admissible at $N$ and a launch depth $\mathcal T=\lceil N^{b_1}\rceil$. Use $|d|\leq\mu_B(1,0)-\rho_*$ at fixed $\rho_*>0$. Put
\begin{equation*}
 P(Q)=\big((Q_i-Q_0-ei)/\sqrt N\big)_{|i|\leq N}\,,\qquad
 \|g\|_{\rm BL}=\|g\|_\infty+\Lip_\infty(g)\,.
\end{equation*}
Use the measures in \eqref{uareas} at this depth and let $q_N=A_{-N,N}(1)$. For $-N\leq a<b\leq N$ put
\begin{equation*}
 B_{ab}(g)=\sum_{j=a}^{b-1} A_{jb}(g\circ P)
            +\sum_{j=a+1}^{b-1} A_{aj}(g\circ P)\,.
\end{equation*}

\begin{theorem}\label{ucoeff}
For each sufficiently large fixed $b_1$ there exist $c,C>0$ such that for all sufficiently large $N$, uniformly over the indicated labels and caps, for $-N\leq F<G\leq N$ with $G-F\geq n$, and every bounded Lipschitz $g$,
\begin{align}
 \big|A_{FG}(g\circ P)-q_N\E g(P(H))\big|
 &\leq C N^{-c}\|g\|_{\rm BL}\,,\label{usigned}\\
 \big|B_{ab}(g)-2(b-a)q_N\E g(P(H))\big|
 &\leq C N^{1-c}\|g\|_{\rm BL}
          \qquad(-N\leq a<b\leq N)\,.\label{usignedsum}
\end{align}
\end{theorem}

We prove this version of Proposition F4.1 of \citet{U} with Section F13.4 of that paper and M16--M18. We simplify the choice of the larger height in M17 by \eqref{upower}. This permits a constant radius on each list. We bound the ordinary density from above using only a short interval test in a single strip.

\subsection{The two lists of reports}

Choose a sign and use nonnegative weights $(\pm W_p)_+$ for that sign. For an ordinary experiment report the cell of the last common vertex, using a flag if the vertex does not exist or lies outside the chosen cells. For a weighted experiment in those cells report the cell of its mark. These are the reports in Section~\ref{sec:ucompare}, including the data outside the mask, with no terminal price test in their definition. The flag is a single outcome. The ordinary measure is a probability. The weighted measure at first omits all the excluded marks.

\step{Centers included}
Use all coarsest cells touching
\begin{equation*}
 |x|\leq C_0\mathcal T\,,\qquad
 2c_* n\leq s\leq\mathcal T^{1/2}\,,
\end{equation*}
in station and depth. The largest cell size will be $o(n)$ in both variables. For $c_*$ small and $C_0,b_1$ large the flag probability and omitted absolute marked mass are $O(n^{-10})$. Indeed use Corollary~\ref{umarkmass} with fixed $\theta=1/2$ and $\mathcal T$ as size for the large-depth exclusion. Its exponents are fixed before increasing $b_1$, since admissibility at $N$ implies admissibility at $\mathcal T$ with the same upper bound on the cap. Thus $n^2\leq\mathcal T^c$ and $\mathcal T^{-c}\leq n^{-12}$ there for large enough $b_1$. The bound at shallow depths after that corollary also excludes leaf terms. Use the localization and remote moment bound of Proposition~\ref{uidentity} for the station restriction. For the list of cells and their options all sites are in a deterministic polynomial box and the possible depths are in $[c_*n,n^{K_1}]$ with $K_1=2b_1-4$ and $\mathcal T\geq4n^{K_1}$ for large $n$. Thus Lemma~\ref{ufork} applies.

\step{Heights and alignment}
Choose $0<a<a'<\min(3a/2,\gamma_1/2)$ in the range of Lemma~\ref{ufork}. Use dyadic heights $T_i=2^{r_i}$ in $[n^a,n^{a'}]$ with exponents decreasing in equal fixed integer steps, starting at the largest allowed exponent and ending at the last allowed step. Call these the principal levels, $0\leq i\leq J$. Then $J\geq c_J\log n$ for a fixed $c_J>0$. Take the step large enough that the heights and widths $W_i=w_{T_i}$ both drop by factors of at least eight. By \eqref{upower} consecutive width ratios are also bounded above by a fixed constant $C_{\rm step}$. Write $A_i=A_{T_i}$. Once the principal constants are fixed, take a sufficiently small $\zeta\in(0,a/4)$ and repeat on $[n^{\zeta/2},n^\zeta]$ for the fine levels. The width and height ratios tend to zero at the transition to the fine list. The cap estimates with a single enlarged logarithmic exponent apply throughout, as at the start of Section~\ref{sec:utrans}.

Use exactly the partitions of M16.1. For clarity, let $h_i=T_i/8$, take $\epsilon_x$ an inverse power of two at most $1/64$ and $d_i=\epsilon_x2^{\lfloor\log_2 W_i\rfloor}$. Round $\rho$ to a nearest multiple $v_n$ of $2/h_J$ for both lists. Partition absolute time $t$ and $x-v_nt$ into half-open intervals at multiples of $h_i$ and $d_i$, respectively. Use the midpoint of the resulting cell with the station rounded, and then the true velocity in $X$. We have
\begin{equation*}
 |v_n-\rho|T_i/W_i\leq C n^{a'/2-a}=o(1)\,,
\end{equation*}
by \eqref{upower}, also on the fine list. Thus the cells have both required inclusions about \eqref{uin}. The spacings divide the preceding ones and principal midpoints are integral, so translation aligning two principal cells at a given level aligns all their principal descendants. Use masks with fixed $D$ on each list. They nest by the factor eight and the vanishing ratios across lists. After a fixed lag $l$ within either list the descendant masks are in $H^-$ with room for all fixed lattice margins, by taking $l$ large after fixing $D$. The fine levels have at most $C n^{2\zeta}$ centers per cell and $A_i\leq C n^\zeta$. The tie and auxiliary coordinates have the same nesting, keeping absent edge data as well.


\step{Repeated tests on ordinary arrays}
Lemma M16.2 holds here with arbitrary polynomial accuracy. We give the verification. In the coordinates of a cell use a fixed time interval in $[-8T_i,8T_i]$, with the following tests.
\begin{enumerate}
\item All ordinary walks satisfy \eqref{uordinary} with either endpoint and each prescribed positive position coefficient, taking the diameter coefficient fixed and small.
\item All pairs of endpoints in a fixed moving window at time separation at least a fixed positive fraction of $T_i$ admit open trials of score in parent units at least $-C$.
\end{enumerate}
Use also fixed translates of the window or moving origin, fixed changes of height and subintervals with just their open edges. For each test at each cell prescribe a deterministic subset of the addresses there to resample. Then constants $C$ can be chosen so that the tests hold on the original array and with conditional failure at most a given fixed $\delta_0>0$ after this resampling, on all but a prescribed fraction of the list at each candidate site, outside probability $O(n^{-M})$ for given $M$. Each deterministic subset can be different. Additional tests on bands separated in time from all sites in the cell by between $c_1T_i$ and $C_1T_i$ may be included if their single failure probabilities can be made sufficiently small. The constants for the first list do not need the second.


First check the short connections (M16.3). In units $T=T_i,W=W_i,A=A_i$, for every large $j$ with $2^j\leq T$, every site in the bounded window at either end of an interval of length $1\leq l\leq2^{-j}T$ admits an open crossing from that end of diameter at most $2^{-\theta_1 j}$ and $E\geq-2^{-\theta_1 j}$ for some $\theta_1>0$. The simultaneous failure probability is $O_b(2^{-bj})$ for every $b$. To see this take an ordinary open optimizer from the lower site to a prescribed site at distance $T$ on the characteristic and stop at the first hit of height $l$. Reverse by a half turn for the other end. In \eqref{uallends}, \eqref{upiece} on a fixed enlargement take multipliers at most $2^{\eta j}$ with small fixed $\eta>0$. The whole open value differs from the plane value by $O(B\log^2 n)$ with rapid error by the repair in Proposition~\ref{urow}. Up to first exit from the transverse unit window around the start, each prefix through a site visited before stopping has score bounded below by $-C2^{\eta j}$ by subtracting the remaining plane score. But \eqref{upiece} bounds it above by
\begin{equation*}
 C2^{(\eta-\theta)j}-c2^{\theta j}\diam\pi\,,
\end{equation*}
since the height range is at most $l$. This excludes exit and gives diameter $O(2^{-(\theta-\eta)j})$ up to the stop. Subtracting the remaining plane score once more, now with the modulus in \eqref{uallends}, bounds the loss by
\begin{equation*}
 C 2^{\eta j}(2^{-j}+2^{-(\theta-\eta)j})^\theta+O(B\log^2 n/A)\,.
\end{equation*}
Take $\eta<\theta(\theta-\eta)$ and decrease $\theta_1$ to absorb the last term by \eqref{upower}. The prefix is open. The existence test depends only on the open edges of that short interval.

For the other auxiliary test (M16.4), use \eqref{uback} on every station, increasing the length threshold by $C\log(2+|X|)$ for the tested endpoint to sum over the full strip. This gives with rapid error for nonpositive time gains
\begin{equation*}
 E\leq C A^{-1}(\log^2 n+\log(2+|X_{\rm end}|))
                      -c(W/A)\diam\pi\,.
\end{equation*}
Indeed for every displacement $(x,t)$ one has $\mu_B(x,t)+dx\geq c(|x|+|t|)$ by the label margin. Use \eqref{lowuniform} at this fixed tolerance for each tested displacement from the endpoint above the threshold, and \eqref{longcheap} for the length of simple paths. Combining with a small fraction of the latter bound gives an upper bound for the negative cost minus spatial tilt by a constant times the threshold minus $c$ times length. Split walks at the two transverse extrema and erase loops separately as in \eqref{ulocalbound}. Extra endpoint logarithms cost a constant plus $C\log(1+\diam\pi)$ in raw score, absorbed by the diameter term. Finally add $-b(d)\Delta t\leq0$ for the whole walk.

Now use the independent groups in M16.2. For a fixed candidate take the open pieces on the two intervals at time distance from $2^m$ to $2^{m+1}$ from it, including the central interval in group zero. Intersect with the tested bands. Omission of cut horizontals gives independence over $m$ even for the union of all levels. Set $j=r_i-m$, bounded below by a fixed constant. For $j>J_0+2$ use \eqref{upiece} on each open piece with multiplier below $2^{\theta j/2}$. This gives an upper test with fixed negative diameter term and positive coefficient $C2^{-\theta j/2}$ on the endpoint logarithm. For smaller $j$ use a large constant coefficient. Use the short trial above on each piece for all subintervals of length at most $2^{-\max(J_0,j-2)} T_i$, and on the finitely many $j\leq J_0+2$ use \eqref{uallends} for pairs on the longer intervals in a window enlarged by one. These tests on large $j$ fail with probability $O_b(2^{-bj})$ for each fixed $b$. For the other $j$ the short test has failure $O_b(2^{-bJ_0})$ and all remaining failures can be made arbitrarily small.

These are precisely the tests in the reassembly of M16.2. For the upper bound split at successive first visits to cuts and retain the open portions. Each discarded return uses the nonpositive bound, at most $O(\log n)$ times. All logarithm coefficients are summable in $j$ and every endpoint has modulus at most that at the prescribed end plus the sum of diameters. Absorb the logarithm of one plus this sum by half the diameter charges and a constant, and use $\log^3 n/A=o(1)$. For a lower trial reserve a piece of length at least $2^{-J_0} T_i$ for joining two trials constructed towards it from opposite ends. Such a piece exists for large $J_0$, since the pieces with $j>J_0+2$ have total length $O(2^{-J_0}T_i)$ and there are $O(1+J_0)$ others. On long pieces keep the moving position up to rounding, on short pieces take the test just proved. The total changes in position off the reserved piece are at most
\begin{equation*}
 C(1+J_0)(W_i^{-1}+2^{-\theta_1J_0})
  +C\sum_{j>J_0+2} 2^{-\theta_1(j-2)}<1/2\,,
\end{equation*}
for large $J_0$ and then large $n$. The total lower loss is bounded by the same summability with a fixed allowance per long piece.

Require for each group test conditional failure after the given replacement at most $c\delta_0/(1+|j|)^2$, choosing $c$ small. Markov's inequality costs a factor at most $C_{\delta_0}(1+|j|)^2$ in the failure bound. This conditional test uses only the same group. For each group let $Y_m$ be zero on success, otherwise one plus the greatest failed $|j|$. At most $2Y_m$ levels fail there. For each fixed $a_1>0$ we can make $\sup_m\E\exp(a_1Y_m)$ arbitrarily close to one, first using $b\log2>2a_1+2$, then taking $J_0$ large and increasing the constants on its finite initial list. There are only two possible levels per $|j|$ at fixed $m$. Exponential Markov over the $O(\log n)$ independent groups proves the frequency assertion with every fixed power after the polynomial union, since each list has at least $c\log n$ indices. For additional tests on separated bands use fixed residue classes of exponents so that within each class the bands are disjoint. A fraction of failures in a class then has arbitrarily large polynomial cost by a union over at most $2^{O(\log n)}$ sets of indices. Rapid errors use Markov's inequality separately for all specified replacements. All these estimates hold also in marked mass by taking the failure power larger than the polynomial count and the weight growth in \eqref{uareas}.

