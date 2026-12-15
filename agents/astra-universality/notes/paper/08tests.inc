
\section{Finite tests for the hypotheses}\label{sec:tests}
We give several ways of checking the criterion. In these tests an affine correction to a height is always made before forming the spatial profile.

\subsection{The total area of a change of gap}
One can verify \eqref{predict} using just changes of expected heights integrated over one real price. No comparison of the distribution of a height at a selected contact is needed in this test. In particular, the coefficient of the integrated change need not be known.

For $\tau\geq0$ set
\begin{equation*}
 m_\tau(a_1,\ldots,a_j)=
 \begin{cases}
 \tau\log\big(\sum_{i=1}^j e^{a_i/\tau}\big)&\text{if }\tau>0\,,\\
 \max_i a_i&\text{if }\tau=0\,.
 \end{cases}
\end{equation*}
For $a,b,l\in\R$ let $G_\tau(a,b;l)=m_\tau(a,b+l)$.

\begin{proposition}\label{area}
Let $Z(s)$ be a spatial profile and $x_1,\ldots,x_j\leq y<z$. Suppose the increments on this list and the increment from $y$ to $z_0$ are integrable, where $z_0\in[y,z]$. For deterministic $c,d,p_i$ put
\begin{equation*}
 U_c=m_\tau(c+Z(y),p_1+Z(x_1),\ldots,p_j+Z(x_j))\,,
 \qquad F_c(v,l)=G_\tau(U_c,Z(v);l)\,.
\end{equation*}
Then
\begin{align}
 &\int_\R \E\big[F_c(z,l)-F_c(z_0,l)-F_d(z,l)+F_d(z_0,l)\big]\dd l\nonumber\\
 &\hspace{28mm}=-\E[(Z(z)-Z(z_0))(U_c-U_d)]\,.\label{areaidentity}
\end{align}
The integral is absolutely convergent even with the absolute value inside the expectation.
\end{proposition}
\begin{proof}
For fixed $a\geq a'$ the function $v\mapsto G_\tau(a,v;0)-G_\tau(a',v;0)$ decreases from $a-a'$ to zero. For $\tau>0$ compare the two derivatives, and for $\tau=0$ use the two linear pieces of the maximum. The integral of the change after translating the argument by $u$ is $-u(a-a')$ by integration on $[-M,M]$ and passage to the endpoint limits. Its absolute integral is $|u|\,|a-a'|$ by monotonicity, also for the reverse order. Use $u=Z(z)-Z(z_0)$ and $|U_c-U_d|\leq |c-d|$.
\end{proof}

\begin{corollary}\label{areacondition}
In the setting of \eqref{predict}, let $R_n$ come from $Z_n$ by pinning, interpolation and division by height $H_n>0$, with spatial unit $W_n$. Use grid representatives of the prescribed sites, denoted here by a subscript $n$. Suppose all the scaled increments on each fixed list are uniformly integrable, and $\tau_n/H_n\to0$. Use offers $H_n c,H_n d,H_n p_i$. It suffices that for each fixed list and these prices the left side of \eqref{areaidentity} be $o(H_n^2)$ for $z=z_n$ and $z_0=z_{0,n}\in[y_n,z_n]$ with $(z_{0,n}-y_n)/W_n\to0$. Here the profiles are tight as in hypothesis 4 and the increment to $z_{0,n}$ divided by $H_n$ tends to zero in first moment.
\end{corollary}
\begin{proof}
Divide \eqref{areaidentity} by $H_n^2$. The $z_0$ correction vanishes since the second factor divided by $H_n$ is bounded by $|c-d|$. The temperature correction to the maximum is at most $\tau_n\log(j+1)$ by factoring out the largest exponential. Rounding the fixed sites gives vanishing errors in probability by tightness. Use boundedness of the price difference and uniform integrability of the scaled increment, or first clip this increment. This gives \eqref{predict}.
\end{proof}

In particular, if $W_n=H_n^2$ and one can move the last site from $z_{0,n}$ to $z_n$ in $O(W_n)$ lattice moves, an error $o(1)$ per move in the difference of the two integrated changes suffices. If both integrated changes per move equal the same number plus $o(1)$, that number cancels. In continuous space one can use the integral of a derivative over the same range when the expected changes are absolutely continuous. The grouping is essential here. The test in \eqref{predict} uses a whole group on the left of $y$, including when the increment on the right is scalar.

\subsection{A long finite launch}
A profile for \eqref{rowinv} may come entirely from finite samples. Here is a useful precise version. For each $n$ let $R_{n,l}$, $l\geq0$, be random pinned profiles, with a measurable family of laws. One can also take integer indices throughout. Independently draw $L_n$ uniform on $[a_n,2a_n]$ with $a_n\to\infty$. Use the law of $R_{n,L_n}$ for $R_n$.

\begin{proposition}\label{launch}
Fix $t>0$ and a finite list $I$ containing zero. Suppose a sample of $R_{n,L_n}$ independent of the next score array evolves to an output with pinned law $R_{n,L_n+b_n}$ given the launch index, where $0\leq b_n=o(a_n)$ is deterministic. Allow errors tending to zero in probability on $I$. Suppose this output before pinning, up to a common additive constant, is obtained on $I$ by maximizing the sum in \eqref{rowinv} on an admissible grid, with the following allowances.
\begin{enumerate}
\item One can restrict to $[-A,A]$ at cost tending to zero in probability as $n$ and then $A$ tend to infinity.
\item On every compact cut the grid becomes dense, the score and input approximation errors tend uniformly to zero in probability, and one can use $m_{\tau_n}$ on a finite grid of $k_n$ points if $\tau_n\log k_n\to0$ in the units of $K^n$.
\end{enumerate}
If the field and input are tight, then \eqref{rowinv} holds on $I$.
\end{proposition}
\begin{proof}
On the compact cut the errors in the maximum vanish by tightness and the bound on the temperature correction. Removing the cutoff gives the double-limit comparison with $R_{n,L_n+b_n}$. The two mixing laws of the indices have total variation distance at most $b_n/a_n$, also with uniform counting on integer indices and integer endpoints. This controls every bounded profile test.
\end{proof}

\subsection{Restrictions in space and at a time cut}
For \eqref{mix}, suppose each section in a fixed finite list can be replaced by one using randomness in the strip $[y-r,y+r]$ in normalized transverse coordinates, and these replacements are independent across disjoint unions of strips. Suppose the upper limiting probability of error exceeding $r^{-m}$ in supremum norm on the section is at most $C_m r^{-m}$ per site for every $m$. Then \eqref{mix} follows with $a=1$ by two applications of the bounded Lipschitz test and a union bound. It suffices to have this on finite meshes with constants independent of the mesh, passing first to a continuous limit by tightness and then using successively denser meshes.

For \eqref{compose}, exact composition on a dense grid suffices when the optimizing cut location is tight and interpolation errors vanish on compact sets. Indeed on each compact cut the error is bounded by those errors and the oscillation of the two fields at the mesh size, up to vanishing changes at the two boundary sites. A soft maximum costs at most $\tau_n\log k_n$ at this cut. One pays for a single composition of two slabs. In a continuum log integral with tilt parameter $\tau_n\downarrow0$, a reference measure of bounded mass on the cut and a positive uniform lower mass on every fixed-radius neighborhood in the cut suffice. Restrict the integral to that neighborhood of a maximizer for the lower bound, using tightness for the oscillation there, and then decrease the radius.

\subsection{Reading the constants from means}
If the squares $R_n(1)^2$ are uniformly integrable, one can replace $D_n$ in \eqref{units} by $\E R_n(1)^2$. If $K^n_1(0,0),K^n_1(0,1)$ are uniformly integrable, one can replace $\lambda_n$ by the difference of their expectations. These assertions follow on every convergent subsequence by \eqref{full}. A further useful test, requiring no endpoint integrability, is the following. If for some $\lambda>0$
\begin{equation}\label{para}
 \sup_{x\in\R}\limsup_n
 \PP\{|K^n_1(0,x)+\lambda x^2|>z\}\longrightarrow0\quad(z\to\infty)\,,
\end{equation}
then $\lambda_n\to\lambda$. Indeed the limit on each subsequence is distributed at $x$ as the same scalar random variable minus $(B_*/A_*^2)x^2$ by skew stationarity. Applying \eqref{para} first at fixed $x$ and then as $|x|\to\infty$ gives $B_*/A_*^2=\lambda$. In \eqref{raw} with the pure power units, \eqref{para} follows for $\lambda=-f''(v)/2$ from a second derivative at $v$ and tightness of the scores centered at the actual displacements with a common upper limiting tail for all fixed $x$.

A mean test of the action gives the other common convention for computing the constants. If in units \eqref{raw} one has $D_n\to D$ and the limiting mean current for variance-$D$ Brownian input with drift $a$ has second derivative $C_*>0$ at zero, common to all subsequences, then $B_*=(D^2 C_*/2)^{1/3}$ and $A_*=2B_*^2/D$. Indeed \eqref{full} and \eqref{Pcurrent} for $\DL$ give mean $A_*^2 a^2/(4B_*)$ at unit duration.
