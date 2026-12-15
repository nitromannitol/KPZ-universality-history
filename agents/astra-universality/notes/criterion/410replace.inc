
\subsection{A replacement theorem on the boundary}\label{sec:replacement}

There is a precise Lindeberg argument here. Its summands are
successive pieces of \emph{distance between starts}. Its noise acts
on prices, and is common to a whole group. We give an equivalence in
which neither independence nor a priori tightness of the boundary
increments is needed. It is a result about the boundary comparison,
not yet an input-law criterion.

Let $X_n$ be an integrable real process of mean zero on $\R$ or
on a mesh $h_n\Z$, $h_n\downarrow0$, with $X_n(0)=0$.
Fix $D\ge0$. Use an ordered finite list $x_1\le\cdots\le x_j$
of available stations in $[-M,M]$, with repeats allowed. Choose
$1\le i<j$ and arbitrary real prices $p_k$. For an available
displacement $d\ge0$ form
\[
 L=\max_{k\le i}(p_k+X_n(x_k)),\qquad
 R_d=\max_{k>i}(p_k+X_n(x_k+d)),\qquad
 V_d(c)=\E\max(L,R_d+c).
\]
Test with real Lipschitz $\phi$ such that
$\|\phi\|_1+\|\phi\|_\infty+\Lip(\phi)\le1$, with Lebesgue first
norm. Use $B$ for standard two-sided Brownian motion pinned at zero.

\begin{theorem}[Replacement of distances by prices]\label{prices}
The following are equivalent.
\begin{enumerate}
\item For every finite list of convergent station sequences, the
values converge jointly in law to $\sqrt D B$ at the limiting stations,
with convergence of the first absolute moments.
\item For some $r_n\downarrow0$ with $r_n/h_n\to\infty$ in the mesh
case, for every fixed $M,j$, uniformly over these comparisons
with $0\le d\le r_n$,
\begin{equation}\label{replacement}
 \left|\int_{\R}\phi(c)\big(V_d(c)-V_0(c)\big)\,\dd c
       -\frac{D d}2\,\E\phi(L-R_0)\right|=o(r_n).
\end{equation}
\end{enumerate}
\end{theorem}

\begin{proof}
First suppose \eqref{replacement}. Place a smoothing variable of
law $N(0,\epsilon^2)$ at each gap, independent of the process and
of the other variables. Add it to every price to its right. This
changes the expected maximum by at most $j\epsilon$. Shorten one gap
by $d\le r_n$, without changing the others. Use the shorter list
as the list in \eqref{replacement}. In the shorter problem add an
independent $N(0,D d)$ variable to all prices after that gap.

Condition on the other added variables, including all the previous
price replacements, leaving the initial smoothing at this gap
unconditioned. Its density $\phi_\epsilon$ has finite norm in our
test space. Thus shortening costs
\[
            \tfrac12 D d\,\E\phi_\epsilon(L-R_0)
                       +o_\epsilon(r_n)
\]
in expected smoothed maximum. The smoothed maximum as a function of
a further lag has second derivative at zero
$\E\phi_\epsilon(L-R_0)$ and second derivative of Lipschitz
constant at most $\Lip(\phi_\epsilon)$. Indeed the unsmoothed
first derivative jumps by one at $L-R_0$ before averaging.
Taylor's formula shows that the added normal increases the expectation
by the same main term with error $O_{D,\epsilon}(d^{3/2})$.
Uniformity over prices permits conditioning in every move.

Shorten every gap to zero, taking steps $r_n$ rounded down on the
mesh and a last step of the remaining length. This takes at most
$4M/r_n+j$ moves for large $n$. The errors sum to $o_\epsilon(1)$.
The common final value of the process has mean zero. The new normals
give independent increments with variance $D$ times each original
gap, so their price maximum agrees in expectation with the Brownian
one. Subtracting the value of Brownian motion at the first station
does not change this expectation. Removing the initial smoothing
and sending $\epsilon$ to zero gives
\begin{equation}\label{maxconv}
 \sup_{x,p}
 \left|\E\max_k(p_k+X_n(x_k))-
       \E\max_k(p_k+\sqrt D B(x_k))\right|\longrightarrow0
\end{equation}
for each $M,j$.

Include the pin zero at price $c$. As a convex function of $c$,
the expected maximum then has right derivative equal to the
probability that all other offers are at most $c$. Along converging
station sequences the Brownian expectations converge by continuity
in first norm. Bound right derivatives by the two adjacent secants
and take the limit at continuity points of the law of the other
maximum. Choosing the other prices to be minus the desired individual
thresholds gives the joint distribution functions at thresholds
with no marginal atoms. These determine joint convergence, including
degenerate coordinates by approximation. With just one other point
at zero price we have convergence of its positive-part expectation
and hence its absolute first moment by centering.

Conversely the first assertion gives \eqref{maxconv}. Otherwise
pass to a subsequence with converging locations and prices converging
in $[-\infty,0]$ after subtracting the largest price. At least one
price is zero and first absolute moments converge, so the maxima
are uniformly integrable and terms going to $-\infty$ may be dropped
in the limit. This is a contradiction. Likewise the error in
$\E\phi(L-R_0)$ under Brownian substitution tends uniformly to zero.
Here subtract the largest price in each group, absorb their difference
in the argument of $\phi$ and pass to a further subsequence on which
these translated tests converge uniformly on compact intervals.
Use tightness of the two normalized maxima.

For Brownian motion the expected displaced maximum equals the one
obtained by a fresh centered Gaussian price of variance $Dd$. This
follows from independent increments after subtracting the first
value, also across zero. Integrate the difference against $\phi$.
For a fixed gap value $z=L-R_0$, a further lag $a$ gives the integral
of
\[
          (c+a-z)^+-(c-z)^+
\]
against $\phi(c)$. It vanishes at $a=0$ and has second derivative
$\phi(z-a)$. Taylor's formula at zero thus gives the main term in
\eqref{replacement} and error at most $C_D d^{3/2}$, even without a
finite first moment of the test density. Choose $r_n$ tending to zero so slowly that the error in
\eqref{maxconv} and the mesh are both $o(r_n)$.
A single decreasing choice follows by diagonalization over integer
$M,j$. The first-norm bound on $\phi$ and the uniform test comparison
give \eqref{replacement}.
\end{proof}

\begin{remark}[Relation to the response proof]\label{priceuse}
The forward argument also works if only one move size is allowed
and the comparison requires a minimum spacing $\delta_n\downarrow0$.
In that case assume in addition that increments at distances tending
to zero have vanishing first norm uniformly on compact intervals.
Use a move of size $r_n$ (in the grid if present). First displace
any coincident or too close points in order by at most $j\delta_n$.
Stop when the gaps are in $[\delta_n,\delta_n+r_n)$. Replacing the
remaining values by the first costs $o(1)$ in first norm, and the
missing Gaussian increments cost $O_{j,D}(\sqrt{\delta_n+r_n})$.

In \citet[Theorem 22.1 and Proposition 22.4]{AP} and
\citet[Theorem 35.1, (35.1), and Section 36]{M} the size of a move
and the minimum spacing are chosen in just this way. For the latter
paper use space $w=W_t$, height $\sqrt w$, displacement $\rho$ in
physical units, so $r_n=\rho/w$. The density of the smoothing in
physical units is $w^{-1/2}\phi_\epsilon(c/\sqrt w)$. The error
in the smoothed expectation after dividing by $\sqrt w$ is
$O_\epsilon(r_n n^{-c})$ by the bound following (36.1) in the
proof of the Brownian comparison there. The coefficient for that
orientation is $D=2\Gamma(m)$. The near-spacing cost comes from
the short profile bound there. The companion proves a stronger
quantitative comparison with a growing number of stations.
Its main work is to estimate the response for \emph{arbitrary}
prices by exchanging two small regions of the medium where paths
approach each other, without biasing the choice of these regions.
The rate is used again for curvature.

Replacing one raw reward at a time by a Gaussian with its first two
moments is a different operation. For example, a Bernoulli vertex
maximum above the oriented threshold and a Gaussian of the same
mean and variance at velocity $1/2$ have contrasting behavior
by \citet[Section 41.3]{M}. Both pass every polynomial tail test.
A replacement using only these moments and negligibility would miss
saturation. Even away from saturation a maximum has an atom of
second derivative as a function of a price, and a raw change can
change the maximizing path. The price smoothing and the uniform
comparison for two groups are what justify adding the Gaussian
variance in the theorem.
\end{remark}
