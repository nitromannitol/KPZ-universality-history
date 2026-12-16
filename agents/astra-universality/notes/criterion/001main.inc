\noindent
At speed $v$ put $p_n(x,s)=(nvs+A n^{2/3}x,ns)$ and use
the interpolated field
\[
 Y_n(x,s;y,t)=\frac{G(p_n(x,s),p_n(y,t))-nb(t-s)-cA n^{2/3}(y-x)}
                         {H n^{1/3}},\qquad A,H>0.
\]
The goal is convergence in law locally uniformly on $s<t$ to
the standard directed landscape $\DL$.

\medskip\noindent
\textbf{Tightness and identification (proved).}
First put $A=H=1$, $Z_n(x)=Y_n(0,0;x,1)$ and
$r_n=Z_n(0)^+-\widetilde Z_n(0)^+$ for an independent redraw.
Assume asymptotic stationarity, order and composition,
independence on disjoint time intervals and local independent
inputs for paths staying in a strip \citep[Section 1]{Tight}.
For some fixed $\lambda>0$ test
\[
 \E\frac{r_n^2}{1+r_n^2}\to d>0,\qquad
 Y_n\ \text{locally uniformly tight},\qquad
 \lim_{M\to\infty}\sup_x\limsup_n
             \PP\{|Z_n(x)+\lambda x^2|>M\}=0.
\]
These are necessary and sufficient for convergence to $\DL$
after choosing $A,H>0$ with $H/A^2=\lambda$.
The proof parallels tightness and identification for the central
limit theorem. It derives a Gaussian law on a spatial profile.
The exchange fixes its scale.
For i.i.d.\ stationary planar forward kernels with local
i.i.d.\ inputs the structural checks follow
\citep[Theorem 1 and Corollary 8.2]{Tight}.

\medskip\noindent
\textbf{Lindeberg comparison (proved).}
A signed sum of first and mixed differences under
time interval exchanges with Brownian last passage
bounds the bounded Lipschitz distance to this reference.
Its vanishing on every compact window as first $n$ and
then the number of intervals diverge is equivalent to convergence. For sums the test is exactly Lindeberg's
condition with matched Gaussian terms
\citep[Theorem 1]{Exchange}. This uses the adviser's
comparison \citep{Astra} inspired by \citet{Wang}.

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
