
\subsection{The width estimate}

Let $L=\lceil t^b\rceil$ with fixed $b>10/\delta$.
Average $N$ uniformly over $[L,2L]\cap\Z$, writing a
bar for this average. Take $1\le j\le w_t$, so Lemma
\ref{closeend} applies for every such $N$. By
\eqref{ends}--\eqref{endres} and Proposition~\ref{cutgain},
\[
 \bar H_{j+R}(s+a)-\bar H_j(s)-a\bar H_j'(s)
        =\overline{\sum_{l=0}^{N-3} g_l(a)}+O(L^{-\delta}).
\]
For $a=0$ this gives $\bar H_{j+R}\ge \bar H_j-CL^{-\delta}$
pointwise. Average the display at $a=\pm1$, using that
lower bound on the two translated arguments and the upper
bound of Proposition~\ref{cutgain} on the right. We obtain
for $\rho=c/\log^{C}(2+L)\in(0,1/4]$ sufficiently small,
\begin{equation}\label{stepcall}
 \bar H_{j+R}(s)\ge (1-2\rho)\bar H_j(s)
      +\rho\bar H_j(s-1)+\rho\bar H_j(s+1)-C L^{-\delta}.
\end{equation}
The constants are independent of $j,s$.

By stationarity $\bar H_1(s)\ge b(s)$ by Jensen's
inequality. Take $k$ maximal with $j=1+kR\le w_t-1$.
Iterate \eqref{stepcall} at zero. The lower bound is
at least $\E B_k^+-CkL^{-\delta}$ for the walk $B_k$
started at zero with steps $-1,0,1$ of probabilities
$\rho,1-2\rho,\rho$. Its variance is $2k\rho$ and
its fourth moment is at most $2k\rho+12(k\rho)^2$.
Since $k\ge c W_t\ge c't^\xi$ by Proposition~\ref{first},
Cauchy--Schwarz on $\{B_k^2\ge k\rho\}$ and symmetry
give $\E B_k^+\ge c\sqrt{k\rho}$. Therefore
\begin{equation}\label{startvar}
       \overline{\E |U_N(j)-U_N(0)|}\ge c\sqrt{W_t\rho}
\end{equation}
for large $t$, using $b(x)\le\log 2+|x|$.

Prepend an independent passage of duration $t$ to either
of two stations at distance $j$ in the hull of $I_t$.
Both losses have mean at most $CS_t$ by \eqref{tail}
and M, (4.5). The free value using both slabs dominates
the maximum of these two continued values, giving
\[
 \tfrac12\E |U_N(j)-U_N(0)|
      \le \E U_{N+t}(0)-\E U_N(0)+CS_t
\]
by stationarity. After averaging, only $2t$ boundary
terms survive in the difference, of total cost
$O(t\sqrt{\log(2+L)/L})$ by \eqref{freemean}.
This proves \eqref{width} using \eqref{startvar}.

