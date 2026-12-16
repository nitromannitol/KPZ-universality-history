
\title[Three scores and tightness]{Three scores and tightness\\ for convergence to the directed landscape}
\date{}
\maketitle

\noindent
Let $G$ be a planar random score. Fix a velocity $v$ and
affine centering $b,c$. Put $p_n(x,s)=(nvs+n^{2/3}x,ns)$ and
\[
 Y_n(x,s;y,t)=\frac{G(p_n(x,s),p_n(y,t))-nb(t-s)
                                -c n^{2/3}(y-x)}{n^{1/3}}
             \qquad(s<t)
\]
with continuous interpolation. Use the three scores
$Z_n(i)=Y_n(0,0;i,1)$, $i=-1,0,1$. Consider the following
conditions.
\begin{description}
\item[(S)] The limiting fields are stationary planar path maxima.
\item[(I)] Disjoint time intervals are independent in the limit.
Paths staying in a strip use independent local inputs.
\item[(N)] For every $M>0$,
$\displaystyle\liminf_n\PP\{Z_n(0)>M+\max(0,Z_n(-1),Z_n(1))\}>0$.
\item[(T)] The fields $Y_n$ are tight locally uniformly on $s<t$.
\end{description}

\begin{principal}\label{main}
Under \textup{(S,I)}, conditions \textup{(N,T)} are necessary
and sufficient for
\[
 H_n^{-1} Y_n(A_n x,s; A_n y,t)\tod \DL(x,s;y,t)
              \quad\text{in } C_{\rm loc}(\{s<t\}),
\]
where $\DL$ is the directed landscape and the two units
$A_n,H_n$ are slowly varying, bounded above and away from zero.

Constant units suffice if and only if, in addition, the two
numbers below converge, using an independent copy $\widetilde Z_n$,
\[
 d_n(i)=\E\frac{(Z_n(i)^+-\widetilde Z_n(i)^+)^2}
                   {1+(Z_n(i)^+-\widetilde Z_n(i)^+)^2},
                     \qquad i=0,1 .
\]
\end{principal}

\noindent
Section~\ref{setup} makes \textup{(S,I)} precise.
For products of i.i.d.\ stationary inverse Monge kernels with
local independent inputs, only \textup{(N,T)} and the desired
normalizations need checking. Both maxima and logarithms of
partition functions work. The limiting formulation also
allows returns.

\medskip\noindent
This is the analogue of the tightness and identification proof
of the central limit theorem. The two resampling measurements
fix the units. We derive the quadratic loss, the tail estimates
and a Gaussian law for the spatial increments. No prediction
of the shape away from the given direction enters the tests.
A fifth moment on individual local data alone fails with
unrestricted returns \citep[Theorems 2--4]{C}.

\medskip\noindent
\textbf{Status.} Author's proof using companion manuscripts.
No independent verification is claimed.
\clearpage

