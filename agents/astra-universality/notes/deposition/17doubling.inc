
\section{Curvature on adjacent intervals}\label{sec:doubling}
Fix a compact velocity interval $V$ in $(-1,1)$ with room for enlargement. In the rest of the paper take $v\in V$, let $p=f'(v)$ and put
\begin{align*}
 Q_s&=Q_s(v)\,,\qquad W_s=Q_s^2\,,\qquad u_s=W_s/s\,,\\
 e(y)&=f(v)+py-f(v+y)\,,\qquad D(t,y)=t e(y/t)\,.
\end{align*}
Use $Q_{s_0}$ at $1\leq s<s_0$ for a sufficiently large fixed $s_0$. For an event or station $X=(x,t)$ write $P(X)=x-vt$ or subtract a fixed constant to measure from a parallel line. Write $A=A_p$ for the score after subtracting the tangent plane, as in Section~\ref{sec:pieces}. The next argument uses the comparison of a one-sided cost to the fluctuations on a shifted line in \citet[Theorem \texttt{d:doubling}, Corollary \texttt{d:scale}]{AP}.

\begin{proposition}\label{doubling}
Let $\sigma=-\dd f'$. Adjacent intervals of equal length in $V$ have $\sigma$ masses comparable up to a uniform factor. There are $u_0>0$, $1<\alpha_-\leq\alpha_+<\infty$, $\rho=1/10\leq\beta_+<1/2$ and $\zeta<1$ such that
\begin{align}
 e(\pm u)&\asymp g_v(u)\asymp u\,\sigma([v-u,v+u])\qquad (0<u\leq u_0)\,,\label{bothcost}\\
 c(z/u)^{\alpha_-}&\leq g_v(z)/g_v(u)\leq C(z/u)^{\alpha_+}\qquad(0<u\leq z\leq u_0)\,,\label{costpower}\\
 c(t/s)^\rho&\leq Q_t/Q_s\leq C(t/s)^{\beta_+}\qquad(t\geq s\geq1)\,.\label{timepower}
\end{align}
Also $u_t\leq\zeta u_s$ for $t\geq2s$ and $s$ sufficiently large.
\end{proposition}
\begin{proof}
Let $X_s(i)$ be the best centered score $A$ from station $i$ to a free end over duration $s$, and $X_s=X_s(0)$. For both rules $\E X_s\leq0$. Indeed for the transposed rule the free value before subtracting $s b(p)$ has the law of $H_s^{-p}(0)$ for ordinary clocks. Its mean differs by at most $C$ from $\E U_s^p(0)$ by the relation with $S$ in Section~\ref{sec:model} and \eqref{spatialmax}. Thus the limiting rate is $b(p)$ and concatenating copies gives the assertion. Also $\E X_s^-\leq C Q_s$ by testing the nearest displacement to $vs$ in \eqref{pointtail}. The cap only decreases the lower test value on absence of a route since the free path may stay.

For $u>0$ small and $\delta$ a fixed small number, put
\begin{equation*}
 n=\delta^2 u/e(u)^2\,,\qquad H=\sqrt{nu}\,,\qquad v'=v+u/2\,.
\end{equation*}
Both $n$ and $H$ diverge uniformly by uniform differentiability, with $e(u)>0$ by Proposition~\ref{strict}. We have $g_{v'}(u/2)=e(u)/2-e(u/2)\leq e(u)/2$, so $Q_n(v')\geq H/\sqrt2$ by \eqref{Q} since $ne(u)=\delta H$. Apply \eqref{beat} at $v'$ with $M=1$ and pay at most $\delta H+C$ in centering at the old tangent. This gives $\PP(X_n\geq cH)\geq c$, whence $Q_n\geq c_1 H$ by the two mean bounds. For fixed $0<d<\min(1,c_1^2)$ we have $du\leq u_n$ and thus
\begin{equation*}
 \frac{du}2\sigma([v-du/2,v])\leq e(-du)\leq 2g_v(du)
 \leq 2\sqrt d\, H/n\leq C e(u)\leq C u\sigma([v,v+u])\,.
\end{equation*}
Apply this inequality successively with $v$ moved left by steps of $du/2$. At each step the new right interval lies in the union of the original right interval and intervals already bounded. At most $\lceil 2/d\rceil$ steps suffice. Reflection gives the other comparison. For $u$ bounded away from zero use compactness and strict concavity. The argument works on every fixed compact enlargement in the interior.

Integrate the derivative measure over the inner half on each side for \eqref{bothcost}. Its mass on the symmetric interval increases by a factor between $1+c$ and $C$ on doubling the radius, giving \eqref{costpower} by iteration. Use
\begin{equation*}
 \frac{g_v(u_s)}{g_v(u_t)}=\frac{t Q_s}{s Q_t}\,,\qquad
 \frac{u_s}{u_t}=\frac{t Q_s^2}{s Q_t^2}\geq1\,,
\end{equation*}
at large $t\geq s$. The upper power in \eqref{costpower} gives the upper time exponent $(\alpha_+-1)/(2\alpha_+-1)$, enlarged to $\rho$ if smaller. The lower time exponent follows from \eqref{growthQ}. Finally $g_v(u_t)\leq g_v(u_s)/\sqrt2$ for $t\geq2s$, while $g_v'$ up to $u_s$ is at most $C g_v(u_s)/u_s$ by the secant to $2u_s$.
\end{proof}

\begin{corollary}\label{tangent}
In a deterministic slab of length $s\geq1$, for a specified interval of transverse positions of width $W_s$ and $H\geq1$,
\begin{equation}\label{slabupper}
 \PP\{\exists\pi:\ A(\pi)/Q_s+cD_v(\pi)/W_s>H\}
 +\PP\{|X_s|>H Q_s\}\leq C e^{-cH}\,.
\end{equation}
The paths are all pieces in the slab with first or, alternatively, last transverse position in the interval. The estimate on pieces also holds for slabs of length $C_0 s$ with fixed $C_0$. At large $s$,
\begin{equation}\label{negfree}
 -\E X_s\geq c Q_s\,,\qquad \Var X_s\geq cQ_s^2\,.
\end{equation}
For every duration $s\geq0$, interval $I$ of length $r>0$ and $0<\nu<1/2$, the linear interpolation satisfies
\begin{equation}\label{holder}
 \PP\left\{r^{\nu-1/2}\sup_{x\ne y\in I}
 \frac{|X_s(x)-X_s(y)|}{|x-y|^\nu}>H\right\}\leq C_\nu e^{-c_\nu H^{\omega_\nu}}\,,
\end{equation}
for some $\omega_\nu>0$. All assertions hold for either rule.
\end{corollary}
\begin{proof}
By \eqref{bothcost}, the sublevel of $\psi_p$ with budget $Q_s/s$ has length comparable to $u_s$ by convexity. Thus $w_1(s,p)\asymp W_s$ by the ratio test of Section~\ref{sec:width}. Apply \eqref{piecesbd} and \eqref{freeexp} as justified in Proposition~\ref{point}, using \eqref{timepower} for fixed multiples and \eqref{word} at bounded lengths.

The variance bound follows from \eqref{beat} and $\E X_s\leq0$. For the mean use the concatenation in \citet[Proposition \texttt{d:positive}]{AP}. If $\E X_s=o(Q_s)$ along a sequence, fix a positive integer $k$ and join $k$ successive free maximizers. Their total $Y$ is a sum of independent copies by translation and independence of slabs. Now $X_{ks}-Y\geq0$ has mean at most $-k\E X_s$ and fourth norm at most $C_k Q_s$ by \eqref{slabupper}. Its second norm is $o(Q_s)$. Thus $c k\leq C k^{2\beta_+}$ by the variance bound on $Y$ and the upper second moment at $ks$. This fails for large fixed $k$.

By \eqref{spatialmax} each spatial increment on the lattice has $q$-norm at most $Cq^C$ times the square root of its length. This extends to all real endpoints by linear interpolation, splitting at interior integers nearest each end if present. Taking $q$ of order a small power of $H$ gives a stretched exponential tail at $H$ times this square root. Test all neighboring dyadic increments in $I$ at level $j$ against $c_\nu H\sqrt r\,2^{-j\nu}$. Sum the $2^j$ tails at arguments $c_\nu H2^{(1/2-\nu)j}$. Decomposing each interval into at most two dyadic intervals per level gives \eqref{holder}.
\end{proof}

Below a stretched exponential bound in $H\geq1$ means $C e^{-cH^\omega}$ for some uniform $c,C,\omega>0$. These constants may change a fixed number of times in a proof.

