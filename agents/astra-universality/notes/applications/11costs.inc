
\section{First passage on the square lattice}\label{sec:first}

Angles will be specified by the velocity $v$ in the direction $(v,1)$. Rotating the lattice covers the remaining directions. Let $\tau$ be a finite nonnegative edge cost, with independent copies on the unoriented edges. We give two verifications of the row test. The first uses the estimates in \citet{Fi} for absolutely continuous costs with a moment above one. The second uses the extension to useful distributions in \citet[Sections F12--F13]{U} and the estimates below. It needs no moments.

\subsection{A consequence of the price test}

\begin{lemma}\label{removeeps}
In Theorem~\ref{und}, one can allow a factor $C_{p,\eps}|k|^\eps$ on the right of \eqref{momrow} for every $\eps>0$. The same holds in the spatial hypothesis of Theorem~\ref{fromprices}.
\end{lemma}

\begin{proof}
Work on a compact label interval. Write $n=|k|$, $Z=W^\mu(k)/\sqrt n$ in the notation of \eqref{pricepower}, and $V\sim\mathcal N(0,D(\mu))$. Keep only the stations $0,k$ in \eqref{pricepower} by sending all other prices to $-\infty$. Integrability at each fixed $n$ permits this. Then for every real $x$,
\begin{equation*}
 \left|\E(Z-x)_+-\E(V-x)_+\right|\leq Cn^{-\xi}\,.
\end{equation*}
Both variables are centered, so the same estimate holds on replacing both by their negatives. Testing $x=0$ at a single sufficiently large admissible $n$, fixed over the labels, shows that $D(\mu)$ is bounded above. In the array case fix $N$ sufficiently large too.

For $x\geq1$, comparison at $x/2$ now gives
\begin{equation*}
 \PP(|Z|>x)\leq C e^{-c x^2}+C n^{-\xi}/x\,.
\end{equation*}
For $p\geq2$ put $\theta=\xi/(2p)$. Integrating this tail against $p x^{p-1}$ up to $n^\theta$, and bounding probabilities by one below the stated range, gives a bounded truncated moment. Beyond $n^\theta$ the remaining contribution is bounded by $n^{-p\theta}\E|Z|^{2p}\leq C$, using the assumed bound at $\eps=\theta/2$. Smaller orders follow by monotonicity. The argument applies separately on every fixed polynomial range, as required.
\end{proof}

\subsection{Centering and the choice of potential}

Let $\mu$ be the time constant, the limit in probability of the plane cost from zero to $\lfloor nz\rfloor$ divided by $n$, as a function of $z\in\R^2$. We use the equivalent mean definition in Proposition~\ref{acrow}. Put
\begin{equation}\label{fframe}
 A_0=\mu(1,0)\,,\qquad f(v)=-\mu(v,1)\,,\qquad
 P(m)=\sup_{v\in\R}\{f(v)+mv\}\quad (|m|<A_0)\,.
\end{equation}
We specify the input estimates with the sign convention of \citet[Sections 2 and 6]{Fi}. Thus $d=-m$ and their $b(d)$ is $P(m)$. Use a cutoff $M=\log^2(2+N)$ and let $\mu_M$ denote the time constant for the modified costs. Use $P_N$ from \eqref{fframe} with $\mu_M$ in place of $\mu$.

Suppose $\mu$ is a norm with locally H\"older gradient off the origin, invariant under the lattice reflections. Suppose $\mu_M$ are norms with the same symmetries, with uniform error at most $Ce^{-cM}$ on the unit circle. Then $\mu(v,1)\geq A_0\max(|v|,1)$ by convexity and the symmetries. The same estimate applies at the cutoff with $\mu_M(1,0)$. Hence the suprema for the two pressures occur at bounded velocities, locally uniformly in $m$, and $|P_N-P|\leq C'e^{-cM}$. For every pair of maximizing velocities $v_0,v_1$ at $m,m+r/2$, respectively,
\begin{equation*}
 f'(v_0)=-m\,,\qquad f'(v_1)=-m-r/2\,,\qquad v_1-v_0\geq c r^{1/\omega}\,,
\end{equation*}
for small $r>0$, by concavity and the H\"older gradient with exponent $\omega\in(0,1]$. These velocities are subgradients of $P$ at the respective labels. Supporting $P(m-r)$ and $P(m+r/2)$ at $m$, and $P(m+r)$ at $m+r/2$, gives $\Delta_m(r)\geq r(v_1-v_0)/2$. This proves \eqref{lowerpower} even if a maximizing velocity has yet to be shown unique.

Write $H^{M,d}$ for a potential for the modified costs with stationary increments of mean gradient $(d,P_N(m))$, whose absolute increments are bounded by plane costs. Suppose from each point there is a ray visiting arbitrarily low rows on which its increase is exactly the cost along every prefix. Construct the potential in the centrally reflected environment and take
\begin{equation}\label{reflectpot}
 H_s^m(i)=H^{M,d}(-i,-s)\,,\qquad
 Z^{M,d}(j)=H^{M,d}(j,0)-H^{M,d}(0,0)-dj\,.
\end{equation}
The reflected rays give the paths in \eqref{udom}. The mean difference is $(t-s)P_N(m)+d(j-i)$ and the centered spatial increments from zero are $Z^{M,d}(-j)$. Reflection of the station index preserves the two-sided Brownian law. Thus we need the spatial and price estimates for $Z^{M,d}$.

Once these estimates are proved, Theorem~\ref{und} gives the joint modified field limit for the plane and the two slabs. In particular $P''>0$ and $P'$ is a bijection onto $\R$. Indeed the maximizer at each interior label is now unique and equals $P'(m)$. If $P'$ stayed bounded at the right end of the label interval, some $v$ would have $f'(v)=-A_0$. By concavity and the asymptotic slope, $f$ would be affine of slope $-A_0$ to the right of that point. The resulting expression $\mu(x,t)=A_0x+c_0t$ near $(1,0)$ for $t>0$ forces $c_0=0$ by differentiability and reflection in time. By interchange of the axes this gives a constant interval about zero for $f$, contradicting uniqueness at $m=0$. The left end follows by symmetry. Here and below interchange of axes holds by identical edge laws. Thus a velocity $v$ corresponds to $m=-f'(v)$, and $f''(v)=-1/P''(m)$ is locally H\"older continuous and strictly negative.

\subsection{Absolutely continuous costs}

\begin{proposition}\label{acrow}
For absolutely continuous $\tau$ with $\E\tau^{p_0}<\infty$ for some $p_0>1$, all the preceding tests hold for the modification replacing costs above $M$ by $M$ plus independent uniform variables on $[0,1]$. The variance parameter $D(m)$ is the value at $d=-m$ in \citet[Theorem 10.3]{Fi}.
\end{proposition}
\begin{proof}
In \citet{Fi} use (2.1), Corollary 2.3 and Theorem 5.1 for the norm, cap error and gradient. Proposition 6.2 there applies to these capped laws and gives the potential in \eqref{reflectpot}. The moment condition on the minimum of four independent costs holds already before capping, since its fourth power is bounded by their product. The downward direction of the ray follows from the cone estimate in Section 6.1 there. These inputs are for each fixed label and hold simultaneously over the countable set of vertices.

For the prices, Theorem 22.1 verifies the signed comparison in Theorem 10.3 of that paper. In particular (10.13) bounds the expectation of the maximum coupling error on $[-k,k]$ by $C k^{1/2-\gamma}$ for some $\gamma>0$ in the original law. For the modified row (10.1) adds at most $C k^{1/4}\log(2+k)$, since $M/\log(2+k)$ tends uniformly to infinity on each fixed polynomial range. Each priced maximum is $1$-Lipschitz in the supremum norm, giving \eqref{pricepower} directly by these two comparisons of expectations.

For each fixed $p\geq2$ use Corollary 10.2, in particular (10.6), with observation radius $k$ rounded up to an even integer and a sufficiently large fixed depth power. This compares the negative of the capped row to centered cost increments on that strip, with error at most $C_p(M+1)\log(2+k)$ in $p$-norm. By (21.1) the latter increments at distance $k$ have norm at most $C_{p,\epsilon}\sqrt{k}\,k^\epsilon$ for every $\epsilon>0$, by decreasing the exponent there to account for the fixed power in the depth. The same cap is used throughout. It is bounded by a constant times $\log^2(2+k)$ on the range, as allowed in Section 9 there. Lemma~\ref{removeeps} gives \eqref{momrow}. This verification stops before the curvature and field arguments of \citet{Fi}.
\end{proof}

