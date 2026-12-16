\title[Tightness and the directed landscape]{A tightness criterion for convergence to the directed landscape}
\date{}
\maketitle

\noindent
Write $Y_n$ for a centered planar score in $1:2:3$ units.
Thus for $p_n(x,s)=(nvs+n^{2/3}x,ns)$,
\[
 Y_n(x,s;y,t)=
 \frac{G(p_n(x,s),p_n(y,t))-n b(t-s)-n^{2/3}c(y-x)}{n^{1/3}},
                   \qquad s<t .
\]
Use continuous interpolation. Write $Y_n^a$ for the score in the
frame of slope $a$ after correcting for a parabola of coefficient
$\lambda>0$,
\[
 Y_n^a(x,s;y,t)=Y_n(x+as,s;y+at,t)+2\lambda a(y-x)+\lambda a^2(t-s).
\]
Take $Z_n=Y_n(0,0;0,1)$ and an independent copy $\widetilde Z_n$.
The following tests use no proposed distribution for any score.
\begin{description}
\item[(S)] The scores are asymptotically stationary planar path maxima.
\item[(I)] Disjoint time intervals become independent and the scores
inside a strip use independent local inputs.
\item[(N)] Resampling the unit interval gives a positive limit
\[
 d_n=\E\frac{|Z_n^+-\widetilde Z_n^+|^2}{1+|Z_n^+-\widetilde Z_n^+|^2}
                    \longrightarrow d>0 .
\]
\item[(T)] $Y_n$ is locally uniformly tight and $Y_n^a$ is bounded
in probability on compact sets, uniformly in fixed $a$ in the limit.
\end{description}

\begin{principal}\label{tmain}
Under \textup{(S,I)}, \textup{(N,T)} are necessary and sufficient for
\[
 Y_n(x,s;y,t)\tod H\DL(x/A,s;y/A,t)
                  \quad\text{in } C_{\rm loc}(\{s<t\}),
       \qquad A,H>0,\quad H/A^2=\lambda .
\]
With only $\liminf d_n>0$ in \textup{(N)}, and still
\textup{(S,I,T)}, convergence holds after normalization by
slowly varying units bounded above and away from zero.
\end{principal}

\noindent
The precise meaning of \textup{(S,I)} is given on the next page.
Returns and positive temperature are allowed before passing to
the limit. In \textup{(T)} take the upper limit in $n$ before
the supremum in $a$. The proof is the analogue of tightness
and identification for the central limit theorem. The single
exchange fixes a variance parameter. The proof must also
control many exchanges at smaller scales. Here that control
is deduced, including the Gaussian law of the spatial increments.
The tail test concerns scores over growing intervals.
The corresponding assertion for a fifth moment on one input
is false with unrestricted returns \citep[Theorems 2--4]{C}.
\clearpage
