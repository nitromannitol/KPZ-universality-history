
\section{The width defined by a support line}\label{sec:width}
For a slope $d\in P$ and a time $t\geq1$ define the deficit, the length of its sublevel interval and the width by
\begin{equation}\label{width}
 \psi_d(y)=b(d)+dy-f(y)\,,\qquad
 \ell_d(s)=|\{y\in[-1,1]:\psi_d(y)\leq s\}|\,,\qquad
 w_t(d)=t\ell_d\left(\frac{\sqrt{w_t(d)}}t\right)\,.
\end{equation}
Use the positive solution. Contraction towards a contact gives $\ell_d(Cs)\leq C\ell_d(s)$ for $C\geq1$. Thus the ratio of the right side of the last equation to the left, on multiplying the trial width by $B\geq1$, is reduced by a factor at least $\sqrt B$. The ratio is continuous since positive sublevels have boundaries of zero length and $f$ is continuous on the closed interval by concavity and upper semicontinuity. The bounds $\ell_d(s)\geq c\min(s,1)$ by interior Lipschitz continuity and $\ell_d(s)\leq2$ give existence, uniqueness and $c\leq w_t(d)\leq2t$. The width is continuous, nondecreasing in $t$ by contraction, with $w_t(d)/t$ nonincreasing by testing proportional widths.

If $w=w_t(d)$, $v\in I_d$ and $|e-d|\leq c_0/\sqrt w$ for small $c_0$, then
\begin{equation}\label{nearwidth}
 w_t(e)\asymp w\,,\qquad
 \sup_{z\in I_e}t|z-v|\leq Cw\,,\qquad
 0\leq b(e)-b(d)+(e-d)v\leq C |e-d|w/t\,.
\end{equation}
Here $\asymp$ means two inequalities up to positive constant factors. Indeed outside $|y-v|\leq w/t$ we have $\psi_d(y)\geq |y-v|/\sqrt w$, by convexity from the boundary of the sublevel. Thus no contact for $e$ is outside, giving the last two comparisons. The old sublevel lies inside the one at $e$ with double budget. The new one at the original budget has length at most $Cw/t$ by the same linear penalty. Contraction and the ratio test give the first comparison.

\begin{proposition}\label{affwidth}
With high probability for every $0\leq s<u\leq N$, $t=u-s\geq1$, $|x|,|y|\leq N$, $d\in P$ and both orientations,
\begin{equation}\label{afflog}
 |H^d_{s,u}(y)-dy-tb(d)|+|U^d_{s,u}(x)-tb(d)|\leq L_N\sqrt{w_t(d)}\,.
\end{equation}
Also for every path of duration $h\leq t$ in the box with displacement $z$ and reward $S$, for $v\in I_d$,
\begin{equation}\label{loglinear}
 S-hb(d)-dz\leq L_N\sqrt{w_t(d)}-c\frac{|z-vh|}{\sqrt{w_t(d)}}\,.
\end{equation}
Uniformly over $P$ for $t\geq1$,
\begin{equation}\label{widthlower}
 w_t(d)\geq c\sqrt t\,(\log(2+t))^{-C}\,.
\end{equation}
\end{proposition}
\begin{proof}
\step{Concentration around the mean}
We give the iteration because a fixed power loss would affect the estimates below. Use integer times up to $M=N^8$ and $J=\lceil10\log\log N\rceil$ nested reductions of compact slope intervals $P_0\supset\cdots\supset P_J\supset P$ in $\bD$, with margins at least $c/J$, keeping $P_J$ fixed. At step $i$ use, at each $1\leq t\leq M$ and $d\in P_i$, with failure at most $p_i$,
\begin{equation}\label{affit}
 |Z_t|\leq a_i\sqrt{w_t(d)}+\delta_i t\,,\qquad
 Z_t=H_t^d(0)-tb(d)\,.
\end{equation}
Start with $a_0=N^{12}$, $\delta_0=N^{-3}$, $p_0=\exp(-(\log N)^5)$ by \eqref{word}. Throughout $1\leq a_i\leq N^{12}$, $\delta_i\leq1$. The means $m_t=\E Z_t$ are superadditive by optimizing in the later slab and using the mean at the selected start in the independent earlier slab. They satisfy
\begin{equation*}
 -C\sqrt{t\log(2+t)}\leq m_t\leq0\,.
\end{equation*}
Indeed for the lower bound test a nearest displacement to a contact times $t$ by Proposition~\ref{rough}, using staying on absence. For the upper bound use the law of $U_t^{-d}$ from Section~\ref{sec:model}, which dominates $H^d_t(0)-C$ in distribution, and superadditivity.

Take $d\in P_{i+1}$ and $v\in I_d$. Set $w=w_t(d)$, $\theta=c/(J\sqrt w)$ and $A=a_i\sqrt w+\delta_i t$. By translation use \eqref{affit} for $d\pm\theta$ on all integer subintervals up to $t$ with every terminal in $[-N^{30},N^{30}]$. The smaller widths there are at most $Cw$ by \eqref{nearwidth}. For any path there of duration $h\leq t$ and displacement $z$ this gives
\begin{equation*}
 S-hb(d)-dz\leq C A-\theta|z-hv|\,.
\end{equation*}
Round the two times outwards, using waiting and paying $O(1)$ in the plane. The constant is absorbed since $A\geq c$. Splitting at a visit and summing the two bounds shows that all maximizing paths to zero from the affine line stay in the strip of radius $D=C' A/\theta$ about the line of velocity $v$ through the terminal. We use \eqref{affit} also at $d$, and the word bound for leaving the window.

Repeat at a terminal at distance $\lceil 4D+2\rceil$ at the same time. Since $D\leq N^{22}$ for large $N$, the same window suffices. The restricted variables agree with the full ones except with probability at most $N^{C_1}p_i$ by a union bound. After affine subtraction the restricted variables are independent with the same law. Assign them zero on absence. By \eqref{logincrement} their difference is at most
\begin{equation*}
 E_i(t)=(\log N)^{C_2}\sqrt{A\sqrt w}
\end{equation*}
outside that failure bound, increasing $C_1$ and using the stronger exponent six in Proposition~\ref{preinc}. We included the factor $\sqrt J$ in the logarithm. Imposing that one variable lies beyond the median on the opposite side bounds the probability of a deviation by more than $E_i(t)$ from a common median by twice the same bound. This gives concentration of $Z_t$ at that median. Its absolute value as a center is polynomially bounded by \eqref{word} and this agreement. By Cauchy--Schwarz the center can therefore be replaced by $m_t$ at a cost of at most $2E_i(t)$ in the threshold.

\step{Improving the mean}
For $2t\leq M$ we have $0\leq m_{2t}-2m_t\leq C E_i(t)$. Indeed in composing, take the maximum error about $m_t$ of the earlier affine profile at all potential intermediate sites. The first moment of that maximum is bounded by the concentration just proved and a union bound on the same window. For sites outside the window the resulting error is negligible by the word bound for the whole path and Cauchy--Schwarz. Telescope $m_t/t$ along doubling until the last length in $[M/2,M]$. The two terms in the estimate of $E_i(2^jt)$ grow at most as $2^{j/2}$ and $2^{3j/4}$, since $w_{2^jt}\leq2^jw_t$. The rough mean bound at the last length gives
\begin{equation*}
 -m_t\leq C(\log N)^{C_2}\left(\sqrt{a_i}\sqrt w+\sqrt{\delta_i t}\,w^{1/4}\right)+C N^{-3}t\,.
\end{equation*}
With $2\sqrt{\delta_i t}\,w^{1/4}\leq\delta_i t+\sqrt w$ we obtain \eqref{affit} at the next step with
\begin{equation*}
 a_{i+1}=(\log N)^{C_3}\sqrt{a_i}\,,\qquad
 \delta_{i+1}=(\log N)^{C_3}\delta_i\,,\qquad p_{i+1}=N^{C_4}p_i\,.
\end{equation*}
All powers are fixed independently of the step. Thus $a_J\leq(\log N)^{2C_3+1}$, $\delta_J\leq N^{-2}$ and $p_J\leq\exp(-2(\log N)^4)$. Apply a union bound on a polynomial grid as in Proposition~\ref{preinc}, using \eqref{nearwidth} to extend in slope. Monotonicity in the duration at either end and comparability of the widths at comparable times allow rounding the times in both directions. Use the word estimate for times below three. Section~\ref{sec:model} gives the other orientations and free scores. This proves \eqref{afflog}. The same two slope tests as before, now with $\theta=c/\sqrt w$, give \eqref{loglinear}, using a fixed enlargement of the slope interval. All estimates allow one-sided limits.

\step{Changing the speed of the clocks}
Fix $d,t,v$ as in the statement with $t$ large, use $N=\lceil 100(1+t)\rceil$ and write $w=w_t(d)$. Take a fixed logarithmic power $L$ large enough for \eqref{afflog} and \eqref{loglinear}, including a fixed enlargement of the box for \eqref{word}. Set
\begin{equation*}
 \delta=(tLw)^{-1/2}\,,\qquad t'=(1+\delta)t\,.
\end{equation*}
Restrict the free score $U_t^d(0)$ to paths staying in $|x-(1+\delta)vs|\leq C Lw$ at times $s\in[0,t]$. At intensity $1+\delta$ in the strip this restricted score has the ordinary law at time $t'$ in the strip with velocity $v$. There all optimizers stay in the strip with high probability by splitting at every visit and using \eqref{afflog}, \eqref{loglinear} and $w_{t'}\leq2w$. Hence the restricted score at increased intensity is at least $t'b(d)-2L\sqrt w$ with high probability.

At ordinary intensity the restricted score is at most $tb(d)+L\sqrt w$ with high probability. This event still has probability tending to one at increased intensity. Indeed the number $k$ of marks in the strip has ordinary mean $V\leq C' t Lw$, and the likelihood ratio $(1+\delta)^k e^{-\delta V}$ has second moment $e^{\delta^2 V}\leq e^{C'}$. Use Cauchy--Schwarz on the complement. Thus $\delta t\leq\delta tb(d)\leq 3 L\sqrt w$, proving \eqref{widthlower}.
\end{proof}

\begin{corollary}\label{cfirst}
The function $f$ has locally H\"older continuous derivative of every exponent less than $1/2$ on $(-1,1)$.
\end{corollary}
\begin{proof}
For small $s>0$ choose $t$ by $s=\sqrt{w_t(d)}/t$, which decreases continuously to zero. Then $\ell_d(s)=s\sqrt{w_t(d)}$, $t=\sqrt{w_t(d)}/s\leq 2/s^2$. By \eqref{widthlower} we have $\ell_d(s)\geq c_\eps s^{2/3+\eps}$ for every fixed $\eps>0$. For $x\leq y$ in a compact interior interval, with respective supports $p>q$, take $d=(p+q)/2$. All these slopes lie in a compact subinterval of $\bD$ by Proposition~\ref{barrier}. Comparing with the supports at $x,y$ on the two outer intervals gives $\ell_d(s)\leq y-x+4s/(p-q)$. This excludes $x=y$ on taking $\eps<1/3$. At small separations choose $s$ by $c_\eps s^{2/3+\eps}=2(y-x)$. The resulting exponent $1/(2/3+\eps)-1$ tends to $1/2$.
\end{proof}

