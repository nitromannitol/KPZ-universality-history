
\section{Tests using fixed endpoints}\label{sec:limits}
Let $K^n_{s,t}(x,y)$ be centered scores for travel from $(x,s)$ to $(y,t)$ for $s<t$. We maximize scores. We work on $C(\D)$, with local uniform convergence on $\D=\{(x,s,y,t)\in\R^4:s<t\}$. Throughout the paper $\DL$ denotes the directed landscape in the normalization of \citet[Definition 10.1]{DOV}. Section~\ref{sec:escape} uses tightness and estimates at fixed endpoints to control spatial dependence for paths that concatenate in a local random medium. This lets us apply the same theorem to path maxima, negative distances and logarithms of partition functions.

\subsection{A test on each limit}
For a possible limit $K$ set
\begin{equation*}
 M^{[h]}_{s,t}(x,y)=h^{-1/3}K_{hs,ht}(h^{2/3}x,h^{2/3}y)\,,\qquad h>0\,.
\end{equation*}
Let $\pin g=g-g(0)$. Use the following four conditions.
\begin{enumerate}
\item The law of $K$ is stationary under common space and time translations. The arrays between the two faces of finitely many time intervals with disjoint interiors are independent. The scores are ordered, in the sense that for $x\leq x'$, $y\leq y'$ and $s<t$,
\begin{equation*}
 K_{s,t}(x,y')+K_{s,t}(x',y)\leq K_{s,t}(x,y)+K_{s,t}(x',y')\,.
\end{equation*}
They are superadditive through every intermediate point. For all $s<t$, $x,y\in\R$ and $p\geq1$, for some $\lambda>0$ independent of the arguments,
\begin{equation}\label{one}
 \left\|K_{s,t}(x,y)+\lambda\frac{(y-x)^2}{t-s}\right\|_p
 \leq C_p(t-s)^{1/3}\,.
\end{equation}
\item At each fixed $s<l<t$ and $x,y$, almost surely the score is the maximum of the sum through $(z,l)$ over $z\in\R$. For $0<h\leq1$, $r\geq r_0$ and finite sets $I,J$ of total size $k$ separated by $3r$ or more, define
\begin{equation*}
 F_I=\big(M^{[h]}_{0,1}(y+\cdot,y)|_{[-\sqrt r,\sqrt r]}\big)_{y\in I}\,,
\end{equation*}
and similarly $F_J$. For every $m\geq1$ the bounded Lipschitz distance of the joint law from the product of the marginal laws is at most $C_m k r^{-m}$, using the maximum of the supremum distances. Here and below the tests have both supremum norm and Lipschitz constant at most one.
\item There is a random continuous function $X$ with stationary increments, $X(0)=0$ and $\E\sup_{[0,1]}|X|<\infty$. For each $t>0$, with $X$ independent of $K_{0,t}$, the function
\begin{equation*}
 Y(y)=\sup_x\{X(x)+K_{0,t}(x,y)\}\,,
\end{equation*}
is finite with $\pin Y\law X$. The law of $X(1)$ is nonconstant.
\item For all $j\geq0$, $x_1,\ldots,x_j\leq y<z$, and all $a_i,c,d\in\R$, put
\begin{equation*}
 G_c=\max\big(\{c\}\cup\{a_i+X(x_i)-X(y):1\leq i\leq j\}\big)\,.
\end{equation*}
Then $\E[(X(z)-X(y))(G_c-G_d)]=0$.
\end{enumerate}
The constants may depend on the limiting law. The properties of the scores may be tested at fixed arguments. Continuity extends the inequalities on a countable dense set to simultaneous inequalities almost surely.

\begin{theorem}\label{ct}
Assume the laws of $K^n$ are tight. Suppose each subsequential law $K$ satisfies conditions 1 to 4. Then its associated $X$ is two-sided Brownian motion with variance rate $D=\E X(1)^2\in(0,\infty)$. With
\begin{equation}\label{AB}
 B=\left(\frac{D^2}{4\lambda}\right)^{1/3},\qquad A=\frac{2B^2}{D}\,,
\end{equation}
we have $K_{s,t}(x,y)\law B\DL(x/A,s;y/A,t)$ jointly in the four arguments. If $\lambda,D$ are common to all the limits, then
\begin{equation*}
 B^{-1}K^n_{s,t}(Ax,Ay)\tod\DL(x,s;y,t)
 \qquad\text{in } C(\D)\,.
\end{equation*}
\end{theorem}

\noindent\proved This status applies to theorems, assertions and proof steps throughout. Hypotheses in a general implication apply only to that implication. We give the model estimates used to check them, citing the results of the project with their locations. All applications use \citet[Theorem 1.1]{CLT}. The statements in this paper can be applied before identifying a limiting score field in the papers cited.

Corollary~\ref{pasttest} in Section~\ref{sec:past} gives a version of the test using only scores. It obtains the stationary profile from increments of the scores starting far in the past. Theorem~\ref{poisson} of Section~\ref{sec:burgers} treats negative action for Poisson forcing jointly with the global solution.

Sections~\ref{sec:rows} and \ref{sec:undirected} reduce the problem on a lattice to estimates on one row. In the directed case Theorem~\ref{fromprices} also obtains the curvature from the row estimates. For rewards on pairs of edges see Section~\ref{sec:edges} and Theorem~\ref{twelve} of Section~\ref{sec:gamma}. For independent vertex rewards Theorems~\ref{vertex} and \ref{generalvertex} treat last passage and Theorem~\ref{poly} treats positive temperature. Sections~\ref{sec:polymer} and \ref{sec:generalvertex} use the estimates of \citet[Parts L, N and P]{U} before the field limit. Theorem~\ref{holder} strengthens the convergence of the lattice fields to convergence in local H\"older norms under the indicated moment assumptions.

For first passage Theorem~\ref{ufpp} gives the result for useful laws. No moment assumption is needed at fixed endpoints. Theorem~\ref{endpoint} gives exact tail conditions for convergence in several function spaces. The proof for useful laws occupies Sections~\ref{sec:compcost}--\ref{sec:ufinal}. We first estimate costs and angles and construct stationary differences in Sections~\ref{sec:compcost} and \ref{sec:uscales}. Counting near meetings in Section~\ref{sec:contacts} and moving one starting station in Section~\ref{sec:translate} lead to the variance bounds of Section~\ref{sec:improve}. Lemma~\ref{uboth} and Proposition~\ref{umod} in Section~\ref{sec:uevents} then give growth and regularity bounds for open crossings. Proposition~\ref{uint} in Section~\ref{sec:uinterval} controls the probability that a maximum falls in a short interval. Finally we compare the effects of translating parts of a row. The translation identity of Section~\ref{sec:utrans}, the counts in Section~\ref{sec:ucount} and comparisons in Sections~\ref{sec:ucompare} and \ref{sec:uwindow} give an approximate integration by parts formula in Section~\ref{sec:ufinal}. This gives the Brownian approximation in the row test.

\tableofcontents

The proof of Theorem~\ref{ct} uses a bound on short connections that will also yield condition 2. The dyadic argument for the two end intervals in \citet[Part K, Section 6.1]{U} gives such a bound for fixed end times. We let one of the times vary.

\begin{lemma}\label{legs}
Suppose condition 1 holds. Write $M=M^{[h]}$ and let $c\in\R$. For every $p\geq1$ the following two variables have $p$-norm at most $C'_p$, uniformly in $h>0$ and $c$,
\begin{equation*}
 \sup_{0\leq u\leq1,\,|z-c|\leq2}(-M_{u,2}(z,c))^+,\qquad
 \sup_{0\leq u\leq1,\,|z-c|\leq2}(-M_{-1,u}(c,z))^+\,.
\end{equation*}
The constants depend only on $\lambda,p$ and the constants in \eqref{one}. Also for every two unit intervals $I,J$,
\begin{equation}\label{boxes}
 \left\|\sup_{x\in I,\,y\in J}|M_{0,1}(x,y)+\lambda(y-x)^2|\right\|_p\leq C'_p\,.
\end{equation}
\end{lemma}
\begin{proof}
The power in \eqref{one} gives the same estimate for $M$. For the first connection let $\delta_i=2^{-i-2}$ for $i\geq0$ and use the successive points
\begin{equation*}
 u_i=\delta_i(\lfloor u/\delta_i\rfloor+2),\qquad
 z_i=c+\delta_i\lfloor(z-c)/\delta_i\rfloor\,.
\end{equation*}
The step from level $i+1$ to level $i$ takes time $\delta_i/2$ or $\delta_i$ and has length at most $\delta_i$. There are at most $C4^i$ possible steps. Thus with $q=\max(p,12)$ the $p$-norm of the largest negative part of a step score is at most
\begin{equation*}
 2\lambda\delta_i+C_q(C4^i)^{1/q}\delta_i^{1/3}\,.
\end{equation*}
Here we bounded the maximum by the $\ell^q$ norm of the list. The sum is finite. The finitely many steps from level zero to $(c,2)$ have the bound from \eqref{one}. Superadditivity from level $i$ to the fixed end and continuity of that full score as $i\to\infty$ give the first assertion. For the second reverse time and exchange the endpoints in the estimates.

For \eqref{boxes} let $a$ be the center of $J$ minus the center of $I$. Replace $M_{s,t}(x,y)$ by
\begin{equation*}
 M_{s,t}(x+as,y+at)+2\lambda a(y-x)+\lambda a^2(t-s)\,.
\end{equation*}
Superadditivity and \eqref{one} are unchanged by telescoping and expansion. The two intervals now coincide. Use the preceding lower bound with time scaled by $1/2$ to join every start to the common center at time $1/2$, and the reflected bound to join that point to every end. The rescaled distance from the center is at most $2^{2/3}/2$. For the upper bound extend from the same center at time $-1$ and to that center at time $2$. Subtract the two connecting scores, bounded below as above, from the extended score controlled by \eqref{one}. The correction on equal unit intervals is bounded by $\lambda$.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{ct}]
Apply \citet[Theorem 1.1]{CLT} to the constant laws $K^n=K$ and $R_n$ an independent copy of $X$. Composition and the profile identity pass the tests with compact maxima by increasing the cut to the whole line, at finitely many sites at a time. Take $w(t)=t^{2/3}$ and $u(t)=t^{1/3}$. Lemma~\ref{legs} gives both bounds on boxes by $\sup_{d\geq0}(d-\lambda d^2)<\infty$ and $\lambda d^2\leq4\lambda$ for $d\leq2$. Condition 2 gives the dependence bound with exponent $1/2$. Integrability of all increments follows by summing the integrable unit suprema. Since $|G_c-G_d|\leq|c-d|$, dominated convergence gives the clipped prediction test. Nonconstancy suffices for hypothesis 5 since $w=u^2$. The coefficient read from the locations of the scores equals $\lambda$ by \eqref{one} and the parabolic test of \citet[Section 8.4]{CLT}. The profile conclusion of the same theorem makes $X$ Brownian with rate $2B^2/A=D$, giving \eqref{AB}. Uniqueness of the subsequential field law gives convergence.
\end{proof}

