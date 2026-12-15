
\section{Comparison of width with squared height}\label{sec:roughratio}

Put $R_h=S_h^2/W_h$. We will prove
\begin{equation}\label{subpowupper}
                     R_h\leq C_\epsilon h^\epsilon
                        \qquad(\epsilon>0)
\end{equation}
for all the rules, uniformly as before. We first give a lower bound on the difference of two free values, adapting \citet[proofs of \texttt{tails:gain} and \texttt{tails:onepair}]{U} to our conventions.

\begin{lemma}\label{pairlower}
Suppose $n$ is large and
\begin{equation}\label{recass}
                  R_h\leq C_0 R_n\qquad(n^{1/10}\leq h\leq n)\,.
\end{equation}
There are $h\leq n$ with $S_h\geq c S_n$ and a deterministic $k\in[0,C W_n]$ with
\begin{equation}\label{pairfloor}
                  \E|U_h(k)-U_h(0)|\geq c S_n\,.
\end{equation}
Here $k$ ranges over the actual station space, and constants can depend on $C_0$.
\end{lemma}


\begin{proof}
Write $S=S_n,W=W_n$. Whenever $S_h\geq c S$ with fixed $c>0$ and $h\leq n$ we have $h\ge n^{1/10}$, since $S\ge c' n^{1/5}$ and $S_{\lceil n^{1/10}\rceil}=o(n^{1/10})$ at the same cap. Thus $c^2W/C_0\le W_h\le C W$. If the assertion fails, take a sequence on which all the indicated first moments divided by $S$ tend to zero, for every fixed positive $c$ and finite $C$ in the ranges.


\step{A constant at each comparable height}
Take any sequence of durations $h\leq n$ with $S_h\geq c S$. The laws of $U_h(0)/S$ are tight and uniformly integrable by \eqref{pointtail} with the preferred displacement and \eqref{charge}, paying at most $\log(1+h)$ for a sum over final stations. For clocks the centered replacement on absence is dominated by the stay trial in the free problem. Pass to a subsequence with a limit law. Compare free values at zero and $\lceil L W_h\rceil$, each divided by $S$, for fixed $L$. They have a joint limit concentrated on the diagonal, with this marginal, by the hypothesis on pair differences. But restriction to moving tubes of radius $L W_h/3$ makes them independent. The errors in the two normalized scores tend to zero in probability as first $n$ and then $L$ tend to infinity. Indeed outside each tube the score is at most $-c L S_h$ except with probability $Ce^{-cL}$ by \eqref{charge}, reducing $c$ to allow for the endpoint entropy. Use simple paths for undirected steps. Inside, it is enough that the full value exceeds $-c L S_h/2$, since even in the sum this makes the omitted relative mass exponentially small. Thus the product of the limiting marginals is concentrated on the diagonal, by testing bounded Lipschitz functions. The limit is a constant $b\leq0$ by Lemma~\ref{firstcosts}.

\step{All starts in a window}
For each fixed $D$ we claim that
\begin{equation}\label{constsup}
       \frac1S\sup_{|x|\le D W} U_h(x)\pto b\,.
\end{equation}
Take $a$ the first size with $S_a\geq\epsilon S$ for a small fixed $\epsilon>0$. Then $S_a\sim\epsilon S$ by the jump bound in Lemma~\ref{firstcosts}, $W_a\geq\epsilon^2 W/C_0$ and $2a<h$ by \eqref{simpleupper}. Fix an arbitrarily small error probability. Except for that error the value at zero exceeds $-C_1 S$ and paths from the window leaving the moving range $[-D'W,D'W]$ have score at most $-2 C_1 S$ for sufficiently large fixed $D'$. This follows from \eqref{charge} at $h$, as above. On the initial piece of length $a$ all scores from the window are at most $\sqrt\epsilon S$ with additional failure probability at most $C_D\epsilon^{-2}\exp(-c/\sqrt\epsilon)$ by \eqref{charge} at $a$ and covering by cells of width $W_a$.

Let $Z$ be the best free score on the remaining slab with starting moving position in $[-D'W,D'W]$. Use first visits to the cut in the undirected problem, followed by the last visit there before reaching the final face. Between these visits the score is at most $o(S)$ with rapid error by Lemma~\ref{trim}, since the ends are in a polynomial box. Thus the supremum in \eqref{constsup} is at most $Z+\sqrt\epsilon S+o(S)$ in original units. For sums charge also $O(\log n)=o(S)$ for cut positions and the negligible omitted mass.


Choose a station achieving $Z$ within one unit using only this last slab. Cover the cut window in original coordinates by translates of the hull in \eqref{preferhull} at time $a$. This uses $O_{D',\epsilon}(1)$ deterministic starts of magnitude at most $C_{D'} W$ by \eqref{widthtrue} and \eqref{centerwidth}. Conditional on the selected station a connection to it from the corresponding start costs at most $\sqrt\epsilon S$ except with probability $C\sqrt\epsilon+Ce^{-ca}$ by \eqref{pointtail} and independence. Concatenate, using open crossings in the undirected case. Each of the free scores from the deterministic starts divided by $S$ tends in probability to $b$, also for negative starts by translation. This bounds $Z/S$ from above. Sending $n$ to infinity, decreasing $\epsilon$ to zero and removing the initial probability error proves \eqref{constsup}.

For every fixed integer $l\geq1$ the cuts of the $lh$ problem from zero can be confined to a fixed multiple of $W$ in moving position with arbitrarily small error, by \eqref{ratios}, \eqref{charge} and \eqref{pointtail}. Apply \eqref{constsup} in the $l$ slabs with translated windows, allowing unit rounding. The same-face scores again have upper bound $o(S)$ and the cut entropy is $O_l(\log n)$. Hence for every $\delta>0$,
\begin{equation*}
                  \PP\{U_{lh}(0)/S>lb+\delta\}\longrightarrow0\,.
\end{equation*}
But $\E U_{lh}(0)^-\le S_{lh}\le C l^{1-\eta} S$ by \eqref{grow}. This gives $-lb\le C l^{1-\eta}$ for each $l$ and forces $b=0$.

\step{Return to a prescribed end}
Choose $j\leq n$ attaining the maximum in \eqref{height}, so $b_j\sim S$. With $a$ as above we have $2a<j$ for small fixed $\epsilon$ and $S_{j-a}\ge c S$ by doubling. Thus $U_{j-a}(0)/S$ tends to zero in probability. As in the exclusion of $d=0$ in Proposition~\ref{growth}, some endpoint has score at least $-o(S)$ with probability tending to one, for deterministic errors. Cover a large fixed moving window of radius $C W$ on that face by $O_\epsilon(1)$ translates of the reflected hull at time $a$. The failure probability outside this window is at least $1/2$ by \eqref{charge}. By association of the failures, on one deterministic translate the success probability tends to one. Appending the last piece to its deterministic target costs at most $C S_a$ in expected negative part on success, with absence probability at most $Ce^{-ca}$. Hence the target passes \eqref{pointprob} with budget $S$ for sufficiently small $\epsilon$. The displacement restrictions follow as in Proposition~\ref{tailslow}. On failure or absence the mean cost to the target with the capped convention is $o(S)$ by \eqref{pointtail} and Cauchy--Schwarz. Consequently $b_j\le C\epsilon S+o(S)$ for each such $\epsilon$, a contradiction.
\end{proof}

