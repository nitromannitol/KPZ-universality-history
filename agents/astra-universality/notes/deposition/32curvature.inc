
\section{Identifying the curvature}\label{sec:calibrate}
We compare short increments of the mean free height at a long time. The strategy of this comparison and of using a Gaussian coordinate to determine curvature is Armstrong's, from his archived planar manuscript \citep[Lemmas \texttt{j:loc} and \texttt{j:join}, Propositions \texttt{j:BM} and \texttt{j:CM}, Subsection \texttt{j:iterate}]{AP}. Here composition is exact. The small tilt interval needed for curvature permits using the linear estimate \eqref{slabupper} throughout.

Let $z_0$ be the integer nearest $nv$, with lower choice at a tie. For $z\in\Z$ use the transposed score and write
\begin{equation*}
 Y=\frac{z-z_0}{W}\,,\qquad \K_n(z)=\BK_n(0,z)-nb(p)-pz\,.
\end{equation*}
At $z_0$ only, also allow the raw score $-1-n^2$, giving a finite candidate even when there is no route. For $|x|\leq x_0$, $x_0>0$ a sufficiently small fixed constant, put $q=p+x/Q$. Use one of the following independent inputs on the grid, with $N$ as in \eqref{groups},
\begin{equation*}
 B_q(Y)=\frac{F_{N,q}(z)-F_{N,q}(z_0)}Q
 \qquad\text{or}\qquad
 B_\lambda(Y)=\lambda B(Y)\,,\quad 0\leq\lambda\leq C_0\,.
\end{equation*}
The bound $C_0$ includes every $\sigma(v)$. In $B_q$ the clocks for $F$ are fresh. To distinguish the inputs we always specify whether we use the continuation $B_q$ or Gaussian data. For either $B_*$ put
\begin{align*}
 V_R(x,B_*)&=\max_{|Y|\leq R}\{\K_n(z)/Q-xY+B_*(Y)\}\,,\\
 J_R(x,B_*)&=\E V_R(x,B_*)\,,\qquad J(x)=J_\infty(x,\sigma(v)B)\,.
\end{align*}

\begin{lemma}\label{calib}
For some $\chi>0$, uniformly for $|x|\leq x_0$,
\begin{equation}\label{joinBM}
 J(x)=\frac nQ\big(b(p+x/Q)-b(p)+vx/Q\big)+O(n^{-\chi})\,.
\end{equation}
Moreover $\inf_{v\in V}\sigma(v)>0$.
\end{lemma}
\begin{proof}
\step{Restricting to a finite interval}
For $R\geq1$, $j\geq1$ fixed and some $\omega>0$,
\begin{align}
 \|V_R\|_j&\leq C_j\,,\nonumber\\
 \|V_\infty-V_R\|_j+\PP\{\text{some maximizer has }|Y|>R\}
 &\leq C_j\exp(-c_j R^\omega)\,.\label{localJ}
\end{align}
Indeed the capped value at the central station has a stretched exponential tail in absolute value by \eqref{pointtail}. The other candidates before adding the random input are at most $Z-c|Y|$ by \eqref{slabupper}, with $Z\geq1$ of uniform exponential tail, by choosing $x_0$ smaller than half the linear penalty and at most one. Here the span of a path is at least $W|Y|-1$. For either input, $\sup_Y |B_*(Y)|/(1+|Y|)^{3/4}$ has a uniform stretched exponential tail. Apply \eqref{holder} to dyadic intervals about zero in physical coordinates, and for Brownian motion use the same dyadic calculation with normal increments. A fixed power of the sum of the three tail variables thus bounds the absolute maximum value and all maximizing locations. Cauchy--Schwarz gives \eqref{localJ}. The extra candidate has effect smaller than every power of $n^{-1}$ on $V_\infty$ in every fixed norm. It can matter only on absence at $z_0$, of probability $C e^{-cn}$, and staying at the origin gives a lower bound with polynomial moments even without the candidate.

\step{The continuation}
Take $N$ uniform on $[n^{1+\xi},2n^{1+\xi}]$, independently, and let $m_s(q)=\E F_{s,q}(0)$. The overlapping integrals cancel, leaving intervals of length $n$ at the ends. By \eqref{slabupper} and \eqref{slopeQ},
\begin{equation*}
 \left|\E_N(m_{N+n}(q)-m_N(q))\right|
 \leq C n^{-\xi} \sup_N Q_{N+n}(v_q)
 \leq Cn^{-\xi/2}Q\,.
\end{equation*}
On the other hand, by composition at $n$ and subtraction of the continuation at $z_0$, the same expected difference, before taking absolute value, is
\begin{equation*}
 n(b(p)-b(q))-xz_0/Q+Q\E_N J_\infty(x,B_q)+O_D(n^{-D})\,.
\end{equation*}
These give \eqref{joinBM} for the averaged continuation in place of $J$, with error $O(n^{-\xi/2}+Q^{-2})$.

\step{Changing the input}
By \eqref{localJ} take $R=(\log n)^C$ with $C$ fixed large for expected error $O(n^{-1})$. Round $z-z_0$ down to a multiple of $\lceil W n^{-\beta/2}\rceil$. Move only the input to this new site, retaining the largest original value of $\K_n(z)/Q-xY$ in each group, and drop empty or unreachable groups. The central candidate ensures there is a finite offer. For either input this costs at most $C(1+R)^{1/4} n^{-\beta/8}$ in expectation by \eqref{holder} at exponent $1/4$ and its Brownian version.

Condition on the first slab. The remaining list lies in the range of Proposition~\ref{gauss} at $v_q$ by \eqref{slopeQ}. Indeed its length is at most $C(1+R)n^{\beta/2}\leq n^\beta$, the distance from zero is at most $(R+1) W\leq n^\beta W_n(v_q)$ and the gaps exceed $n^{-a_0}W_n(v_q)$. Apply \eqref{gaussmax} with the original units of score, using stationarity to shift $z_0$ to zero. After division by $Q$ this costs $O(n^{-\beta})$ and gives Brownian input with coefficient $\sigma(v_q)$ by scaling. Replacing it by $\sigma(v)$ costs at most $C\sqrt{1+R}\,Q^{-a_0/8}$ by the modulus in slope. Undo the rounding and restriction. All errors are $O(n^{-\chi})$ for some $\chi>0$ by \eqref{timepower}.

\step{Positive variance}
At $x=0$ the right side of \eqref{joinBM} tends to zero. Without Gaussian input $J_\infty(0,0)\leq-c$ by \eqref{negfree} up to the negligible cap error. By \eqref{localJ} restrict both maxima to a fixed $R$ large enough for combined cost below $c/4$. Adding the input here costs at most $C\sqrt R\,\sigma(v)$, giving the assertion.
\end{proof}

\begin{lemma}\label{Jsmooth}
For all large $n$, $J$ has three continuous derivatives for $|x|\leq x_0$ with
\begin{equation}\label{Jsmoothbound}
 0<c\leq J''(x)\leq C\,,\qquad |J'''(x)|\leq C\,.
\end{equation}
\end{lemma}
\begin{proof}
Use $\sigma=\sigma(v)$ and suppress the Gaussian input in $V_R,J_R$. For $R\geq2$ let $Z_R=-(B(R)-B(-R))/\sigma$. Its variance is $2R/\sigma^2$ and its covariance with $\sigma B(Y)$ equals $-Y$ on this window. Translating this single normal coordinate and leaving its independent orthogonal coordinates fixed gives by the normal density
\begin{equation*}
 J_R(x+t)=\E[V_R(x)\exp(tZ_R-t^2R/\sigma^2)]\,.
\end{equation*}
The additional candidate is unchanged. The local moments in \eqref{localJ} and normal exponential moments justify differentiation at zero to each order $j$, giving a polynomial multiplier of second norm $C_j R^{j/2}$. Use $Z_{2R}$ for both radii to bound the differences of derivatives for $J_{2R}-J_R$ up to order three by $C R^{3/2}\exp(-cR^\omega)$ via \eqref{localJ}. Summing dyadically gives the upper bounds and continuous derivatives.

For the lower bound let $Y_*$ be the largest maximizing location on the finite grid. At fixed $x$ distinct finite locations have nondegenerate Gaussian differences conditionally on the slab, so $Y_*$ is unique almost surely. By bounded convergence $J_R'(x)=-\E Y_*$. Apply the translation once more to get $J_R''(x)=-\E[Y_* Z_R]$. Split $[-R,R]$ into $I=[-1,1]$ and its complement. For either set $E$ let $G_E$ be the sum of Brownian increments on its interval components divided by $\sqrt{|E|}$. Then $-Z_R$ is the sum of these independent standard normals with coefficients $\sqrt{|E|}/\sigma$. Given the slab and the orthogonal Gaussian coordinates, the coefficient of $G_E$ in the objective is
\begin{equation*}
 \frac{\sigma}{\sqrt{|E|}}\int_0^Y\ind_E(u)\dd u\,,
\end{equation*}
nondecreasing in $Y$. Thus $Y_*$ is nondecreasing in $G_E$, and the covariance is nonnegative by writing twice the covariance as the expected product of differences in two independent copies.

For $I$ the coefficient is $\sigma\max(-1,\min(1,Y))/\sqrt 2$. With probability at least $1/2$ in the remaining variables, the objective after removal of this coordinate is everywhere at most a fixed $C_1$, and at both $Y=\pm\lfloor W\rfloor/W$ at least $-C_1$. For the upper bound use \eqref{localJ} and the bounded coefficient times $|G_I|$. For the two lower bounds use \eqref{pointtail} at the velocities $z/n$, whose scales are bounded by $CQ$ by \eqref{triangle}. Their tangent losses are at most $C Q$ by \eqref{bothcost}. Exclude the exponentially unlikely missing routes and use the normal tails there as well. These two positions have absolute value at least $3/4$. On this event, for some fixed $M$ the inequalities $G_I\geq M$ and $G_I\leq-M$ force $Y_*>1/2$ and $Y_*<-1/2$, respectively, since $\sigma$ is bounded below. The product of differences in the covariance calculation is then at least $2M$ with fixed positive conditional probability. Hence $J_R''(x)\geq c$ uniformly, giving \eqref{Jsmoothbound} in the limit.
\end{proof}


\subsection{Second differences of the speed}
For small $l>0$ set
\begin{equation*}
 a_l(p)=\frac{b(p+l)+b(p-l)-2b(p)}{l^2}\,,\qquad
 \gamma=\min(1/4,\chi/4)\,,\qquad u=l^\gamma\,.
\end{equation*}
Choose real $n$ with $Q_n=u/l$, possible by continuity in \eqref{Q} and \eqref{growthQ}. Then $n\geq c(u/l)^2$. Apply \eqref{joinBM} at $0,\pm z u$, $1\leq z\leq2$, using the same $n$. By \eqref{Jsmoothbound},
\begin{equation*}
 \frac n{Q_n^3}a_{z l}(p)=J''(0)+O(u+n^{-\chi}u^{-2})
 =J''(0)+O(l^\gamma)\,.
\end{equation*}
In particular $|\log(a_{zl}/a_l)|\leq C l^\gamma$ uniformly. The quotients are positive since $b'$ is strictly increasing, and are bounded above and away from zero on a fixed small annulus of $l$ by compactness. Summation on dyadic intervals gives a uniform limit $a_*(p)$ with $0<c\leq a_*\leq C$ and $|a_l-a_*|\leq C l^\gamma$. Since $\Lip a_l\leq4 l^{-2}$, using $l=|p-p'|^{1/(2+\gamma)}$ gives H\"older continuity of $a_*$ with exponent $\delta=\gamma/(2+\gamma)$.

On each compact slope interval inside $\bD$, subtract a twice integrated primitive of $a_*$ from $b$. The result has symmetric second quotients tending to zero, hence is affine. Indeed, after adding $\eps p^2$ for $\eps>0$ the result cannot exceed a chord since at an interior maximum above the chord the second quotients would be nonpositive. Use both signs of the original difference and let $\eps\downarrow0$. This proves $b''=a_*$. Inverting $b'(p)=-v_p$ gives $f''(v)=-1/b''(p)$ with the same local H\"older exponent. Thus $g_v(u)=u^2(1+O(u^\delta))/(2b''(p))$ at small $u$. Substitution in \eqref{Q} gives first $Q_n\asymp n^{1/3}$ and then
\begin{equation}\label{trueQ}
 Q_n(v)=(2b''(p)n)^{1/3}\big(1+O(n^{-\delta/3})\big)\,.
\end{equation}
For integer $k\to\infty$ we now take $n=k^{3/2}$, $N=n^{1+\xi}$. Then $k\asymp W_n$, so \eqref{ratioG} and the reflected profile law in Section~\ref{sec:response} prove \eqref{Ddef} with $C=3(1+\xi)/2$ and $D(v)=2\Gamma(v)$. This proves part 1 of Theorem~\ref{thm:main}.

