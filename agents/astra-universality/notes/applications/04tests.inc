
\subsection{The four tests}
\begin{proof}[Completion of the proof of Theorem~\ref{directed}]
\step{Fixed pairs and locality}
Let $K$ be a subsequential limit. Common translations follow by rounding the translation to a lattice vector, using the same vector at both ends. Round the cuts of a finite list of intervals consistently. The rewards in disjoint half-open intervals are independent, giving independence of the limiting arrays by continuity and countable dense evaluations. The order follows from \eqref{latticeorder}. Superadditivity follows by using the paths through a prescribed site, with each path counted once. We may use the grid in all these limits by the moduli just proved.

For a single pair with limiting duration $\theta>0$ choose grid approximations and let $h=t-s$ in lattice units. There is a unique nearby $\mu$ with $P'(\mu)=(j-i)/h$ for large $N$. Then $\mu-m_N=(y-x)/(a\theta P''(m))+o(1/a)$, with $x,y$ the scaled positions, and
\begin{equation*}
 R(U,V)=\frac{R_\mu(U,V)}{a}
         -\frac{(y-x)^2}{2\theta P''(m)}+o(1)\,.
\end{equation*}
Apply \eqref{rawcompact} at index $h$ and parameter $\mu$, translating the start to zero. The scaled terminal lies at zero on that characteristic. For every $q\geq1$ this gives
\begin{equation*}
 \limsup_N\PP\{|R_\mu(U,V)|>C r^2 h^{1/3}\}\leq C_q r^{-q}\,,
\end{equation*}
with constants independent of the limiting pair. Since $h^{1/3}/a\to\theta^{1/3}$, the open tail bound in the limit gives \eqref{one} with \eqref{lambdaP}, by integration with $q>2p$. This proves condition 1.

Apply Proposition~\ref{escape} to these scores at each fixed scale. Use only paths staying in the strip in the normalized moving coordinates. A step changes the scaled transverse coordinate by $O_h(N^{-2/3})$, where $h$ now denotes the fixed scale of Section~\ref{sec:escape}. An exit thus gives a site for \eqref{exit}. All split sites together number $O_h((N+1)^2)$ per start. Concatenation through a prescribed site is injective with additive rewards, and each path has a unique site at the cut. The logarithmic errors in Section~\ref{sec:escape} are $o(1)$ in these units. The strips of the two groups use disjoint independent rewards. This verifies condition 2.

\step{The initial data}
Suppose \eqref{rowtest} holds. Pass to a further subsequence on which $X_N$ tends in law to $X$. This continuous process is pinned with stationary increments by translation of the lattice row and its tight modulus. The moments proved after \eqref{growrows} give integrability of the unit supremum and uniform integrability at every fixed list. Thus $\E X(1)=0$, $\E X(1)^2=D$, and condition 4 holds.

For a fixed $h>0$ take $t=0$ and $s=-\lfloor Nh\rfloor$. Reverse both coordinates and transpose the scaled kernel between these layers. By the endpoint estimate the resulting law has limit $K_{0,h}$. The row $X_N$ is independent of this kernel since the original departure weights have times in $[s,0)$. For $U=[s,i]$ the output at $-x$ in the reflected coordinate is
\begin{align*}
 &a^{-1}\mathcal A_\tau\big(R_{m_N}(U,[0,j])+a X_N(-j/w):j\in\Z\big)\\
 &\hspace{16mm}
 =a^{-1}\big(H^{m_N}_s(i)-H^{m_N}_0(0)+sP(m_N)-m_N i\big)\,.
\end{align*}
After pinning at the station nearest $v_N s$, its law is the translated reflected row, with pin coordinate within $1/w$ of zero. Uniformly for a fixed bounded list of starting coordinates the restriction to $|j|\leq2rw$ changes the output by at most $a^{-1}\log2$ outside probability $C_{T,p}r^{-p}$ for $T>h+1$, by \eqref{outsiderow} and the chain calculation. On this compact interval the operation differs from a maximum by at most $e_N$ after scaling.

Thus the limiting pinned output is the pinning of $\sup_z\{X(z)+K_{0,h}(z,\cdot)\}$ in law. Indeed pass to the limit for compact maxima at a finite list including zero and then increase $r$. The full maxima are finite and attained, locally uniformly in the terminal coordinate on compact intervals. To see this, \eqref{momrow} gives $p$-norm at most $C_p\sqrt{|k|}$ at integer $k$ for $X(k)$ by passage to the limit. The unit oscillations have bounded $p$-norm by stationarity. The quadratic loss in \eqref{boxes} dominates these bounds and the score errors almost surely by summing the probabilities of exceeding $\epsilon k^2$ on unit intervals, for $p=4$ and all positive rational $\epsilon$. For fixed $h$ one uses a bounded number depending on $h$ of scaled unit intervals per ordinary interval. Hence the resulting function is continuous, so the finite lists suffice. The output has pinned law $X$, verifying condition 3.

Apply Theorem~\ref{ct}. The endpoint estimate already proved for reversal applies to all four conventions, which gives joint convergence.
\end{proof}

\subsection{Checking the row by maxima with prices}
The following sufficient test is useful when estimates are given for the original orientation of a row. Set $W_N(j)=H^{m_N}_0(j)-H^{m_N}_0(0)-m_Nj$. Let $B_D$ be two-sided Brownian motion with variance rate $D>0$, pinned at zero.

\begin{corollary}\label{price}
Under the assumptions of Theorem~\ref{directed} through \eqref{momrow}, \eqref{rowtest} and the field conclusion hold if for every fixed $M<\infty$, $M>0$,
\begin{equation}\label{prices}
 \sup_{b_j\in\R}
 \left|\E\max_{|j|\leq MN^{2/3}}(W_N(j)+b_j)
      -\E\max_{|j|\leq MN^{2/3}}(B_D(j)+b_j)\right|=o(N^{1/3})\,.
\end{equation}
They also hold if one knows directly $X_N\tod B_D$ in $C(\R)$.
\end{corollary}
\begin{proof}
Every subsequential limit $X$ has the same expected maxima with prices on finite lists, including the pin, as $B_D$. Indeed at fixed $N$ send unused prices to $-\infty$ in \eqref{prices}. Then reverse the sites, rescale the prices and use the grid points nearest the specified arguments. Brownian scaling and reflection, continuity in probability of the approximations and uniform integrability from \eqref{momrow} give the assertion. Take distinct nonzero arguments $x_i$ and a price $c$ at the pin. The right derivative at $c=0$ of $\E\max(c,\max_i(X(x_i)-b_i))$ equals $\PP\{X(x_i)\leq b_i\text{ for all }i\}$ by bounded convergence. This identifies all finite-dimensional laws and thus the law in $C(\R)$. Brownian independent increments give the second test in \eqref{rowtest}, since earlier differences use intervals disjoint from $(y,z)$. Uniform integrability passes both tests back to the rows.
\end{proof}

