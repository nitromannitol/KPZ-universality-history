
\subsection{A bound for all earlier times}
We first obtain the estimate allowing a small power loss. Fix $v\in\partial P(m)$, $0<r\leq r_0$ with $r_0$ sufficiently small on the given compact subinterval, and an integer $1\leq T\leq N^B$. Use
\begin{equation*}
 b_k=\lfloor vk\rfloor\,,\qquad R_*=r^{-2}+T\Delta_m(r)/r\,,\qquad
 J_i^\mu(k)=S_\mu((i,0),(i+b_k,k))\,.
\end{equation*}
In particular $|v|$ is bounded by local Lipschitz continuity of $P$.

\begin{lemma}\label{urough}
For every $\epsilon>0$, $p\geq1$ and $|\mu-m|\leq r/2$ we have
\begin{equation*}
 \left\|\max_{0\leq k\leq T}|J_i^\mu(k)|\right\|_p
 \leq C_{\epsilon,p} N^\epsilon \sqrt{R_*}\,.
\end{equation*}
With rapid error, on every calibrated path from $(i,0)$, at every visit to $(j,k)$ with $0\leq k\leq T$, we have $|j-i-b_k|\leq N^\epsilon R_*$. These estimates hold for each fixed choice of the parameters with uniform bounds.
\end{lemma}


\begin{proof}
Use the vector comparison in the proof of Theorem~\ref{fromprices}. We detail the changes for the boundary and for the row estimates on polynomial ranges. Take $0<\eta<\min(1/10,\epsilon/10)$ and $p\geq 2$. For $|\mu-m|<r$ put $\rho_\mu=1-|\mu-m|/r$, and set
\begin{equation*}
 F=1+\sup_{|\mu-m|<r}\frac{\rho_\mu}{\sqrt{R_*}}
       \left\|\max_{k\leq T}|J_0^\mu(k)|\right\|_p\,.
\end{equation*}
The edge bound gives $|J_i^\mu(k)|\leq C(M_0+1)T$. At fixed $\mu$ use $\rho=\rho_\mu$, $u=r\rho/2$ and $\nu=\mu\pm u$. For $z\geq1$ let
\begin{equation*}
 W=C_* R_* F\rho^{-2} N^{2\eta} z\,,\qquad
 W'=W\wedge N^{B+2}\,.
\end{equation*}
Outside probability $C_p z^{-p}$ the three temporal maxima are at most $2z F\sqrt{R_*}/\rho$. For $\mu$ and $d=j-i-b_k$, \eqref{uforce} with the sign of $d$ gives
\begin{equation*}
 L_\mu((i,0),(j,k))\leq S_\nu((i,0),(j,k))-S_\mu((i,0),(j,k))
                    -u|d|+u+T\Delta_m(r)\,.
\end{equation*}
Use \eqref{polycut} outside the polynomial cutoff. If $W<N^{B+2}$ then as in Section~\ref{sec:tilt} the pressure and temporal terms are absorbed by $u W/2$ on choosing $C_*$ large. For the shells from $W$ to $N^{B+2}$ the spatial oscillations through $T$ on intervals of radius $2^{l+1}W$ have $q$-norm at most $C_q N^\eta\sqrt{2^l W}$ by \eqref{umax}, for $q\geq\max(4p,(B+1)/\eta)$. Thus the sum of the probabilities of a spatial error larger than $u2^l W/8$ is at most $C_q z^{-q/2}$, since $u\sqrt W\geq c N^\eta\sqrt z$. We obtain confinement at radius $W'$ for all the indicated visits with failure probability at most
\begin{equation}\label{zerr}
 C_{\eta,p}z^{-p}+C_{D_0}N^{-D_0}\,,
\end{equation}
for every $D_0>0$. Only the portion on rows $0,\ldots,T$ is considered.

Take $Y_i(k)$ to be the maximum over closed crossings to row $k$ inside the strip $|j-i-b_l|\leq 2W'$ on each row $l$, using $R_\mu^{\rm c}$ centering with the free last station. Set $Y_i(0)=0$. There are paths following the rounded line, allowing horizontal steps. Since the strip in the closed slab is finite and costs are nonnegative, the maximum is attained. By dominance the answer is at most $J_i^\mu(k)$ plus the centered row oscillation on the strip. For the reverse inequality use a calibrated path up to its first hit of $k$ and repair it as above at the initial row, using \eqref{usamerow} with exponent $\eta/2$. This costs at most $N^\eta$, and the replacement fits in the enlarged strip since $W'\geq N^{2\eta}$ and $v$ is bounded. Thus the reverse bound holds up to the same spatial cost and $N^\eta$ outside an error as in \eqref{zerr}.

Take $i'=i+\lceil 6W'\rceil+3$. The vectors $Y_i$ and $Y_{i'}$ use disjoint edges and are independent copies. By \eqref{umax} the spatial costs and the supremum norm of $J_i^\mu-J_{i'}^\mu$ have $q$-norm at most $C_q N^\eta\sqrt{W'}$ each. The vector argument in Section~\ref{sec:tilt}, with threshold $N^\eta\sqrt W z^{1/4}$ for the spatial costs, now gives a tail as in \eqref{zerr} for the supremum distance of $J_i^\mu$ from its fixed coordinate medians at
\begin{equation*}
 C_{\eta,p}\sqrt{R_*}F^{1/2}\rho^{-1} N^{2\eta} z^{3/4}\,.
\end{equation*}
In integrating this tail use the deterministic bound $2C(M_0+1)T$ on that distance for the $N^{-D_0}$ error, taking $D_0>(B+2)p$. The mean vector has supremum norm at most one by \eqref{udom}. Hence $F\leq 1+C_{\eta,p}F^{1/2}N^{2\eta}$, giving $F\leq C_{\eta,p} N^{4\eta}$. In \eqref{zerr} take $z=N^\eta$ with $p$ as large as needed. We have $W\leq C_{\eta,p} R_* N^{7\eta}\leq R_*N^\epsilon$ for $|\mu-m|\leq r/2$ at large $N$.
\end{proof}

