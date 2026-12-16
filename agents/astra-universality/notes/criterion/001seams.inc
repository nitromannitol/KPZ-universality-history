
\subsection*{A bounded example with a rate in an open interval}

Two motions, each available in only one of the two strips
incident to a line, may be repeated together. In the example
of \citet[project note on holding masses]{Astra} both motions
are holds. We use only steps with distinct ends. Each individual
strip is acyclic. We allow a countable family of local
observations with no common bound on their sizes.

\begin{theorem}\label{thm:walks}
\proved Fix a countable family of real-valued Borel functions,
each of a finite list of entries of the strip kernels.
There exists a law for log sums satisfying the following
statements.
\begin{enumerate}
\item Strips are i.i.d., stationary in space and satisfy (S).
Each entry uses independent inputs at its endpoint columns
only. The allowed transitions have distinct ends, spatial
length at most one and scores in $[-3,0]$. Both forward
steps of displacements zero and one are always present.
\item $X$ is bounded. Every prescribed function has finite
absolute moments of all orders. Its entries may be in any fixed
positions and in any finite number of strips.
\item At every $0<v<1$ the deterministic typical rate exists,
is finite and is strictly below the attainable rate.
Yet tightness with continuous limits fails in the units of
Theorem 1 at each such $v$, with any fixed affine centering.
\end{enumerate}
This defeats even selection of the most favorable test in
a given countable list after seeing the law. Each test
may be unbounded on bounded sets of scores.
\end{theorem}

\begin{proof}
\step{A finite path matrix}
For now fix an integer $M\ge3$. On the vertices $0,\ldots,M$ let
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
Shrink it if needed so that every proper interval of $j$
vertices has determinant at least $4^{-j}$, which is
possible by the formulas above.
For $D>0$ the sum of all powers of $Q$ is $(I-Q)^{-1}$.
Indeed by diagonal similarity $Q$ is the symmetric path
matrix with off-diagonals $\sqrt{r_i}$ in new coordinates.
The leading minors give positive definiteness of the
symmetric version of $I-Q$, and changing alternating signs
conjugates $Q$ to $-Q$. Thus every eigenvalue of $Q$ has
absolute value below one. By cofactors the diagonal of the inverse is at least
$4^{-M}/D$, and all entries are at most $3^{M+1}/D$.
Indeed there are at most three choices per row in a minor,
with all entries bounded by one. On a proper interval of
$j$ vertices all entries of the corresponding sum are at
most $12^j$. These numerical bounds are uniform in $M$.

\step{Choosing the scores after the tests}
For each sufficiently small $\delta>0$ we have a distribution
on this box with $D=\delta$ whose projection onto \emph{any}
proper coordinate subset has bounded density uniformly in
$\delta$ for fixed $M$. To see this, choose the first $M-1$ coordinates
uniformly in a smaller fixed box about their indicated values.
Solve $D=\delta$ for $r_M$. This stays in the original box
by the derivative bounds and the choice of a sufficiently
small first box and $\delta$. To omit $i<M$ instead, replace
$r_i$ by $r_M$ in this parametrization. Conditionally on the
other $M-2$ coordinates this change is monotone with
derivative of absolute value $|\partial_iD/\partial_MD|$
between positive constants. Further projections preserve
bounded density.

Enumerate the tests, repeating them if the list is finite.
Write $d_j$ for the number of arguments of the $j$th.
At stage $k$ take $M=M_k$ strictly increasing with
$M_k>\max(2,d_1,\ldots,d_k)$. Use the preceding calculation
in dimension $M_k$. Let $q_k>0$ be the probability that
$M_k+1$ independent geometric labels with probabilities
$2^{-i-1}$ at $i=0,1,\ldots$ are consecutive in increasing
order. We choose numbers $u_k$ and vectors $r(k)$ in the
corresponding boxes with
\[
 D(r(k))=e^{-u_k},\qquad u_k\ge 2^k(M_k+1)^3,\qquad
 u_{k+1}\ge2u_k .
\]
Given the preceding vectors, form every possible input to
the first $k$ functions from $0,-\infty$, the logarithms of
the preceding coordinates and the logarithms of coordinates
of one new vector. Repetitions are allowed. There are finitely
many expressions, each involving at most $M-1$ distinct
new coordinates. As functions of these distinct coordinates
the outputs are finite and measurable. Hence the volumes
where their absolute values exceed $B$ tend to zero as
$B\to\infty$. The projection bound gives a finite $B_k$
such that simultaneously all absolute outputs are at most
$B_k$ with positive probability under the indicated distribution,
\emph{uniformly} in small $\delta$. This includes any
expressions with no new coordinate. Take $u_k$ so large that
\[
       p_k=(u_k^{-4}/q_k)^{1/(M_k+1)},\qquad
       (M_k+1)p_k(1+B_k)^k\le 2^{-k-1}.
\]
Now choose a successful vector at $\delta=e^{-u_k}$.
This induction fixes all masses and probabilities.

\step{The strips}
Use masses, that is, exponentials of the scores. Put mass
one on each of the two forward moves. In each strip draw
two mutually independent i.i.d.\ sequences on $\Z$, one for
each line. The bottom labels are $(k,i)$ of probability
$p_k$ each, $0\le i\le M_k$, with remaining probability
given to an inactive label. The top labels are geometric
as in the definition of $q_k$. On the bottom put a right arrow of mass
$r_i(k)$ across any bond with successive labels
$(k,i-1),(k,i)$. On the top put a left arrow of mass one
across any bond with successive labels $i-1,i$ read from
left to right. All other transitions are absent.

Horizontal chords connect consecutive boundary points. No
two of the forward moves strictly cross. This proves (S).
Each strip is acyclic since one can only go right on its
bottom, up, and left on its top. In either line the chance of any
prescribed run of $m$ arrows is at most $2^{-m}$, since after
each label the chance of the required next one is at most
$1/2$. Read runs from left to right for this estimate. The independence and locality assertions
are immediate from the labels. The variable $X$ is bounded since in each orientation the
vertical move has mass one, the other masses are at most one
and there are boundedly many choices. For a test
of index $j$ split according to the largest $k$ among its
observed right masses. Below $j$ only finitely many outputs
are possible. At $k\ge j$ the chance is at most
$2d_j(M_k+1)p_k$ and the absolute output is at most $B_k$.
Summation, starting above the order of the moment in
question, proves the assertion.

\step{Summing returns}
On the common line at height $t$, the right and left arrows
now come from different strips. Let $H_t(i,j)$ be the mass
of all horizontal walks from $i$ to $j$ including the empty
walk. Different $H_t$ are independent, since the two lines
of each strip use independent labels. To move a net
distance $m$ a walk needs $m$ consecutive arrows in the
appropriate direction. Thus every row and column of $H_t$
has finite support almost surely. Each strongly connected
component is an interval of bonds with both arrows present,
possibly a single vertex. A nonsingleton has right masses
from a consecutive part of a single $r(k)$. Call it full
of index $k$ if that entire vector occurs. For a prescribed
left endpoint the probability of a full component of index
$k$ is exactly
\[
                    p_k^{M_k+1}q_k=u_k^{-4}.
\]
Indeed neither end of this right run permits a further
right arrow extending the run. It suffices that every
reverse arrow be present. Let $h_{i,t}=u_k$ at each
vertex of such a component, and zero elsewhere.
Let $m_{i,t}$ be the number of vertices of the component
of $i$ at time $t$.

A walk leaving a component cannot return. Along the line
the list of visited components, the entrance and exit
vertices and the edges between components are prescribed
by the two endpoints if the walk exists. Sum all internal
walks at each visited component by the matrix formula.
For some absolute $C$ we obtain
\begin{align*}
 \log H_t(i,j)&\le\sum_{z\text{ between }i,j}
                          (C m_{z,t}+h_{z,t}),\\
 \log H_t(i,i)&\ge h_{i,t}-C m_{i,t}.
\end{align*}
The sum includes both endpoints. Indeed it charges each
traversed component at least once. All intercomponent
masses are at most one.

\step{A mean bound on paths}
We record a bound that allows the horizontal runs to be
arbitrarily long. Over all simple paths from zero of at most
$N\ge1$ steps, using unit horizontal and the two forward
moves, let $Y_N$ be the maximum of the sum of $C m+h$ at
all visited sites. We claim $\|Y_N\|_2\le C' N$.

For any class of sites carrying independent indicators of
probabilities at most $p$, write $J$ for the greatest number
of distinct hits on such a path. The ordered list of $l$
hits has coordinate displacements of total absolute length
at most $2N$. Counting these by absolute values and signs
gives
\[
   \PP(J\ge l)\le 4^l\binom{2N+2l}{2l}p^l
        \le(C_1 N\sqrt p/l)^{2l},\quad 1\le l\le N+1.
\]
In particular $\|J\|_2\le C_2 N\sqrt p$.
For $C_1N\sqrt p\ge1/2$ sum with the bound one up to
$2C_1N\sqrt p$ and $4^{-l}$ above it. Otherwise sum
$(2l-1)(C_1N\sqrt p)^{2l}$ directly.

The event $m_{i,t}\ge l$ has probability at most
$l 2^{1-l}$ by the right runs. It uses just the labels within
distance $l$ on the two incident lines. Splitting by spatial
residue modulo $2l+1$ makes the events independent in each
class, also across times. For membership in a full interval
of index $k$, do the same with modulus $2M_k+1$ and
probability bound $(M_k+1)u_k^{-4}$. Using the second norm
triangle inequality after these splittings proves the claim,
since
\[
 \sum_{l\ge1}(2l+1)\sqrt{l 2^{1-l}}
       +\sum_{k\ge1}\frac{(2M_k+1)\sqrt{M_k+1}}{u_k}<\infty .
\]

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

In each summand of the product, straighten the horizontal
parts to the simple segments joining their ends. These
segments are present by nearest-neighbor motion. Together
with the upward steps they form a simple path. For duration
$n$ let $R$ be the maximum length of these paths starting
at zero, over all terminals. For $b$ horizontal steps there
are at most $4^n\binom{b+n}{n}$ lists of directions, step
counts and upward moves. Each requires horizontal runs of
total length $b$ on distinct lines and has probability
at most $2^{-b}$. Hence $\PP(R\ge r)\le C_3e^{-c_3r}$
for $r\ge C_3 n$, by summation with
$\binom{b+n}{n}\le(e(1+b/n))^n$.
There are at most $4^{R+1}$ possible actual lists, and
each summand has logarithm at most $Y_R$ by the component
bound. Thus the mean of $L$ in the indicated range is
$O(n)$. Indeed for $r_0=\lceil C_3 n\rceil$ bound $\E Y_R$
by $\E Y_{r_0}+\sum_{r>r_0}\|Y_r\|_2\PP(R\ge r)^{1/2}$.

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
last $H_t$ permits the empty walk. At the specified target
its column has a tight support radius and a tight total
mass by stationarity and almost sure finiteness. Restrict
first to a fixed support radius and then send it to infinity. Thus the same rate holds for $G$.

\step{Gap and failure}
Along a prescribed forward path, at every departure prescribe
a full interval of index $k$ beginning there. This has positive
probability since the line data are independent. The horizontal
return mass is at least $\exp(u_k-C(M_k+1))$ at each such
departure.
For fixed $k$ a fixed finite number $l_k$ of allowed horizontal
steps at a departure gives at least half this amount by
monotone convergence of the matrix series. Thus at either
rounding $b_n^{[l_k+1]}(v)\ge u_k-C(M_k+1)-\log 2$ for all large
$n$. This proves $s(v)=+\infty$.

Take $n=\lfloor u_k^3\rfloor$ and use terminals $(x,t)$ with
$n\le t\le2n$, $|x-vt|\le n^{2/3}$. By spacing $M_k+1$ on
each line at least $c n^{5/3}/(M_k+1)$ of them give
independent trials to begin a full interval of index $k$.
Their expected number of successes is at least a positive
multiple of $u_k/(M_k+1)\to\infty$. With probability tending
to one there is such a terminal $q$. Its parent $w=(x,t-1)$
is accessible from zero, and
\[
            G(0,q)\ge G(0,w)+u_k-C(M_k+1)
\]
by using the vertical step and the return series. The two
scaled endpoints approach one another in a fixed compact
set, while the normalized gap is bounded below by a positive
constant after any fixed affine centering. This proves
the failure of tightness.
\end{proof}
