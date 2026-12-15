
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
 2c_* n\leq s\leq\mathcal T^{1/2}
\end{equation*}
in station and depth. The largest cell size will be $o(n)$ in both variables. For $c_*$ small and $C_0,b_1$ large the flag probability and omitted absolute marked mass are $O(n^{-10})$. Indeed use Corollary~\ref{umarkmass} with fixed $\theta=1/2$ and $\mathcal T$ as size for the large-depth exclusion. Its exponents are fixed before increasing $b_1$, since admissibility at $N$ implies admissibility at $\mathcal T$ with the same upper bound on the cap. Thus $n^2\leq\mathcal T^c$ and $\mathcal T^{-c}\leq n^{-12}$ there for large enough $b_1$. The bound at shallow depths after that corollary also excludes leaf terms. Use the localization and remote moment bound of Proposition~\ref{uidentity} for the station restriction. For the list of cells and their options all sites are in a deterministic polynomial box and the possible depths are in $[c_*n,n^{K_1}]$ with $K_1=2b_1-4$ and $\mathcal T\geq4n^{K_1}$ for large $n$. Thus Lemma~\ref{ufork} applies.

\step{Heights and alignment}
Choose $0<a<a'<\min(3a/2,\gamma_1/2)$ in the range of Lemma~\ref{ufork}. Use dyadic heights $T_i=2^{r_i}$ in $[n^a,n^{a'}]$ with exponents decreasing in equal fixed integer steps, starting at the largest allowed exponent and ending at the last allowed step. Call these the principal levels, $0\leq i\leq J$. Then $J\geq c_J\log n$ for a fixed $c_J>0$. Take the step large enough that the heights and widths $W_i=w_{T_i}$ both drop by factors of at least eight. By \eqref{upower} consecutive width ratios are also bounded above by a fixed constant $C_{\rm step}$. Write $A_i=A_{T_i}$. Once the principal constants are fixed, take a sufficiently small $\zeta\in(0,a/4)$ and repeat on $[n^{\zeta/2},n^\zeta]$ for the fine levels. The width and height ratios tend to zero at the transition to the fine list. The cap estimates with a single enlarged logarithmic exponent apply throughout, as at the start of Section~\ref{sec:utrans}.

Use exactly the partitions of M16.1. For clarity, let $h_i=T_i/8$, take $\epsilon_x$ an inverse power of two at most $1/64$ and $d_i=\epsilon_x2^{\lfloor\log_2 W_i\rfloor}$. Round $\rho$ to a nearest multiple $v_n$ of $2/h_J$ for both lists. Partition absolute time $t$ and $x-v_nt$ into half-open intervals at multiples of $h_i$ and $d_i$, respectively. Use the midpoint of the resulting cell with the station rounded, and then the true velocity in $X$. We have
\begin{equation*}
 |v_n-\rho|T_i/W_i\leq C n^{a'/2-a}=o(1)
\end{equation*}
by \eqref{upower}, also on the fine list. Thus the cells have both required inclusions about \eqref{uin}. The spacings divide the preceding ones and principal midpoints are integral, so translation aligning two principal cells at a given level aligns all their principal descendants. Use masks with fixed $D$ on each list. They nest by the factor eight and the vanishing ratios across lists. After a fixed lag $l$ within either list the descendant masks are in $H^-$ with room for all fixed lattice margins, by taking $l$ large after fixing $D$. The fine levels have at most $C n^{2\zeta}$ centers per cell and $A_i\leq C n^\zeta$. The tie and auxiliary coordinates have the same nesting, keeping absent edge data as well.


\step{Repeated tests on ordinary arrays}
Lemma M16.2 holds here with arbitrary polynomial accuracy. We give the verification. In the coordinates of a cell use a fixed time interval in $[-8T_i,8T_i]$, with the following tests.
\begin{enumerate}
\item All ordinary walks satisfy \eqref{uordinary} with either endpoint and any prescribed positive position coefficient, taking the diameter coefficient fixed and small.
\item All pairs of endpoints in a fixed moving window at time separation at least a fixed positive fraction of $T_i$ admit open trials of score in parent units at least $-C$.
\end{enumerate}
Use also fixed translates of the window or moving origin, fixed changes of height and subintervals with just their open edges. For each test at each cell prescribe a deterministic subset of the addresses there to resample. Then constants $C$ can be chosen so that the tests hold on the original array and with conditional failure at most a given fixed $\delta_0>0$ after this resampling, on all but a prescribed fraction of the list at each candidate site, outside probability $O(n^{-M})$ for given $M$. Each deterministic subset can be different. Additional tests on bands separated in time from all sites in the cell by between $c_1T_i$ and $C_1T_i$ may be included if their single failure probabilities can be made sufficiently small. The constants for the first list do not need the second.

