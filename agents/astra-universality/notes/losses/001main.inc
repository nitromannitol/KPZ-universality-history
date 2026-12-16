
\noindent
Give each site of $\Z^2$ an independent copy of a real pair
$(\eta_0,\eta_1)$. A path takes steps $(i,1)$ of score
$\eta_i$ at the departure site, or consistently at the
arrival site. Write $G$ for the maximum of path scores
or the logarithm of the sum of their exponentials. With an
independent copy $\hat\eta$ put
\[
 V=\max(0,\eta_0,\eta_1),\qquad
 D=\max\{\min(\eta_0^-,\eta_1^-),\min(\eta_0^-,\hat\eta_1^-)\}.
\]
Thus the two terms in $D$ test the loss on the better move
for each orientation. There is no independence assumption
within a pair.

\begin{principal}\label{lost}
\proved Suppose $\E\exp(c V)<\infty$ for some $c>0$ and
$\E D^2<\infty$. Fix $0<v<1$. Write $f(v),s(v)$ for the
limits in probability of
\[
 \frac1nG((0,0),(\lfloor nv\rfloor,n)),\qquad
 \frac1n\operatorname{ess\,sup}G((0,0),(\lfloor nv\rfloor,n))
\]
respectively. Suppose $f(v)<s(v)$. Then $f$ is locally
$C^{2,\alpha}$ for some $\alpha>0$ with $f''(v)<0$.
For some $A,H>0$, with $p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
\[
 \frac{G(p_n(x,s),p_n(y,t))-n f(v)(t-s)-f'(v)A n^{2/3}(y-x)}
 {H n^{1/3}}\ \tod\ \DL(x,s;y,t)
\]
in finite-dimensional laws on $s<t$, with $\DL$ the standard
directed landscape. The convergence is locally uniform in law
if and only if
\[
                     u^5\PP(D>u)\longrightarrow0 .
\]
Interpolate multilinearly on the physical grid with zero for
missing entries. At equality of the two rates, even one-point
convergence at the central pair is impossible with fixed
positive units and affine centering.
\end{principal}

\noindent
In particular a finite fifth moment of the one-strip size of
\citet[Theorem 1]{C} suffices on the loss side. Either individual
loss may have infinite mean. For example, take
$\eta_0=0,\ \eta_1=-Y$, where $\PP(Y>u)=1/\log(e+u)$
for $u\ge0$. Here $D=V=0$ and every interior speed passes
the rate test, by \citet[Theorem 22]{C}.
For random transition probabilities $(1-q,q)$ strictly
between zero and one, use their logarithms. For the sum,
a nonconstant $q$ excludes just $\E q$. Only the product
of the two tail probabilities for the logarithms matters
for the field test.

\smallskip\noindent
\textbf{Status.} This is a proof using the companion manuscripts
M, C and P. Independent verification is needed. The fifth
moment in place of the exponential bound on $V$ remains open.
\clearpage

\section*{Proof plan}

We use the floor $\eta_i\vee(-B)$, $B\ge1$, allowing
$B=\infty$ for the original law. Objects with a subscript
$B$ use these rewards. Write $\bigoplus$ for either
aggregation. A price $m$ adds $m i$ to a step of type $i$.
Reversal of time and station followed by reversal of the
path interchanges the payment conventions and keeps the
type of each step. A result for all prescribed pairs in
one convention therefore holds in the other.

There are three issues in using \citet{P}, the result for
pairs with an absolute exponential moment. The first is to
estimate the pressure uniformly in $B$. We average over
durations before exposing a time layer. The mean increase
when both moves are available controls the possible drop
when one of them is expensive. These mean increases telescope.
This is the argument of Section~\ref{lsmooth}.

Next we show that changing the floor hardly affects the
shape. On an interior chord a very expensive step in the
middle of an optimizer can be bypassed. We first prove this
on polynomial ranges of lengths. These suffice to rule out
an affine interval with a strict rate gap and obtain a
modulus for the first derivative, by the early estimates of M
\citep{M}. This extends the comparison to exponentially
long intervals, as in M, Sections~43--44. In the last step
we let the endpoints of the problem move a little. Fast
paths from the original endpoints meet the long middle of
the displaced path. A finite random number of failed
attempts costs only the tail of the better move.

We give the details, including which proofs in M and P
are used for varying $B$. All constants can depend on the
law, the indicated compact intervals and fixed parameters.
They are uniform for the floors under discussion. A rapid
error at $n$ is bounded by $C_a n^{-a}$ for every $a>0$.

