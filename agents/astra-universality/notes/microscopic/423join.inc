\section{A short slab with independent continuation}\label{sec:calibration}

Here we adapt the expectation identity of \citet[Lemmas \texttt{j:loc} and \texttt{j:join} and Proposition \texttt{j:BM}]{AP}. The identity will first compare $S_t^2/W_t$ to the variance coefficient and then determine the curvature. In particular we do not yet assume that this ratio is bounded.

Fix a large integer $t$ and use $n=\lceil t^{1/(1-\lambda)}\rceil$ in \eqref{target}. Write
\begin{equation*}
    s=S_t\,,\qquad w=W_t\,,\qquad
    R_t=s^2/w\,,\qquad Y_y=(y-vt)/w\,,\qquad
    g_t=\varsigma(m)/\sqrt{R_t}\,.
\end{equation*}
Use the station grid of Proposition~\ref{approxcut}. Let $y_0$ be the nearest integer to $vt$, choosing the smaller in a tie. Set $H_y=K_t(y)/s$, allowing the extra value $-n^3$ at $y_0$. For $\B$ independent of the field define
\begin{align*}
   V_L(x,g)&=\max_{|Y_y|\le L}\big(H_y+xY_y+g\B(Y_y)\big)\,,\\
     J_t(x)&=\E V_\infty(x,g_t)\,.
\end{align*}

For some fixed $x_0>0$ and all $|x|\le x_0$, the following bounds hold.
\begin{enumerate}
\item We have $H_y+xY_y\le Z-c|Y_y|$ simultaneously and at one prescribed station with $|Y_y|\le C_1$ we have $H_y\ge -Z$ or, in the absence of a clock connection, the same lower bound for the maximum over $|Y_y|\le C_1$. Here $Z\ge1$ has a uniform stretched exponential tail.
\item For $g$ in a fixed bounded interval and all $L\ge C_1+1$, uniformly for fixed $p\ge1$,
\begin{align}
 \|V_L(x,g)\|_p &\le C_p\,,\nonumber\\
 \|V_\infty(x,g)-V_L(x,g)\|_p+
  \PP\{\text{some maximizer has }|Y_y|>L\}
                 &\le C_p e^{-c_p L^\omega}\label{JGlocal}
\end{align}
for some $\omega>0$. For $g\le n^{o(1)}$, $g\ge0$, and $L=n^\gamma$ with fixed $\gamma>0$, the second bound holds with a rapid error.
\end{enumerate}

Indeed use \eqref{charge} and \eqref{widthtrue}, decreasing the coefficient of the penalty for $x_0$, and the trial at $c_t$ by \eqref{pointtail}. For points take $y_0$ instead of $c_t$, using shear and the quadratic loss. If the clock trial fails to exist, use the extra value and the exponential absence estimate. Its magnitude is only polynomial. Further,
\begin{equation*}
                  Z'=\sup_Y |\B(Y)|/(1+|Y|)^{3/4}
\end{equation*}
has Gaussian upper tail. On a unit interval the supremum starting from zero is bounded by the sum over dyadic refinements of the largest absolute adjacent increments, using continuity. Test these increments at $z 2^{-j/4}$ at mesh $2^{-j}$ and sum the normal tails. Use scaling on intervals $[-2^k,2^k]$ and sum again. Thus all maximizing locations and the absolute maximum for $L\ge C_1+1$ are bounded by a fixed power of $C(Z+|g| Z')$. This proves the bounds, including attainment, by Cauchy--Schwarz.

\begin{lemma}\label{join}
For some $\chi>0$ we have
\begin{equation}\label{jointilt}
     J_t(x)=\frac t s\big(P(m+x a_t)-P(m)-v x a_t\big)
                                 +O(t^{-\chi})
\end{equation}
at $x=0$ for every large $t$, and uniformly on $[-x_0,x_0]$ when $t$ is retained.
\end{lemma}


\begin{proof}
Put $m'=m+x a_t$ and add primes at this label. In both cases under consideration,
\begin{equation*}
       S_t'\asymp s\,,\qquad W_t'\asymp w\,,\qquad
       |v'-v|\le C w/t
\end{equation*}
by \eqref{change} or identity. Let $N$ be uniform on the integers in $[n/2,3n/4]$ independently of the noise. By cancellation of the overlapping sums, Lemma~\ref{firstcosts} and \eqref{grow},
\begin{equation}\label{meanjoin}
     |\E(U'_{N+t}(0)-U'_N(0))|
                   \le C (t/n) S'_n\le C(t/n)^\eta s\,.
\end{equation}

\step{Composition on the grid}
Use a retained fine length $d$ at $m'$ from \eqref{threecuts}, with steps between $d$ and $2d$ and a cut at $t$. These meshes are only for comparing values. Fix a sufficiently small $\gamma>0$ and write $L=n^\gamma$. For $|Y_y|\le L$,
\begin{equation*}
                  |y-v't|\le C L W'_t\le t u'_d
\end{equation*}
by \eqref{allpower} for $\gamma<\kappa/100$. With rapid error a maximizing free matrix path of length $N+t$ has $|Y_y|\le L$ at time $t$. Indeed use \eqref{allmove} at a retained $h$ between $t n^{\gamma/4}$ and $t n^{\gamma/2}$. Its moving displacement to that cut is at most $\Lambda W'_h\le C\Lambda n^{\gamma/2}w$ by \eqref{ratios}. Take $\gamma<\lambda/4$.


Compose exactly at the matrix cut. Replace both factors and the total by the true variables by Proposition~\ref{approxcut}. Denote by $\widetilde U'_N$ the free score of the second slab. We get
\begin{align}
  &\E\max_{|Y_y|\le L}
        \left\{H_y+xY_y+
          \frac{\widetilde U'_N(y)-\widetilde U'_N(y_0)}s\right\}\nonumber\\
  &\hspace{20mm}=\frac t s\big(P(m')-P(m)-v x a_t\big)
     +O\big((t/n)^\eta+\Lambda n/(d s)\big)\,.\label{finjoin}
\end{align}
In fact $K'_t(y)=K_t(y)+x sY_y-t(P(m')-P(m)-v x a_t)$, and $\E\widetilde U'_N(y_0)=\E U'_N(0)$. On the simultaneous success event the artificial value has no effect by \eqref{meshnear} and the clock score lower bound on existence. For the expectations use Cauchy--Schwarz and polynomial second moments of the free scores and matrix maxima. The maximum on the left also has such moments, by the bound of item 1, the polynomial number of stations, the artificial value for a lower bound and the free tails. This argument has used no exact composition for the original strips or across logarithmic sums.

\step{Rounding only the input}
Take $0<\zeta<\min(\theta,\beta)/4$ and further decrease $\gamma$ so that $\gamma<\zeta/4$. Divide the station interval into cells of integer width $b=\lceil w n^{-\zeta}\rceil$ with one left edge at $y_0$. Replace only the input in each cell by its value at the left edge, keeping the largest $H_y+xY_y$ among the original stations in the cell. Omit cells with no finite such offer. The mean error is $O(n^{-c})$ in the units of \eqref{finjoin}. Indeed take a retained $l$ at the new label between $t n^{-\zeta/2}$ and $t n^{-\zeta/3}$. Then $W'_l\ge b$ by \eqref{ratios}, and $S'_l/s\le C n^{-\zeta/24}$ by \eqref{sratios}. Apply Corollary~\ref{meshang} on the continuation and \eqref{meshfree}, with the same moment bounds on exceptional events.

Condition first on $N$ and the initial slab. The remaining prices in original units are $s$ times the cell maxima. By translation invariance, centering the list of left edges at $y_0$ puts it within the range of Proposition~\ref{gaussian} for $m'$. Its size is at most $C n^{\gamma+\zeta}$ and the gap is at least $b$. Apply \eqref{priceBM} and divide by $s$, at cost $C n^{-\beta}\sqrt{W'_t}/s=n^{-\beta+o(1)}$ by \eqref{bothR}. Brownian scaling and changing the pin by a common variable of mean zero give the new input $\varsigma(m')\B(Y_y)/\sqrt{R_t}$ at the left edges.

Replacing $\varsigma(m')$ by $\varsigma(m)$ costs at most $C\sqrt{L+1}\,t^{-c}/\sqrt{R_t}$ by \eqref{gmod} and \eqref{aglob}. Take $\gamma$ small enough for this to be small by a power. Undoing the rounding costs $n^{-\zeta/2+o(1)}$ by the Gaussian supremum bound on each cell, a union bound and \eqref{bothR}. By \eqref{JGlocal} we can now remove the restriction to the finite window. This proves \eqref{jointilt}.
\end{proof}

