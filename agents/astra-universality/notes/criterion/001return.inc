
\subsection*{A trap of two neighboring vertices}

\begin{theorem}\label{thm:dimers}
\proved There are i.i.d.\ strips on the square lattice,
stationary and finitely dependent in space, with every
nearest-neighbor cost finite and at least one, for which
$f$ exists at every speed and $f(0)<s(0)=-1$.
Every site has a horizontal neighbor at cost one, so $X\le2$.
The conclusion of Theorem 1 fails for every centering.
\end{theorem}

\begin{proof}
In each row, independently at each station $x$, draw a fair
bit and an independent $Y_x$ with
$\PP(Y_x>u)=u^{-3/2}$ for $u\ge1$. All rows are independent.
Select $x$ when its bit is one and all the other bits at
distance at most five are zero. At a selected $x$ put cost
$Y_x$ on both upward bonds at $x,x+1$ and on the two horizontal
bonds immediately outside the pair $\{x,x+1\}$.
Every other upward bond at $z$ has cost $Y_z$, and all
remaining horizontal bonds cost one. Use these bonds in both
directions in their assigned strip with scores minus costs.
The selected pairs are spaced at least six apart. No two
expensive horizontal bonds are adjacent. Thus $X\le2$.
The four-end inequality holds since distinct crossing bonds
are impossible. Both strip independence and the fixed spatial
range follow from the construction.

\step{First order}
Every cost has bounded first moment uniformly. For any nonzero
integer vector $d$ the distances from $id$ to $jd$ satisfy
the subadditive ergodic theorem \citep[Theorem 6.4.1]{Dur}.
Indeed they satisfy the triangle inequality, stationarity and
a linear mean bound by the coordinate path. Each translation
by a positive multiple of $d$ is ergodic, since cylinder events
in the independent inputs are independent after large translations
and these events approximate measurable events in probability.
This gives deterministic rates on rational slopes, with a bounded
rounding error in first mean. For any two slopes $v,w$ the
expected absolute difference of the distances at time $n$
is bounded by $C(1+n|v-w|)$, using the horizontal segment.
The rational rates are Lipschitz. Approximation and Markov's
inequality give convergence in probability to their continuous
extension at each speed. Putting a finite set of costs within
any positive tolerance of one has positive probability.

For any fixed walk from zero to $(0,n)$, take its first
upward step across each of the $n$ successive levels.
Their costs are independent copies of $Y_0$ since the
steps are prescribed and the rows are independent.
For $\theta>0$ the probability that the total is at most
$(1+\epsilon)n$ is bounded by
\[
 \left(e^{\theta\epsilon}\E e^{-\theta(Y_0-1)}\right)^n .
\]
A successful walk has length at most $2n$ if $\epsilon<1$.
Choose $\theta$ large enough that the expectation is below
$1/64$, then $0<\epsilon<1$ with $e^{\theta\epsilon}<2$.
Summing over at most $2\cdot16^n$ walks gives
$f(0)\le -1-\epsilon$.

\step{A visible spatial difference}
At a selected pair with left end $x$ ask that $Y_x>u$
and that neither of the two stations in the row below
be covered by a selected pair there. Require also both their
$Y$ values above $u$. This has probability $c u^{-9/2}$,
$c>0$, since the extra bit requirement has fixed positive
probability. All six bonds leaving the pair now cost more
than $u$. For a terminal $q$ outside the pair and its left
vertex $p$, the first exit gives
\[
     G(p,q)\le -u+\max_{z\sim\{p,p+(1,0)\}}G(z,q),
\]
where the maximum uses the six exterior neighbors.
On a fixed sublattice of sufficiently large mesh the events
are independent. In $|x|\le n^{2/3}$, $0\le t\le n/4$
there are at least $c'n^{5/3}$ such trials. With
$u=n^{1/3}$ the expected count is at least $c''n^{1/6}$,
so that with probability tending to one there is a success.
Take $q=(0,n)$. The two starts in the inequality differ
by at most two lattice steps, costing $O(1)$ in any fixed
affine centering. Their rescaled coordinates are arbitrarily
close in a common compact set but the centered normalized
difference stays bounded away from zero. This contradicts
the modulus required by a continuous limit.
\end{proof}
