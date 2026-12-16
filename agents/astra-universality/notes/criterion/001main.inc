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
Put $A=H=1$ first and write $Z_i=Y_n(0,0;i,1)$.
Assume asymptotic stationarity, order and composition,
independence on disjoint time intervals and local independent
inputs for paths staying in a strip \citep[Section 1]{Three}.
Test ordinary local uniform tightness and
\[
  \liminf_n \PP\{Z_0>M+\max(0,Z_{-1},Z_1)\}>0
                                    \qquad(M>0).
\]
These are necessary and sufficient for the goal with bounded
slowly varying units bounded away from zero. Constant units
work exactly when both $\E[r_i^2/(1+r_i^2)]$, $i=0,1$,
converge, with $r_i=Z_i^+-\widetilde Z_i^+$ using an independent
redraw. This parallels tightness and identification for
the central limit theorem. Stationary planar forward products
with i.i.d.\ layers and local i.i.d.\ inputs meet the structural
checks \citep[Theorem 1 and Corollary 10.1]{Three}.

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
\citep[Theorem 1]{Best}. For ordinary products of any finite
bandwidth with bounded log scores increasing in local i.i.d.\
inputs, one nonconstant entry suffices
\citep[Theorem 1]{Band}. No independent check is claimed.
\clearpage
