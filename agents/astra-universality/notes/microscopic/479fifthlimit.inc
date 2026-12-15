
\subsection{A fifth moment is sufficient at a curved velocity}

\begin{theorem}\label{exactfive}
Suppose \eqref{fifth}, unbounded upper support and a quadratic
contact, that is, the second line of \eqref{weakquad}.
For either aggregation $D$ in \eqref{heatcoefficient} is positive.
Put
\[
 \lambda(n)=n^{2/3}\psi_m(v+n^{-1/3}),\qquad
 H(n)=\big(D^2/(4\lambda(n))\big)^{1/3},
                 \qquad A(n)=2H(n)^2/D .
\]
Only sufficiently large $n$ are used. These functions are
bounded above and away from zero and slowly varying. For all
the conventions of Theorem~\ref{fifthcompact},
\begin{equation}\label{slowfive}
       \frac{\K^n_{s,t}(A(n)x,A(n)y)}{H(n)}
                                 \ \tod\ \DL(x,s;y,t)
\end{equation}
locally uniformly. In particular if $0<-f''(v)<\infty$,
\eqref{fieldresult} holds in fixed units
\[
            H=\left(\frac{D^2}{-2 f''(v)}\right)^{1/3},
                             \qquad A=2H^2/D .
\]
\end{theorem}
\begin{proof}
Theorem~\ref{heateq} proves the missing prediction test for
\eqref{fifthR}. Indeed reflection preserves the centered
two-sided Brownian law. The increment beyond the tested past
has mean zero independently of the past increments. The
difference of the two maxima tested there is bounded by the
difference of the two constant offers in absolute value.
Use convergence on finite lists and \eqref{sta2}, or clip
the centered normal increment symmetrically. This works also
if $D=0$.

Apply \citet[Theorem 1.1]{CLT} in the backward orientation
as in Theorem~\ref{fifthcompact}. Its $D_n$ tends to $D$ by
the cosine formula. In particular $D>0$ by that theorem.
Its $\lambda_n$ stays bounded above and away from zero. Along
any subsequence where $\lambda_n\to\lambda$ the limit of
$\K^n$ is the landscape in units
$H_*=(D^2/(4\lambda))^{1/3}, A_*=2H_*^2/D$,
using the reflection and reversal symmetry as in
Section~\ref{sec:limit}. In particular $H_*/A_*^2=\lambda$.
We identify all such subsequential constants with the shape
at the observation scale.

Fix $x\in\R$, $t\ge1$, and at duration $\lfloor nt\rfloor$
take the nearest integer displacement to
$(v+xn^{-1/3})\lfloor nt\rfloor$. The mean centered score
divided by $n^{1/3}$ tends on this subsequence to
\[
              H_* t^{1/3}\E\DL(0,0;0,1)-\lambda t x^2 .
\]
Use Lemma~\ref{fivereg} for uniform integrability at this
fixed pair of parameters, and \citet[Lemma 10.2]{DOV} for
the parabolic shift. Apply \eqref{meanangle} with $J$ a
sufficiently large fixed multiple of $1+|x|t^{1/3}$, using
\eqref{fifthsizecon} and absorbing rounding by bounded
supporting slopes. It follows on this subsequence that
\[
 \limsup_n\left|n^{2/3}\psi_m(v+xn^{-1/3})-\lambda x^2\right|
           \le C t^{-2/3}(1+|x|t^{1/3})^{2-\gamma}.
\]
The constants are independent of $t$ because \eqref{meanangle}
is applied at the actual duration. Let $t\to\infty$. Convexity
also gives uniform convergence on compact $x$ intervals.
At $x=1$ this proves $\lambda(n)-\lambda_n\to0$ along every
such subsequence. Taking $x$ tending to $b^{-1/3}$ shows
$\lambda(bn)/\lambda(n)\to1$ for each $b>0$, also allowing
rounding. This proves \eqref{slowfive} and all the assertions
on varying units. If $f''(v)$ exists with the indicated sign,
$\lambda(n)\to-f''(v)/2$, giving the last assertion.
\end{proof}

