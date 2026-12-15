
\section{Supporting labels}\label{sec:gradient}

\begin{lemma}\label{forwards}
For some $\alpha>0$ at every large $T$ and admissible cap,
\begin{equation}\label{aglob}
                     a_T\leq C T^{-\alpha}\,.
\end{equation}
Moreover under Proposition~\ref{longproject},
\begin{equation}\label{areg}
                  a'_T\leq C_D (t/T)^\alpha a_t\qquad(T\geq t)\,.
\end{equation}
\end{lemma}
\begin{proof}
The two arguments coincide. For \eqref{aglob} set $r=s_0=w_0=1$ and drop primes. For \eqref{areg} set $r=t,s_0=s,w_0=w$ and keep primes. For $H\ge r$ sufficiently large we have
\begin{equation*}
            H/r\le C_D (S'_H/s_0)^3\,s_0/(w_0 a'_H)
\end{equation*}
by \eqref{volume} or \eqref{S1}. If the power estimate fails choose $T/r=N\to\infty$ with $s_0/(w_0a'_T)\leq N^{o(1)}$. This choice is possible even in the first case with caps that require $T$ large, since $1/a_T$ is bounded below uniformly. For $rN^{1/10}\leq H\leq T$, admissibility holds with fixed enlarged constants, and \eqref{ratios} gives
\begin{equation*}
          S'_H\geq s_0(H/r)^{1/3}N^{-o(1)},\qquad
              c_D\leq s_0/(w_0 a'_H)\leq N^{o(1)}\,.
\end{equation*}
The lower bound for the latter uses \eqref{change} and \eqref{ratios}, or $W_H\geq c S_H$. Since $s_0\geq r^\xi$, \eqref{negligible} holds throughout these dyadic indices. At the first such index the height is at most $C_D s_0 N^{1/10}$ by \eqref{simpleupper} and \eqref{change}, or by $S_H=o(H)$. At the last it is at least $s_0 N^{1/3-o(1)}$. Hence \eqref{threerise} at $\lambda=1/5$ contradicts the upper bound on the logarithmic increase of the second coordinate. The density in Proposition~\ref{mark} at this fixed $\lambda$ gives an exponent independent of $D$ when the enlarged label intervals are fixed, since $C_D$ disappears on division by $\log N$.
\end{proof}


\begin{proposition}\label{gradient}
On the indicated compact label intervals, if $v_i$ are contacts at labels $m_i$ for $i=1,2$, then
\begin{equation}\label{holgrad}
                     |m_1-m_2|\leq C |v_1-v_2|^\alpha\,.
\end{equation}
This holds for all caps $B\geq B_0$, including infinity, in first passage. In fact the norms $\mu_B$ have H\"older gradients on the unit circle with common constants and positive exponent.

At a retained time as in Corollary~\ref{regular} put
\begin{align}
     F(x)&=\frac{t}{s}\psi_m(v+u_t x)\,,&
     F^*(p)&=\sup_x\{px-F(x)\}=\frac{t}{s}q(a_t p)\,.\label{Fdef}
\end{align}
On every fixed interval $[-D,D]$ for large $t$,
\begin{equation}\label{locgrad}
          |F'(x)|\leq C_D\,,\qquad
          |F'(x)-F'(y)|\leq C_D |x-y|^\alpha\,.
\end{equation}
\end{proposition}


\begin{proof}
For $\Delta=m_2-m_1>0$ one has $v_1\leq v_2$. At the midpoint label $m_*$ the deficit obeys
\begin{equation*}
         \psi_{m_*}(y)\geq(\Delta/2)\dist(y,[v_1,v_2])\,.
\end{equation*}
Indeed at $v_1$ use the slope $-\Delta/2$ of a supporting line for the deficit, and at $v_2$ use $\Delta/2$. Thus in the midpoint scales,
\begin{equation}\label{midwidth}
        W_T(m_*)\leq T|v_1-v_2|+4 S_T(m_*)/\Delta\,.
\end{equation}
The same estimate with factor eight holds at any $T$ in first passage if we use the scales at cap $\min(B,\log^2(2+T))$, taking $T$ sufficiently large. Indeed on the bounded velocities of that sublevel, both the norm and the pressure change by at most $C e^{-c\log^2(2+T)}$ by \eqref{normerr}, the latter by testing the two bounded contact sets. These velocities and contacts stay bounded by the fixed horizontal label margin, which persists with half the margin at the smaller cap. Hence the original deficit there is at most twice the depth.

For small nonzero $|v_1-v_2|$ take $T=\lfloor1/|v_1-v_2|\rfloor$, and for zero take $T$ tending to infinity. Since $W_T\ge cT^{1/3}$, \eqref{aglob} gives \eqref{holgrad} in both cases. Bounded labels suffice for larger distances.

\step{Covering the first-passage unit circle}
Write $A=\mu_B(1,0)$. At $(x,1)$ with $0\leq x\leq1$, a supporting functional $(m_1,p_1)$ has both components of absolute value at most $A$. Equality $m_1=A$ is impossible. If $x=0$, reflection in the first coordinate would give a whole interval of supporting first components, contrary to \eqref{holgrad} applied strictly inside $(-A,A)$. For $0<x<1$, reflection across the diagonal gives $p_1\geq m_1$ by testing $(m_1,p_1)$ on $(1,x)$. Thus equality $m_1=A$ implies $p_1=A$, which gives the same contradiction at $(0,1)$. At $x=1$ the reflected functional is itself supporting, so either $p_1=A$ again or the full interval between $p_1$ and $A$ supplies the contradiction. Negative $m_1$ at $x>0$ is excluded by reflection. Here each supporting first component in $(-A,A)$ is a label with contact at $x$ by homogeneity.

Thus by reflection and compactness there is a uniform margin on $|x|\leq1$, and on a slightly larger interval. For compactness include $B=\infty$ using \eqref{normerr}. At finite caps continuity follows from $\mu_{B'}\leq (B'/B)\mu_B$ for $B'\ge B$, and the support inequalities have closed graph. It follows from \eqref{holgrad} that both components of the support are unique and H\"older in $x$, the second being $\mu_B(x,1)-m_1 x$. Supporting inequalities at two nearby points give differentiability by bounding the tangent error by distance times the oscillation of these components. Exchange and reflect axes to cover the circle.

\step{Scaled gradients}
Velocities $v+u_t x$ for $|x|\leq D$ lie in a fixed interior by $u_t=o(1)$. By \eqref{qbottom} with $D+1$, every supporting slope $p$ of $F$ there has $|p|<J$ for fixed $J$. Indeed $F^*(p)\leq D|p|$ for such a slope, whereas convexity gives $F^*(p)\geq (D+1)|p|$ beyond $\pm J$. Hence all these labels $m+a_t p$ are admissible. By \eqref{holgrad} the supports are unique. Apply \eqref{midwidth} without cap change to two of them at arguments $x,y$, using $T=\lfloor c_D t/|x-y|\rfloor$ for small nonzero $|x-y|$. Since $W_T(m_*)\geq c_D' w$ for $T\geq t$ by \eqref{change} and \eqref{ratios}, choose $c_D$ so the first term on the right is at most half the left side. Use \eqref{areg} at $m_*$ and divide by $a_t$ to obtain \eqref{locgrad}. The uniform bound on the supports handles larger distances.
\end{proof}

