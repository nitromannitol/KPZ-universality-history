
\noindent
At each site of $\Z^2$ put an independent copy of a real
pair $(\eta_0,\eta_1)$. A step $(i,1)$ earns $\eta_i$ at
the departing site, or throughout at the arriving site.
We allow \emph{any dependence} in a pair. Fix either a
maximum or a logarithmic sum of exponentials, denoted by
$\bigoplus$. Let $G(p,q)$ be the aggregate of the additive
scores of all paths from $p$ to $q$.

\begin{principal}\label{presult}
\proved Suppose $\E e^{c\max_i|\eta_i|}<\infty$ for some
$c>0$. At each $0<v<1$ let $f(v)$ and $s(v)$ be the limits
as $n\to\infty$ of
\[
 \frac1n G((0,0),(\lfloor nv\rfloor,n)),\qquad
 \frac1n\operatorname{ess\,sup}G((0,0),(\lfloor nv\rfloor,n))
\]
respectively, the first in probability. At every speed with
$f(v)<s(v)$ the shape $f$ is locally $C^{2,\alpha}$ for
some $\alpha>0$, with $f''(v)<0$. There are $A,H>0$ such
that, writing $p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
\[
 \frac{G(p_n(x,s),p_n(y,t))-nf(v)(t-s)-f'(v)A n^{2/3}(y-x)}
      {H n^{1/3}}
              \ \tod\ \DL(x,s;y,t)
\]
locally uniformly in law on $\{s<t\}$, with $\DL$ the
standard directed landscape. Use multilinear interpolation
in physical coordinates, setting missing entries to zero
for interpolation. At a speed with $f(v)=s(v)$ this limit
is impossible with any affine centering and fixed positive
units.
\end{principal}

\noindent
For maxima the upper rate is $(1-v)\operatorname{ess\,sup}\eta_0+
v\operatorname{ess\,sup}\eta_1$. For logarithmic sums, equality
of the rates occurs exactly when some $m\in\R$, $b>0$ satisfy
\[
           e^{\eta_0}+e^{m+\eta_1}=b\ \text{a.s.},\qquad
                        v=b^{-1}\E e^{m+\eta_1}.
\]
Thus nonconstant random transition probabilities strictly
between zero and one, with an exponential moment of both
logarithms, give the limit away from their mean speed.
For example, if $q$ has a beta law
with parameters $a,b>0$, use
$(\eta_0,\eta_1)=(\log(1-q),\log q)$. Here
$\E[q^{-c}+(1-q)^{-c}]<\infty$ for $0<c<\min(a,b)$
by integration. The only excluded speed for a logarithmic
sum is $a/(a+b)$, since $(1-q)+e^m q$ is constant only
at $m=0$.

\smallskip\noindent
\textbf{Status.}
This is a proof in conjunction with the companion manuscripts
M \citep{M} and C \citep{C}. The scope of the new argument
is removal of the positive association assumption in M.
No balance identity or assumption on the shape is needed.
The fifth moment problem remains open. An independent check
of these manuscripts is still needed.
\clearpage

\section*{Proof plan}

We refer to equations, theorems and section numbers of M and C
in the versions in the bibliography. All uses of earlier
estimates below are proved implications. We assemble them in
order in Section~\ref{pfinish}. C, Theorem~1.1 and Lemma~1.2,
give the rate assertions on page one and exclude convergence
in case of equality. We use only those first-order conclusions
of C and its exclusion of nonsaturated affine intervals.
The issue is sufficiency.

There are two different comparisons of randomness in M.
One asks for a high crossing without damaging another part
of a path. The other compares searches made on the same
data with independent searches. Both hold for positively
associated pairs by changing one coordinate at a time.
For a pair supported on $(0,-1)$ and $(-1,0)$ even the
two events that one or the other coordinate equals zero
have negative covariance when both atoms have positive
mass. The same input law can matter for the two searches
in different ways.

For a single boundary condition the profile after one step
has independent entries conditionally on the old profile,
in one of the two time orientations. We use that fact to
raise the score. For two competing sets of offers we decide
before reading a time step which copy will supply each of
its inputs. Both the union and the intersection of two
success tests have to be compared. We then count possible
locations for a first meeting. If two near winners are close
throughout an interval and do not meet there, many smaller
boxes in that interval are possible such locations. This
avoids comparing two entire compatible paths in independent
samples.

The notation for the intermediate scales and tests is that
of M. At tilt $m$ the centered score is
$K=G+m(y-x)-(t-s)P(m)$ between $(x,s),(y,t)$.
At duration $t$ the height $S_t$ is $t^{1/16}$ plus the
running maximum up to $t$ of the least expected negative
part over displacements. The width $W_t$ is $t$ times
the length of the set where $P(m)-f(x)-mx\le S_t/t$.
The moving coordinate is position less the contact speed
times elapsed time. The retained times are the dyadic
sizes selected in M, Section~11. The earlier retained
times used for a given such size may use smaller fixed
retention parameters as in M, Section~24. We call an
error at $n$ rapid if it is $O_a(n^{-a})$ for every
fixed $a>0$. Positive constants in estimates may change
and may depend on the law, compact tilt interval and fixed
parameters of the estimate.

