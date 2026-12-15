
\subsection{Obtaining the curvature from the prices}\label{sec:tilt}

One can also remove the assumption on $P$ by testing prices at a power rate. Write $W^\mu(j)=H^\mu_0(j)-H^\mu_0(0)-\mu j$. Suppose there is a function $D\colon I_0\to(0,\infty)$ such that on each compact subinterval of $I_0$ there are $C<\infty$, $\xi\in(0,1/2)$ with
\begin{equation}\label{pricepower}
 \sup_{b_j\in\R}
 \left|\E\max_{|j|\leq n}\{W^\mu(j)+b_j\}
 -\E\max_{|j|\leq n}\{B_{D(\mu)}(j)+b_j\}\right|
 \leq C n^{1/2-\xi}\qquad (n\in\N,\ n\geq1)\,.
\end{equation}
If $\tau=0$ and $b=\operatorname{ess\,sup}\eta<\infty$, impose also the following condition. For each $m\in I_0$ and every $v$ with $P(x)\geq P(m)+v(x-m)$ on $I_0$, require
\begin{equation}\label{nonsat}
 P(m)-mv<b\,.
\end{equation}
This excludes contact with the maximum possible reward per step.

\begin{theorem}\label{fromprices}
Suppose that $\eta$ is nonconstant, that the assumptions on its moments and the stationary differences in Section~\ref{sec:rows} hold, and that $P$ in \eqref{meanrow} is finite. Assume \eqref{pricepower} and, when applicable, \eqref{nonsat}. Then $D$ is locally H\"older continuous, $0<P'<1$ and $P''$ exists, is strictly positive and is locally H\"older continuous. For every deterministic $m_N\to m$ in $I_0$ the conclusions of Theorem~\ref{directed} hold with $D=D(m)$.
\end{theorem}

We use the scale in \citet[Section P2]{U} and prove the needed curvature estimate in Lemma~\ref{strongcurve} below. We first bound an entire stationary time interval at once by comparing two disjoint strips as in Lemma~\ref{chartime}. A projection on the rewards in one strip then gives strict convexity. This part uses only the moment assumptions, with \eqref{nonsat} in the case of a finite upper endpoint at zero temperature. Strict convexity orders the stationary differences, giving the modulus of $D$ from \eqref{pricepower}. The same estimate on the expected maxima lets us apply the curvature lemma.

\begin{proof}
For $U=[0,0]$ and $V_j=[T,j]$, iteration of \eqref{rec} gives
\begin{equation*}
 TP(m)=\E\mathcal A_\tau\big(G(U,V_j)+mj+
           H^m_T(j)-H^m_T(0)-mj:0\leq j\leq T\big)\,.
\end{equation*}
Removing the centered terminal differences costs at most $C\sqrt T$ by the row estimate in the proof of \eqref{par}. Here and below the constants may depend on a fixed compact subinterval and a slightly larger one. The functions after the removal and division by $T$ are convex, nondecreasing and $1$-Lipschitz. Thus $P$ has these properties. In particular \eqref{nonsat}, when in use, has a uniform gap on compact subintervals by compactness of the graph of the subgradient there.

\step{A strip before knowing the curvature}
Fix $m$ on such a compact subinterval and $v\in\partial P(m)\subset[0,1]$. For every sufficiently small $r>0$ and integer $T\geq2$ put
\begin{align*}
 b_h&=\lfloor vh\rfloor\,,\qquad
 \Delta=P(m+r)+P(m-r)-2P(m)\,,\\
 R_*&=r^{-2}+T\Delta/r\,,\qquad
 J_i^\mu(h)=S_\mu([0,i],[h,i+b_h])\,.
\end{align*}
Fix $p\geq 2$ and $q\geq4p$. Use the same velocity for all $\mu$ with $|\mu-m|<r$, and put
\begin{equation*}
 \rho_\mu=1-|\mu-m|/r\,,\qquad
 F=1+\sup_{|\mu-m|<r}\frac{\rho_\mu}{\sqrt{R_*}}
             \left\|\max_{h\leq T}|J_0^\mu(h)|\right\|_p\,.
\end{equation*}
As in Lemma~\ref{chartime}, $F<\infty$. For fixed $\mu$, write $\rho=\rho_\mu$ and $u=r\rho/2$. Use the parameters $\mu,\mu\pm u$ in common rewards. Given $z\geq1$, outside probability $C_p z^{-p}$, for all three parameters $\nu$ and all $h\leq T$ we have $|J_i^\nu(h)|\leq 2z F\sqrt{R_*}/\rho$. For every $D_0\geq1$ the centered spatial oscillation over stations within $D_0$ of $i+b_h$, maximized over $h\leq T$, has $q$-norm at most $C_q T^{1/q}\sqrt{D_0}$ by a union over rows.

Choose the strip radius
\begin{equation*}
 W=C_* R_* F \rho^{-2}T^{2/q} z\,.
\end{equation*}
If $d=j-i-b_h\ne0$ then take $\nu=\mu+u\operatorname{sgn}(d)$. With $U_i=[0,i]$, $Z=[h,j]$, we have
\begin{equation*}
 L_\mu(U_i,Z)\leq S_\nu(U_i,Z)-S_\mu(U_i,Z)-u|d|+u+T\Delta\,,
\end{equation*}
since $P(x)-P(m)-v(x-m)$ lies in $[0,\Delta]$ throughout the parameter interval. We have $uW\geq (C_*/2)F z T^{2/q}\sqrt{R_*}/\rho$ and $uW\geq (C_*/2)T\Delta$. For $2^l W<|d|\leq 2^{l+1}W$ the probability of a spatial error larger than $u2^lW/8$ for either row field is at most
\begin{equation*}
 C_q\left(\frac{T^{1/q}}{u\sqrt{2^l W}}\right)^q
 \leq C_q(2^l z)^{-q/2}\,.
\end{equation*}
Summing on $l\geq0$, and choosing $C_*$ large in terms of $q$, gives $L_\mu(U_i,Z)\leq-u|d|/2$ throughout $|d|>W$ outside probability $C_{p,q}z^{-p}$. In particular at zero temperature every recursively maximizing path stays within the strip. At positive temperature the exit probability of the chain is at most $(T+1)^2e^{-uW/2}\leq1/2$ on this event.


Let $Y_i(h)$ be the operation on paths of length $h$ from $U_i$ in the strip, with reward centered by $-hP(\mu)+\mu(j-i)$ at last station $j$. Take $i'=i+\lceil4W\rceil+2$. As in Lemma~\ref{chartime}, $Y_i$ and $Y_{i'}$ as vectors are independent copies. For either start the difference from $J^\mu$ in supremum norm costs at most $\log 2$ and the centered spatial oscillation in the strip outside the preceding error event. Also the difference of the two $J^\mu$ vectors is bounded by the spatial oscillations on the initial and terminal rows over the distance $i'-i$. All of these spatial costs have $q$-norm at most $C_q T^{1/q}\sqrt W$. Thus with $M_z=T^{1/q}\sqrt W z^{1/4}$,
\begin{equation*}
 \PP\{\|Y_i-Y_{i'}\|_\infty>6M_z\}
 +\PP\{\|J_i^\mu-Y_i\|_\infty>2M_z\}\leq C_{p,q}z^{-p}\,.
\end{equation*}
By conditioning on $Y_{i'}$ there is a deterministic vector about which $Y_i$ concentrates with this radius and at most twice the error probability. Consequently $J_i^\mu$ lies within $8M_z$ of a deterministic vector with this same order of error probability. For large $z$ the ball contains every vector formed from coordinate medians of $J_i^\mu$. Fix such a median vector independent of $z$. The distance from it has tail at $16M_z$ at most $C_{p,q}z^{-p}$ for every $z\geq1$, increasing the constant on the bounded range. Since
\begin{equation*}
 M_z=C_*^{1/2}\sqrt{R_*} F^{1/2}\rho^{-1} T^{2/q} z^{3/4}\,,
\end{equation*}
integration gives a $p$-norm bound of $C_{p,q}M_1$. The mean vector is zero, so subtracting the median can be dropped at a cost of at most a factor two. This proves $F\leq 1+C_{p,q}F^{1/2} T^{2/q}$ and hence $F\leq C_{p,q}T^{4/q}$.

In particular for every $\epsilon>0$, $p_0\geq2$ and $D_0\geq 1$, uniformly in $|\mu-m|\leq r/2$,
\begin{equation}\label{roughstationary}
 \left\|\max_{h\leq T}|J_i^\mu(h)|\right\|_{p_0}
 \leq C_{\epsilon,p_0} T^\epsilon\sqrt{R_*}\,.
\end{equation}
In a strip of radius $C_{\epsilon,D_0} T^\epsilon R_*$ the preceding path conclusion holds, with exit probability at most $T^{-D_0}$ at positive temperature, outside environmental probability $C_{\epsilon,D_0} T^{-D_0}$. Indeed take $z=T^{\epsilon/2}$ and then $p\geq p_0+2D_0/\epsilon$, $q\geq 4p+12/\epsilon$. The assertion is separate for each fixed $\mu$.

\step{A lower bound on the symmetric difference}
Let $\Lambda$ be this deterministic strip from $i=0$ on rows $0,\ldots,T-1$, with $D_0=4$. We claim, for large $T$,
\begin{equation}\label{rewardprojection}
 \Cov\left(J_0^m(T),\sum_{z\in\Lambda}\eta_z\right)\geq cT\,.
\end{equation}
By \eqref{rec} the random variable in the first argument is a function of the rewards through row $T-1$ and the independent terminal differences. For a fixed site $z$ in the sum, condition on those differences and all other rewards in these rows. At positive temperature the derivative in its reward $x$ is $b'e^x/(a'+b'e^x)$ with $a',b'\geq0$ and $a'+b'>0$. This is the probability of visiting the site in the path law with the terminal differences, which equals the chain law by telescoping. At zero temperature take a fixed rule for breaking ties among the maximizing paths in the same formula for $J_0^m(T)$. Every such path uses maximizing steps by \eqref{total}. If a site is visited at reward $x$, then increasing that reward by $s>0$ increases the value by $s$.

At positive temperature fix $K$ sufficiently large that the restriction of the reward law to $[-K,K]$ has positive variance after normalization. For two independent draws $x,x'$ in this interval, the derivative between them is at least $e^{-2K}$ times the derivative at $x$. In the conditional covariance formula with two copies, all terms are nonnegative. Keeping both draws in the interval and integrating $(x'-x)^2$ in $x'$ gives a lower bound of a fixed positive constant times the conditional probability of a visit with $|\eta_z|\leq K$. For sufficiently large $K$, except with exponentially small probability every path of $T$ steps has at least $T/2$ rewards in this interval. Indeed a union over at most $2^T$ paths and $2^T$ subsets costs at most $4^T\PP(|\eta|>K)^{T/2}$. This and the strip estimate give \eqref{rewardprojection}.

At zero temperature choose a level $b_0$ strictly below the essential supremum. The contribution to the covariance at a site is at least a fixed constant times the probability of visiting it with reward at most $b_0$, by retaining an independent second draw above $b_0+c_0$ with $c_0>0$ small. For unbounded upper support take $b_0$ large and use the same path union. For finite upper endpoint $b$ we give details, since a union over paths could fail.


Let $j_*$ be the last station of the chosen path. By testing this path with slope $x$ and removing centered terminal differences at both slopes, we get
\begin{align*}
 \E G(U,V_{j_*})&=TP(m)-m\E j_*+O(\sqrt T)\,,\\
 TP(x)&\geq TP(m)+(x-m)\E j_*-C\sqrt T\,.
\end{align*}
Here $x$ ranges over a compact neighborhood of the given compact subinterval. Thus $\E G(U,V_{j_*})\leq T(b-c)$ uniformly for large $T$. Indeed every limit point of $(m,\E j_*/T)$ as $T\to\infty$ belongs to the graph of $\partial P$ by the second inequality and convexity. Use the uniform gap in \eqref{nonsat}.

Choose $b_0>b-c/2$ with $b_0<b$ and $\PP(\eta\leq b_0)>0$. Conditional on the remaining data, the indicator of a visit is nondecreasing in $\eta_z$. On the conditional law given $\eta_z\leq b_0$ its covariance with $b-\eta_z$ is nonpositive, by taking two independent draws. Thus
\begin{equation*}
 \E[(b-\eta_z)\ind_{\{\text{visit }z,\,\eta_z\leq b_0\}}]
 \leq \E[b-\eta\mid\eta\leq b_0]
       \,\PP\{\text{visit }z,\,\eta_z\leq b_0\}\,.
\end{equation*}
The sum on the left over all reachable departure sites is at least $cT/2$ by the mean reward bound. Thus the expected number of visits with reward at most $b_0$ is at least $c'T$ and at most $O(T^{-3})$ of this expectation is outside the strip. This proves \eqref{rewardprojection} in the remaining case.

By independence of the rewards, Cauchy--Schwarz, $|\Lambda|\leq C_\epsilon T^{1+\epsilon} R_*$ and \eqref{roughstationary}, it follows that
\begin{equation*}
 R_*\geq c_\epsilon T^{1/2-2\epsilon}\,.
\end{equation*}
Take $T=\lceil r^{-33/8}\rceil$, $\epsilon=1/1000$. Then $r^{-2}=o(T^{1/2-2\epsilon})$ and
\begin{equation}\label{rawdelta}
 \Delta\geq c r T^{-1/2-2\epsilon}\geq c' r^{13/4}\,.
\end{equation}
In particular $P$ has no affine subinterval.


\step{Ordering the row differences}
Couple $\mu<\nu$ with common rewards. Choose $\beta$ strictly between $\max\partial P(\mu)$ and $\min\partial P(\nu)$, possible by strict convexity. For a fixed start $U_i$, at parameter $\mu$, the maximizing stations in \eqref{total} at time $T$ are to the left of $\beta T$ with probability tending to one, and the chain probability of being there tends to one in probability at positive temperature. To see this, take $l>0$ small enough that $P(\mu+l)-P(\mu)<l\beta$. The inequality
\begin{equation*}
 L_\mu(U_i,V_j)
 \leq S_{\mu+l}(U_i,V_j)-S_\mu(U_i,V_j)
       +T(P(\mu+l)-P(\mu))-l(j-i)\,,
\end{equation*}
holds on adding the field at $\mu+l$ to the coupling. The two centered fields are $o(T)$ in probability uniformly for $i\leq j\leq i+T$, by \eqref{roughstationary} with a fixed sufficiently small $r$ at each parameter and the spatial oscillation estimate. Thus the right side is at most $-cT$ for $j\geq\beta T$ with probability tending to one. At $\nu$ a small negative change gives the right-hand conclusion.

For $i<k$ take these left stations from $U_k$ at $\mu$ and right stations from $U_i$ at $\nu$. Exchange the two path tails as in Figure~\ref{fig:rowexchange}, keeping their terminal data at the respective last stations. Comparing with the unrestricted values after exchange gives almost surely
\begin{equation*}
 H^\mu_0(k)-H^\mu_0(i)\leq H^\nu_0(k)-H^\nu_0(i)\,.
\end{equation*}
Indeed at zero temperature the inequality holds with probability tending to one. At positive temperature summation over the two restricted lists gives the inequality with an error tending to zero in probability, the negative logarithm of the product of the two retained masses. Neither side of the displayed comparison depends on $T$.

It follows that $\E|W^\mu(n)-W^\nu(n)|\leq 2n|\nu-\mu|$. In \eqref{pricepower} retain only $0,n$ with equal prices. Since the expected maximum of zero and a centered normal of variance $a^2$ is $a/\sqrt{2\pi}$ for $a\geq0$, we obtain
\begin{equation*}
 |\sqrt{D(\mu)}-\sqrt{D(\nu)}|
 \leq C(n^{-\xi}+\sqrt n\,|\mu-\nu|)\,.
\end{equation*}
Taking $n=\lceil|\mu-\nu|^{-1}\rceil$ shows that $\sqrt D$ is locally H\"older with exponent $\xi$. Thus $D$ has the same modulus on compact intervals and is bounded away from zero there.

\step{The Brownian approximation to a change of slope}
Use \eqref{rawdelta} to take $T=\lceil 1/(r\Delta)\rceil$. Then $c r^{-2}\leq T\leq C r^{-5}$, $R_*\leq C r^{-2}$. Take a sufficiently small fixed $\zeta>0$ and $M=\lfloor r^{-2-\zeta}\rfloor$. For each $\mu=m+rp$ with $|p|\leq1/2$ the strip estimate with $\epsilon=\zeta/10$ and $D_0=8$ applies inside this window for sufficiently small $r$. Write $s_j=j-b_T$ and $g_j=R_m(U,V_j)$. Then
\begin{equation}\label{brownpressure}
 \left|\E\max_{\substack{0\leq j\leq T\\|s_j|\leq M}}
   \{g_j+B_{D(m)}(s_j)+rp s_j\}
 -T(P(m+rp)-P(m))+rp b_T\right|
 \leq C_\zeta r^{-1+\xi/2}\,,
\end{equation}
with Brownian motion independent of the slab, uniformly in $p$.

Indeed, with $\mathcal A_\tau$ on all stations and the centered row at $\mu$ pinned at $b_T$ in place of Brownian motion, the difference on the left is zero by \eqref{rec} and \eqref{meanrow}. Truncation costs $O(T^{-2})$ in expectation. On the strip event the cost is at most $2T^{-8}$. On its complement use Cauchy--Schwarz with the $O(T)$ second norms of the full expression and a single deterministic path to $b_T$, by summing unit steps. Replacing the truncated operation by a maximum costs at most $\log(T+1)$. Apply \eqref{pricepower} conditional on the slab, using translation of the terminal row. The cost is at most $CM^{1/2-\xi}$ for $B_{D(\mu)}$. The further cost of changing the variance is at most $C r^\xi\sqrt M$ by using the same Brownian motion of unit rate, whose expected absolute supremum up to time $M$ in both directions is $O(\sqrt M)$ by reflection. These bounds imply \eqref{brownpressure} for every $0<\zeta<\xi$.

Use Lemma~\ref{strongcurve} with $a=13/4$ by \eqref{rawdelta}. Here $P$ is finite convex, $D(m)$ is positive and locally bounded above and away from zero by continuity, $M\le r^{-2-\zeta}$ and $(r^3 T)^{-1}\leq \Delta/r^2$. On a vector indexed by $[-M,M]\cap\Z$ take
\begin{equation*}
 \Phi(z)=\max_{\substack{0\leq j\leq T\\|s_j|\leq M}}\{r g_j+z_{s_j}\}\,.
\end{equation*}
This maximum is convex, independent of the Brownian motion, integrable at zero and $1$-Lipschitz in supremum norm. At $z_i=rB_{D(m)}(i)+r^2pi$ the estimate \eqref{brownpressure} multiplied by $r$ verifies \eqref{strongsmooth} with affine term $-r^2p b_T$ and exponent $\xi/2$. The lemma gives the asserted regularity and positivity of $P''$. Since $0\leq P'\leq1$ throughout the open interval, the inequalities are strict. Finally \eqref{pricepower} implies \eqref{prices} by the same comparison of Brownian motions, for every sequence in the statement. Apply Corollary~\ref{price}.
\end{proof}

