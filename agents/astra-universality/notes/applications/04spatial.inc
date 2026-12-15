
\subsection{Stationary differences on a time interval}
Write $a=N^{1/3}$, $w=N^{2/3}$ and, for $U=[s,i]$ and $V=[t,j]$,
\begin{equation*}
 x=\frac{i-v_Ns}{w},\qquad y=\frac{j-v_Nt}{w},\qquad \theta=\frac{t-s}{N}\,.
\end{equation*}
Use $\sigma_l=S_{m_N+l/a}/a$ and $\ell_l=L_{m_N+l/a}/a$, where $l$ is a fixed real number. Write $R=R_{m_N}/a$. For $t>s$, Taylor's inequalities and $\ell_l,\ell_0\leq0$ give
\begin{align}
 \ell_0(U,V)&\leq \sigma_l(U,V)-\sigma_0(U,V)-l(y-x)+C l^2\theta\,,\label{penalty}\\
 \ell_l(U,V)&\leq \sigma_0(U,V)-\sigma_l(U,V)+l(y-x)-c l^2\theta\,.\label{reversepenalty}
\end{align}
The constants are an upper and a strictly positive lower bound on $P''/2$ on a fixed compact neighborhood of $m$. Throughout take $N$ sufficiently large for each finite list of $l$ to have all its parameters in that neighborhood.

For $T\geq1$ and $O=[0,0]$ we have
\begin{equation}\label{growrows}
 \left\|\sup_{|s|\leq TN,\,i\in\Z}
 \frac{|\sigma_l(O,U)|}{(1+|x|)^{3/4}}\right\|_p
 \leq C_{T,p}(1+\sqrt{|l|})\qquad (p\geq1)\,.
\end{equation}
Indeed the proof of \eqref{par} now permits bounded $b$ by Lemma~\ref{chartime} for every link. Reversal of the two coordinates in these estimates works by translation and antisymmetry for individual links. For $|x|\leq D_0$, $D_0\geq1$, the distance from the new characteristic is at most $(D_0+C_T|l|)w$. Thus the numerator has supremum of $p$-norm at most $C_{T,p}(1+\sqrt{D_0}+\sqrt{|l|})$, using order at least 12. Divide and sum over dyadic $D_0$ to obtain \eqref{growrows}.

For fixed $l$ the functions $\sigma_l(O,\cdot)$ have tight moduli on compact sets of the scaled grid. By this we mean that for each $\eps>0$ the upper limit in $N$ of the probability of oscillation greater than $\eps$ at distance $\gamma$ tends to zero as $\gamma\downarrow0$. Use the product grid with time $s/N$ and spatial variable $(i-\lfloor v_Ns\rfloor)/w$, changing positions by at most $1/w$. From Lemma~\ref{chartime} and \eqref{momrow} the $p$-norm of a difference is at most $C_{T,p,l}$ times the sum of the cube root of the time distance and the square root of the space distance. Indeed the added spatial length on a time step of $k\ne0$ layers is at most $2+C|l||k|/a$. On a fixed row the spatial estimate holds directly. For dyadic subdivisions of the two integer intervals as in \eqref{par}, include also the links between neighbors of each net. The maximum of the absolute differences at depth $j'$ has $p$-norm bounded by $C2^{-j'(1/3-2/p)}$ for $p\geq12$, since the link count is $O(4^{j'})$. Two points at distance at most $2^{-j'}$ project to points within a bounded number of links on that net for all sufficiently large $N$ at fixed $j'$. The tail sum over finer depths tends to zero, proving the modulus. The proof on a single row gives tightness of $X_N$ and bounded moments of all orders of its supremum on compact sets.

\subsection{A comparison for all long intervals}
We prove the spatial modulus for $R$, and for every $T\geq1$, $\delta>0$, $p\geq1$ and sufficiently large fixed $r$,
\begin{equation}\label{rawcompact}
 \limsup_{N\to\infty}\PP\left\{
 \sup_{\substack{|s|,|t|\leq TN,\,\theta\geq\delta\\ |x|,|y|\leq r}}
 |R(U,V)|>C_{T,\delta}r^2\right\}\leq C_{T,\delta,p}r^{-p}\,.
\end{equation}
The constants can be used uniformly for central parameters in a sufficiently small compact neighborhood of $m$.

Use \eqref{growrows} for $l=0,\pm1,\pm Kr$, for a fixed $K=K_\delta\geq1$ chosen below. Outside probability $C_{T,p}r^{-p}$ we have
\begin{equation}\label{eventrows}
 |\sigma_l(U,V)|\leq r^{1/8}(1+\sqrt{|l|})
 \big((1+|x|)^{3/4}+(1+|y|)^{3/4}\big)
\end{equation}
for all $|s|,|t|\leq TN$. This uses order $8p$ and additivity, without independence across parameters.

\step{An endpoint with high score}
For $|x|\leq r$, $|y|>2r$ and $0<\theta\leq2T$, take $l$ in \eqref{penalty} equal to the sign of $y$. The result is
\begin{equation}\label{outsiderow}
 \ell_0(U,V)\leq-|y|/4\,,
\end{equation}
since $|y-x|\geq |y|/2$ and $r^{1/8}(1+|y|)^{3/4}=o(|y|)$ uniformly here as $r\to\infty$. For each $s,t,i$ some station has $\ell_0\geq-e_N$ by \eqref{total}, where $e_N=a^{-1}\log(2TN+1)$. It therefore has $|y|\leq2r$ and $R(U,V)\geq-Cr^{7/8}-e_N$ at this station.

\step{Moving the endpoint of the equilibrium path}
Suppose $|x|\leq2r$, $\theta\geq\delta$ and $l=Kr$. For $y\leq2r$ we claim that $\ell_l(U,V)\leq-r^2$. For $-4r\leq y\leq2r$ the last two terms of \eqref{reversepenalty} sum to at most $4Kr^2-c\delta K^2r^2$. Choose $K$ so this is at most $-3r^2$. The random terms are $O_K(r^{11/8})$. For $y<-4r$ the linear term is at most $-Kr|y|/2$, absorbing the random errors by \eqref{eventrows}. The same bound holds with $l=-Kr$ for $y\geq-2r$. Thus for $l=Kr$ each maximizing endpoint in \eqref{total} at zero temperature lies strictly to the right of the window. At positive temperature at least half the mass lies there since $(2TN+1)e^{-ar^2}<1/2$ for large $N$. With $l=-Kr$ we get the corresponding conclusion on the left.

