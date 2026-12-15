\section{Curvature and the two exponents}\label{sec:exponents}

We determine the power laws in three steps. We use the Gaussian coordinate and the iteration of second differences from \citet[Proposition \texttt{j:CM} and Subsection \texttt{j:iterate}]{AP}, as in \citet[Section 32]{BD}. Here only selected scales give a controlled second difference. They suffice for the iteration. Once curvature is known we return to the count of selected indices.

\begin{lemma}\label{smoothJ}
At every sufficiently large retained $t$, $J_t$ has three continuous derivatives on $|x|\le x_0/2$, and
\begin{equation}\label{secondJ}
                   c\le J_t''(x)\le C\,,\qquad |J_t'''(x)|\le C\,.
\end{equation}
\end{lemma}
\begin{proof}
Write $g=g_t\in[c,C]$ by \eqref{gup}, \eqref{gdown}. Take $L\ge\max(2,C_1+1)$ and $Z_L=(\B(L)-\B(-L))/g$. Its variance is $2L/g^2$ and $\Cov(Z_L,g\B(Y))=Y$ for $|Y|\le L$. Translate this single Gaussian coordinate leaving the orthogonal coordinates fixed. By the normal density,
\begin{equation*}
        \E V_L(x+h,g)=\E[V_L(x,g)\exp(h Z_L-h^2 L/g^2)]\,.
\end{equation*}
By \eqref{JGlocal} and the normal exponential moments this can be differentiated at $h=0$ up to order three. The multiplier at order $j$ has second norm at most $C_j L^{j/2}$. Using $Z_{2L}$ for both windows and \eqref{JGlocal}, the corresponding derivatives for their difference are bounded by $C L^{3/2} e^{-c L^\omega}$. Sum over dyadic $L$ to obtain the derivatives and upper bounds.

For the lower bound let $Y_*$ be the largest maximizing coordinate in the finite window. The maximizer is unique almost surely at each fixed $x$ by the nondegenerate Gaussian differences. Thus the first derivative is $\E Y_*$ by bounded convergence. A second use of the translation gives $\E[Y_* Z_L]$ for the second derivative.


Split $[-L,L]$ into $[-1,1]$ and its complement. For each part $E$ write $Z_E'$ for the sum of Brownian increments on its component intervals divided by $\sqrt{|E|}$. Then $Z_L=\sum_E\sqrt{|E|}Z_E'/g$. Conditionally on the first slab and the Gaussian coordinates orthogonal to $Z_E'$, the coefficient of this standard normal in the objective at $Y$ is
\begin{equation*}
                 \frac g{\sqrt{|E|}}\int_0^Y\ind_E(u)\dd u\,.
\end{equation*}
It is nondecreasing in $Y$, so $Y_*$ is nondecreasing in $Z_E'$. Consequently $\E[Y_* Z_E']\ge0$, by using half the product of differences for two independent copies in this coordinate.

For $E=[-1,1]$ the coefficient is $g\max(-1,\min(Y,1))/\sqrt2$. After removal of this term there is probability at least $1/2$ in the remaining data that the objective is everywhere bounded above by $C_2$ and bounded below by $-C_2$ at the stations nearest $vt\pm w$. This follows from item 1 of Section~\ref{sec:calibration}, the Gaussian bound there, Corollary~\ref{regular} and the clock absence estimate, increasing $C_2$ by a fixed amount to account for the removed coordinate. The two indicated scaled positions have magnitude at least $3/4$ with opposite signs. Thus $Z_E'\ge M$ and $Z_E'\le-M$ force $Y_*>1/2$ and $Y_*<-1/2$, respectively, for some fixed $M$. The independent-copy product is at least $2M$ on this pair of events of fixed positive conditional probability. This proves the second derivative lower bound uniformly in $L$ and hence \eqref{secondJ}.
\end{proof}

