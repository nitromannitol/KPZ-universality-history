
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

For fixed $l$ the functions $\sigma_l(O,\cdot)$ have tight moduli on compact sets of the scaled grid. By this we mean that for each $\eps>0$ the upper limit in $N$ of the probability of oscillation greater than $\eps$ at distance $\gamma$ tends to zero as $\gamma\downarrow0$. Use the product grid with time $s/N$ and spatial variable $(i-\lfloor v_Ns\rfloor)/w$, changing positions by at most $1/w$. From Lemma~\ref{chartime} and \eqref{momrow} the $p$-norm of a difference is at most $C_{T,p,l}$ times the sum of the cube root of the time distance and the square root of the space distance. Indeed the added spatial length on a time step of $k\ne0$ layers is at most $2+C|l||k|/a$. On a fixed row the spatial estimate holds directly. Use a product of compact intervals of positive lengths covering the compact set. For dyadic subdivisions of the two integer intervals as in \eqref{par}, include also the links between neighbors of each net. In a frozen coordinate those links have length one lattice spacing, with norm cost $O_{T,p,l}(N^{-1/3})$. This is $O_{T,p,l}(2^{-j'/3})$ through the last depth $j'\leq\log_2 N+O_T(1)$ when both coordinates freeze, taking a product contained in $[-2T,2T]^2$ by increasing $T$. The maximum of the absolute differences at depth $j'$ has $p$-norm bounded by $C2^{-j'(1/3-2/p)}$ for $p\geq12$, since the link count is $O(4^{j'})$. Two points at distance at most $2^{-j'}$ project to points within a bounded number of links on that net for all sufficiently large $N$ at fixed $j'$. The tail sum over finer depths tends to zero, proving the modulus. The proof on a single row gives tightness of $X_N$ and bounded moments of all orders of its supremum on compact sets.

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
 \big((1+|x|)^{3/4}+(1+|y|)^{3/4}\big)\,,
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


\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=0.75cm,y=0.68cm,>=Latex]
 \foreach \shift in {0,8}{
 \begin{scope}[shift={(\shift,0)}]
 \draw[gray] (0,0)--(0,4.3) (5,0)--(5,4.3);
 \draw[gray,very thick] (5,1.05)--(5,3.1);
 \draw[blue!60!black,very thick] (0,1)--(.65,1.4)--(1.55,1.15)--(2.7,2.6);
 \draw[orange!80!black,very thick] (0,3.2)--(1,3.05)--(2.05,3.3)--(2.7,2.6);
 \ifnum\shift=0\relax
 \colorlet{up}{blue!60!black}\colorlet{down}{orange!80!black}
 \else
 \colorlet{down}{blue!60!black}\colorlet{up}{orange!80!black}
 \fi
 \draw[up,very thick] (2.7,2.6)--(3.6,3.3)--(4.38,3.36)--(5,4);
 \draw[down,very thick] (2.7,2.6)--(3.6,2.45)--(4.4,1.8)--(5,2.05);
 \foreach \p in {(0,1),(0,3.2),(5,2.05),(5,4),(2.7,2.6)}\fill \p circle (1.6pt);
 \node[left] at (0,1) {$U_1$};
 \node[left] at (0,3.2) {$U_2$};
 \node[right] at (5,2.05) {$V$};
 \node[right] at (5,4) {$V'$};
 \node[below] at (0,0) {$s$};
 \node[below] at (5,0) {$t$};
 \draw[->] (1.3,0)--(3.7,0) node[below,midway] {time};
 \end{scope}}
\end{tikzpicture}
\caption{Exchange after the first common vertex preserves the sum of the rewards. The heavy gray segment is the terminal window. Increasing the slope puts at least half the equilibrium mass from $U_1$ beyond this segment at points such as $V'$.}\label{fig:rowexchange}
\end{figure}

\step{Spatial increments}
Fix $U_1=[s,i_1]$, $U_2=[s,i_2]$, $i_1<i_2$, and $V=[t,j]$ in the windows of radius $2r$, with $\theta\geq\delta$. These pairs are feasible for all sufficiently large $N$. Exchange the tails after the first common vertex of two paths from $U_1,U_2$ to $V'=[t,j'],V$ when $j'\geq j$, as in Figure~\ref{fig:rowexchange}. Such a vertex exists since the station difference changes by at most one per step. The map is injective since it preserves the first common vertex. Hence for maxima by addition, and for sums of exponential weights by multiplication and summation,
\begin{equation}\label{latticeorder}
 G(U_2,V)-G(U_1,V)
 \leq G(U_2,V')-G(U_1,V')\,,
\end{equation}
whenever $V'$ is reachable from $U_1$. The exchange also proves reachability from $U_2$.

For $l=Kr$ use all $V'$ beyond the window. Subtract $C_{m_N+l/a}$ in \eqref{latticeorder}. This leaves the inequality unchanged since its initial increment is independent of the terminal. At positive temperature multiply the resulting inequality after exponentiation by the transition probability from $U_1$ to $V'$. Summing gives
\begin{equation*}
 \frac12\exp\{a(\ell_l(U_2,V)-\ell_l(U_1,V))\}\leq1\,.
\end{equation*}
At zero temperature take a maximizing $V'$ from $U_1$ to get $\ell_l(U_2,V)-\ell_l(U_1,V)\leq0$. Returning to $R$, with $x_i$ the scaled positions of $U_i$, gives
\begin{equation*}
 R(U_2,V)-R(U_1,V)\leq
 \sigma_l(U_2,U_1)+l(x_2-x_1)+a^{-1}\log2\,.
\end{equation*}
With $l=-Kr$ use the left endpoints from $U_2$. This gives the reverse inequality with that $l$ and error $-a^{-1}\log2$. These bounds give tight spatial moduli for the first station uniformly over the two times with gap at least $\delta$, by first fixing $r$ large and then using the moduli of the two $\sigma_l$.

The same bounds in probability hold for the last station by reversing both lattice coordinates and transposing the score. This replaces the departure convention by the arrival convention. The maximal difference between conventions on each fixed compact tends to zero in probability since there are $O_{r,T}(N^{5/3})$ possible endpoint sites and $\E|\eta|^6<\infty$. In particular, by \eqref{eventrows} the change of the score in the last station throughout this window is at most $C_{T,\delta}r^2$ outside an event of upper limiting probability $C_{T,\delta,p}r^{-p}$. Compare to the high score at an endpoint of radius at most $2r$ proved above. This gives the lower bound for \eqref{rawcompact}. The upper bound follows from $R\leq\sigma_0$ and \eqref{eventrows}.

\subsection{The time modulus}
On compact sets of long intervals $\ell_0=R-\sigma_0$ is now bounded below in probability uniformly, and has tight spatial moduli. Consider $s<u<t$. For $Z=[u,k]$ write $z=(k-v_Nu)/w$. Additivity of $S$ and composition give
\begin{equation}\label{transcut}
 0\leq \ell_0(U,V)-
 \max_k\{\ell_0(U,Z)+\ell_0(Z,V)\}\leq e_N\,,
\end{equation}
for feasible $U,V$ and $|s|,|t|\leq TN$. The upper bound uses at most $2TN+1$ reachable sites at the cut.

Fix a compact window $|x|,|y|\leq r$, $\theta\geq\delta$ and $|s|,|t|\leq TN$. Given an arbitrarily small error probability take $M>2$ so that $\ell_0(U,V)\geq-M+1$ throughout this window up to that error in the upper limit. For each fixed $\gamma\in(0,1)$ there is $\epsilon\in(0,\delta/2)$ such that up to a further error of the same probability,
\begin{equation*}
 \ell_0(U,Z)\leq-M
 \quad\text{for all } 0<(u-s)/N<\epsilon\,,\quad |z-x|\geq\gamma\,.
\end{equation*}
Indeed by \eqref{growrows}, with a deterministic large $C'$ independent of $l$, the right side of \eqref{penalty} for $U,Z$ using $l$ and $-l$, $l>0$, is bounded for the appropriate sign by
\begin{equation*}
 C'(1+\sqrt l)(1+|z-x|)^{3/4}-l|z-x|+C l^2\epsilon\,.
\end{equation*}
Choose $l$ large enough first, since $(1+d)^{3/4}/d$ is bounded for $d\geq\gamma$, then decrease $\epsilon$.

Since $\ell_0(Z,V)\leq0$, a maximizing $k$ in \eqref{transcut} satisfies $|z-x|<\gamma$ for $e_N<1$. By \eqref{total} some $k$ with $|z-x|<\gamma$ also has $\ell_0(U,Z)\geq-e_N$. Comparing with these two choices shows that the difference from $\ell_0(U',V)$ for $U'$ at time $u$ within $\gamma$ of $x$ in scaled space is bounded in absolute value by $e_N$ plus the first spatial modulus at $2\gamma$ on the enlarged window of radius $r+1$ and gap $\delta/2$. All these longer pairs are feasible for large $N$. First take $\gamma$ small to control this modulus, then take $\epsilon$ as above. Adding back $\sigma_0$ proves the first time modulus of $R$. Reversal proves the other one. To change both arguments use an intermediate pair, enlarging the compact and reducing the minimum gap by a factor of two. This proves joint equicontinuity in probability. The interpolation cells have vanishing mesh and the interpolation is a convex combination of corner values. Together with \eqref{rawcompact} we get tightness on every compact and hence on $\D$.

