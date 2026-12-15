
\section{Determination of the two units}\label{sec:units}
Put $c=\sqrt{D/2}$ and $S_{s,t}=K_{s,t}/c$. For this section let $u=u(t)/c$ and $w=w(t)$, so that $\widehat S_t(x,y)=S_t(wx,wy)/u=\widehat K_t(x,y)$. Let $B_a(x)=B(x)+ax$, independently of $S$. By Proposition~\ref{brown} and \eqref{pinlaw}, $\pin S_t B\law B$.

\begin{lemma}\label{cost}
For a normalizing pair $(u,w)$ let $H=\sqrt w/u$. In the normalized coordinates consider input $HB+\phi$ where $\phi$ is deterministic with Lipschitz constant at most $b/4$. For $H\leq H_0<\infty$, for either $\widehat S_t$ or its transpose, the absolute change from input to output and the distance of every maximizing start from the endpoint, maximized over a given unit interval of endpoints, have all moments bounded in terms of $H_0,b$ and the constants in \eqref{boxes}.
\end{lemma}
\begin{proof}
By \eqref{envelope}, after subtracting the input at the endpoint, the diagonal gives a lower trial $-Z_J$ and a trial at distance in $[j,j+1]$ is at most
\begin{equation*}
 Z_J+H_0 W_j-bj/4\,,
\end{equation*}
where $W_j$ is the oscillation of $B$ on the enlargement of $J$ by $j+1$ on each side. The reflection principle \citep[Theorem 4.9]{Eth} gives $\|W_j\|_p\leq C_p\sqrt{1+j}$ for $p\geq1$. Hence $\sup_j(H_0 W_j-bj/8)$ has every moment, by summing $C_p(1+j)^{p/2}(z+j)^{-p}$ for arbitrarily large $p$ and $z\geq1$. The remaining $bj/8$ bounds the distance.
\end{proof}

\begin{lemma}\label{unitscompare}
At small durations $u\asymp\sqrt w$.
\end{lemma}
\begin{proof}
By \eqref{mc} and Brownian invariance, $\E(S_t B)(0)$ is additive in $t$. At the cut, subtract the height at zero and use the independence of the next slab. The expectation exists and is locally bounded by Lemma~\ref{cost} with $H_0$ allowed to depend on a compact range of positive times. Thus it is $g_0t$. In normalized units the trials at $x=\pm1$ give
\begin{equation*}
 g_0t/u\geq H\,\E\max\{B(-1),B(1)\}-C\,.
\end{equation*}
The expectation on the right is positive. By \eqref{rough}, $H$ is bounded above at small times.

It remains to bound it below under the first test of hypothesis 5. Suppose $H\to0$ along a sequence. Write $V_t(y)=\sup_x\widehat S_t(x,y)$ and $Y_t=\widehat S_t(HB)$. For fixed $y$ the difference $V_t(y)-Y_t(y)$ tends to zero in probability and in first moment by compact restriction and Lemma~\ref{cost}. The pinned increments of $Y_t$ have law $HB$. Thus $V_t(y)-V_t(0)\to0$ in probability at every fixed $y$. All marginal laws of $V_t$ are tight with uniformly bounded second moments, and their mean tends to zero by $g_0t/u\to0$. Pass to a limit of the law at zero. For fixed $r$, the law of $(V_t(0),V_t(3r))$ has distance at most $C_m r^{-m}$ from the product in $\bl$, by the restricted supremum argument of Lemma~\ref{positive}. The limit is supported on the diagonal, so sending $r\to\infty$ makes its common marginal deterministic, hence zero. This contradicts $\PP\{V_t(0)\geq c'\}\geq c'$ for the constant $c'$ in the first test.
\end{proof}

\begin{lemma}\label{drift}
There exists a function $g$ on $\R$ such that for all $a\in\R$ and $t>0$,
\begin{equation}\label{tilted}
 \pin S_t B_a\law B_a\,,\qquad \E(S_t B_a)(0)=t g(a)\,.
\end{equation}
\end{lemma}
\begin{proof}
Fix $a$ and first take $t$ small enough for $|a|w/u\leq b/4$, possible by Lemma~\ref{unitscompare}. Fix a block length $l>0$ and $L=nl$. Under the zero-drift law put $Y=S_t B$. Two densities of mass one are
\begin{equation*}
 Z_{\rm in}=\exp\big(a B(L)/2-a^2L/4\big)\,,\qquad
 Z_{\rm out}=\exp\big(a(Y(L)-Y(0))/2-a^2L/4\big)\,.
\end{equation*}
Indeed exponential weighting of a variance-two Brownian increment adds drift $a$ on its interval, by the Cameron--Martin formula \citep[Theorem 4.44 and Exercise 4.29]{Hai}. Under $Z_{\rm out}$ the $n$ successive output increment paths on blocks of length $l$ are independent Brownian blocks with drift $a$. Under $Z_{\rm in}$ the input has this drift on $[0,L]$ and constant deterministic shift outside it. In the latter law the expected absolute log ratio of the densities is at most a constant $C(a,t)$ by Lemma~\ref{cost} at $0,L$. Consequently for every event $E$ and $M>0$,
\begin{equation*}
 \E[Z_{\rm in}\ind_E]\leq e^M\E[Z_{\rm out}\ind_E]+C(a,t)/M\,.
\end{equation*}
For a bounded continuous test of one output block the empirical average converges in probability under $Z_{\rm out}$ to its Brownian expectation, by the variance bound for independent bounded variables. The last display transfers this convergence to $Z_{\rm in}$ by first sending $n$ to infinity. The means converge too. On blocks at distance $d$ from both ends, changing to drift on the whole line preserves the output increments except with probability tending to zero as $d\to\infty$, uniformly in $n$, by applying Lemma~\ref{cost} to both inputs. The fraction of remaining blocks tends to zero at fixed $d$. Translation invariance gives the same full-drift law on every block, proving the first equality of \eqref{tilted} at these times.

For larger $t$ split it into equal small durations and apply \eqref{mc}. Interchanging suprema is valid even before finiteness, and each successive output is finite and integrable at zero with the prescribed pinned law. This gives both invariance and additivity of the means for all times. Their bounds at small times in Lemma~\ref{cost} give the second equality.
\end{proof}

\begin{proposition}\label{power}
There are real $g_0,g_1$ and $\kappa>0$ such that
\begin{equation}\label{current}
 g(a)=g_0+g_1a+\kappa a^2/4\,.
\end{equation}
At small times $u\asymp t^{1/3}$ and $w\asymp t^{2/3}$.
\end{proposition}
\begin{proof}
In normalized coordinates set
\begin{equation*}
 F_t(z)=\frac{t}{u}g(uz/w)
       =\E\sup_x\{H B(x)+zx+\widehat S_t(x,0)\}\,.
\end{equation*}
For $0<t<t_1$ with $t_1$ small, $H$ lies in a fixed compact subinterval of $(0,\infty)$. We prove
\begin{equation}\label{smoothcurrent}
 \sup_{|z|\leq b/8}\sum_{j=0}^3|F_t^{(j)}(z)|\leq C\,,\qquad
 F_t''(0)\geq c_1>0\,.
\end{equation}
Here and in the rest of the proof of the theorem, constants may depend on the fixed limit. We give uniformity over the cluster pairs at the end.

\step{The upper bound}
Restrict first to $[-L,L]$, $L\geq1$. On this interval the same formula gives the following density adding $zx$ to $HB$
\begin{equation*}
 \exp\left(\frac{z(B(L)-B(-L))}{2H}-\frac{Lz^2}{2H^2}\right)\,.
\end{equation*}
Dividing its derivative of order $j$ by the density gives a polynomial in the centered Gaussian increment under the tilted law, of second norm at most $C_j L^{j/2}$ by scaling. This justifies differentiation on the compact interval, using Gaussian moments and the moment bounds of Lemma~\ref{cost} for the maximum, also with the restriction. Use the density on $[-2L,2L]$ for the difference of the maxima at the two cutoffs. The probability they differ under each tilt $|z|\leq b/8$ is at most $C_mL^{-m}$ for every $m$ by Lemma~\ref{cost}. Their fourth moments are bounded. H\"older's inequality thus bounds the differentiated difference by $C_{j,m} L^{j/2-m/4}$. Summing on dyadic $L$ proves the uniform bounds and convergence of derivatives.

\step{The lower bound}
This argument uses the contraction of the perturbation in \citet[Lemma with label \texttt{lem:ct}]{U}. Let $\psi(x)=[x]_1$. In a symmetric second difference at zero, replacing $zx$ by $z\psi(x)$ can only decrease the difference. Indeed the sum of the two maxima at opposite signs is the supremum over two starts of the sum of their untilted scores plus $|z|$ times the absolute difference of the perturbing function at the two starts. Now write
\begin{equation*}
 HB(x)=B^\perp(x)+G\psi(x)\,,\qquad G=H(B(1)-B(-1))/2\,.
\end{equation*}
The residual is independent of $G$ by zero covariance, and $G$ has variance $H^2$. For the clipped direction, before averaging $G$ we have a convex 1-Lipschitz function
\begin{equation*}
 f(z)=\E\sup_x\{B^\perp(x)+z\psi(x)+\widehat S_t(x,0)\}\,.
\end{equation*}
It is finite by Lemma~\ref{cost} and the bounded perturbation. The trials at $1,-1$ give $f(M),f(-M)\geq M-C$ for $M>0$, while $f(0)\leq C$. For $0<e<1$ the difference quotient $D_e(x)=(f(x+e)-f(x))/e$ is nondecreasing. At $x\geq M+1$ it is at least $1/2$ and at $x\leq-M-1$ it is at most $-1/2$, by comparison with secants to zero for a fixed large $M$. The clipped mean $F(z)=\E f(G+z)$ is smooth by the normal density and the linear growth of $f$. Differentiating the translated density gives
\begin{equation*}
 \frac{F'(e)-F'(0)}e=\frac{\E[G D_e(G)]}{H^2}\geq c_2>0\,.
\end{equation*}
Indeed twice the numerator is the expectation of $(G-G')(D_e(G)-D_e(G'))$ with $G'$ an independent copy. This product is nonnegative, and on $G\geq M+1$, $G'\leq-M-1$ it is at least $2M$. The event has uniformly positive probability since $H$ lies in a fixed compact subinterval of $(0,\infty)$. Letting $e\downarrow0$ bounds $F''(0)$ from below. Divide the contraction inequality by $z^2$ and let $z\to0$ to obtain \eqref{smoothcurrent}.

It follows that $g''(0)>0$ and $c_1\leq tu g''(0)/w^2\leq C$. Lemma~\ref{unitscompare} now gives the powers of the two units. For fixed $a$ use Taylor's formula for $F_t(wa/u)$ to obtain
\begin{equation*}
 g(a)=g(0)+g'(0)a+\frac12 g''(0)a^2+
 O\left(\frac{|a|^3w^3}{t u^2}\right)\,.
\end{equation*}
The error is $O_a(t^{1/3})$. Let $t\downarrow0$ and put $\kappa=2g''(0)$.
\end{proof}

To normalize the mean in \eqref{current} define
\begin{equation}\label{P}
 P_{s,t}(x,y)=S_{s/\kappa,t/\kappa}
 \left(x-\frac{g_1s}{\kappa},y-\frac{g_1t}{\kappa}\right)
 -\frac{g_0(t-s)}{\kappa}\,.
\end{equation}
The field $P$ has translation invariance, independent slabs and \eqref{mc}. For every $a$ and $t>0$,
\begin{equation}\label{Pcurrent}
 \pin P_t B_a\law B_a\,,\qquad \E(P_tB_a)(0)=ta^2/4\,,
\end{equation}
by \eqref{tilted} and the output displacement $-g_1t/\kappa$. Indeed the expected output at $y$ differs from that at zero by $ay$, so this displacement cancels the linear term in \eqref{current}. We will remove $g_0,g_1$ using the large-time part of \eqref{rough}. The comparison uses only small and bounded durations.

\begin{lemma}\label{standard}
On each $0<h\leq T<\infty$, \eqref{boxes} holds for $P$ with $u=h^{1/3}$ and $w=h^{2/3}$, with constants allowed to depend on $T$. The lower bound holds on $|x-y|\leq M$ for each fixed $M<\infty$, with constants depending also on $M$. At sufficiently small $h$, \eqref{mix} holds for $P$ with these units, possibly with smaller $\alpha$.
\end{lemma}
\begin{proof}
On this range the original units for $S$ are comparable to the new ones at the corresponding times by Proposition~\ref{power} and local boundedness in both directions. The displacement of the frame is bounded in the new spatial unit. Cover new unit boxes by boundedly many old ones for the upper bound. For the lower bound split into $j$ equal durations along each straight segment. The normalized displacement of each part in the old coordinates is at most $C_T(M+1)j^{-1/3}$, so fix $j$ making this at most two. The prescribed endpoints of each part range in boundedly many boxes in the smaller units as the original endpoints range in one box. Sum the lower trials by \eqref{mc}. For \eqref{mix} the terminal sites in the old units stay separated by at least $3c_T r$. A section of radius $r^{\alpha/2}$ in the new units, including the change of frame, fits inside radius $(c_T r)^\alpha$ in the old units for large $r$. Restricting, translating and multiplying the scores by bounded factors changes bounded Lipschitz distance at most by a bounded factor.
\end{proof}
