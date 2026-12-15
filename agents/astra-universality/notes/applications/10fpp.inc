
\section{An undirected lattice criterion}\label{sec:undirected}

Use vertices $U=(i,s)$, $V=(j,t)$ of the square lattice. The second coordinate is time. Independently on the unoriented nearest-neighbor edges put identically distributed nonnegative costs, possibly with a law depending on $N$. A path may move in either direction in time. Write $G(U,V)$ for the negative of the infimum of the costs of finite paths from $U$ to $V$. For $s<t$, restriction to $s\leq t'\leq t$ at all vertices of the path gives the \textbf{closed slab} score $G^{\rm c}$. Requiring $s<t'<t$ at every vertex other than the ends gives the \textbf{open slab} score $G^{\rm o}$. We use the latter only when $t-s\geq2$.

\subsection{A test before obtaining high regularity}
Suppose the costs are at most $(\log N)^{C_0}$ for a fixed $C_0$ at all large $N$. In the applications we first use a common truncation. A \textbf{polynomial range} means $N^{a_0}\leq k\leq N^{a_1}$ for fixed $0<a_0<a_1<\infty$. A polynomial box has side length at most a fixed power of $N$ and may have a deterministic center. Unless indicated otherwise all estimates below are uniform on compact subintervals of a fixed open interval $I_0$ of labels, for sufficiently large $N$. Constants can depend on the subinterval, polynomial ranges and boxes, and moment and probability orders.

Let $P$ be finite and convex on $I_0$. We need only a power lower bound on its symmetric difference. On each compact subinterval assume that there are $c>0$ and $a\geq2$ finite with
\begin{equation}\label{lowerpower}
 \Delta_m(r)=P(m+r)+P(m-r)-2P(m)\geq c r^a\,,
\end{equation}
for all sufficiently small $r>0$. Assume also the following properties.
\begin{enumerate}
\item For each label $m$ let $H_s^m(i)$ be a potential with stationary differences in the environment. Write $C_m(U,V)=H_s^m(i)-H_t^m(j)$. For all sites and every fixed $D_0>0$,
\begin{equation}\label{udom}
 C_m(U,V)\geq G(U,V)\,,\qquad
 \E C_m(U,V)=(t-s)P_N(m)-m(j-i)\,,\qquad
 |P_N(m)-P(m)|\leq C_{D_0}N^{-D_0}\,.
\end{equation}
From every $U$ there is a path up to the first hit of each higher row, such that on every prefix to $Z$ the negative of its cost equals $C_m(U,Z)$. We call such a path \textbf{calibrated}. These requirements on all sites and paths are almost sure at each prescribed label.
\item The spatial estimate \eqref{momrow} holds for $|k|$ in every polynomial range. The estimate \eqref{pricepower} holds for $n$ in every polynomial range with $D(m)>0$ independent of $N$. In these estimates the constants and positive exponent may depend on the range.
\end{enumerate}

As in Section~\ref{sec:rows} write $R_m=G-(t-s)P(m)+m(j-i)$, use $S_m$ for the same centering of $C_m$ and write $L_m=R_m-S_m$. The superscripts $\mathrm o,\mathrm c$ will denote the corresponding changes to $G$ and its centered versions. Thus all three versions of $L_m$ are nonpositive, for all pairs where they are defined.

\begin{theorem}\label{und}
Under these assumptions $P''$ exists, is strictly positive and is locally H\"older continuous. The function $D$ is locally H\"older continuous. For every deterministic $m_N\to m$ in $I_0$ set $v_N=P'(m_N)$ and use coordinates
\begin{equation*}
 \left(\frac{s}{N},\frac{i-v_Ns}{N^{2/3}}\right)
 \quad\text{in time and space, respectively}\,.
\end{equation*}
Let $K^N$ be $R_{m_N}/N^{1/3}$ in these coordinates with interpolation as in Section~\ref{sec:rows}, assigning zero to gaps below two for purposes of interpolation alone. Then in $C(\D)$
\begin{equation*}
 B^{-1} K^N_{s,t}(Ax,Ay)\tod \DL(x,s;y,t)\,,
\end{equation*}
with \eqref{AB} for $D=D(m)$ and $\lambda=1/(2P''(m))$. The convergence holds jointly with the two slab versions, to the same copy.
\end{theorem}

The proof uses the price comparison of Sections~\ref{sec:rows} and~\ref{sec:tilt}. In undirected passage the prices can depend on the very slab being optimized. We compare two media sharing only the half-plane beyond the last cut. Ordered paths from two nearby slopes can be exchanged using this common part after a short repair on the cut. Thus the prices can be replaced by independent ones for the curvature calculation. Later, in the field limit, Proposition~\ref{past} will give the invariance of the limiting profile even with this dependence.

The repairs use only same-row differences. A calibrated return to the starting row must be short since changing the slope produces a linear penalty with no time error. We first compare independent strips to get the time estimate for the potential. This supplies tightness in space for open slabs. A return by a general minimizing path is then estimated by dominance of a potential on the part doing the returning. Moving the endpoints of the remaining open crossing costs little by the spatial estimate just obtained.


\subsection{A curvature estimate with a power lower bound}

Here is the lemma used at the end of Section~\ref{sec:tilt}. For convex functionals we strengthen the estimate of \citet[common proof, One curvature lemma for the three lattice models, (4)--(7)]{U}. The change is to control the variation of the second derivative relative to its size, using a Gaussian convolution of a positive measure. This allows the arbitrary power $a$ in \eqref{lowerpower}.

\begin{lemma}\label{strongcurve}
Let $P$ satisfy the convexity and power hypotheses above and put $Q_m(r)=\Delta_m(r)/r^2$. Locally uniformly in $m$, suppose that for some $\xi>0$ and every sufficiently small fixed $\zeta>0$ the following hold for all sufficiently small $r>0$. There are $T>0$, $M\in\N$ with
\begin{equation*}
 1\leq M\leq r^{-2-\zeta}\,,\qquad (r^3 T)^{-1}\leq C_\zeta Q_m(r)\,.
\end{equation*}
There are also a Brownian motion $B_D$ with $D$ in a fixed compact subinterval of $(0,\infty)$, and an independent random convex $1$-Lipschitz function $\Phi$ on $\R^{[-M,M]\cap\Z}$ with the supremum norm, with $\E|\Phi(0)|<\infty$. For
\begin{equation*}
 F(p)=\E\Phi\big((rB_D(i)+r^2pi)_{|i|\leq M}\big)\,,
\end{equation*}
suppose some affine function $\ell$ satisfies
\begin{equation}\label{strongsmooth}
 \sup_{|p|\leq1/2}|F(p)-rT(P(m+rp)-P(m))-\ell(p)|
 \leq C_\zeta r^\xi\,.
\end{equation}
Then $P''$ exists, is strictly positive and is locally H\"older continuous.
\end{lemma}
\begin{proof}
Let $Z=(B_D(M)-B_D(-M))/(2M)$. The variable $Z$ has variance $D/(2M)$ and is independent of $(B_D(i)-iZ)_i$ by the covariances of the Gaussian vector. Thus $F$ is the convolution of the expected functional with this last vector in place of $B_D$, and the Gaussian density $\phi_s$ of variance $s^2=D/(2Mr^2)$. The function before convolution is convex with Lipschitz constant at most $Mr^2$. Its right derivative therefore gives by increments a positive measure $\sigma$ of mass at most $2Mr^2$. Integrating the derivative against the Gaussian density and integrating by parts gives $F''=\phi_s*\sigma$.


Choose $\delta\in(0,1/4)$ so small that $\xi(1-\delta)-2\delta>\xi/2$ and $\xi/(2\delta)>a$. Then fix an admissible $\zeta<\delta/4$. For large integer $k$, put $j=\lfloor(1-\delta)k\rfloor$, $r=2^{-j}$ and let $2^{-k-1}\leq x\leq 2^{-k}$. For $|p|\leq x/r$ and $|u|\leq s r^{-\zeta/2}$ we have
\begin{equation*}
 \left|\log\frac{\phi_s(p-u)}{\phi_s(u)}\right|
 \leq \frac{|p|}{s}r^{-\zeta/2}+\frac{p^2}{2s^2}
 \leq C2^{-\delta k/2}\,,
\end{equation*}
since $s^{-1}\leq C r^{-\zeta/2}$. On the remaining region the integral of the two densities against $\sigma$ costs at most $C r^{-3\zeta/2} e^{-c r^{-\zeta}}$. Consequently
\begin{equation*}
 |F''(p)-F''(0)|\leq C 2^{-\delta k/2}F''(0)+C_\zeta r^\xi\,.
\end{equation*}
Use the symmetric difference in \eqref{strongsmooth} at $\pm x/r$ and set $A_0=F''(0)/(r^3T)$. Integration of the last bound with the triangular weight of total mass $(x/r)^2$ gives
\begin{equation*}
 |Q_m(x)-A_0|
 \leq C2^{-\delta k/2}A_0+C_\zeta 2^{-\xi k/2}Q_m(2^{-j})\,,
\end{equation*}
where we used $r^\xi(r/x)^2\leq C2^{-\xi k/2}$. Take $x=2^{-k}$ first to bound $A_0$, absorbing the first error. It follows that
\begin{equation}\label{relativeosc}
 \osc_{[2^{-k-1},2^{-k}]}Q_m
 \leq C_\zeta\big(2^{-\delta k/2}Q_m(2^{-k})
               +2^{-\xi k/2}Q_m(2^{-j})\big)\,.
\end{equation}


For large $k$ the running maximum of the dyadic values, beginning far enough inside the domain to include the indices $j$ in use, grows by a factor at most $1+C_\zeta(2^{-\delta k/2}+2^{-\xi k/2})$. The initial finite maximum is locally bounded by local Lipschitz continuity of $P$. The product converges, so the dyadic values are bounded. Summing \eqref{relativeosc} gives a locally uniform limit $q(m)$ with error $O(x^\kappa)$ for $\kappa=\min(\delta,\xi)/2$.

If $q(m)=0$ then a bound $Q_m(x)=O(x^\theta)$ improves, on summing \eqref{relativeosc} from $k$ to infinity, to the exponent
\begin{equation*}
 \min\left(\theta+\frac{\delta}{2},\frac{\xi}{2}+(1-\delta)\theta\right)\,.
\end{equation*}
Starting from zero, this exponent increases by at least $\min(\delta/2,\xi/2-\delta a)>0$ while $\theta\leq a$. This contradicts $Q_m(x)\geq c x^{a-2}$. The functions $Q_m(x)$ have Lipschitz constants $O(x^{-2})$ in $m$ locally. Taking $x=|m-m'|^{1/(2+\kappa)}$ gives the local H\"older exponent $\kappa/(2+\kappa)$ for $q$. Finally, by translating a smooth compactly supported test function in the symmetric difference, $P''=q$ in distributions. Integration twice gives the classical identity.
\end{proof}

