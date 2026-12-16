
\subsection*{A bounded example with a rate in an open interval}

Two motions, each available in only one of the two strips
incident to a line, may be repeated together. In the example
of \citet[project note on holding masses]{Astra} both motions
are holds. We use only steps with distinct ends. Each individual
strip is acyclic. We allow a fixed number of observations
even in different strips, with a dependence range independent
of this number.

\begin{theorem}\label{thm:walks}
\proved Fix $d\in\N$ and a countable family of real-valued
Borel functions of at most $d$ entries of the strip kernels.
There exists a law for log sums satisfying the following
statements.
\begin{enumerate}
\item Strips are i.i.d., stationary in space and satisfy (S).
Each entry uses independent inputs at its endpoint columns
only. The allowed transitions have distinct ends, spatial
length at most one and scores in $[-3,0]$. Both forward
steps of displacements zero and one are always present.
\item $X$ is bounded. Every prescribed function has finite
absolute fifth moment. Its entries may be in any fixed
positions and in any finite number of strips.
\item At every $0<v<1$ the deterministic typical rate exists,
is finite and is strictly below the attainable rate.
Yet tightness with continuous limits fails in the units of
Theorem 1 at each such $v$, with any fixed affine centering.
\end{enumerate}
In particular, for \emph{each} proposed real-valued size of
a fixed patch there is a counterexample, even if the size
is unbounded on bounded sets of scores.
\end{theorem}

\begin{proof}
\step{A finite path matrix}
Take $M>\max(2,d)$. On the vertices $0,\ldots,M$ let
$Q(r)$ have right masses $r_i$ from $i-1$ to $i$ and left
masses one on the reverse edges, $1\le i\le M$. All other
entries are zero. Put $D(r)=\det(I-Q(r))$. At
\[
             r_1^*=r_M^*=1/2,\qquad
             r_i^*=1/4\quad(1<i<M)
\]
one has $D=0$ and every proper principal minor of $I-Q$
is positive. Indeed the determinants on consecutive initial
sets of $j$ vertices start with $D_0=D_1=1$ and satisfy
$D_{j+1}=D_j-r_j D_{j-1}$. This gives
$D_j=2^{1-j}$ for $1\le j\le M$, then zero. Reversal
gives the same computation on final intervals. Internal
intervals of $j$ vertices have determinant $(j+1)/2^j$.
General principal minors factor over consecutive intervals.
Moreover $\partial_iD$ is minus the product of the determinants
on the two intervals remaining after deleting $i-1,i$, as
one sees by expansion on that edge.

Fix a small compact box about $r^*$ in $(1/8,3/4)^M$
where all proper principal minors are bounded below by
a positive constant and $-C\le\partial_iD\le-c<0$.
For $D>0$ the sum of all powers of $Q$ is $(I-Q)^{-1}$.
Indeed by diagonal similarity $Q$ is the symmetric path
matrix with off-diagonals $\sqrt{r_i}$ in new coordinates.
The leading minors give positive definiteness of the
symmetric version of $I-Q$, and changing alternating signs
conjugates $Q$ to $-Q$. Thus every eigenvalue of $Q$ has
absolute value below one. The diagonal of the inverse lies
between $c'/D$ and $C'/D$ by cofactors, and all entries
are at most $C'/D$. On any proper interval the same sum
is uniformly bounded.

\step{Choosing the scores after the tests}
For each sufficiently small $\delta>0$ we have a distribution
on this box with $D=\delta$ whose projection onto \emph{any}
proper coordinate subset has bounded density uniformly in
$\delta$. To see this, choose the first $M-1$ coordinates
uniformly in a smaller fixed box about their indicated values.
Solve $D=\delta$ for $r_M$. This stays in the original box
by the derivative bounds and the choice of a sufficiently
small first box and $\delta$. To omit $i<M$ instead, replace
$r_i$ by $r_M$ in this parametrization. Conditionally on the
other $M-2$ coordinates this change is monotone with
derivative of absolute value $|\partial_iD/\partial_MD|$
between positive constants. Further projections preserve
bounded density.

Enumerate the tests, padding to $d$ arguments and repeating
if necessary. We choose $u_k\to\infty$ with $u_1$ sufficiently
large and $u_{k+1}\ge2u_k$, and vectors $r(k)$ in the box with
\[
                         D(r(k))=e^{-u_k}.
\]
Given the preceding vectors, form every possible input to
the first $k$ functions from $0,-\infty$, the logarithms of
the preceding coordinates and the logarithms of coordinates
of one new vector. Repetitions are allowed. There are finitely
many expressions, each involving at most $d<M$ distinct
new coordinates. As functions of these distinct coordinates
the outputs are finite and measurable. Hence the volumes
where their absolute values exceed $B$ tend to zero as
$B\to\infty$. The projection bound gives a finite $B_k$
such that simultaneously all absolute outputs are at most
$B_k$ with positive probability under the indicated distribution,
\emph{uniformly} in small $\delta$. This includes any
expressions with no new coordinate. Take $u_k$ so large that
\[
             p_k=u_k^{-4/(M+1)},\qquad
             p_k(1+B_k^5)\le 2^{-k-1}.
\]
Now choose a successful vector at $\delta=e^{-u_k}$.
This induction fixes all masses and probabilities.

\step{The strips}
Use masses, that is, exponentials of the scores. Put mass
one on each of the two forward moves. In each strip draw
two mutually independent i.i.d.\ sequences on $\Z$, one for
each line. The bottom labels are $(k,i)$ of probability
$p_k/(M+1)$ each, $0\le i\le M$, with remaining probability
given to an inactive label. The top labels are uniform on
$\{0,\ldots,M\}$. On the bottom put a right arrow of mass
$r_i(k)$ across any bond with successive labels
$(k,i-1),(k,i)$. On the top put a left arrow of mass one
across any bond with successive labels $i-1,i$ read from
left to right. All other transitions are absent.

Horizontal chords connect consecutive boundary points. No
two of the forward moves strictly cross. This proves (S).
Each strip is acyclic since one can only go right on its
bottom, up, and left on its top. Each horizontal run has
length at most $M$. The independence and locality assertions
are immediate from the labels. The two forward moves bound
$X$ above and below by fixed constants in absolute scores,
since in each test at least one mass is one before the
penalty and there are boundedly many choices. For a test
of index $j$ split according to the largest $k$ among its
observed right masses. Below $j$ only finitely many outputs
are possible. At $k\ge j$ the chance is at most $2d p_k$
and the absolute output is at most $B_k$. Summation gives
the asserted moment.

\step{Summing returns}
On the common line at height $t$, the right and left arrows
now come from different strips. Let $H_t(i,j)$ be the mass
of all horizontal walks from $i$ to $j$ including the empty
walk. Different $H_t$ are independent, since the two lines
of each strip use independent labels. A walk has displacement
at most $M$, since to move a net distance $l$ it needs
$l$ consecutive arrows in the appropriate direction.
Each strongly connected component with more than one point
is an interval of bonds with both arrows present. Its right
masses come from a single consecutive run of labels.
Within such an interval the mass matrix is a restriction
of $Q(r(k))$. A full interval of $M$ bonds requires both
label sequences to run through $0,\ldots,M$ with a common
bottom index $k$.

A walk leaving a component cannot return, and it visits
at most $2M+1$ components. A full interval is isolated,
since neither line can continue at either end of a complete
run. Consequently
\[
   H_t(i,j)\le C_M\exp(h_{i,t}),\qquad
   H_t(i,i)\ge c_M\exp(h_{i,t}),
\]
where $h_{i,t}=u_k$ on a full interval of index $k$
and zero elsewhere. Indeed sum over the finitely many
possible ordered lists of components and intercomponent
edges, using the inverse estimates inside each component.
For a prescribed left endpoint of a full interval the
probability at index $k$ is exactly
\[
       c_M' p_k^{M+1}=c_M' u_k^{-4},\qquad
       c_M'=(M+1)^{-2(M+1)}.
\]
Thus $\PP(h_{i,t}>u)\le C_M(1+u)^{-4}$, by the geometric
growth of $u_k$. Values in a given row at mutual distances
greater than $2M$ are independent.

\step{Existence of the rate}
Write $A$ for the forward mass matrix and let $L(p,q)$ be
the logarithm of the indicated entry of
$(H_s A)\cdots(H_{t-1} A)$ for $p=(x,s)$ and $q=(y,t)$.
The full mass has one additional factor $H_t$ on the right.
This partitions walks uniquely by their upward moves, so
all scores at accessible pairs are finite. On displacements
between zero and the duration, $L\ge0$ and it is superadditive
through any fixed intermediate station. It is stationary
under translations.

We give a linear upper bound on its mean for duration $n$.
After each factor the possible displacements lie in
$[-M,M+1]$, and an entry has log mass at most
$C_M+h_{i,t}$ using its starting station. The log count of
lists is at most $n\log(2M+2)$. For the maximum sum of $h$
along a list, group the sites by spatial residue modulo
$2M+1$. Within each class the $h$ are independent.
Use the coordinates $(i+Mt,(M+1)t-i)$ starting from zero.
They are nondecreasing along a list and bounded by
$N=(2M+1)n$. If $p_u=\PP(h>u)$, the chance of $l$ or more
exceedances along any one list in a given class is at most
\[
      \binom{N+l}{l}^2p_u^l
               \le (C_M n\sqrt{p_u}/l)^{2l},\qquad 1\le l\le n .
\]
Indeed both ordered coordinate lists specify the visited
sites. For $n\sqrt{p_u}\ge1$ sum with the bound one below
$2C_M n\sqrt{p_u}$ and a geometric bound above it.
Otherwise use the mean total count $O_M(n^2p_u)$.
In either case the expected maximum count is
$O_M(n\sqrt{p_u})$. Integrate in $u$, using the fourth
power tail, and sum over classes. This proves the mean bound.

The subadditive ergodic theorem \citep[Theorem 6.4.1]{Dur}
for $-L$ on multiples of each integer vector with interior
velocity gives finite deterministic rates. Indeed the
time factors are independent with stationary spatial law,
so the shifts on each such ray are ergodic. Joining two
integer blocks and taking expectations gives concavity of
the rational rates by using large multiples in any prescribed
rational proportions of time. They extend continuously to
$(0,1)$ by the secant bounds from the common rate bounds.
For arbitrary endpoints with limiting speed $v$ in this
interval, bound the coordinates $(x,t-x)$ from below and
above by the last smaller and first larger multiples of
a fixed nearby rational direction, in coordinatewise order.
The corresponding log masses bound $L$ because one may
append either forward move with mass one. The ratios of
bounding times to the observation time tend to
$\min(v/w,(1-v)/(1-w))$ and
$\max(v/w,(1-v)/(1-w))$ for rational speed $w$.
Let $w\to v$. This proves convergence in probability,
also with bounded changes of the terminal station. The
last $H_t$ is bounded in probability on that finite set
and permits the empty walk. Thus the same rate holds for $G$.

\step{Gap and failure}
Along a prescribed forward path, at every departure prescribe
a full interval of index $k$ beginning there. This has positive
probability since the line data are independent. The horizontal
return mass is at least $c_M e^{u_k}$ at each such departure.
For fixed $k$ a fixed finite number $l_k$ of allowed horizontal
steps at a departure gives at least half this amount by
monotone convergence of the matrix series. Thus at either
rounding $b_n^{[l_k+1]}(v)\ge u_k+\log(c_M/2)$ for all large
$n$. This proves $s(v)=+\infty$.

Take $n=\lfloor u_k^3\rfloor$ and use terminals $(x,t)$ with
$n\le t\le2n$, $|x-vt|\le n^{2/3}$. At least $c_M n^{5/3}$
of them give independent trials to begin a full interval of
index $k$. Their expected number of successes grows at least
as a positive multiple of $u_k$. With probability tending
to one there is such a terminal $q$. Its parent $w=(x,t-1)$
is accessible from zero, and
\[
            G(0,q)\ge G(0,w)+u_k+\log c_M
\]
by using the vertical step and the return series. The two
scaled endpoints approach one another in a fixed compact
set, while the normalized gap is bounded below by a positive
constant after any fixed affine centering. This proves
the failure of tightness.
\end{proof}
