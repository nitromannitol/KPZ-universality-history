
\section{A rectangle estimate and strict concavity}\label{sec:curvature}
The logarithmic loss at slope zero in Proposition~\ref{sweeptest} can now be removed. We adapt the terminal penalty and averaging in \citet[Lemma \texttt{p:same} and Proposition \texttt{p:small}]{AP}, with a fixed penalty.

\begin{lemma}\label{pinlemma}
Let $n\to\infty$ and $w\to\infty$, and let $I,J$ be intervals of consecutive stations each with at least $w$ stations. Take bounded $b$, $p\in P$, with all velocities $(j-i)/n$ for $i\in I$, $j\in J$ in $V$ and
\begin{equation*}
 \sup_{i\in I,j\in J}|f'((j-i)/n)-p|\to0\,.
\end{equation*}
If for some $H\geq1$ and each such pair
\begin{equation}\label{pinrect}
 \PP\{|K_n(i,j)-bn-p(j-i)|\leq H\}\geq0.95\,,
\end{equation}
then $H^2\geq c w$ eventually, for $c$ depending only on the compact bounds and the rule.
\end{lemma}
\begin{proof}
Restrict the two intervals to $\lceil w\rceil$ sites each and translate into $[-3n,3n]$. Use the transposed rule, which has the same one-pair probabilities. Choose $\lambda>0$ sufficiently small, fixed later, and set
\begin{equation*}
 V_i(j)=\max_y\{\BK_n(i,y)-bn-p(y-i)-\lambda |y-j|\}\,.
\end{equation*}

\step{The same terminal station}
For a prescribed pair $i,j$ with probability at least $0.995$ all maximizing ends lie within a fixed $R$ of $j$, and the gain over using $j$ is at most $R$. To see this, put $q=p+\lambda/2$. The height $G^q(j)=\max_k\{\BK_n(k,j)+qk\}$ has all its maximizing starts to the right of $i$ with probability tending to one. Indeed at $v=(j-i)/n$ we have $f'(v)-q\leq-\lambda/3$ for large $n$, so on moving to $v-c_\lambda$ the value of $f(y)-qy$ increases by at least $\lambda c_\lambda/4$, by uniform continuity with small $c_\lambda>0$. For every displacement velocity at least $v$ use the supporting plane at $v$ and \eqref{freeupper}, or its reversed version for prescribed pairs, with a union bound on a window of size $C n$. The comparison point uses the lower bound of Proposition~\ref{rough} after rounding. Starts outside the window are excluded by \eqref{word}. For $q=p-\lambda/2$ all starts are to the left with the same probability.

For $y>j$ on this event, by exchanging with the path to $j$ at the larger slope,
\begin{equation*}
 \BK_n(i,y)-\BK_n(i,j)\leq G^{p+\lambda/2}(y)-G^{p+\lambda/2}(j)\,.
\end{equation*}
Use the smaller slope for $y<j$ and require the prescribed route to exist, which costs $o(1)$. The increments on the right after affine subtraction have fourth moment at most $C|y-j|^2$ by \eqref{spatialmax}. Summing at threshold $\lambda|y-j|/2$ for $|y-j|\geq R$ costs $O(\lambda^{-4}/R)$. Summing for all $y$ at threshold $R+\lambda|y-j|/2$ also tends to zero as $R$ increases. This proves the claim.

For prescribed $i<k$ and $j$ the maximizing end for $i$ can be used within one of the maximum for $k$ with probability at least $0.985$ for large $n$. Both searches localize with probability at least $0.99$. On the fixed interval $[j-R,j+R]$ the oscillation of $\BK_n(i,y)-\BK_n(k,y)$ tends to zero in probability. This difference is nonincreasing on simultaneous existence by \eqref{monge} and the mean drop tends to zero. Indeed the neighboring differences of $\E\capK_n(0,z)$ are $f'(z/n)+o(1)$ uniformly on an enlarged compact interval. Use concavity after subtracting an exponentially small quadratic as in the proof of Proposition~\ref{rough}, and bound by secants at distance $\lfloor n^{3/4}\rfloor$ using \eqref{roughmean}. The support hypothesis and uniform continuity give the stated mean drop by summing on this fixed window. The cap and the restriction to simultaneous existence cost exponentially little by the velocity margin and \eqref{word}. The terminal penalties cancel in this difference.

\step{Average over the terminal penalty}
Choose a fixed $m$ for Proposition~\ref{save} with $K_0=3$ and exceptional integral at most $1/10$. Denote the uniform success probability by $p_*>0$. These choices are independent of $0<\lambda\leq\eps_0$ with the fixed compact margins. Write $H'=8(H+R+2)$ and
\begin{equation*}
 \chi(x)=\max(-H',\min(x,H'))\,,\qquad
 B(u,v)=\int_{-H'}^{H'}\chi(\max(u,v+l))\dd l\,.
\end{equation*}
Let $k$ be the right endpoint of $I$, $i$ in its middle third. With probability at least $0.85$ both $V_i(j),V_k(j)$ are bounded by $H'/4$ in absolute value and a common end is optimal for $i$ and within one for $k$. For all lags on the second start in the interval
\begin{equation*}
 V_i(j)-V_k(j)-2<l<V_i(j)-V_k(j)-1\,,
\end{equation*}
the first route wins. The maximizing route from $k$ to this common end is within three of the winning value and meets a strict first prefix at the end. All its prefixes are optimal for its own start. Initial separation tends to infinity. The lag interval has length one, lies in $[-H',H']$, and the winner is more than one from the upper cutoff. Use Proposition~\ref{save}. The clipped maximum cannot decrease, and on the stated success it increases by at least one. Translation of both offers for $i$ moves the penalty center as well. Integrating gives
\begin{equation*}
 \E[B(V_{i-m}(j-m),V_k(j))-B(V_i(j),V_k(j))]\geq p_*/2\,.
\end{equation*}

To replace $j-m$ by $j$, write $a'=i-m$. On a common field the error, original minus replacement, is
\begin{equation*}
 \Lambda_j(\chi(V_{a'}(j-m))-\chi(V_{a'}(j)))+E_j\,,\qquad
 \Lambda_j=\int_{-H'}^{H'}\ind_{\{V_{a'}(j)\geq V_k(j)+l\}}\dd l\,.
\end{equation*}
Here $|E_j|\leq 2\lambda^2m^2$ since the change of value is at most $\lambda m$ and only lags within this distance of the switch affect the formula. The difference $V_{a'}-V_k$ is nonincreasing in the penalty center by \eqref{monge} for the first kernel and the ordered inequality for $-\lambda|y-j|$ for the second. Indeed for reversed assignments of the two centers either the chosen ends are reversed and paths can be exchanged, or the ends are ordered and the assignment of the penalties can be exchanged. Thus $\Lambda_j$ is monotone in $[0,2H']$. Partial sums of the clipped differences over consecutive $j$ are bounded by $2mH'$ by cancellation. Summation by parts bounds the absolute average of the main error over $J$ by $C m (H')^2/w$. Average also over $i$ in the middle third. The remaining difference telescopes at the same cost since $|B|\leq2(H')^2$. We obtain
\begin{equation*}
 p_*/2\leq C m (H')^2/w+2\lambda^2m^2\,.
\end{equation*}
Choose $\lambda$ small enough that the last term is at most $p_*/4$. Then $R$ is fixed, so $H'\leq C H$.
\end{proof}

\begin{proposition}\label{strict}
For each compact interior velocity interval there exist $\gamma,c>0$ such that
\begin{equation}\label{strictpow}
 |f'(x)-f'(y)|\geq c |x-y|^{1/\gamma}\,,
\end{equation}
throughout it. Consequently $I_d$ is a singleton for every $d\in\bD$, and for some $c_0>0$,
\begin{equation}\label{powerW}
 t^{c_0}\leq Q_t(v)^2\leq t^{1-c_0}\,,
\end{equation}
uniformly on each compact interior interval for large $t$.
\end{proposition}
\begin{proof}
We use the shrinkage argument in \citet[equation \texttt{f:shrinkbd}]{AP}. For $q\in P$ set
\begin{equation*}
 [v_-(l),v_+(l)]=\{y\in(-1,1): |f'(y)-q|\leq e^{-l}\}\,,\qquad
 U_q(l)=v_+(l)-v_-(l)\,.
\end{equation*}
For large $l$ the two extreme derivatives are attained, and all velocities concerned stay in a compact interior interval by the contact graph over a slightly larger slope interval. We prove that for fixed sufficiently small $\eta>0$ and sufficiently large fixed $L$,
\begin{equation}\label{shrink}
 U_q(l-L)\geq(1+\eta)U_q(l)\,,
\end{equation}
uniformly for large $l$. Suppose instead we have a violating sequence. Set $u=U_q(l)>0$, $v=(v_-(l)+v_+(l))/2$. At either endpoint $v_i=v_\pm(l)$ we have
\begin{equation*}
 g_{v_i}(r)/r\geq c e^{-l+L}\quad(r\geq 2\eta u)\,,
\end{equation*}
for every admissible radius. Indeed outwards within $\eta u$ the derivative changes by at least $e^{-l+L}-e^{-l}$. Integrate on the remaining part of that side in the second difference.

Take $n=e^{2l-L}/u$, $w=nu$, $Q=\sqrt w$. For $t\in[n/4,n]$ and either endpoint the scale $Q_i=Q_t(v_i)$ at its radius $r$ is at most $\sqrt{2\eta}\, Q$ for $r\leq2\eta u$. Otherwise $Q_i=r/g_{v_i}(r)\leq C e^{-L/2}Q$. For each integral displacement $z$ with $|z-nv|\leq w/8$, join the chord by velocities $v_-$ then $v_+$ with the exact durations and rounding the intermediate station. Each duration is in $[n/4,3n/4]$. The two shape values differ in sum from $n f(v)+q(z-nv)$ by at most $C w e^{-l}+C$, since throughout the velocity interval the derivative is within $e^{-l}$ of $q$. The first moment of the negative part of the full capped error from this plane is therefore at most
\begin{equation*}
 C(\sqrt\eta+e^{-L/2}) Q+O(1)\,,
\end{equation*}
by \eqref{pointtail}, using the exponentially small missing-route probabilities and $w e^{-l}=e^{-L/2}Q$. The positive part costs at most the same plus $C w e^{-l}$. Indeed the mean at $z$ is at most $n f(z/n)$ by comparison to the free score at the support there, since the cap is below the stay value after subtracting the spatial cost for large $n$.

Take start and end intervals of lengths at least $c' w$ with displacements in this range. Markov yields \eqref{pinrect} with $H=C'(\sqrt\eta+e^{-L/2}) Q+O(1)$ and $p=q$, $b=f(v)-qv$. The constants are independent of $\eta,L$, as is the lower bound in Lemma~\ref{pinlemma}. This is impossible for $\eta$ sufficiently small, then $L$ large. We obtain \eqref{shrink}.

Iteration down to a fixed threshold gives $U_q(l)\leq C e^{-\gamma l}$ with $\gamma=\log(1+\eta)/L$. This excludes equal derivatives at distinct velocities. For nearby derivatives use their midpoint as $q$ and $e^{-l}$ equal to half the difference. All slopes required on a compact velocity interval are in a compact subset of $\bD$. This proves \eqref{strictpow}. Integrating gives $g_v(r)\geq c r^{1+1/\gamma}$ locally uniformly at small radii. The defining equation \eqref{Q} gives the upper power in \eqref{powerW}, and \eqref{QW} gives the lower.
\end{proof}

