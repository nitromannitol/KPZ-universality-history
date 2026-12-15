
\subsection{The seam and a list of heights}

For a fixed number of positive powers of $n$, the bounds below are simultaneous with rapid error on deterministic polynomial lists of experiments in polynomial boxes, before taking marked weights. Use the same ordinary addresses in all graphs. Orient paths from their launch to the observation. For ordinary or displaced winners we allow first hits at a cap on the path with a prescribed present final edge, and observations in the interior if the height from launch is at least a fixed positive power of $n$ and the total strip height is at most a fixed multiple of it. A winner denotes the selected minimum with its primary prices.

\begin{lemma}\label{useam}
For each fixed $\nu>0$, Proposition M11.1 holds on these lists. In particular every portion of a winner between levels at distance $h$ has length at most $Ch+n^\nu$, and portions of nonpositive height gain have length at most $n^\nu$. A displaced winner converts to an ordinary walk of price differing by at most $n^\nu$, retaining all parts at height distance greater than two from the seam. The two optimum prices therefore differ by at most $n^\nu$, including the entire leaf interval for this assertion. At a first backward hit of depth $r\geq n^\nu$ below its observation, up to the launch depth, the upward chord velocity $v$ satisfies
\begin{equation}\label{useamangle}
 |f'(v)-d|\leq C r^{-\gamma_0}\,,
\end{equation}
with some $\gamma_0>0$ independent of $\nu$.
\end{lemma}

\begin{proof}
\step{Coordinate trials}
For the local estimates in M11.1 we need trials costing $C(r+\Lambda)$ between physical vertices at distance $r$, with $\Lambda$ a fixed power of $\log(2+n)$. The raw coordinate sum need not have this bound. Set $D$ equal to a sufficiently large power of $\log(2+n)$, with $D^{1/4}\gg\log n$ and $B D^{-1/8}\leq1$. Inside either ordinary half of the strip of thickness at least $4D$, each coordinate displacement of length at most $D$ can be made at cost $C D$, simultaneously with rapid error. Use the first trial in Proposition~\ref{uscale} with this $D$. One may complete a bounded number of exceptional edges independently and restore them at cost $O(B)$ on a simple trial. Divide longer segments into pieces of length at most $D$. A vertical segment traverses at most one seam, where a present link and bounded horizontal corrections suffice. A portion in a half thinner than $4D$ costs at most $O(BD)$ vertically. For a horizontal segment in that half move first to the other half and back at cost $O(BD)$, since the full height exceeds $8D$ eventually. This gives the required bound with $\Lambda\geq C B D$.

\step{Comparison with the norm}
Use the length bound for simple paths in the proof of \eqref{upricecone}. The number of steps of a minimizer between visits to a box of radius $R$ is $O(R+\Lambda)$ by these trials, with forced ends removed. In (M11.3) use \eqref{adequate} on each ordinary chart outside the center. There are boundedly many complete pieces starting at each dyadic distance $R\geq\Lambda^2$ from the center, by the visit bound. Summing the errors gives for every physical subpath of length $q$ and displacement $w$ the lower bound
\begin{equation*}
 \mu_B(w)-C\sqrt{q+1}\log^C(2+n)\,.
\end{equation*}
The inner ball costs $O(\Lambda^2)$ in this comparison. For (M11.4) use an ordinary open path at bounded speed obtained from the plane by repair in Proposition~\ref{urow}. Use the return bound \eqref{uvisit} on the actual ordinary open optimizer, so changing the seam and restoring exceptional costs costs $O(B n^\alpha)$ at each fixed $\alpha>0$. This gives the stated upper bound there, also with prescribed end steps by adjoining them to the trial. At vertical separations at most $2n^\alpha$ use coordinate trials.

Now apply the rest of the proof of Proposition M11.1. The whole speed is bounded by the coordinate trial bound and \eqref{upricecone}, using a launch within bounded distance horizontally from the observation for the trial. The chain of lengths $q,\lceil q^{3/2}\rceil,\ldots$ for $q\geq n^\lambda$, $0<\lambda<\nu$, costs $O(q^{-1/4}\log^C n+n^{2\alpha}/q)$ in normalized support deficit per comparison for $4\alpha<\lambda$. Thus strict convexity and compactness imply the required positive vertical gain. The conversion at the seam then costs at most $C B(1+n^\lambda)$ in each direction, including a bounded launch shift at a launch seam. The proof of (M11.2) uses the same two comparisons and \eqref{gdef} at successive first hits. One can take $\gamma_0=\gamma/3$ in \eqref{useamangle}. The estimate (M11.5) for chords of length comparable to the depth at a fork holds as well, by comparison with the chord to the first hit at twice the depth.
\end{proof}

The \textbf{fork} is the last common vertex of two selected paths from a common launch. From it take the two arms to the observations and the common stem back to the launch. Use an ordinary system or one option with cut at the candidate fork.

\begin{lemma}\label{ufork}
In the setting of Theorem M12.1, let the fork depth $s$ lie between $c_* n$ and $n^{K_1}$, $K_1>3$, and let the launch depth be at least $4n^{K_1}$ and polynomial in $n$. Let $T_i=2^{r_i}$ be distinct deterministic dyadic heights with
\begin{equation*}
 n^a\leq T_i\leq n^{\gamma_1/2}\,,\qquad
 0<a<\gamma_1/2\,,\qquad
 0<\gamma_1<\min(1/4,\gamma_0/4)\,,
\end{equation*}
numbering at least $c_J\log n$. For fixed $\epsilon>0$ and $M<\infty$, with failure probability at most $C_M n^{-M}$, for all but an $\epsilon$ fraction of this list the three paths within $5T_i$ levels of the fork lie at horizontal distance at most $C w_{T_i}$ from the line of velocity $\rho$ through the fork. Here $C$ may depend also on $M$ and the fixed powers of the lists.
\end{lemma}

\begin{proof}
We give the simplification of the proof of M12.1 for the ratios \eqref{upower}. Fix the candidate site before testing. Put $H_m=2^m$, $W_m=w_{H_m}$, $m_b=\lceil2\nu\log_2 n\rceil$, $m_c=\lfloor\gamma_1\log_2 n\rfloor$, and $m_*=\max\{m:16H_m\leq s\}$. Take $\nu>0$ sufficiently small. Use $X_O(u)$ of M12, the first-hit transverse displacement from the candidate at elapsed level $u$, in raw units, with a half turn for the stem. Put
\begin{equation*}
 b_p=\log_2\left(1+\max_{0\leq u\leq 2H_p}|X_O(u)|/W_p\right)
 \leq p+C\qquad(m_b\leq p\leq m_*)\,,
\end{equation*}
by Lemma~\ref{useam}.

Use the mesh tests of M12 for every $j$ with $\lfloor m_b/2\rfloor\leq j<m$, with $l=m-j$. The labels of (M8.21) are available by \eqref{useparate} and its proof. Select an auxiliary optimal crossing with the same secondary lengths. Its confinement follows from \eqref{udiam}, \eqref{ulow} and \eqref{ucenter} applied to its free optimum. This gives (M12.2) for $U_m$, one plus the largest failing $l$, set to one on no failures. Indeed the desired tube radius in local units is at least $c 2^{3\varepsilon' l}$ and there are at most $C2^{Cl}$ lines. The variables $U_m$ are independent on each residue class modulo six, since they use only the open slabs of elapsed levels $[H_m/4,5H_m]$ in both orientations. The implication (M12.3) follows by the same planar argument. Two distinct intersections would give different minimizing subpaths between them in the same open graph, contrary to the secondary selection. These slabs miss the seam and the pertinent arm portions lie inside by Lemma~\ref{useam}.

Take $\chi>0$ with $5\chi<\min(1/6,\kappa/2)$, then $\vartheta<\chi/4$ the reciprocal of the large intercept exponent of M12. For $m_b\leq m\leq m_c$ set
\begin{equation*}
 z_m=1+\left\lceil\max_{m\leq p\leq m_*}
                  (U_p+\vartheta b_p-(p-m))\right\rceil\,,\qquad j=m-z_m\,.
\end{equation*}
By (M12.2), $\max_p U_p\leq C\log\log n$ with rapid error. Thus $j\geq\lfloor m_b/2\rfloor$ since $b_p\leq p+C$. A secant in $[H_m,2H_m]$ of duration at least $H_m/2$ and absolute slope above $C W_j/H_j$ propagates by (M12.3) for this same $j$ through $m_*$. The intercept test applies since $p-j\geq U_p+\vartheta b_p$. At the last comparison it would force a derivative discrepancy at least $c\Delta_{H_j}\geq c 2^{-j}\gg s^{-\gamma_0}$, contradicting (M11.5). Thus the oscillation on $[H_m,2H_m]$ is at most $C H_m W_j/H_j\leq C W_m 2^{z_m}$, by comparing to the farther endpoint.

For $m_b\leq p\leq m_c$ sum these oscillations using $W_m/W_p\leq C2^{-\kappa(p-m)}$ and $W_p\geq c 2^{p/2}$. This gives
\begin{equation*}
 b_p\leq C+\max\{0,m_b-p/2,\max_{m_b\leq m\leq p}
                    (z_m-\kappa(p-m)/2)\}\,.
\end{equation*}
For a target $r=r_i$ set
\begin{equation*}
 U_r^*=\max_{m_b\leq m\leq m_*}(U_m-\chi|m-r|)_+\,,
 \qquad B_r=\max_{m_b\leq p\leq m_c}(b_p-5\chi|p-r|)_+\,.
\end{equation*}
Then $z_m\leq C+U_r^*+\vartheta B_r+2\chi|m-r|$ since beyond $m_c$ we have $b_p\leq2|p-r|+C$. Take $\nu$ small enough that $m_b-p/2\leq5\chi|p-r|$ for all targets. Substitution gives $B_r\leq C(1+U_r^*)$. Thus we need no count of gaps between records here. The number of targets with $U_r^*>D$ is bounded by
\begin{equation*}
 \sum_{m=m_b}^{m_*}\ind_{\{U_m>D\}}\big(1+2(U_m-D)/\chi\big)\,.
\end{equation*}
By the double exponential tail (M12.2) the exponential moments at each fixed parameter of the summands tend uniformly to one as $D\to\infty$. Use exponential Markov in the six classes, first taking the parameter large and then $D$ large, and sum over the polynomial list of sites and experiments. This proves the required count. On the retained targets the bound on $b_{r+2}$ and Lemma~\ref{useam} cover all visits, as $n^\nu=o(W_r)$.
\end{proof}

