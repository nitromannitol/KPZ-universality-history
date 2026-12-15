
\section{The twelve local laws}\label{sec:twelve}

For $t>0$ let $Z_t$ have the law of the logarithm of a unit-rate
gamma variable of shape $t$ for sums. For maxima take either minus
an exponential of rate $t$ or minus a geometric variable with
$\PP(-Z_t\ge j)=e^{-tj}$ at integers $j\ge0$. Fix $\kappa,b>0$.
Use independent $U=Z_\kappa,V=Z_b$ and put $W=U\oplus V$.
In each row choose one base consistently. We use the family names
and orientation in \citet[Table 1 and Theorem 6.1]{Apps} and
\citet[(1.7)--(1.10)]{CN}.

\begin{center}\small
\begin{tabular}{@{}lllll@{}}
\toprule
Family & $(\eta_0,\eta_1)$ & $Q$ in \eqref{moveQ} & $(I,J)$ & $r$\\
\midrule
Log-gamma & $(-U,-U)$ & $F$ & $(-Y,-X)$ & $(0,\kappa)$\\
Strict-weak & $(U,0)$ & $E$ & $(T,T-X)$ & $(0,\infty)$\\
Beta & $(U-W,V-W)$ & diagonal $Z_{\kappa+b}$ & $(T-R,T-X)$ & $(0,\infty)$\\
Inverse-beta & $(W-U,V-U)$ & $F$ & $(T-Y,T-X)$ & $(0,\kappa)$\\
\bottomrule
\end{tabular}
\end{center}
Here $X=Z_r$ in each row. Use independent $Y=Z_{\kappa-r}$
in the first and fourth rows and $Y=Z_\kappa$ in the others.
Use a third independent $Z=Z_b$ in the last two rows. In rows two
and three $T=X\oplus Y$ and in row three $R=T\oplus Z$. In row four
$T=Y\oplus Z$. The fourth column specifies joint laws,
with rewards drawn independently in \eqref{prod}.
All have absolute exponential moments locally in the parameters by
the elementary laws and
$|x\oplus y|\le|x|+|y|+\log2$. Both factors in each row are
nonconstant, also for geometric waits since each integer wait has
positive probability. Independence and \eqref{prod} are exactly the
computations in \citet[proof of Theorem 6.1, Local stationarity]{Apps}.
The $\oplus$ sum of independent base variables has the added parameter
and is independent of their difference. Thus the third row admits the
diagonal change of orientation and the other three use the fixed bands
in Section~\ref{sec:product}.

\begin{corollary}\label{twelve}
For these twelve laws at each interior speed the input test in
Theorem~\ref{faces} is necessary and sufficient for the field limit.
The excluded speeds in $(0,1)$ are given below, with
$p=b/(\kappa+b)$ and
\[
        l(\kappa,b)=e^{-\kappa}(1-e^{-b})/(1-e^{-\kappa-b}) .
\]
\begin{center}\small
\begin{tabular}{@{}llll@{}}
\toprule
Family & Gamma base & Exponential base & Geometric base\\
\midrule
Log-gamma & none & none & none\\
Strict-weak & none & none & $[e^{-\kappa},1)$\\
Beta & $\{p\}$ & $\{p\}$ & $[l(\kappa,b),1-l(b,\kappa)]$\\
Inverse-beta & none & none & none\\
\bottomrule
\end{tabular}
\end{center}
Exchange of the entries reflects the speeds.
\end{corollary}

\begin{proof}
The ranges for $\Var I/\Var(I-J)$ are exactly the ranges calculated
in \citet[Theorem 6.1]{Apps}. Indeed $d\E(I-J)/dr=\Var(I-J)$ and
$d\E I/dr=\Var I$ by the formulas there and the splitting just used.
For beta include the reflected parameterization, which gives the
interval above the upper excluded speed. Thus Theorem~\ref{product}
gives convergence throughout the indicated complements, so they
pass the test.

For the logarithmic beta law the excluded speed satisfies
\eqref{propagate} at $m=0$. For the omitted cases for maxima, at
least one reward is zero and neither is positive. Choose a zero edge
at each step with independent tie coins of fixed bias. The possible
averaged probabilities of a right step fill exactly the displayed
intervals, restricted to $(0,1)$. They range from the probability of
a forced right step to that of an available right step. For beta these
are $\PP(V>U)$ and $\PP(V\ge U)$, evaluated in
\citet[Proposition 6.3]{Apps}. The station has binomial law after
averaging. Use \eqref{firstorder} as for \eqref{propagate}.
\end{proof}

\subsection{Curvature at the omitted beta speed}\label{sec:beta}

\begin{proposition}\label{betacurv}
For the logarithmic beta law,
\[
                f(p)=f'(p)=0,\qquad -f''(p)=1/[p(1-p)] .
\]
For beta maxima with exponential base, $f(p)=f'(p)=f''(p)=0$.
For beta maxima with geometric base the shape is zero throughout
the excluded interval, with distinct one-sided second derivatives
at either end.
\end{proposition}
\begin{proof}
Put $K=\kappa+b$, $\phi_t=\E Z_t$, $q_t=\phi'_t$.
From the third row and the formulas of \citet[Section 6]{Apps},
\[
        m=-\int_0^K q_{r+s}\,\dd s,\qquad
        v=\frac{\int_\kappa^K -q'_{r+s}\,\dd s}
                {\int_0^K -q'_{r+s}\,\dd s},\qquad
        f'(v)=-m .
\]
First let $a$ be $1$ for the gamma base and $2$ for the exponential
base. Then $q_r\sim r^{-a}$,
$-q'_r\sim a r^{-a-1}$, $q''_r\sim a(a+1)r^{-a-2}$ and
$q'''_r=O(r^{-a-3})$. For the first base use
$q_r=\sum_{j\ge0}(r+j)^{-2}$ by \citet[(5.15.1)]{NIST}, and
integral comparison after each differentiation. For the second
$q_r=r^{-2}$. Expand the two integrals in the ratio using
$-q'_{r+s}=-q'_r-s q''_r+O_K(r^{-a-3})$. Their mean $s$ values
differ by $\kappa/2$. Hence
\[
        m\sim-K r^{-a},\qquad
        p-v\sim \frac{\kappa b(a+1)}{2K r}.
\]
The derivative tends to zero from the left, and from the right by
reflection with $b,\kappa$ interchanged. Taking the difference
quotient of $f'$ gives the two claims since $f(p)=0$.

For the geometric base set $z=e^{-r}$, $A_0=e^{-\kappa}$ and
$B_0=e^{-K}$. Then
$q_r=z/(1-z)^2$, so
\[
  m=-(1-B_0)z+O(z^2),\qquad
  v=l(\kappa,b)\big[1-2(1-A_0)z+O(z^2)\big].
\]
Use $f'(v)=-m$ to get a strictly negative one-sided second derivative
from outside, whereas the shape is flat inside. Reflect at the other
end.
\end{proof}
The logarithmic beta obstruction is therefore present even when the
shape has a finite strictly negative second derivative. Its deterministic
tilt identity costs only one speed.
