
\subsection{Obtaining the curvature from the prices}\label{sec:tilt}

One can also remove the assumption on $P$ by testing prices at a power rate. Write $W^\mu(j)=H^\mu_0(j)-H^\mu_0(0)-\mu j$. Suppose there is a function $D\colon I_0\to(0,\infty)$ such that on each compact subinterval of $I_0$ there are $C<\infty$, $\xi\in(0,1/2)$ with
\begin{equation}\label{pricepower}
 \sup_{b_j\in\R}
 \left|\E\max_{|j|\leq n}\{W^\mu(j)+b_j\}
 -\E\max_{|j|\leq n}\{B_{D(\mu)}(j)+b_j\}\right|
 \leq C n^{1/2-\xi}\qquad (n\in\N,\ n\geq1)\,.
\end{equation}
If $\tau=0$ and $b=\operatorname{ess\,sup}\eta<\infty$, impose also the following condition. For each $m\in I_0$ and every $v$ with $P(x)\geq P(m)+v(x-m)$ on $I_0$, require
\begin{equation}\label{nonsat}
 P(m)-mv<b\,.
\end{equation}
This excludes contact with the maximum possible reward per step.

\begin{theorem}\label{fromprices}
Suppose that $\eta$ is nonconstant, that the assumptions on its moments and the stationary differences in Section~\ref{sec:rows} hold, and that $P$ in \eqref{meanrow} is finite. Assume \eqref{pricepower} and, when applicable, \eqref{nonsat}. Then $D$ is locally H\"older continuous, $0<P'<1$ and $P''$ exists, is strictly positive and is locally H\"older continuous. For every deterministic $m_N\to m$ in $I_0$ the conclusions of Theorem~\ref{directed} hold with $D=D(m)$.
\end{theorem}

We use the scale in \citet[Section P2]{U} and the curvature lemma there. We first bound an entire stationary time interval at once by comparing two disjoint strips as in Lemma~\ref{chartime}. A projection on the rewards in one strip then gives strict convexity. This part uses only the moment assumptions, with \eqref{nonsat} in the case of a finite upper endpoint at zero temperature. Strict convexity orders the stationary differences, giving the modulus of $D$ from \eqref{pricepower}. The same estimate on the expected maxima lets us apply the curvature lemma.

\begin{proof}
For $U=[0,0]$ and $V_j=[T,j]$, iteration of \eqref{rec} gives
\begin{equation*}
 TP(m)=\E\mathcal A_\tau\big(G(U,V_j)+mj+
           H^m_T(j)-H^m_T(0)-mj:0\leq j\leq T\big)\,.
\end{equation*}
Removing the centered terminal differences costs at most $C\sqrt T$ by the row estimate in the proof of \eqref{par}. Here and below the constants may depend on a fixed compact subinterval and a slightly larger one. The functions after the removal and division by $T$ are convex, nondecreasing and $1$-Lipschitz. Thus $P$ has these properties. In particular \eqref{nonsat}, when in use, has a uniform gap on compact subintervals by compactness of the graph of the subgradient there.

\step{A strip before knowing the curvature}
Fix $m$ on such a compact subinterval and $v\in\partial P(m)\subset[0,1]$. For every sufficiently small $r>0$ and integer $T\geq2$ put
\begin{align*}
 b_h&=\lfloor vh\rfloor\,,\qquad
 \Delta=P(m+r)+P(m-r)-2P(m)\,,\\
 R_*&=r^{-2}+T\Delta/r\,,\qquad
 J_i^\mu(h)=S_\mu([0,i],[h,i+b_h])\,.
\end{align*}
Fix $p\geq 2$ and $q\geq4p$. Use the same velocity for all $\mu$ with $|\mu-m|<r$, and put
\begin{equation*}
 \rho_\mu=1-|\mu-m|/r\,,\qquad
 F=1+\sup_{|\mu-m|<r}\frac{\rho_\mu}{\sqrt{R_*}}
             \left\|\max_{h\leq T}|J_0^\mu(h)|\right\|_p\,.
\end{equation*}
As in Lemma~\ref{chartime}, $F<\infty$. For fixed $\mu$, write $\rho=\rho_\mu$ and $u=r\rho/2$. Use the parameters $\mu,\mu\pm u$ in common rewards. Given $z\geq1$, outside probability $C_p z^{-p}$, for all three parameters $\nu$ and all $h\leq T$ we have $|J_i^\nu(h)|\leq 2z F\sqrt{R_*}/\rho$. For any $D_0\geq1$ the centered spatial oscillation over stations within $D_0$ of $i+b_h$, maximized over $h\leq T$, has $q$-norm at most $C_q T^{1/q}\sqrt{D_0}$ by a union over rows.

Choose the strip radius
\begin{equation*}
 W=C_* R_* F \rho^{-2}T^{2/q} z\,.
\end{equation*}
If $d=j-i-b_h\ne0$ then take $\nu=\mu+u\operatorname{sgn}(d)$. With $U_i=[0,i]$, $Z=[h,j]$, we have
\begin{equation*}
 L_\mu(U_i,Z)\leq S_\nu(U_i,Z)-S_\mu(U_i,Z)-u|d|+u+T\Delta\,,
\end{equation*}
since $P(x)-P(m)-v(x-m)$ lies in $[0,\Delta]$ throughout the parameter interval. We have $uW\geq (C_*/2)F z T^{2/q}\sqrt{R_*}/\rho$ and $uW\geq (C_*/2)T\Delta$. For $2^l W<|d|\leq 2^{l+1}W$ the probability of a spatial error larger than $u2^lW/8$ for either row field is at most
\begin{equation*}
 C_q\left(\frac{T^{1/q}}{u\sqrt{2^l W}}\right)^q
 \leq C_q(2^l z)^{-q/2}\,.
\end{equation*}
Summing on $l\geq0$, and choosing $C_*$ large in terms of $q$, gives $L_\mu(U_i,Z)\leq-u|d|/2$ throughout $|d|>W$ outside probability $C_{p,q}z^{-p}$. In particular at zero temperature every recursively maximizing path stays within the strip. At positive temperature the exit probability of the chain is at most $(T+1)^2e^{-uW/2}\leq1/2$ on this event.

