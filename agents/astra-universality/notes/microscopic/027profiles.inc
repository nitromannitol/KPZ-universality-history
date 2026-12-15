
\section{Simultaneous growth of three quantities}\label{sec:profiles}

We use a selection of scales as in \citet[Section \texttt{tails:selection}]{U}, who credit Kwak and Zong. The estimates in this section will be applied twice in first passage. Before a lower power for $S_t$ has been proved we use only intervals where the artificial summand of $S_t$ is negligible. This distinction matters for growing caps.

\subsection{Limits of increments}

At $t=2^k$ use the three base-two logarithms
\begin{align}
        X_k=\log_2 S_t\,,\qquad
        Y_k=\log_2 (1/a_t)\,,\qquad
        Z_k=\log_2 (1/u_t)\,.\label{3logs}
\end{align}
Their sum is $k$. All increments are bounded and none of these quantities can decrease by more than a constant, by \eqref{ratios}. On any interval of admissibility carry also the nondecreasing versions
\begin{equation}\label{3mono}
         Y_k^*=\max_{i\leq k}Y_i\,,\qquad
         Z_k^*=-\log_2\ell_m\big(\sup_{h\geq 2^k} S_h/h\big)
\end{equation}
with the first maximum starting at the left end of the interval, the second supremum using all integer $h$ at the same cap. They differ from the original quantities by bounded amounts by \eqref{simpleupper}, \eqref{dilate} and \eqref{ratios}.

Take intervals $[k_0,k_1]$ of lengths tending to infinity such that $k_0\to\infty$, the cap is admissible at $2^{k_0}$ and
\begin{equation}\label{negligible}
                    \max_{k_0\le k\le k_1} 2^{k\xi-X_k}=o(1)\,.
\end{equation}
Select an index uniformly among these indices, translate to put it at zero and subtract the central value separately from each of the five sequences. Extend by constant values outside the interval before centering. We call these five functions on the integers a profile. The set with the given increment bound, vanishing at zero, is compact metrizable in pointwise convergence by diagonal extraction. Any weak limit of the profile laws is invariant under translation followed by recentering, by discarding the two boundary terms. Here and below we use \citet[p.~1, Results 3 to 5]{Lot} on weak convergence.

For almost every profile under such a limit the three slopes at $+\infty$ exist and equal the respective slopes at $-\infty$. They are nonnegative with sum one. Indeed apply \citet[Theorem 6.2.1]{Dur} in both directions to the increments, using the same invariant sigma field. The monotone versions have the same slopes. On the invariant event that a slope vanishes, its monotone version has zero increments almost surely by integration. Almost every profile returns to each of its neighborhoods at arbitrarily large translates in each direction. Apply the same ergodic theorem to the indicators of a countable base, since the conditional probability of each member is strictly positive almost surely on that member.

Take such a recurrent profile with strictly positive first slope, and sequences converging to it with distances to both ends of the index interval tending to infinity and \eqref{negligible} in force. These sequences exist at every point of the support of a limiting law. Again write $t,s,w$ for the central duration, height and width, and $v$ for any contact. A fixed translate means that we take $t\to\infty$ first, and only then vary that translate. Use also the following elementary observation about these limits. If every such approximating sequence has a given estimate with some fixed positive constants for that sequence, the estimate holds with common constants in a neighborhood for sufficiently large distances to the boundary, sufficiently large $k_0$ and sufficiently small left side of \eqref{negligible}. For the estimates here, failure gives a diagonal sequence with all these parameters improving and the required constants diverging. Thus the positive trial of Lemma~\ref{postrial} holds with common constants in a neighborhood, since positive first slope implies \eqref{shortS}. We will obtain two further local tests.


\subsection{Width cannot grow at exactly the height rate}

Suppose the second slope vanishes, so the second monotone coordinate is constant. Then for all fixed factors $b>0$, in the limit,
\begin{equation}\label{widthheight}
             W_{\lfloor bt\rfloor}/w\asymp S_{\lfloor bt\rfloor}/s
\end{equation}
with bounds independent of $b$. This follows at dyadic factors and then at all factors by doubling. It implies $w=o(t)$ by taking $b$ small and using $W_{\lfloor bt\rfloor}\le Cbt$, $S_{\lfloor bt\rfloor}\ge c b^{1-\eta}s$ by \eqref{grow}.

At forward dyadic returns $j=2^i\to\infty$ to the positive trial neighborhood let $R_j=\lim S_{jt}/s$, so $R_j\to\infty$. At each such return we have a trial of deterministic duration in $[cjt,2jt]$, with moving displacement $O(R_jw)$, probability at least $p>0$, gain at least $c R_j s$ and tube radius $C R_j w$, uniformly in the successive limits. Take a common subsequence with converging trial durations in $t$ units and moving displacements in $w$ units at every such $j$. Write $x_j$ for the limiting moving displacement. The unrestricted score at each trial pair has negative second norm at most $C R_j s$ by \eqref{pointtail}, since the duration is comparable to $jt$ and the velocity is in the required interior for fixed $j$ as $t\to\infty$.

\step{Cost per unit displacement}
Consider all deterministic sequences of pairs along this subsequence or further subsequences with duration divided by $t$ converging to $b\in(0,\infty)$ and moving displacement divided by $w$ converging to $x\in\R$. For finite limits $D$ of the negative of the expected centered score in $s$ units we have
\begin{equation}\label{perdist}
                         D\geq c|x|\,.
\end{equation}
Indeed \eqref{charge}, \eqref{widthheight} and \eqref{grow} first give $D\geq c|x|-C(1+b^{1-\eta})$. Repeat the pair any fixed integer number $l$ of times, using concatenation and the same bound with $lx,lb$. The loss for the repeated pair is at most $lD$ in the limit. For clocks, the convention on absence changes this inequality by a vanishing amount. At each fixed number of repetitions the individual and full displacements are interior, absence costs $Ce^{-c_b t}$ in probability and the values have at most polynomial second moments by the word bound. Dividing by $l$ and sending $l$ to infinity proves \eqref{perdist}. In this argument a single pair cannot violate the clock restriction, as $w=o(t)$.


Some nonzero $x$ occurs with finite $D$ by \eqref{preferhull}, \eqref{pointtail} and the two hull ends at $t$. Orient the moving coordinate so that $x_j\geq0$ at infinitely many returns and some $x>0$ has finite $D$. This is possible since every nonzero $x_j$ occurs with finite $D$ after subselection. Set
\begin{equation*}
            \beta=\inf\{D/x:x>0,\ D\text{ finite as above}\}\in(0,\infty)\,.
\end{equation*}

\step{Moving the trial along the connecting pieces}
Use $k$ independent trials at a return $j$ with $x_j\geq0$. On total failure use the unrestricted pair of the first trial. The expected contribution of the first success or this fallback in $s$ units is at least $c R_j/2$ for fixed large $k$, since the probability of failure is at most $(1-p)^k$ and its loss in mean is at most $C R_j (1-p)^{k/2}$. Choose $B$ sufficiently large compared with $k C$ for the tube radius above. Choose a pair sequence with limits $b,x,D$, $x>0$, $D\leq(\beta+\epsilon)x$, $\epsilon B<c/8$. Use its subsequence for the rest of this argument.

At fixed $j$, insert one trial between $i$ and $i+1$ of $l=\lceil B R_j/x\rceil$ successive copies of this pair, allowing $i=0,l$. The outer endpoints are identical for every insertion. For $k$ evenly spaced values of $i$ the trial tubes are disjoint in moving coordinates, hence give the required independent trials for sufficiently large $j$ and then large $t$. Within each placement the other $l$ scores are independent with common law. Each has bounded second moment in $s$ units, with bound allowed to depend on the chosen sequence. Indeed \eqref{charge} at this duration bounds the positive part, hence the mean loss is bounded and gives a fixed probability test, to which \eqref{pointtail} applies. Therefore the expected error on using $lD$ for the total loss in the selected placement is at most $O(k\sqrt l)+o_t(1)$ by summing first norms over the $k$ choices. This estimate allows dependence between all placements. Absence of any required clock connection is negligible as in \eqref{perdist}. By concatenation, taking a further subsequence at fixed $j$ for the expected score at the common pair, we obtain
\begin{equation*}
         \beta(lx+x_j)\leq l(\beta+\epsilon)x-c R_j/2+O(k\sqrt l)\,.
\end{equation*}
The limit used here exists along some further subsequence by this upper loss bound and nonnegativity of the mean loss. This is impossible as $j\to\infty$, proving positivity of the second slope.


\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=.93cm,y=.65cm,>=Stealth]
\draw[->] (-.35,0)--(-.35,5.5) node[above] {moving position};
\draw[->] (-.35,0)--(11.9,0) node[right] {time};
\foreach \a/\b in {1/.82,3/2.06,5/3.30} {
 \filldraw[fill=blue!8,draw=blue!60!black] (\a,\b-.42) rectangle ++(5,1.25);
 \draw[very thick,blue!65!black] (\a,\b) .. controls (\a+1.5,\b-.3) and (\a+3,\b+.95) .. ++(5,.43);
 \draw[orange!75!black,thick] (0,.2)--(\a,\b) (\a+5,\b+.43)--(11,4.35);
 \foreach \k in {0,...,6}{
 \ifnum\k>\a\relax
 \fill[orange!75!black] (\k+5,.63+\k*.62) circle(1.5pt);
 \else
 \fill[orange!75!black] (\k,.2+\k*.62) circle(1.5pt);
 \fi
 }
 \fill (\a,\b) circle(1.6pt) (\a+5,\b+.43) circle(1.6pt);
}
\node[above] at (10.8,4.35) {common end};
\end{tikzpicture}
\caption{Three possible placements of a trial between successive copies of a connection. The blue boxes use disjoint noise. The orange connections can depend on the other trials.}
\end{figure}

