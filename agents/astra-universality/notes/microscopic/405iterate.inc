
\subsection{Separation of times}

Combining \eqref{volume} with \eqref{dwidth}, \eqref{cwidth}, \eqref{Wcost} and the shear formula in the respective cases gives
\begin{equation}\label{globalfifth}
                       S_t\ge c t^{1/5}
\end{equation}
for all the rules, taking $\epsilon<1/5$ in \eqref{Wcost}. In particular the requirement on $S$ for Proposition~\ref{mark} holds on any polynomial range.

\begin{lemma}\label{before}
Let $0<e<1-\beta<1$ be fixed. Suppose for large $n$ that
\begin{equation}\label{assumeR}
          R_t\leq C (n/t)^{1/5} R_n
             \qquad (n^{e/8}\leq t\leq n)\,.
\end{equation}
For Poisson points omit this assumption. Then
\begin{equation}\label{rise}
        S_h/S_n\le (h/n)^{1/8}\qquad(n^e\le h\le n^{1-\beta})\,.
\end{equation}
The lower threshold on $n$ can depend on the fixed parameters.
\end{lemma}
\begin{proof}
Use Proposition~\ref{mark} with $\lambda=1/16$ on indices from $\lfloor(e/32)\log_2 n\rfloor$ to $\lfloor\log_2 n\rfloor$. Put $j=\lfloor\log_2 h\rfloor$. From $\lceil(e/8)\log_2 n\rceil$ to $j$ the mean gain of $X$ exceeds $\lambda$ by \eqref{globalfifth} and $S_t\le Ct$. Indeed $(1/5-1/8)/(1-1/8)>1/16$. With $\gamma<\pi\min(e,\beta)/200$ there is a retained index in this interval. Take the last such index $i$, $t=2^i$. By \eqref{S1},
\begin{equation*}
            n/t\le C(S_n/S_t)^4 R_t/R_n
        \qquad\Longrightarrow\qquad
            S_t/S_n\le C(t/n)^{1/5}\,.
\end{equation*}
For Poisson points insert $W_j=\sqrt{8j S_j}$ at both sizes in \eqref{S1} to get the same conclusion without \eqref{assumeR}.

If $j-i\ge(\beta/40)\log_2 n$, absence of later retained indices through $j$ implies $X_j-X_i<\lambda(j-i)$ by the count following \eqref{densitypast}. Otherwise $S_h/S_t\le C n^{\beta/40}$ by \eqref{simpleupper}. In either case $S_h/S_n\le C(h/n)^{1/5}n^{\beta/40}\le(h/n)^{1/8}$.
\end{proof}

\begin{proposition}\label{upperR}
The upper bound \eqref{subpowupper} holds.
\end{proposition}
\begin{proof}
If false, take $0<\delta<1/4$ and arbitrarily large $T$ with $R_T\ge T^\delta$. Maximize $R_h/h^{\delta/2}$ among integers $h\in[T^{\delta/4},T]$, writing $n$ for a maximizer. Since $R_h\le Ch$ by \eqref{widthtrue} and Lemma~\ref{firstcosts}, $n\ge c T^{\delta/2}$. We have
\begin{equation}\label{maxratio}
                    R_h/R_n\le (h/n)^{\delta/2}
                          \qquad(n^{1/10}\le h\le n)\,.
\end{equation}
Indeed below $T^{\delta/4}$ the quotient being maximized is at most $C T^{\delta/4}$ in this range, since $n^{1/10}$ is still polynomial in $T$. Use Lemma~\ref{before} with $e=4/5$ and any fixed sufficiently small $\beta$.


\step{Three intermediate scales}
Take $\delta_0=1/40$, $0<\delta_1<\eta\delta_0/10^4$ with $\eta$ from \eqref{grow} reduced below one, and $0<\delta_2<\delta_1/100$. Choose $d,b,r$, respectively, retained in
\begin{equation}\label{threeints}
               [n^{1-\delta_i},n^{1-\delta_i/32}]
                     \qquad(i=0,1,2)\,.
\end{equation}
Indeed by \eqref{rise} at the lower end and \eqref{simpleupper} at the upper end, the ratio of heights is at least $c n^{3\delta_i/32}$. Rounding the logarithms inwards costs bounded factors. Use the same marking with $\gamma$ further reduced so that every interval has retained indices by the count following \eqref{densitypast}. In particular $S_r/S_n\le n^{-\delta_2/256}$ by \eqref{rise}.

These choices imply \eqref{choices} for sufficiently small fixed $\sigma,\chi>0$. Indeed $a_r/a_b$, $W_b/W_r$ and $W_d/W_b$ are small by powers by \eqref{pastpower} and $W=S/a$. Also
\begin{equation*}
       \frac{d S_r}{b S_d}\le C n^{\delta_1-\eta\delta_0/32}
       \,,\qquad
       \frac{n S_d}{b S_r}\le C n^{\delta_1+\delta_2-\delta_0/256}
\end{equation*}
by \eqref{grow}, then by \eqref{rise} and \eqref{simpleupper}. Both exponents are negative. Choose $\sigma,\chi$ after these powers are fixed.

\step{Iterating the comparison}
Take $h,k$ from Lemma~\ref{pairlower}. Then $h>r$ by monotonicity. Divide $h$ into coarse steps of lengths in $[b,2b]$, each subdivided with lengths in $[d,2d]$, using equal sizes up to rounding. With the matrices at these cuts put
\begin{equation*}
               V(j)=\E|U^{\rm m}_h(j)-U^{\rm m}_h(0)|^2\,.
\end{equation*}
We have $V(k)\ge c S_n^2$ by \eqref{meshfree}, Jensen and $n/d\le n^{1/32}$. For Poisson points round $k$ to the nearest grid station. This costs at most $\Lambda$ with rapid error by deleting marks near the initial cut and changing the first link, exactly as in Proposition~\ref{approxcut}. The same confinement holds at the two deterministic starts by \eqref{charge}. All these rapid errors are negligible in first and second norms by the free tails and the polynomial moment bounds in Proposition~\ref{usecomp}.


Repeatedly subtract $\rho=\lceil W_r\rceil$ from $k$ as long as the new separation is at least $W_b$. By \eqref{upperdiff} applied to two singleton groups with zero offers each subtraction costs at most $C G^2$ in $V$. The remainder is at most $W_b+\rho\le C W_r$, where Corollary~\ref{meshang} gives $V\le\Lambda S_r^2$. Therefore
\begin{equation*}
             S_n^2\le\Lambda (1+W_n/W_r) S_r^2
                        \le \Lambda W_n R_r\,.
\end{equation*}
This contradicts \eqref{maxratio} since $r/n\le n^{-\delta_2/32}$.
\end{proof}

\begin{corollary}\label{powers}
Fix any polynomial range of sizes. For every $\epsilon>0$, uniformly for $h,H$ in the range with $H/h\ge n^\epsilon$, at all sufficiently large $n$,
\begin{equation}\label{allpower}
   S_H/S_h\ge (H/h)^{1/8}\,,\qquad
       \min(a_h/a_H,u_h/u_H)\ge (H/h)^\kappa
\end{equation}
for some $\kappa>0$ independent of $\epsilon$. In particular with $\lambda=1/16$ the marks have positive lower density on each such interval of dyadic indices.
\end{corollary}
\begin{proof}
For all rules except Poisson points we have $R_t$ between $c_\delta t^{-\delta}$ and $C_\delta t^\delta$ for all $\delta>0$ by \eqref{dwidth}, \eqref{cwidth}, \eqref{Wcost} and Proposition~\ref{upperR}. In Lemma~\ref{before} at size $H$, the assumption \eqref{assumeR} need only be used at $t\le H^{1-\beta}$, as its proof shows. It holds there by these estimates, using $\delta<\beta/10$. This gives the first bound with $e,\beta$ chosen from $\epsilon$ and the range. Now use \eqref{threerise}, rounding at bounded cost.
\end{proof}

