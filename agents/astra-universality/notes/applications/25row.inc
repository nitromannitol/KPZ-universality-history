
\section{The stationary row for useful costs}\label{sec:ufinal}

Use an arbitrary useful law as in Section~\ref{sec:compcost}. Denote by $B_D$ two-sided Brownian motion of variance rate $D$. We use the station convention in \eqref{reflectpot}.

\begin{theorem}\label{ubrownian}
There is a function $D(m)>0$ on $|m|<\mu_\infty(1,0)$, bounded above and away from zero on compact subintervals, with the following properties. For each $c_0,C_0,P_0>0$ and $1\leq p<\infty$ there are $C,\eta>0$ such that for every sufficiently large integer $N$ and
\begin{equation*}
 c_0\log^2(2+N)\leq B\leq C_0\log^{P_0}(2+N)\,,
\end{equation*}
uniformly for $m$ on such a compact subinterval, with $d=-m$,
\begin{equation}\label{urowcouple}
 \inf_{\rm couplings}\left\|
    \max_{|i|\leq N}|Z^{B,d}(i)-B_{D(m)}(i)|
 \right\|_p\leq C N^{1/2-\eta}\,.
\end{equation}
The constants may depend also on the law and subinterval. In particular
\begin{equation}\label{uDlimit}
 D(m)=\lim_{N\to\infty} \frac{\E |Z^{\log^2(2+N),d}(N)|^2}{N}\,.
\end{equation}
\end{theorem}


\begin{proof}
We adapt M10.5--M10.7. Here we can use the individual pair bound \eqref{usigned} before symmetrization. The estimate \eqref{uallvar} also permits first identifying the variance at a single radius, and then comparing radii without forming a row of the original law.

\step{One increment}
First use even $N$ and the cap $B=\log^2(2+N)$, at depth as in Theorem~\ref{ucoeff}, increasing the exponent if necessary for Proposition~\ref{uidentity}. Write $Z=Z^{B,d}$,
\begin{equation*}
 Y_i=H_i-H_0-ei\,,\qquad J_i=H_{i+1}-H_i\,.
\end{equation*}
The $J_i$ are stationary, have mean $e$ by translating the launch prices, and satisfy $|J_i|\leq B$. Fix $k\geq1$ indices $i_a\in[-N,N]$ and set $X_a=Y_{i_a}/\sqrt N$. From \eqref{uallvar}, \eqref{ustriprow} and stationarity,
\begin{equation}\label{ustepsize}
 \left\|\max_{|i|\leq N}|Y_i+Z(i)|\right\|_2\leq C B\log(2+N)\,,\qquad
 \|Y_{i+l}-Y_i\|_2\leq C(\sqrt{|l|}+N^{1/8})\quad (|l|\leq 2N)\,.
\end{equation}
For the second bound split once if needed. At $|l|\geq N^{1/10}$ the cap is admissible there with fixed enlarged constant, and at smaller $|l|$ use the direct horizontal bound.

For $L$ bounded by $K_0$ with first partials bounded by $K_1$, and every station $j$,
\begin{equation}\label{uoneinc}
 |\E[(J_j-e)L(X)]|\leq C B N^{-1/4}(K_0+k K_1)\,.
\end{equation}
Indeed average over joint translations by $0\leq h<\lfloor\sqrt N\rfloor$. The translated $X$ uses $(Y_{i_a+h}-Y_h)/\sqrt N$, differing in each coordinate by $O(N^{-1/4})$ in second norm by \eqref{ustepsize}. The average of $J_{j+h}-e$ is a centered increment divided by $\lfloor\sqrt N\rfloor$, of second norm $O(N^{-1/4})$. This proves \eqref{uoneinc}.

\step{The covariance}
Write
\begin{align*}
 \psi_{aj}&=\ind_{\{0\leq j<i_a\}}-\ind_{\{i_a\leq j<0\}}\,,&
 c_{al}&=\ind_{\{l=i_a\}}-\ind_{\{l=0\}}\,,\\
 C_{ab}&=N^{-1}\sum_j\psi_{aj}\psi_{bj}\,,&
 D_N&=e^2+2q_N\,.
\end{align*}
For smooth $F$ on $\R^k$ with first and second partials bounded respectively by $K_1,K_2$, for some fixed $\delta\in(0,1/8)$,
\begin{equation}\label{uparts}
 \left|\E[X_a F(X)]-D_N\sum_b C_{ab}\E\partial_b F(X)\right|
 \leq C N^{-\delta}(k K_1+k^2 K_2)\,.
\end{equation}
To see this, use \eqref{utranslate} with $\phi(Q)=F((P(Q)_{i_a})_a)$, multiply by $\psi_{aj}/\sqrt N$ and sum over $j$. For the right hand side we have the identity
\begin{equation*}
 \sum_l c_{bl}\operatorname{sgn}(l-j)=\psi_{bj}+\psi_{b,j-1}\,,
\end{equation*}
using $\operatorname{sgn}(0)=0$. Thus the right hand side is
\begin{equation*}
 2 q_N\sum_b C_{ab}\E\partial_b F(X)
 +O\big(N^{-\delta}(k K_1+k^2 K_2)\big)\,.
\end{equation*}
Indeed use \eqref{usigned} with the projected derivative of bounded Lipschitz norm at most $K_1+k K_2$, taking $\delta$ smaller than its power. For each $b$ there are only $O(\sqrt N)$ short pairs with nonzero coefficient, each costing $C_\xi N^{\xi-1}K_1$ for each $\xi>0$ by Corollary~\ref{umarkmass}. This also absorbs the two possible jumps between $\psi_{bj}$ and $\psi_{b,j-1}$.

On the left the constant term in the Taylor expansion less the launch integral gives $\E[X_a F(X)]$ to error $C k K_1 N^{-2}$ by \eqref{ubottom}. The displacement of coordinate $b$ in the motion at $j$ is
\begin{equation*}
 N^{-1/2}\left(\sum_{l<j}c_{bl}J_l+t c_{bj} J_j\right)\,.
\end{equation*}
It has modulus at most $2B/\sqrt N$, giving total quadratic error $O(k^2 K_2 B^3/\sqrt N)$. The remaining linear term on the left is
\begin{equation*}
 \frac1N\sum_{b,l} c_{bl}\E\left[
 J_l\partial_bF(X)\left(\sum_{j>l}\psi_{aj}J_j+
            \frac12\psi_{al}J_l\right)\right]\,.
\end{equation*}
Drop the half term at cost $C k K_1 B^2/N$. Replace $J_j$ in the sum by $e$ at cost $C k K_1 B/\sqrt N$ by \eqref{ustepsize}, since the difference is a single signed centered increment. Replace $J_l$ by $e$ using \eqref{uoneinc} on $\partial_bF$. Since $\sum_{l<j} c_{bl}=-\psi_{b,j-1}$, this gives
\begin{equation*}
 -e^2\sum_b C_{ab}\E\partial_bF(X)
 +O\big(N^{-\delta}(k K_1+k^2 K_2)\big)\,.
\end{equation*}
Moving this term to the right proves \eqref{uparts}.


\step{A common limit}
For $N/2\leq l\leq N$ take the single coordinate $i_1=l$ and $F(x)=x$. With \eqref{ustepsize}, \eqref{uallvar} this gives
\begin{equation*}
 \left|l^{-1}\E |Z(l)|^2-D_N\right|\leq C N^{-\delta}\,.
\end{equation*}
In particular $D_N$ is bounded above and away from zero for large $N$. At two even radii $N\leq N'\leq2N$ use $l=N$ at both radii. By \eqref{utwocaps} the change in the normalized variance costs at most $C N^{-1/2}\log^C(2+N)$. Thus $|D_N-D_{N'}|\leq C N^{-\delta}$. Doubling and making a last comparison at ratio at most two proves convergence with error $O(N^{-\delta})$ to a common $D(m)$. Another comparison at $l=N$ and radius $2N$ proves \eqref{uDlimit} through all integers. The convergence is uniform on the stated compact intervals. We can replace $D_N$ in \eqref{uparts} by $D(m)$ with the same bound.


\step{Brownian comparison}
For $V$ an independent centered Gaussian vector with covariance $D(m)C$ and a $1$-Lipschitz test $u$ for the supremum norm, convolve the test with an independent standard Gaussian vector divided by $s\geq1$. This changes it uniformly by at most $C s^{-1}\sqrt{\log(2k)}$. The resulting $u_s$ has first, second and third derivatives in each choice of coordinates bounded by $1,Cs,Cs^2$, by putting all but the first derivative on the Gaussian density. Use \eqref{uparts} with
\begin{equation*}
 F_a(x)=(\partial_a u_s)(\sqrt t\,x+\sqrt{1-t}\,V)\,,
\end{equation*}
conditional on $V$. As in (M10.21), summing the identities and integrating by parts for the Gaussian vector gives
\begin{equation*}
 \left|\frac{\dd}{\dd t}\E u_s(\sqrt t\,X+\sqrt{1-t}\,V)\right|
 \leq C N^{-\delta} k^3 s^2\qquad (0<t<1)\,.
\end{equation*}
Indeed the covariance term from \eqref{uparts} cancels the Gaussian derivative exactly. The bounds $K_1=Cs\sqrt t$, $K_2=Cs^2t$ absorb the factor $1/(2\sqrt t)$, and a linear image of standard Gaussians allows singular covariance. Differentiation on interior compact intervals and continuity at the ends follow by integrability and the first derivative bound. Integrating and using \eqref{ustepsize} and symmetry of $V$, the difference between expectations on the $k$ coordinates of $Z/\sqrt N$ and of $B_{D(m)}/\sqrt N$ is at most
\begin{equation*}
 C\left(N^{-\delta} k^3s^2+s^{-1}\sqrt{\log(2k)}
                 +B\log(2+N)/\sqrt N\right)\,.
\end{equation*}


Take $s=k=\lceil N^{\delta/8}\rceil$ on a nearly uniform grid in $[-N,N]$ including both ends. Extend grid data by preceding values. Each full normalized vector differs from its extension in expected supremum norm by at most $C k^{-1/4}$. Indeed on each interval the fourth norm of the unnormalized maximum change is at most $C\sqrt{N/k}$ by stationarity and \eqref{uallvar} at this admissible length, and likewise for Brownian motion. Sum fourth powers over the intervals. Consequently expectations of every $1$-Lipschitz function of the full normalized vectors differ by $O(N^{-\delta/32})$. By the Kantorovich--Rubinstein formula \citep[Particular Case 5.16]{Vill} this gives \eqref{urowcouple} with $p=1$ and $\eta=\delta/32$ for even $N$ at the chosen cap.

For general $N,B$ in the assertion use the next even radius if needed and \eqref{utwocaps} on $[-N,N]$. The additional first norm is at most $C\log^C(2+N)$. Finally in each such coupling, the $2p$-norm of the supremum difference is at most $C_p\sqrt N$ by \eqref{uallvar} and the Brownian maximal bound. Interpolate with the first norm, obtaining the assertion with $\eta=\delta/(32(2p-1))$.
\end{proof}

