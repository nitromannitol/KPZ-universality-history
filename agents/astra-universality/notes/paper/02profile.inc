
\section{Prediction and quadratic variation}\label{sec:profile}
Fix a joint subsequential limit $(K,R)$ of $(K^n,R_n)$. The two objects remain independent. For tightness, passage to open or closed events and continuous maps we use \citet[p.~1, results 3 to 5 for metric spaces]{Lot}. At a given $t>0$ take a further subsequence on which the units tend to $(u(t),w(t))$. We need no joint selection for different $t$. Every assertion about such a pair holds for each choice along the given subsequence. In particular the unit bounds \eqref{boxes} and \eqref{mix} hold for
\begin{equation*}
 \widehat K_t(x,y)=u(t)^{-1}K_t(w(t)x,w(t)y)\,,
\end{equation*}
after deleting $\limsup_n$. For the second assertion apply the hypothesis to each bounded Lipschitz test, passing also the independent product to the limit. In \eqref{boxes} use open events. The high score probability of hypothesis 5, when used, passes by the closed event bound.

For a kernel $K_t$ and a profile $f$ let
\begin{equation}\label{action}
 (K_t f)(y)=\sup_x\{f(x)+K_t(x,y)\}\,,\qquad
 K_t^\top(x,y)=K_t(y,x)\,.
\end{equation}
The notation in \eqref{action} applies to other time intervals, with the identity map at zero duration. We call $f$ \textbf{sublinear} if $f(x)=o(|x|)$ at both ends. A bound used throughout follows by summing \eqref{boxes} over boxes with one argument in a given unit interval $J$. For some random $Z_J\geq1$ with all moments bounded uniformly in $t,J$, for $y\in J$ and $x\in\R$,
\begin{equation}\label{envelope}
 \widehat K_t(y,y)\geq-Z_J\,,\qquad
 \widehat K_t(x,y)\leq Z_J-\frac b2 |x-y|\,.
\end{equation}
Indeed, for the second bound sum $C_m(z+c|j|)^{-m}$ over boxes at integer offsets $j$ from $J$, increasing the constant for $|j|\leq2$. The same estimates hold with the coordinates interchanged. Consequently for each fixed slab, almost surely the action is attained and continuous for continuous sublinear inputs. On compact sets of outputs the maximizers stay in a common compact set for inputs with a common sublinear bound and a common lower trial. Interchanging $x,y$ in the upper bound also shows that the output is sublinear, by taking $J=[j,j+1]$ in the endpoint variable, summing the tails at $\eps(1+|j|)$, and using the diagonal for the lower bound.

The limit has translation invariance, independence of the slab kernels on intervals with disjoint interiors, and the order inequality \eqref{ordered} with positive part zero. These follow on finite lists and then on countable dense sets by continuity. For each fixed time triple the kernels satisfy
\begin{equation}\label{mc}
 K_{s,t}(x,y)=\max_z\{K_{s,l}(x,z)+K_{l,t}(z,y)\}
 \quad\text{almost surely for all }x,y\,.
\end{equation}
Indeed \eqref{compose} bounds the probability of error for each rational pair, first for the compact maximum by the open event bound, then for the full one by \eqref{envelope}. The maximum is continuous in the endpoints by uniform confinement on compacts. This argument needs no assertion on a single event for uncountably many time triples.

\begin{lemma}\label{martingale}
For each fixed $a\in\R$, $M(r)=R(a+r)-R(a)$, $r\geq0$, is a continuous martingale in its own filtration. Almost surely $R$ is sublinear. For each $t>0$,
\begin{equation}\label{pinlaw}
 \pin K_tR\law R\,.
\end{equation}
\end{lemma}
\begin{proof}
The limit has stationary increments and $\E\sup_{[0,1]}|R|<\infty$ by \eqref{rowmom}, hence it has integrable increments on every compact set. In \eqref{predict} pass first at fixed $L$ by bounded continuity, then let $L\to\infty$ by domination with $|c-d|\,|R(z)-R(y)|$. Set $c=d+\delta$ and divide by $\delta>0$. The right derivative as $\delta\downarrow0$ gives
\begin{equation*}
 \E\left[(R(z)-R(y))
 \ind_{\{R(x_i)-R(y)\leq d-p_i,\ 1\leq i\leq j\}}\right]=0\,.
\end{equation*}
This includes ties. The sets in this display form an intersection-stable generating family for the increments on the left of $y$, including the full event when $j=0$. The $\pi$-$\lambda$ theorem \citep[Theorem A.1.4]{Dur} therefore gives the martingale assertion, since the signed measure in the display is finite and has zero total mass.

For sublinearity, apply the ergodic theorem \citep[Theorem 6.2.1]{Dur} to the two-sided stationary sequence $R(j+1)-R(j)$ and the unit shift and its inverse. The invariant conditional mean is zero. In fact the limit of the backward averages, equal to this conditional mean, is measurable in the past at zero. Every bounded function of it is therefore orthogonal to $R(1)-R(0)$ by the preceding calculation. The averages tend to zero in both directions. The suprema of the increments in successive unit intervals divided by their distance to zero tend to zero almost surely by summability of the tails of the integrable unit supremum. Finally \eqref{rowinv} passes on every finite list by continuity on the compact cut and then almost sure confinement by \eqref{envelope}.
\end{proof}

\begin{lemma}\label{positive}
The law of $R$ is nonconstant. For the chosen limit $u(t)/w(t)\to\infty$ as $t\downarrow0$.
\end{lemma}
\begin{proof}
If $R$ were deterministic, then the martingale assertion would make it zero. By \eqref{pinlaw} the output of zero input would be spatially constant almost surely at each fixed duration. In normalized units this constant is $V_t(y)=\sup_x\widehat K_t(x,y)$. At a specified site restricting $|x-y|\leq r^\alpha$ preserves $V_t(y)$ except with probability $C_m r^{-m}$ for each $m$, by \eqref{envelope}. The restricted supremum is 1-Lipschitz on a section. At $0$ and $3r$, \eqref{mix} therefore shows that the joint law of the constant with itself tends to the product law as $r\to\infty$ for fixed small $t$. It is deterministic. By \eqref{mc} the unscaled constant is deterministic also for every larger $t$ by subdivision, and is additive in $t$. It is locally bounded by \eqref{envelope}, hence equals $c_0t$. The first test of hypothesis 5 contradicts $c_0t/u(t)\to0$, and the second excludes a zero profile directly.

Suppose now that $u(t)\leq C w(t)$ along a sequence $t\downarrow0$. For fixed $x\ne y$ put $k=\lceil |y-x|/w(t)\rceil$. Join $x$ to $y$ in $k$ consecutive slabs of duration $t$ along the straight line. Their scores have means at least $-C_1u(t)$ and variances at most $C_2u(t)^2$ by \eqref{boxes}. Since $kt\to0$ by \eqref{rough} and $ku(t)^2\to0$, independence and \eqref{mc} show that
\begin{equation*}
 \PP\{K_{0,kt}(x,y)<-C_1C|y-x|-\eps\}\longrightarrow0
 \quad\text{for every }\eps>0\,.
\end{equation*}
Put these slabs at the end of a fixed time interval $[0,T]$. Taking the trial through $x$ at time $T-kt$ and using continuity at duration $T$ gives $K_T(z,y)\geq K_T(z,x)-C_1C|y-x|$ almost surely for fixed $z,x,y$. Take rational triples and use continuity. Interchanging $x,y$ shows that every output is Lipschitz with this deterministic constant. By \eqref{pinlaw} so is $R$ almost surely. The martingale on each interval is then constant, since the sum of the second moments of its increments on a uniform partition tends to zero and equals the second moment of the total increment. This contradicts nonconstancy.
\end{proof}

\begin{proposition}\label{brown}
There is $0<D<\infty$, possibly depending on the subsequential limit, such that $R\law\sqrt{D/2}\,B$.
\end{proposition}
\begin{proof}
\step{Two outputs differ by a function of bounded variation}
Take two independent copies $R^1,R^2$ and a common independent kernel $K_t$. Put $Y^i=\pin K_t R^i$. On a compact interval of outputs all their maximizing starts lie almost surely in some $[-A,A]$. Write $k_x(y)=K_t(x,y)$. For $y<z$ in this interval,
\begin{equation}\label{sandwich}
 k_{-A}(z)-k_{-A}(y)
 \leq Y^i(z)-Y^i(y)
 \leq k_A(z)-k_A(y)\,.
\end{equation}
Indeed use a maximizing start at $y$ for the lower bound and at $z$ for the upper bound. The increments $k_x(z)-k_x(y)$ increase weakly in $x$ by the order inequality. Thus the variation of $Y^1-Y^2$ is at most the increase of $k_A-k_{-A}$ across the interval.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[scale=.9,>=Stealth]
\draw[gray] (-.5,0)--(5.5,0) (-.5,2)--(5.5,2);
\foreach \a/\b in {0/{-A},5/A,2/x} {\fill (\a,0) circle(1.75pt) node[below] {$\b$};}
\fill (1.5,2) circle(1.75pt) node[above] {$y$};
\fill (3.7,2) circle(1.75pt) node[above] {$z$};
\draw[blue!65!black,thick] (2,0)--(1.5,2) (2,0)--(3.7,2);
\draw[dashed] (0,0)--(1.5,2) (0,0)--(3.7,2) (5,0)--(1.5,2) (5,0)--(3.7,2);
\node[left] at (-.6,0) {starts};
\node[left] at (-.6,2) {outputs};
\end{tikzpicture}
\caption{The increment from a maximizing start $x$ lies between the two increments from the ends of the interval of starts. Summing the difference of the bounds in \eqref{sandwich} telescopes.}
\end{figure}

\step{The quadratic variations agree}
For a fixed interval $[a,b']$ let $S_j(f)$ be the sum of squared increments on its partition into $2^j$ equal pieces. By Lemma~\ref{martingale} and \citet[Theorem 6.14, equation (24)]{Eth}, $S_j(R)$ converges in probability to the quadratic variation $V(R)$ on that interval. Use the usual augmentation of the martingale filtration, which preserves the martingale property by continuity and uniform integrability on compact time intervals. Use a measurable version of $V$ on path space, obtained from an almost surely convergent subsequence of the sums. By \eqref{pinlaw} the same convergence in probability holds for the two outputs. Their squared sums differ by at most the variation of $Y^1-Y^2$ times the largest absolute increment of $Y^1+Y^2$. This tends to zero almost surely. Hence $V(Y^1)=V(Y^2)$ almost surely for each $t>0$.

\step{Return to the independent inputs}
For a fixed endpoint $y$, \eqref{envelope} in original units bounds the change from $R^i(y)$ below by $-u(t)Z_J$ and above by
\begin{equation*}
 u(t) Z_J+\sup_x\left\{R^i(x)-R^i(y)-\frac{b u(t)}{2 w(t)}|x-y|\right\}\,.
\end{equation*}
The latter supremum tends to zero almost surely by continuity and sublinearity, since the coefficient tends to infinity. Thus $Y^i-R^i$ tends to zero in probability at each fixed site, including the pin correction. For each fixed $j$ the difference of the two $S_j$ for input and output tends to zero in probability. The error of approximating $V$ by $S_j$ has the same law at each $t$ and at the input. Taking $j$ large first, then $t$ small, proves $V(R^1)=V(R^2)$ almost surely. By independence this random variable is deterministic.

Stationarity of the increments makes its value a function of the interval length. This function is additive and nonnegative by additivity of quadratic variation, hence equals $D$ times length. For each fixed base, take a single event for rational lengths and use continuity of the bracket. If $D=0$, the continuous martingale is constant by \citet[Theorem 6.14]{Eth} applied to its stopped square. Lemma~\ref{positive} excludes this. For $D>0$, L\'evy's characterization \citep[Theorem 7.19]{Eth} gives Brownian increments from every fixed base. Taking the base to the left of a given finite list including zero identifies the pinned two-sided law.
\end{proof}
