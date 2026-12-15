
\section{From free ends to prescribed pairs}\label{sec:bracket}
Two versions of the estimate will be needed. Here we give the comparison itself, including its dependence on a possible logarithmic loss. This permits a second use after obtaining the sharp spatial estimate.

\subsection{Two scales}
Fix $1\leq L\leq(\log t)^C$ with the exponent fixed. Write $w=w_L(t,d)$, $W=W_L(t,d)$ for the positive solution
\begin{equation}\label{Lwidth}
 w=t\ell_d(W/t)\,,\qquad W=L\sqrt w\,.
\end{equation}
Thus $w_1(t,d)=w_t(d)$. The comparisons \eqref{nearwidth} apply with $c_0 W/w$ as the allowed slope change, by the same proof. The linear lower bound on the deficit outside $|y-v|\leq w/t$ now has coefficient $W/w$. Sublevels at fixed multiples of the budget remain a fixed distance from the boundary for large $t$ since $W/t\to0$ uniformly and the contact graph over $P$ is compact in the interior.

For prescribed velocities use the symmetric second difference as in \citet[equations \texttt{intro:second} and \texttt{u:width}]{AP}. Put
\begin{align}
 g_v(u)&=f(v)-\frac{f(v-u)+f(v+u)}2\,,\qquad
 p_v(u)=\frac{f(v+u)-f(v-u)}{2u}\,,\nonumber\\
 Q_L(t,v)&=t g_v(u)=L\sqrt{t u}\,,\qquad u>0\,.\label{Q}
\end{align}
For $v\in V$ use a fixed compact enlargement for the velocities $v\pm u$. The equation has a unique solution for large $t$. Indeed $g_v$ is convex and nondecreasing for $u\geq0$ with $g_v(0)=0$. Hence $g_v(u)/\sqrt u$ grows strictly where positive. Write $b_0=\max I_0<1$. By Proposition~\ref{barrier} the only possible nontrivial linear intervals are in $[-b_0,b_0]$. Thus at $u=(b_0-|v|)^++c$, with $c>0$ sufficiently small, $g_v(u)$ is positive uniformly over $V$. This choice also keeps $v\pm u$ in the interior. Continuity gives the assertion. Write $Q_t(v)=Q_1(t,v)$.

For $p=p_v(u)$ and $\lambda=g_v(u)/u$, by the two secants and concavity,
\begin{equation}\label{secant}
 |p-f'(v)|\leq\lambda\,,\qquad
 f(v+z)-f(v)-pz
 \begin{cases}
 \in[-\lambda |z|,\lambda|z|]&(|z|\leq u)\,,\\
 \leq-\lambda |z|&(|z|\geq u)
 \end{cases}
\end{equation}
whenever $v+z$ belongs to the domain. The secant slope belongs to a compact subset of $\bD$ by the mean value theorem. Thus $0\leq\psi_p(v)\leq g_v(u)$, and the sublevel at $3g_v(u)$ contains $[v-u,v+u]$ and has length at most $6u$. The ratio comparison in Section~\ref{sec:width} gives
\begin{equation}\label{QW}
 W_L(t,p)\asymp Q_L(t,v)\,,\qquad w_L(t,p)\asymp tu\,,\qquad
 tu\geq c\sqrt t\,(\log t)^{-C}\,.
\end{equation}
The last assertion uses \eqref{widthlower}. In each of $Q_L,W_L$, multiplying $L$ by $B\geq1$ gives a factor in $[B,B^2]$. Multiplying $t$ by $B\geq1$ gives a factor in $[1,\sqrt B]$. For $W_L$ use contraction and the ratio test. For $Q_L$ use $g_v(Bu)\geq B g_v(u)$ when defined, or decrease the trial radius by $B$ for the lower time comparison.

We record two comparisons used below. First for $y,v$ in a compact interior interval,
\begin{equation}\label{triangle}
 Q_L(t,y)\leq C\big(Q_L(t,v)+L\sqrt{t |y-v|}\big)\,.
\end{equation}
To see this take $u$ from \eqref{Q} and $u'=4(u+|y-v|)$. If $u'$ exceeds a fixed interior margin, then use $Q_L\leq C L\sqrt t$. Otherwise use
\begin{equation*}
 2g_v(u)=\int (u-|z-v|)^+\,\sigma(\dd z)\,,\qquad \sigma=-\dd f'\,,
\end{equation*}
by integration of the monotone derivative. The weight at $y,u'$ dominates the one at $v,u$ multiplied by $(u'-|y-v|)/u\geq\sqrt{u'/u}$. This proves \eqref{triangle}. Second, for each fixed $C_0$, on $\{\psi_d(y)\leq C_0 W/t\}$,
\begin{equation}\label{closecurv}
 Q_L(t,y)\leq C W\,,\qquad |f'(y)-d|\leq C (W/t)^{1/5}\,.
\end{equation}
For the first assertion $y$ is within $Cw/t$ of a contact. At distance $C_1 w/t$ to either side of $y$, the deficits are at least $(C_1-C)W/t$ by the linear penalty. Subtracting the middle deficit gives the comparison when $C_1$ is large. Again if this radius exceeds a fixed interior margin, then $w/t\geq c$ suffices. For the second assertion test the nonnegative deficit at distance $(W/t)^{4/5}$ to either side and apply Corollary~\ref{cfirst} with exponent $1/4$.

\subsection{Bracketing the starting column}
Fix a displacement $z\in\Z$, slope $d$ and a length $r\asymp w_L(t,d)$. Let $Q=L\sqrt r$, $\lambda=Q/r$, and assume
\begin{equation}\label{room}
 t\psi_d(y)\leq C_0 Q \quad\text{for } |ty-z|\leq c_1 r
\end{equation}
with the whole interval in the domain and $c_1>0$ fixed. This includes $z=tv$ with $r=tu$ and $d=p_v(u)$ by \eqref{secant}. It also includes the middle half of the displacement interval in \eqref{Lwidth} with $r=w$ and $c_1=1/4$.

\begin{lemma}\label{bracket}
For $1\leq B\leq t^{1/100}$ and large $t$, there are deterministic $e_-<d<e_+$ with $|e_\pm-d|\leq C B^2\lambda$ having the following property. Take a slab of duration $t$. Suppose the deviations from the affine planes for $H_t^e(z)$ at $e=d,e_-,e_+$ and for $U_t^e(0)$ at $e=d,d\pm c_2\lambda$ are at most $B W_L(t,e)$ each, with $c_2>0$ a sufficiently small fixed constant. Then
\begin{align}
 |K_t(0,z)-tb(d)-dz|&\leq C B^3 Q\nonumber\\
 &\quad+\max_{\pm}\max_{|j-z|\leq C B r}
 |H_t^{e_\pm}(j)-H_t^{e_\pm}(z)-e_\pm(j-z)|\,.\label{pointtransfer}
\end{align}
In particular a route exists. Constants may depend on $C_0,c_1$ and the width comparison factors.
\end{lemma}
\begin{proof}
For $G(e)=t(b(e)-b(d))+(e-d)z$ and $W_e=W_L(t,e)$ choose the slopes to satisfy
\begin{equation}\label{brackslope}
 G(e)>4B(W_e+W_d+Q)\,.
\end{equation}
For $e>d$ we have $G(e)\geq c_1(e-d)r-C_0Q$ by the left endpoint of \eqref{room}. Start at $e_0=d+C_3 B^2\lambda$ with $C_3$ sufficiently large. If \eqref{brackslope} fails at $e\geq e_0$, then $W_e\geq G(e)/(8B)$. At $l=8L^2/W_e$ the two extreme velocities of the sublevel for $e$ give
\begin{equation*}
 G(e+l)+G(e-l)-2G(e)\geq6W_e\,.
\end{equation*}
Indeed the two supporting tests together gain $l w_L(t,e)$ and lose at most $2W_e$. Also $l\leq e-d$ since $G(e)\geq c_1(e-d)r/2$ and $(e-d)^2r\geq C_3^2 B^4 L^2$. By convexity $G(e-l)\leq G(e)$. A step forward by $l$ thus increases $G$ by a factor at least $1+c/B$. The sum of all these steps is at most $C B^2 L^2/G(e_0)\leq C\lambda$. Throughout, the slopes lie within $t^{-1/8}$ of $d$ for large $t$, by \eqref{widthlower} and the bound on $B$. Since $G$ is bounded on this compact interval at fixed $t$, the iteration reaches \eqref{brackslope}. On the left use the right endpoint and step backwards.

Every maximizing start for $H_t^{e_+}(z)$ lies to the right of zero. Otherwise this height is at most $H_t^d(z)$, contradicting \eqref{brackslope}. For $e_-$ every such start lies to the left. If $Y$ is a maximizing end for $U_t^d(0)$, then $|Y-z|\leq C B r$ by testing the two perturbed slopes. Indeed the change of intercept about a contact costs at most $C Q$ by \eqref{nearwidth} with the new budget, and $z$ is within $C r$ of that contact displacement by \eqref{room} and contraction. Divide by $c_2\lambda$. If $Y\geq z$ exchange suffixes at a meeting to obtain
\begin{equation}\label{onecross}
 K_t(0,z)\geq K_t(0,Y)+H_t^{e_+}(z)-H_t^{e_+}(Y)\,.
\end{equation}
Use $e_-$ if $Y<z$. The slope error costs at most $C B^3Q$. Testing $U_t^d(0)$ at $z$ gives the upper bound.
\end{proof}

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1cm,y=.8cm,>=Stealth]
\foreach \x in {0,6}{\draw[gray] (\x,-1.45)--(\x,2);}
\draw[blue!60!black,very thick] (0,0)--(1.1,-.3)--(2.5,.6)--(4,.85)--(6,1.65);
\draw[very thick,dashed] (0,1.6)--(1.5,1.45)--(2.5,.6)--(3.7,-.45)--(6,0);
\draw[thick,dotted] (0,-1.25)--(2,.04)--(3.7,-.45)--(6,0);
\foreach \x/\y in {0/0,0/1.6,0/-1.25,6/0,6/1.65,2.5/.6}{\fill (\x,\y) circle (2.2pt);}
\node[left] at (0,0) {$0$};
\node[left] at (0,1.6) {start for $e_+$};
\node[left] at (0,-1.25) {start for $e_-$};
\node[right] at (6,0) {$z$};
\node[right] at (6,1.65) {$Y$};
\end{tikzpicture}
\caption{Bracketing starts for the target $z$, with time increasing to the right. In the case $Y\geq z$ the upper dashed path meets the optimizer from zero.}
\end{figure}

\begin{corollary}\label{pointlog}
For $L=1$ and fixed $\eps>0$, with high probability in the box of Proposition~\ref{affwidth} simultaneously for $t\geq N^\eps$, every pair with displacement $z$ satisfying \eqref{room} has centered score at slope $d$ bounded in absolute value by $L_N Q$. In particular for each finite $p$ and $v=z/t\in V$,
\begin{equation}\label{firstpoint}
 \|\capK_t(0,z)-tf(v)\|_p\leq C_p (\log t)^{C_p} Q_t(v)
 \qquad(t\geq2)\,.
\end{equation}
\end{corollary}
\begin{proof}
Use the lemma with $B$ a fixed logarithmic power large enough for \eqref{afflog}. The enlarged station window is polynomial, so \eqref{logincrement} bounds the spatial term by $L_N\sqrt r$. For \eqref{firstpoint} take $d=p_v(u)$, $r=tu$, $N=\lceil 3t\rceil$, using \eqref{secant} and \eqref{word} with the cap on the exceptional event.
\end{proof}

