
\section{Rules and conventions}\label{sec:rules}

Write $(x,s)$ for station $x$ at time $s$. For a path from $(x,s)$ to $(y,t)$ its score before centering is the sum of its rewards less its running cost. Write $G(x,s;y,t)$ for the supremum of scores. For the directed lattice we allow also the logarithm of the sum of their exponentials, with the inverse temperature included in the rewards. Write $\oplus$ for the chosen aggregation. It gives $-\infty$ on the empty family. All uses of addition along a path are ordinary addition.

\step{Directed steps}
From $(x,s)\in\Z^2$ the successors are $(x+i,s+1)$ for $i=0,1$. The rewards on these steps are independent copies over the sites of one pair $(\eta_0,\eta_1)$ of real random variables. In the estimates below assume positive association within the pair and
\begin{equation}\label{earlytail}
       \E\exp(c(|\eta_0|+|\eta_1|))<\infty
\end{equation}
for some $c>0$. Association means nonnegative covariance of bounded increasing functions. The arrival rule specifies the pair on the two entering steps instead. Simultaneously reversing both axes and reversing the paths gives the other rule with the same displacements.

\step{Undirected steps}
Use all lattice neighbors in $\Z^2$ and independent copies of a finite nonnegative cost $\tau$ on undirected edges. Let $a$ be the essential infimum of $\tau$. We assume the law is useful in the sense of \citet{vBK}, that is,
\begin{equation*}
 \PP(\tau=a)<\begin{cases}
 1/2 &\text{if }a=0\,,\\
 \vec p_c &\text{if }a>0\,,
 \end{cases}
\end{equation*}
where $\vec p_c$ is the critical probability of oriented bond percolation on the square lattice. We study $G$ with costs capped at $B$ (a cap, distinct from the endpoint variable in the homogeneous theorem), ordinarily on an \textbf{open strip}, meaning every vertex except the two ends has time in $(s,t)$. A \textbf{closed strip} permits times in $[s,t]$. For the plane there is no restriction. Vertices may be repeated, and deleting loops cannot decrease the score.

\step{Clocks}
Take independent rate-one Poisson clocks at integer stations. Waiting is free. At a mark of clock $x$ a path can stay at $x$ earning one, or move there from $x-1$ or $x+1$ earning $a$ for a fixed $0\leq a\leq1$. This is the deposition rule. A path can ignore a mark. Reversal of both axes and the paths gives the rule in which the lateral moves leave the marked station. Use the same convention at every mark.

\step{Poisson points}
Take a Poisson process on the plane with constant positive intensity, with independent identically distributed marks of law supported on $(0,b]$ for a fixed finite $b$. An absolutely continuous path $\pi$ earns the marks at points of its graph and has running cost
\begin{equation*}
                    \frac12\int_s^t\dot\pi(u)^2\dd u\,.
\end{equation*}
Only paths of finite cost are used. For both Poisson rules count marks in $[s,t)$ unless another cut at a mark is specified. A path may use a point at most once. At a mark we can distinguish the states before and after its use. Deterministic time layers contain no marks almost surely.

\subsection{Centering}

Write $f(v)$ for the limiting score per unit time at velocity $v$, specified below in each case. In undirected estimates at cap $B$, all shape quantities refer to that cap unless indicated. Put
\begin{align}
 P(m)&=\sup_v\{f(v)+mv\}\,,&
 \psi_m(v)&=P(m)-mv-f(v)\,,\nonumber\\
 K(x,s;y,t)&=G(x,s;y,t)+m(y-x)-(t-s)P(m)\,.\label{basicK}
\end{align}
A \textbf{contact} at label $m$ is a velocity attaining the supremum. Write $K_t(y)=K(0,0;y,t)$ and $U_t(x)=\bigoplus_y K(x,0;y,t)$. We refer to $U_t$ as the \textbf{free score}. The two affine terms in \eqref{basicK} are also used for path scores, restricted versions of $K$ and pieces of path, including pieces in reverse time for undirected steps.

The bounds use fixed compact label intervals, enlarged slightly within the ranges stated for each rule. The letters $c,C$ denote strictly positive constants which can change from line to line. They can depend on the law, rule, fixed label intervals and fixed parameters in a bound. At size $n$ a \textbf{rapid error} is $O_A(n^{-A})$ for every fixed $A>0$. A \textbf{polynomial range} of sizes is $[n^\epsilon,n^D]$ for fixed $D>\epsilon>0$. On such ranges we use the same cap $B\geq B_0$ at most $C_0\log^{D_0}(2+n)$ for fixed $C_0,D_0>0$, unless indicated otherwise. We call this cap admissible at $n$. It is admissible at every size in the range with changed fixed constants. All constants can depend on these fixed parameters. A polynomial box at $n$ has dimensions bounded by a fixed power of $n$. We use $|x|$ for maximum norm and $|x|_1$ for the sum norm.

The following arguments are proofs except where a statement is expressly conditional.

