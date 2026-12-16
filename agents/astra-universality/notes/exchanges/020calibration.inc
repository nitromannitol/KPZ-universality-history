
\section{Independent sums}\label{exsec:cal}

\begin{proof}[Proof of Theorem~\ref{exthm} for sums]
Take independent centered $X_i$, $1\le i\le m$, with
$v_i=\E X_i^2$ summing to one. The independent reference
terms $Y_i$ are centered normal with common variance $q=1/m$.
Use $F(S)=\sum_{i\in S}X_i+\sum_{i\notin S}Y_i$ in
\eqref{exswitch} with the same test class on $\R$.

For $\phi(x)=\cos x$ the trace is
\[
 e^{-(1-q)/2}
 \left(\sum_i \E[\cos X_i-1+X_i^2/2]
                    +m(1-e^{-q/2})-1/2\right).
\]
The expression inside the expectation is nonnegative, and
at $|X_i|\ge\epsilon$ it is at least $c_\epsilon X_i^2$
by strict inequality off zero and the ratio at infinity.
The other two terms sum to $o(1)$. This proves necessity.
Matching the individual variances could miss a macroscopic
Gaussian summand.

Conversely suppose
$\sum_i\E X_i^2\ind_{\{|X_i|>\epsilon\}}\to0$ for every
$\epsilon>0$. Put
\[
 d_i=(v_i-q)/2,\qquad
 r_i=\E[X_i^2(1\wedge|X_i|)+Y_i^2(1\wedge|Y_i|)] .
\]
We have $\max_i v_i+\sum_i r_i=o(1)$ by splitting at
$\epsilon$ and then decreasing $\epsilon$. With
$T_i f(x)=\E[f(x+X_i)-f(x+Y_i)]$, Taylor's formula gives
\begin{align}
 \|T_i f\|_\infty&\le(v_i+q)\|f''\|_\infty/2,\notag\\
 \|T_i f-d_i f''\|_\infty&\le
     C r_i(\|f''\|_\infty+\|f'''\|_\infty).
 \label{exop}
\end{align}
Use the cubic remainder for shifts of size at most one and
the quadratic bound for larger shifts. For the trace use the
convolution of $\phi$ with $N(0,1-q)$, common to all omitted
indices and having uniformly bounded derivatives for large $m$.
Since $\sum_i d_i=0$, \eqref{exop} proves that the trace is
$o(1)$ uniformly over all tests.

\step{Every fixed fraction of Gaussian terms}
For a smooth bounded $f$ with derivatives through order five
bounded by $A$, \eqref{exop} and commutation with differentiation
give
\[
 \|T_i T_j f-d_i d_j f^{(4)}\|_\infty
       \le C A\big(r_i(v_j+q)+|d_i|r_j\big).
\]
Summing the errors costs $o(1)A$. In the leading term
replace the switched background omitting $i,j$ by the full
one, at total cost at most
$2A\sqrt{\max_i(v_i+q)}(\sum_i|d_i|)^2=o(1)A$.
The remaining coefficient is $-\sum_i d_i^2=o(1)$.
This proves $g''(p)\to0$ for smooth tests uniformly in $p$.

For the original Lipschitz tests fix $p<1$.
In the background omitting $i,j$ the number $N$ of Gaussian
terms is binomial with parameters $m-2,1-p$. Except with
probability $O_p(e^{-c_p m})$, $N/m\ge(1-p)/3$.
This follows by exponential Markov using
$\E e^{-N}=(1-(1-p)(1-e^{-1}))^{m-2}$.
Condition on the switches. On this event the preceding
estimates apply after convolution with $N(0,N/m)$ with
$A=C_p$, up to replacing the leading derivative.
For this replacement one may convolve first with the common
variance $(1-p)/4$, leaving independent Gaussians with the
remaining total variance. More explicitly, given the
background switches, insert the omitted random summands
into the convolution at cost at most
$2 C_p\sqrt{\max_i(v_i+q)}$. Define the full leading term
as the fourth derivative at zero of the expectation of
$\phi$ translated by the full sum conditional on all
switches, setting it to zero if the full Gaussian variance
is below $(1-p)/3$. This is bounded by $C_p$ and is the
same for all pairs. The exceptional backgrounds cost at
most $C_p m^2 e^{-c_p m}$. The same cancellation proves
$g''(p)=o(1)$, deterministically at each fixed $p<1$,
uniformly over the Lipschitz class.

\step{Near the last switch}
If $N>0$, Gaussian convolution gives a fourth derivative
bounded by $C(m/N)^{3/2}$, by integrating the fourth
derivative of the density against the first difference
of $\phi$. Apply the first bound in \eqref{exop} twice.
For $N=0$ use instead
$2(\E|X_i|+\E|Y_i|)$ per ordered pair, summing to
$O(m^{3/2})$. Thus, for $m\ge4$,
\[
 |g''(p)|\le C m^{3/2}\E(1+N)^{-3/2}
      \le C m^{3/2}(1+m(1-p))^{-3/2}.
\]
The last inequality uses the same exponential bound below
one third the mean. The product with $1-p$ is dominated
by $C(1-p)^{-1/2}$. Dominated convergence, applied to
any sequence of tests, finishes the proof.
\end{proof}
