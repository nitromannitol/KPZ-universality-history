
\title[Products of planar kernels]{Products of random planar kernels\\ with a bounded band}
\date{}
\maketitle

\noindent
Take i.i.d.\ matrices $Q_i$ on the integers. Our field is
\[
          G(x,s;y,t)=\log (Q_{s+1}\cdots Q_t)(x,y)
                         \qquad (s<t).
\]
A zero entry has logarithm $-\infty$. The following
conditions concern only one matrix $Q$.
\begin{description}
\item[(S)] $Q\ge0$ has support $0\le y-x\le d$ and nonnegative ordered $2\times2$ minors.
\item[(I)] Row $x$ on the band is $F((U_{x+i})_{|i|\le r})$ for i.i.d.\ uniforms and nondecreasing $F$.
\item[(N)] At least one entry is nonconstant.
\item[(T)] The logarithms on the band are bounded by a deterministic constant in absolute value.
\end{description}
Here $d\ge1,r\ge0$ are integers and $F$ is Borel. Nondecreasing uses coordinate order.
The same uniforms are used in overlapping rows. They may
be vectors of a fixed number of independent coordinates.

\begin{principal}\label{main}
\proved Under \textup{(S,I,T)}, \textup{(N)} is necessary
and sufficient for the following assertion at any one
velocity $v\in(0,d)$, and gives it at all of them.
There exist $A,H>0$ such that, with
$p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
\[
 \frac{G(p_n(x,s),p_n(y,t))-n f(v)(t-s)-A n^{2/3} f'(v)(y-x)}
      {H n^{1/3}}\ \tod\ \DL(x,s;y,t).
\]
This is convergence in law locally uniformly on $s<t$,
using multilinear interpolation in the physical coordinates.
Here $\DL$ is the directed landscape,
$f(v)$ the limiting score per unit time.
Under \textup{(N)}, $f$ has locally H\"older continuous
second derivative and $0<-f''<\infty$ on the interior.
\end{principal}

\noindent
For instance take $Q(x,y)=a_x b_y c_{y-x}$ on the band
for a positive log concave sequence $c$.
The two fields $a,b$ may use the same independent uniforms
on overlapping windows, subject to \textup{(I,T)}.
Indeed if the two
crossed entries are positive, both matched displacements
are between the two crossed displacements and have the same sum.
Log concavity gives the minor inequality after canceling
the factors $a,b$. For $d=2$, $c=(1,1,1)$ and
$a_x=1+U_x,\ b_y=1+U_{y-1}$ this checks all four conditions.
The minor on rows $0,1,2$ and columns $1,2,3$ is negative,
since after removing the factors its determinant is $-1$.
Paths can reverse order without ever meeting at a station.

The proof uses tightness and identification as in the
central limit theorem. It applies the general argument
of M \citep{M}. The new width estimate comes from
randomly cutting the list of prices on a row.
It uses only minors of size two, even for wide bands.
This paper concerns ordinary matrix products.
Lemma~\ref{vol} also identifies (N) with a strict gap
between the typical and best attainable rates.
Replacing the bounded logarithms by a fifth moment in
this theorem remains open.
\clearpage

