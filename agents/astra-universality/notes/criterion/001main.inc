\noindent
At speed $v$ put $p_n(x,s)=(nvs+A n^{2/3}x,ns)$ and use
the interpolated field
\[
 Y_n(x,s;y,t)=\frac{G(p_n(x,s),p_n(y,t))-nb(t-s)-cA n^{2/3}(y-x)}
                         {H n^{1/3}},\qquad A,H>0.
\]
The goal is convergence in law locally uniformly on $s<t$ to
the standard directed landscape $\DL$.

\noindent\textbf{Lindeberg criterion (proved).}
On any compact window divide time into $m$ equal intervals.
Use the scores of $Y_n$ on intervals in $S$ and an independent
Brownian last-passage reference in its known units elsewhere.
Keep the original scores until a change of source, maximizing
the sum across changes. Use the boundary convention of
\citet[Section 1]{Exchange}. Let $B(S)$ be any test of this field
bounded by one and $1$-Lipschitz in uniform norm.
Write $\Delta_i B(S)=B(S\cup\{i\})-B(S\setminus\{i\})$.
Let $S_p$ include each interval independently with probability $p$.
Set
\[
 \mathcal E_{n,m}=\sup_B\left\{
 \left|\sum_i \E\Delta_i B(\varnothing)\right|+
 \int_0^1(1-p)\left|\sum_{i\ne j}\E\Delta_i\Delta_j B(S_p)\right|\dd p
 \right\}.
\]
This bounds the bounded Lipschitz distance to the reference.
Moreover,
\[
 Y_n\tod\DL\quad\Longleftrightarrow\quad
 \lim_{m\to\infty}\limsup_{n\to\infty}\mathcal E_{n,m}=0
                    \quad\text{on every window}.
\]
For independent sums with equal-variance Gaussian reference
terms this reduces exactly to Lindeberg's condition
\citep[Theorem 1]{Exchange}. The signed comparison uses the
adviser's idea \citep{Astra}, inspired by \citet{Wang}.
The model proofs here use tightness and identification by a
Gaussian response on one spatial profile
(Theorems~\ref{thm:kfield} and~\ref{thm:field}).

\medskip\noindent
\textbf{Can one check only a single strip?}
Put one kernel on the boundary lines of each unit strip.
Sum its scores over successive transitions, reusing it on a
return. Take $\bigoplus$, a supremum or log integral of
exponentials, over finite walks for $G$.

\begin{principal}[Proposed implication, false with unrestricted returns]\label{maintheorem}
At an interior speed $v$ take
\textup{(S)} planar kernels, \textup{(I)} i.i.d.\ strips
stationary in space with finite-range randomness,
\textup{(N)} typical rate $f(v)$ below the best attainable rate
$s(v)$, and \textup{(T)} $\E X^5<\infty$ with
\[
 X=\sup_{\substack{0\le x<1\\ J=K,K^\top}}
 \left|\bigoplus_{\substack{p\in\{(x,0),(x+1,1)\}\\q\ne p}}
          \{J(p,q)-(x_q-x_p)^2\}\right|.
\]
Then $Y_n\tod\DL$ for $b=f(v)$ and suitable $c,A,H$.
\end{principal}

\noindent
Theorem~\ref{thm:walks} defeats any countable list of finite-valued
tests of finite patches. For forward products Theorem~1 remains
open. We cover useful first passage, deposition and Poisson
action. For real i.i.d.\ edge pairs at either temperature,
under (N,T) the conclusion is equivalent to $0<-f''(v)<\infty$
\citep[Theorem 1]{Best}. No independent check is claimed.
\clearpage
