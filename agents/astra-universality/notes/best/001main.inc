
\noindent
At each site of $\Z^2$ take an independent copy of
$(\eta_0,\eta_1)\in\R^2$. The move $(i,1)$ earns
$\eta_i$ at departure, or throughout at arrival.
Let $G$ be the maximum of the path sums or the log
of the sum of their exponentials. Write $f(v)$ for
the limiting score per step at speed $v$ and $s(v)$
for the rate of the essential supremum. Both rates
use paths from $(0,0)$ to $(\lfloor nv\rfloor,n)$,
with convergence in probability for the former.
Use a hat for an independent copy.

\begin{principal}\label{bmain}
\proved
Put
\[
       X=\max\big\{|\max(\eta_0,\eta_1)|,\,
                         |\max(\eta_1,\hat\eta_0)|\big\}.
\]
Suppose $\E X^5<\infty$. At each $0<v<1$ with
$f(v)<s(v)$, write $p_n(x,s)=(nvs+A n^{2/3}x,ns)$.
The limit in law locally uniformly on $s<t$,
\begin{equation}\label{bland}
 \frac{G(p_n(x,s),p_n(y,t))-nf(v)(t-s)-c A n^{2/3}(y-x)}
      {H n^{1/3}}\ \tod\ \DL(x,s;y,t),
\end{equation}
holds for some $A,H>0$ and $c\in\R$ if and only if
$0<-f''(v)<\infty$. Here $\DL$ is the standard directed
landscape and we use multilinear interpolation. Necessarily
\[
                       c=f'(v),\qquad H/A^2=-f''(v)/2 .
\]
\end{principal}

Up to a bounded error this is the single-strip size
in \citet{C} at either temperature. The two best
moves at the ends of the displacement-one step
share $\eta_1$ and use independent sites for
their other two coordinates. The two
moves can have arbitrary dependence. For example take
$\eta_0$ to have unbounded upper support and a finite
fifth moment, and take $\eta_1=-Y$ for any $Y\ge0$,
even with infinite mean. In this example $X\le
\max(|\eta_0|,|\hat\eta_0|)$.

Our proof uses tightness and identification. In comparing
two offers we may have to change which move a path takes.
The unused move can have arbitrarily large loss. Outside an error of arbitrarily high polynomial
order, a failure away from the ends requires two
large values on disjoint sites in the same region. A
second path can also obstruct the comparison at a remote
location. The proof counts the possible times by changing
the data near that path while keeping the two offers.

\smallskip\noindent
\textbf{Scope.} The theorem leaves open the existence
of the required curvature at this moment. Under two-sided
quadratic bounds we obtain bounded slowly varying units.
No independent verification is claimed.
\clearpage
