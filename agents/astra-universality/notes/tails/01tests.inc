\section{Tests at one slope}\label{tests}
Write $[s,i]=(i,s-i)$ for a site in $\Z^2$. A step increases time $s$ by one and station $i$ by zero or one. Take independent copies of a real reward $\eta$ at the sites. Fix one of the two operations
\begin{equation*}
 \agg_j b_j=\max_j b_j\qquad\text{or}\qquad
 \agg_j b_j=\log\sum_j e^{b_j}\,.
\end{equation*}
Both give $-\infty$ on the empty list. The second operation gives the positive-temperature polymer, with the inverse temperature absorbed into the rewards. Let $G(U,V)$ be $\agg$ applied to the sums of the rewards over paths from $U$ to $V$, counting departures. The \textbf{open score} $G^\circ(U,V)$ omits both endpoints.

For $h\geq1$ integral put $G_h(j)=G([0,0],[h,j])$ and define the pressure by
\begin{equation}\label{press}
 P(l)=\sup_{h\geq1}\frac1h\E\agg_j\{G_h(j)+lj\}\qquad(l\in\R)\,.
\end{equation}
We assume, as $u\to\infty$, that
\begin{equation}\label{tails}
 \PP(\eta>u)=o(u^{-5})\,,\qquad S(u):=\PP(\eta<-u)=O(u^{-5/2})\,.
\end{equation}
Fix a slope $m$ and $v\in(0,1)$ such that
\begin{equation}\label{contact}
 P(m)>\E\eta+\max(m,0)\,,\qquad q(b):=P(m+b)-P(m)-vb\geq0\quad (b\in\R)\,.
\end{equation}
Use the following centering and finite scales, putting $U=[s,i]$, $V=[t,j]$,
\begin{align}
 K(U,V)&=G(U,V)+m(j-i)-(t-s)P(m)\,,\nonumber\\
 K_h(j)&=G_h(j)+mj-hP(m)\,,\quad
 b_h=\min_{0\leq j\leq h}\E\negp{K_h(j)}\,,\nonumber\\
 a_T&=T^{1/3}+\max_{1\leq h\leq T}b_h\,,\qquad T=1,2,\ldots\,.\label{height}
\end{align}
Here $x_-=\max(-x,0)$. Put $K^\circ$ for $K$ with $G^\circ$ in place of $G$.

\subsection{The row}
Take a random potential $H$ up to a common additive constant, with stationary differences on the lattice. Differences on each row $t$ are independent of the rewards at times less than $t$. Assume
\begin{align}
 H_s(i)&=\eta_{[s,i]}+\agg\big(H_{s+1}(i),H_{s+1}(i+1)\big)\,,\label{rec}\\
 \E[H_s(i)-H_t(j)]&=(t-s)P(m)-m(j-i)\,.\nonumber
\end{align}
For $r>0$ use linear interpolation to define the reflected row
\begin{equation*}
 X_r(k/r)=\frac{H_0(-k)-H_0(0)+mk}{\sqrt r}\qquad(k\in\Z)\,.
\end{equation*}
For some $p>2$ require
\begin{equation}\label{moment}
 \sup_{k\in\N,\,k\geq1}\E|X_k(1)|^p<\infty\,,\qquad
 \liminf_{k\to\infty}\E |X_k(1)|>0\,.
\end{equation}
Use one of the two following tests.
\begin{enumerate}
 \item[\textbf{I.}] Every limit of $X_r$ as $r\to\infty$ is a two-sided Brownian motion with deterministic variance rate. The rate may depend on the subsequence. Also either $\liminf_T b_T^*/T^{1/3}>0$, where $b_T^*=\max_{h\leq T}b_h$, or
 \begin{equation}\label{sym}
  q(b)+q(-b)\geq c b^2\quad\text{for all sufficiently small }b>0
 \end{equation}
 with some $c>0$.
 \item[\textbf{II.}] For some $0<c<C$,
 \begin{equation}\label{bilat}
 c b^2\leq q(b)\leq C b^2\quad\text{for all sufficiently small }|b|\,.
 \end{equation}
 For every finite list $x_1,\ldots,x_l\leq y<z$ and real $p_i,c',d'$ put
 \begin{equation*}
  M_r(u)=\max\big(\{u\}\cup\{X_r(x_i)-X_r(y)+p_i:1\leq i\leq l\}\big)\,.
 \end{equation*}
 Require the prediction test
 \begin{equation}\label{prediction}
   \lim_{r\to\infty}\E\big[(X_r(z)-X_r(y))(M_r(c')-M_r(d'))\big]=0\,.
 \end{equation}
\end{enumerate}
Weak convergence of continuous functions always refers to uniform convergence on compact sets. The second test involves only means and the behavior of the pressure at $m$. The choice of \textbf{I} allows a lower test in place of two-sided pressure bounds when a spatial Brownian approximation is already available.

\subsection{Conclusion}
The pressure and row determine the following deterministic units,
\begin{align}
 D_T&=\E X_{a_T^2}(1)^2\,,&
 Q_T&=\frac{2T}{a_T}q(1/a_T)\,,\nonumber\\
 B_T&=(D_T^2 Q_T/2)^{1/3}\,,&
 R_T&=2B_T^2/D_T\,,\qquad
 h_T=a_T B_T\,,\quad w_T=a_T^2 R_T\,.\label{units}
\end{align}
If a quantity is undefined or nonpositive at a finite index then use one for it. Give $[s,i]$ coordinates $((i-vs)/w_T,s/T)$ and use the analogous coordinates for $V$. Write $L_T^\circ$ for $K^\circ(U,V)/h_T$ in these variables on $\D=\{(x,s,y,t)\in\R^4:s<t\}$. Interpolate first on each spatial grid and then in each time, assigning zero for infeasible corners. We use $\DL$ in the normalization of \citet[Definition 10.1 and Theorem 10.9]{DOV}.

\begin{theorem}\label{row}
Assume \eqref{tails}, \eqref{contact}, the row hypotheses \eqref{rec} and \eqref{moment} with their accompanying conditions, and \textbf{I} or \textbf{II}. Then $a_T^2=o(T)$. Tightness of $K^\circ/a_T$ in time units $T$ and moving space units $a_T^2$ is equivalent to
\begin{equation}\label{opentest}
  T a_T^2 S(\eps a_T)^2\longrightarrow0\qquad(\eps>0)\,.
\end{equation}
Under \eqref{opentest} the unmodified $D_T,Q_T$ are bounded above and bounded away from zero for large $T$. For each $u>0$,
\begin{equation}\label{ratios}
 \frac{h_{\lfloor uT\rfloor}}{h_T}\longrightarrow u^{1/3}\,,\qquad
 \frac{w_{\lfloor uT\rfloor}}{w_T}\longrightarrow u^{2/3}\,.
\end{equation}
Jointly in $C(\D)\times C(\R)$,
\begin{equation}\label{joint}
 \left(L_T^\circ,\, B_T^{-1}X_{a_T^2}(R_T\cdot)\right)\tod(\DL,B)\,,
\end{equation}
where the row is sampled independently of the field and $B$ is an independent two-sided Brownian motion of variance rate two. All choices of counting the two endpoints have the same joint limit on each fixed finite set of pairs of time layers in the rescaled coordinates, locally uniformly in both spatial variables. For each choice counting at least one endpoint, tightness and convergence on $C(\D)$ are both equivalent to
\begin{equation}\label{closedtest}
  T a_T^2 S(\eps a_T)\longrightarrow0\qquad(\eps>0)\,.
\end{equation}
If $q(b)\sim Q b^2/2$ as $b\to0$ and $\E X_r(1)^2\to D$ as $r\to\infty$, where $0<Q,D<\infty$, one can use
\begin{equation}\label{fixed}
 h_T=B_* T^{1/3}\,,\qquad w_T=\frac{2 B_*^2}{D} T^{2/3}\,,\qquad B_*=(D^2 Q/2)^{1/3}
\end{equation}
in the field limit. In this case \eqref{opentest} says $S(u)=o(u^{-5/2})$ and \eqref{closedtest} says $S(u)=o(u^{-5})$.
\end{theorem}

\noindent\proved This status applies to the theorem as an implication and to each assertion and step of its proof. A model application requires verification of the inputs.

The proof uses the strip and median arguments of \citet[Section with label \texttt{pc:scale}]{U}. We give the details needed for the asymmetric tails. Our estimate for restoring a lower cutoff uses two ways to exchange axial steps and a cost for long straight runs. This permits $\PP(\eta<-u)$ of order $u^{-5/2}$ in the estimates at fixed endpoints. The open convention and its use at a time cut follow \citet[Section 347]{Z}. We check the hypotheses of the planar invariance principle \citep[Theorem 1.1]{CLT}.

Under \textbf{I} we first compute the curvature of the mean score from a tilted Brownian input, before proving tightness of the score field. Splitting a slab then determines ratios of finite scales and produces two trials on opposite sides of the prescribed velocity. Under \textbf{II} we get these trials directly from the pressure. For continuity, a path of nearly optimal score must have a short prefix where the squared displacement divided by the duration is small. Otherwise summing the costs on disjoint intervals contradicts the lower bound for the whole path. Only comparison with constant multiples of this quadratic cost is needed.

\tableofcontents
