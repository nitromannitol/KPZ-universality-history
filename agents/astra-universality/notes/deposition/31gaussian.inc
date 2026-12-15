
\section{The law of the spatial profile}\label{sec:gauss}
The next comparison follows \citet[Lemma \texttt{h:kappa} and Proposition \texttt{h:gauss}]{AP}. Throughout the last sections take the constants for a slightly larger compact interval of velocities than the one under consideration. We write $v_q$ for the contact at slope $q\in\bD$. By Proposition~\ref{strict} and the subgradient description in Section~\ref{sec:rough}, $b'(q)=-v_q$ and $f'(v_q)=q$. In particular $b'$ is continuous and strictly increasing there. Write $B$ for standard two-sided Brownian motion starting at zero. We use Brownian scaling \citep[Section 7.1, (7.1.1)]{Dur}.

\subsection{The variance per unit length}
Let $N$ satisfy \eqref{groups} and let $F=F_{N,p}$ as in \eqref{profile}. Put
\begin{equation*}
 G_{N,p}(k)=\frac12 \E(F(k)-F(0))^2\,,\qquad
 a_0=\min(\theta,\tau_0,1/200)\,,\qquad s=\lceil W n^{-a_0}\rceil\,.
\end{equation*}
Using singleton groups at $0,k$ with zero offers, take $\phi=1$ in \eqref{responseeq}. By \eqref{remainder}, writing $G=G_{N,p}$, we have
\begin{equation*}
 G(k+1)-G(k)=\Gamma_{n,v}+O(n^{-a_0})
 \qquad (s\leq k\leq W n^{\tau_0}-1)\,.
\end{equation*}
We have $G(k)\leq Ck$ by \eqref{spatialmax}, and $W\geq c n^{2\rho}$ by \eqref{timepower}. Sum first to $\lfloor W\rfloor$ and then to every $k$ comparable to $W$. For every fixed $0<c_0<1$ we obtain
\begin{equation}\label{ratioG}
 0\leq \Gamma_{n,v}\leq C\,,\qquad
 \left|G(k)/k-\Gamma_{n,v}\right|\leq C_{c_0}n^{-a_0}
 \qquad(c_0W\leq k\leq W/c_0)\,.
\end{equation}
At scales $n\leq t\leq 2n$ the common choices $N=t^{1+\xi}$ and $k=\lfloor W_n\rfloor$ give $|\Gamma_{n,v}-\Gamma_{t,v}|\leq Cn^{-a_0}$ by \eqref{growthQ}. Summing on dyadic intervals gives a limit $\Gamma(v)$ with the same rate, uniformly. Put $\sigma(v)=\sqrt{2\Gamma(v)}$.

We give a modulus in slope. If $|q-p|\leq1/Q$, then
\begin{equation}\label{slopeQ}
 |v_q-v|\leq C u_n\,,\qquad Q_n(v_q)\asymp Q\,,\qquad
 Q_{N+n}(v_q)\leq C\sqrt{N/n}\,Q\,.
\end{equation}
Indeed, the mass of $-\dd f'$ on each side up to distance $u_n$ is comparable to $g_v(u_n)/u_n=1/Q$ by Proposition~\ref{doubling}. It increases by a factor at least $1+c$ at each doubling. This proves the first bound. At $v_q$ the mass up to $u_n$ on both sides together remains comparable by a bounded number of adjacent interval comparisons, so $g_{v_q}(u_n)\asymp g_v(u_n)$. In \eqref{Q} the ratio $g_{v_q}(u)/\sqrt u$ grows at least as the square root, proving the second bound. The last follows by \eqref{growthQ}.

Use \eqref{ratioG} at both slopes with $k=\lfloor \min(W_n(v),W_n(v_q))\rfloor$ and $N=n^{1+\xi}$. The increment at these slopes changes in second norm by at most $C N|q-p|$ by \eqref{word}, since on a common realization the displacement is bounded by the maximal word length at each of the two starts. The second norm of each increment is at most $C\sqrt k$. Thus
\begin{equation*}
 |\Gamma(v_q)-\Gamma(v)|\leq C(n^{-a_0}+N|q-p|)\,.
\end{equation*}
For $|q-p|$ small and positive use $n=|q-p|^{-1/4}$, allowed since $Q\leq C\sqrt n$. This gives H\"older exponents $a_0/4$ and $a_0/8$ in slope for $\Gamma$ and $\sigma$, respectively.

\subsection{Replacing increments by normal variables}
Let $\beta=a_0/20$. We first compare expected maxima since a single test with prices determines the joint law of a pinned profile.
\begin{proposition}\label{gauss}
For $1\leq j\leq n^\beta$, integers $y_1<\cdots<y_j$ in $[-n^\beta W,n^\beta W]$ with successive gaps at least $s$, and every list $u_i\in\R$,
\begin{equation}\label{gaussmax}
 \left|\E\max_i\{u_i+F(y_i)-F(0)\}
       -\E\max_i\{u_i+\sigma(v) B(y_i)\}\right|\leq C n^{-\beta}Q\,.
\end{equation}
For $v=v_n\to v_*$ and all choices of $N$ in \eqref{groups},
\begin{equation}\label{gaussrow}
 \left(\frac{F(Wx)-F(0)}{Q}\right)_{x\in\R}
 \tod \big(\sigma(v_*)B(x)\big)_{x\in\R}\,,
\end{equation}
locally uniformly in law, using linear interpolation.
\end{proposition}

\begin{proof}
For each gap add an independent normal variable of standard deviation $\eps Q$, $\eps=n^{-3\beta}$, to every offer on its right. Use independent centered variables throughout. The smoothing costs at most $Cj\eps Q$ in either maximum.

Shorten a gap by moving every site on its right one column to the left, leaving distance at least $s$. Keep the first site fixed. At the shorter configuration add a fresh normal variable of variance $2\Gamma(v)$ to every offer to the right. Condition on all the earlier noises except for the initial smoothing on this gap, whose density is $\varphi$. Form $\Delta$ at the shorter configuration without that smoothing or the fresh noise. The expected maximum before shortening minus the one just after shortening, both smoothed but before the fresh addition, is
\begin{equation*}
 \Gamma(v)\E\varphi(\Delta)+O(Q^{-1}\eps^{-2}n^{-a_0})\,.
\end{equation*}
Indeed, apply \eqref{responseeq} with $Q\varphi(Q\,\cdot)$, dividing through first by $C\eps^{-2}$ for the size and Lipschitz bounds, and use \eqref{ratioG} and the rate of convergence. The maximum at the shorter list as a function of lag has slope jump one at $\Delta$. After smoothing and averaging its second derivative at zero is $\E\varphi(\Delta)$ and its fourth derivative is bounded by $\|\varphi''\|_\infty\leq C(\eps Q)^{-3}$. The fresh normal variable increases this smoothed maximum in expectation by
\begin{equation*}
 \Gamma(v)\E\varphi(\Delta)+O((\eps Q)^{-3})\,,
\end{equation*}
by the Taylor formula through order three. The principal terms agree.

Shorten all gaps to $s$ in at most $2n^\beta W$ steps. The total error divided by $Q$ is at most
\begin{equation*}
 Cn^\beta\big(\eps^{-2}n^{-a_0}+\eps^{-3}/W\big)\leq C n^{-\beta}\,.
\end{equation*}
Replace all remaining $F$ values by the first at expected cost at most $C\sqrt{js}$ by \eqref{spatialmax}. Its difference from $F(0)$ has mean zero. Complete the normal variables to the variances of the original gaps at cost at most $C j\sqrt s$. One may change the pin of the resulting Brownian motion by subtracting a common mean-zero variable. These errors and the smoothing cost are $O(n^{-\beta}Q)$.

The bound \eqref{holder} gives tightness of the pinned, rescaled profiles by compactness of bounded equicontinuous sets after closure \citep[p.~1, Theorem]{AA}, using a compact exhaustion, and gives uniform integrability of their suprema on compacts. We use subsequential compactness of tight laws, continuous mapping and the closed and open set inequalities from \citet[p.~1, Results 3 to 5]{Lot}. At every finite list of distinct scaled points containing zero, rounding to the nearest sites costs $o(1)$ in scaled first moment. Use \eqref{gaussmax} with prices multiplied by $Q$, and Brownian scaling. For each subsequential limit $X$ we obtain the same expected maxima with prices as for $\sigma(v_*)B$. The right derivative in $c$ of the expected maximum of $c$ at zero and $X(x_i)-b_i$ at the other sites is
$\PP\{X(x_i)\leq b_i+c\text{ for every }i\}$ by bounded convergence. This identifies all finite-dimensional laws, hence the law on continuous functions.
\end{proof}

