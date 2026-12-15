
\subsection{Second differences}

\begin{theorem}\label{curvature}
On the given label intervals $P$ is twice continuously differentiable and, with uniform constants for some $\delta>0$,
\begin{equation}\label{curvp}
             c\le P''(m)\le C\,,\qquad
             |P''(m)-P''(m')|\le C|m-m'|^\delta\,.
\end{equation}
The only contact is $v=P'(m)$. In a neighborhood of each such velocity $f$ has H\"older continuous second derivative with $f''(v)=-1/P''(m)$. These conclusions include every first-passage cap $B\ge B_0$, including infinity, with the fixed horizontal margin. On compact intervals in the limiting label range for large $B$,
\begin{equation}\label{pcap}
              \|P_B-P_\infty\|_{C^2}\le C e^{-cB}\,.
\end{equation}
\end{theorem}

\begin{proof}
Use
\begin{equation*}
        A_h(m)=\frac{P(m+h)+P(m-h)-2P(m)}{h^2}
\end{equation*}
for small $h>0$. These quotients are bounded below by $c h^{1/\alpha-1}$ by \eqref{holgrad}. Indeed take contacts at $m\pm h/2$. Their difference is at least $c h^{1/\alpha}$, and the two outer halves of the increments compared in $A_h$ give at least half this difference divided by $h$. Use supporting lines on the outer halves and convexity on the middle interval.

Set $H=h^{-1}$, choose $0<\epsilon<\min(1/10,\chi/12)$ with $\chi$ from \eqref{jointilt}, and decrease $\alpha$ so it also works in \eqref{aglob} and is at most one. In first passage work temporarily at $B'=\min(B,\log^2(2+H))$. All estimates apply for the same fixed margin halved. We claim that there is a retained dyadic $t$ in $[H^{1/2},H^{2/\alpha}]$ with
\begin{equation*}
                   H^{-2\epsilon}\le h/a_t\le H^{-\epsilon}\,.
\end{equation*}
At the first dyadic size in this interval the ratio is at most $C H^{-1/2}$ since $a_t\ge c/t$. At the last it is at least $cH$ by \eqref{aglob}. The change in either direction at each doubling costs a bounded factor by \eqref{simpleupper} and \eqref{ratios}. Between the last visit below the lower threshold before the first visit above the upper threshold, there are at least $c\epsilon\log H$ consecutive eligible indices. Apply \eqref{manyret} on this polynomial range.


Use \eqref{jointilt} at $0,\pm z h/a_t$ for $1\le z\le2$. With \eqref{secondJ},
\begin{equation*}
         \frac{t a_t^2}{S_t} A_{zh}(m)
      = J_t''(0)+O\big(H^{-\epsilon}+H^{4\epsilon-\chi/2}\big)
      = J_t''(0)+O(h^\epsilon)\,.
\end{equation*}
The same $t$ works for every $z$. Consequently
\begin{equation*}
             |\log A_{zh}(m)-\log A_h(m)|\le C h^\epsilon\,.
\end{equation*}
In first passage this holds also at the original cap. If it changed, the absolute change in each quotient is at most $C H^2 e^{-c\log^2(2+H)}$ by \eqref{normerr} and boundedness of the contacts. This costs less than $C h^\epsilon$ in the logarithms by the polynomial lower bound.

On a fixed small annulus of $h$ the quotients are bounded above and below uniformly by the Lipschitz bound for $P$ and the lower bound above. Sum over dyadic intervals. We obtain a function $A$ with $0<c\le A\le C$ and $|A-A_h|\le C h^\epsilon$ uniformly. Since $\Lip(A_h)\le C h^{-2}$, balancing the two errors gives the H\"older exponent $\delta=\epsilon/(2+\epsilon)$ for $A$.

Subtract a twice integrated primitive of $A$ from $P$. The resulting function has symmetric second quotients tending to zero. After adding $\varepsilon m^2$ with $\varepsilon>0$ it cannot exceed a chord, since the second quotients at an interior maximum above the chord would be nonpositive. Apply the same argument to its negative before the addition and let $\varepsilon$ tend to zero. The resulting function is affine, proving $P''=A$. The assertions for $v,f$ follow from the support identities $v=P'(m)$ and $f(v)=P(m)-m v$ by inversion. Use the slightly enlarged label intervals for uniform neighborhoods. Finally, approximate $P''$ by $A_h$ and $P'$ by a first difference with $h=e^{-c' B}$ for sufficiently small fixed $c'>0$. The uniform approximation bounds and \eqref{normerr} give \eqref{pcap}.
\end{proof}


\begin{corollary}\label{cubic}
At every large $t$ and admissible cap,
\begin{equation}\label{cubicscale}
            S_t\asymp t^{1/3}\,,\qquad W_t\asymp t^{2/3}\,.
\end{equation}
There is a fixed $D$ such that in the marking used for \eqref{manyret}, each $t$ in the indicated polynomial range has a retained $r\in[t/D,t]$ if the range has been extended downwards as there.
\end{corollary}
\begin{proof}
Uniform positive curvature gives $W_t\asymp\sqrt{t S_t}$ by \eqref{length} since $S_t=o(t)$. By \eqref{Rbounded}, $S_t\ge c t^{1/3}$ at all large sizes and $S_t\le C t^{1/3}$ at retained sizes.

Take $j=\lfloor\log_2 t\rfloor$ and $r=2^i$ at the last retained index at or before $j$, which exists by \eqref{manyret} using the extension. Since $i$ is a record, $N(j)-N(i)\le\gamma(j-i)$ in the notation of \eqref{densitypast}. Thus by Proposition~\ref{mark} with $\gamma<\pi$, either $j-i<M$ or $S_{2^j}/S_r\le (2^j/r)^{1/16}$. But the ratio is at least $c(2^j/r)^{1/3}$. Hence $j-i$ is bounded. Now \eqref{simpleupper} gives the upper bound at $t$ and proves the corollary.
\end{proof}

