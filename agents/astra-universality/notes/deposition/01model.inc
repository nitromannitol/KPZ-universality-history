\title[Ballistic deposition]{Ballistic deposition and the directed landscape}
\date{}
\maketitle

\noindent\textbf{Proved here.} We derive the deposition estimates from the clock rule. We use the response, exchange and curvature arguments of Armstrong's archived planar manuscript \citep{AP}, with proofs for the present process.

\smallskip\noindent\textbf{Project inputs.} The field conclusion uses the companion invariance principle \citep[Theorem 1.1]{CLT}. The division of paths in Section~\ref{sec:pieces} adapts the unverified unified draft \citep{Uref}. We assume no estimate on a model from that draft, the clean papers or Zongrui Yang's drafts.

\smallskip\noindent\textbf{Independent verification.} None. The accompanying check is the author's.
\medskip


\section{Scores of deposition paths}\label{sec:model}
At each $i\in\Z$ place an independent Poisson clock of rate one on the real line. For a fixed $a\in[0,1]$, a mark of clock $i$ replaces the single height $h_i$ by
\begin{equation}\label{rule}
 (F_i h)_i=\max(h_i+1,h_{i-1}+a,h_{i+1}+a)\,.
\end{equation}
A path may wait for free. At a mark at $i$ it may stay there for reward one or move there from a neighbor for reward $a$. Write $K_{s,t}(i,j)$ for the maximum reward from $i$ at $s$ to $j$ at $t$, using marks in $(s,t]$, and $K_t=K_{0,t}$. A missing route has score $-\infty$. Then the height at $j$ is $\max_i(h_i+K_{s,t}(i,j))$ for input $h$ at $s$.

For a spatial slope $p$ define the free growth speed $b(p)$ and the score shape $f$ by
\begin{equation}\label{dual}
 U_t^p(i)=\max_j\{K_t(i,j)-p(j-i)\}\,,\qquad
 b(p)=\sup_{t>0}\frac{\E U_t^p(0)}{t}\,,\qquad
 f(v)=\inf_p\{b(p)+pv\}\quad (|v|\leq1)\,.
\end{equation}
Use both real and integer durations. For $d\in\R$, let $H^d_{s,t}(j)$ be the output at $j$ from $h_i=di$. The notation $H_t^d$ uses $s=0$. For a raw score of duration $t-s$ and displacement $j-i$ its \textbf{centered score at slope $p$} subtracts $b(p)(t-s)+p(j-i)$.

\begin{theorem}\label{thm:main}
For every $a\in[0,1]$ the following statements hold.
\begin{enumerate}
\item The function $f$ on $(-1,1)$ has locally H\"older continuous second derivative and $f''<0$. For every compact interval $I\subset(-1,1)$ there is a positive continuous function $D$ on $I$ such that, uniformly for $v\in I$, $p=f'(v)$,
\begin{equation}\label{Ddef}
 \lim_{k\to\infty}\frac1k\Var\big(H^p_{k^{C}}(k)-H^p_{k^{C}}(0)\big)=D(v)\,,
\end{equation}
for some $C=C(a,I)>3/2$.
\item Put
\begin{equation*}
 B_v=\left(\frac{D(v)^2}{-2f''(v)}\right)^{1/3}\,,\qquad
 A_v=\frac{2B_v^2}{D(v)}\,.
\end{equation*}
For every deterministic sequence $v=v_n\in I$ let $x=(i-vns)/(A_v n^{2/3})$ and $y=(j-vnt)/(A_v n^{2/3})$. As $n\to\infty$,
\begin{equation}\label{conclusion}
 \frac{K_{ns,nt}(i,j)-n(t-s)b(p)-p(j-i)}{B_v n^{1/3}}
 \tod\DL(x,s;y,t)\,,
\end{equation}
locally uniformly in law on $\{(x,s,y,t):s<t\}$. Here $\DL$ is the directed landscape of \citet[Definition 10.1]{DOV}. Use the interpolation below. The original values with real clock times differ from the interpolation by a quantity tending locally uniformly to zero in probability in the displayed units. The probability that a required route on a given compact set is absent tends to zero.
\end{enumerate}
\end{theorem}

For interpolation take integer clock times, give missing entries at positive duration $l$ the raw value $-l^2-1$, and give the field value zero on grid entries of nonpositive duration. Interpolate linearly first in each transverse coordinate and then in each time at fixed transverse coordinates. Local uniform convergence always excludes the time diagonal.

\noindent\proved This status applies to all mathematical statements and steps in the paper. The rule at $a=0$ is ordinary ballistic deposition as in \citet[(2.1)]{Sep}. That paper proves a law of large numbers for growth from one seed in Theorem 1. The rule at $a=1$ counts the largest number of marks on an admissible path. The convergence assertion here uses the planar invariance principle \citep[Theorem 1.1]{CLT}. We prove the required estimates below.

The proof first bounds the fluctuations of the time needed to reach a prescribed height. We then compare two ways of moving a spatial profile one column, using the area between the corresponding paths of two heights. This gives a lower bound on score fluctuations even when the mean spatial slope vanishes. With this estimate we can keep long parts of maximizing paths away from the boundary of the reachable region. After controlling changes of a score over one column, we estimate fluctuations in terms of a width defined by the shape. The later comparisons of two optimizers, following \citet[Theorem \texttt{h:response}]{AP}, use a time reversal of the arrows at a mark. They give the law of spatial increments and fix the curvature.

\tableofcontents

\subsection{The two orientations and probability conventions}
The transposed rule $F_i^*$ at a mark of clock $i$ allows a stay as before and allows a move from $i$ to a neighbor for reward $a$. Thus $F_i^*g$ replaces $g_i$ by $g_i+1$ and $g_{i\pm1}$ by $\max(g_{i\pm1},g_i+a)$ using the old $g_i$. Write $\BK$ for this score. The rule reverses time since
\begin{equation}\label{adjoint}
 \max_j\{(F_i h)_j+g_j\}=\max_j\{h_j+(F_i^*g)_j\}\,.
\end{equation}
At deterministic boundaries either choice of including the mark has the same law. At marks use the state before or after as indicated, reversing the two under time reversal.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[>=Stealth]
\foreach \c in {0,6}{
\foreach \a in {-1.4,0,1.4} {
\draw[gray!65] (\c+\a,0)--(\c+\a,2.1);
\fill (\c+\a,0) circle(1.8pt) (\c+\a,2.1) circle(1.8pt);
}
\draw[->,thick] (\c,0)--node[right,pos=.64] {$1$}(\c,2.1);
\node[below] at (\c,0) {$i$};
}
\foreach \a in {-1.4,1.4}{
\draw[blue!65!black,thick,->] (\a,0)--node[above,sloped]{$a$}(0,2.1);
\draw[blue!65!black,thick,->] (6,0)--node[below,sloped]{$a$}(6+\a,2.1);
}
\node[above] at (0,2.24) {ordinary mark};
\node[above] at (6,2.24) {transposed mark};
\end{tikzpicture}
\caption{Choices across a mark, with time increasing upwards. The gray edges allow waiting with zero reward.}
\end{figure}

We use the Poisson insertion and factorial moment formulas, independence on disjoint sets, and the conditional law of points given a count from \citet[Theorems 4.1, 4.4 and 5.2, Corollary 4.10 and Proposition 3.8]{LP}. For example the expectation of a sum of a nonnegative function over marks equals the integral in time and sum over columns of the expectation with a mark inserted at that position. We use the strong Markov property for the clocks at finite stopping times \citep[Theorem 1]{Lal}, applied on each finite set of columns with the filtration of all the clocks.

A path using $l$ marks from a prescribed start has at most $3^l$ possible lists of successive moves, including stays. For each list the expected number of realizations in a slab of duration $t$ is $t^l/l!$ by integration over the time simplex. This also applies from a prescribed end by reversal. Thus if $W$ is the largest number of marks used in either such search,
\begin{equation}\label{word}
 \PP\{W\geq l\}\leq (3et/l)^l\quad(l\geq1)\,,\qquad
 \E W\leq C t\,.
\end{equation}
Use the factorial estimate for the mean at $t<1$. The bound holds also when the departure time may be delayed or the arrival time advanced, by waiting. In particular the dependency set for a specified endpoint over a bounded interval lies almost surely in a finite box. A path may ignore an arrival, so adding marks can only improve a score. All maxima in \eqref{dual} at fixed time are attained. The furthest reachable station on the right in either orientation is obtained by taking the first possible successive moves to the right. Its distance has the Poisson law of mean $t$ by the exponential interarrival law \citep[Theorem 7.2]{LP}. Reflection gives the same marginal on the left.

Cutting at a time gives exact maximization over the station at the cut for either convention. Paths with reversed strict order at the two ends must meet on some cut, since a mark uses a single destination or a single source and moves by at most one. Exchanging suffixes proves
\begin{equation}\label{monge}
 K_t(i,j)+K_t(i',j')\geq K_t(i,j')+K_t(i',j)
 \qquad(i\leq i',\ j\leq j')\,,
\end{equation}
also for $\BK$ and also with absent routes.

One can compare the two conventions without changing the clocks. For a nonempty list of ringing stations on a path, a move between successive ringing stations earns one if the stations are equal and $a$ otherwise. In the ordinary rule the first mark accounts for the initial move to the first ringing station. In the transposed rule the last mark accounts for the final move from the last ringing station. Using a stay at the unmatched end realizes the same list with each endpoint changed by at most one and the score changed by at most one. Empty lists need no change. For a second useful identity set
\begin{equation*}
 (Sh)_i=\max(h_i+1,h_{i-1}+a,h_{i+1}+a)\,.
\end{equation*}
Then $SF_i=F_i^* S$ by expansion, and $Sh=h+\max(1,a+|d|)$ on $h_i=di$. In particular, time reversal gives the law of $U_t^p(i)$ as that of $(S H_t^{-p})_i-\max(1,a+|p|)+pi$. The identity holds jointly on an array of reversed time intervals.

In estimates, $c,C$ denote positive constants that may change at each occurrence. They may depend on $a$ and on the fixed compact sets of slopes or velocities in the assertion. Extra parameters on which uniformity is needed are specified explicitly. For a family indexed by a large $N$, an error $O_D(N^{-D})$ for every $D>0$ will be called smaller than every power of $N^{-1}$. For $X$ real let $\|X\|_p=(\E|X|^p)^{1/p}$ for $p\geq1$, and let $\|X\|_{\exp}$ be the infimum of $s>0$ such that $\E\exp(|X|/s)\leq2$.
