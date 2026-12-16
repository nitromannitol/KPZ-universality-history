
\subsection*{Why the choice of an input cell matters}

Here is a limitation of the proposal to test only a change of the
common law on one cell. It occurs even for nearest-neighbor scores
with values in $\{-1,0\}$. We first give the compact convergence
argument, to specify precisely the topology in this example.

\begin{lemma}[Bernoulli horizontal costs]\label{lem:sj}
\proved On the up-right square lattice let vertical edges have cost
zero and horizontal edges have independent Bernoulli costs of mean
$p\in(0,1)$. Write $T(m,j)$ for the minimum cost from the origin
to $(m,j)$. For every fixed $v>(1-p)/p$ the field of negative
minimum costs has the locally uniform limit on page one.
\end{lemma}

\begin{proof}
Put $\gamma=(1-p)/p$ and $g(x)=(\sqrt x-\sqrt\gamma)^2/(1+\gamma)$
for $x>\gamma$. Use $b=-g(v)$ and $c=-g'(v)$. Write
$w=g'(v)(1-g'(v))$. The units are
\begin{equation*}
 A^3=2w/g''(v)^2,\qquad H^3=w^2/(2g''(v))\,.
\end{equation*}
After reflection in the time coordinate,
\citet[Theorem 13.7]{DV} give joint hypograph convergence and
convergence on every countable list of fixed time pairs.
There one can take $m_n=\lfloor nv\rfloor$. The resulting changes in
centering on compact sets are $O_v(1)$ before height scaling, and
the change in the scaled coordinates tends uniformly to zero.
We verify the extra lower-tail hypothesis of their
Proposition 11.3 and Corollary 11.5.

\step{Inverting at a single start}
Let $X(j,k)$ be the rightmost position reachable at height $j$
at cost at most $k$, for $j,k\geq0$. This position is finite
almost surely. For $j,k>0$, begin scanning horizontal edges at
\begin{equation*}
        a=\max\{X(j-1,k),X(j,k-1)+1\}\,.
\end{equation*}
The first position in the maximum is reached from below. The second
is reached by paying at most one more unit. No path can pay on an
edge ending beyond that second position with budget $k$ and no
later entry from below is possible beyond the first. Thus $X(j,k)$
is $a$ plus the run of free edges there, stopping at the next cost
one. Omit missing terms on the axes and start at zero at the origin.
For a finite rectangle of indices, scan successive rows and within
each row increase $k$. The scan begins strictly beyond the last
tested edge on its row. Conditional on earlier scans the run
therefore has the geometric law on $\{0,1,\ldots\}$ of mean
$\gamma$. This also proves finiteness by induction.
Subtracting $k$ gives exactly geometric vertex last passage from
$(0,0)$ to $(k,j)$, including both ends. All smaller positions
at height $j$ are reachable at budget $k$ by truncation and vertical
motion. In particular
\begin{equation*}
       T(m,j)>k\quad\text{exactly when}\quad X(j,k)<m\,.
\end{equation*}

\step{One-point bound}
Fix $B<\infty$ and take $|m-vj|\leq B j^{2/3}$. Write
$k_0=\lfloor jg(v)+g'(v)(m-vj)\rfloor$. For large $j$ this is positive
and within $O_{p,v,B}(j^{2/3})$ of $jg(v)$. With
$F(j,k)=\gamma(j+k)+2\sqrt{jk\gamma(1+\gamma)}$, we have
\begin{equation*}
 k_0+F(j,k_0)=m+O_{p,v,B}(j^{1/3})\,.
\end{equation*}
Indeed $k+F(j,k)=(\sqrt{(1+\gamma)k}+\sqrt{\gamma j})^2$
equals $m$ at $k=jg(m/j)$, and the derivative in $k$ is bounded
on this range. By \citet[(13.1), (13.11)]{DV} at the fixed ratio
$g(v)>0$, there exist $C,c_0>0$ depending only on $p,v,B$ with
\begin{equation*}
 \PP\{X(j,k_0)<m-u j^{1/3}\}\leq C e^{-c_0 u^3}\qquad(u\geq0)\,.
\end{equation*}
The geometric endpoints are in a fixed scaled compact since the
offset of $k_0$ is bounded in units of $j^{2/3}$. Using $j+1$ rows
or shifting the starting index by one changes the deterministic shape
by $O_{p,v,B}(1)$. The tangent centering in that estimate differs
from $F$ by $O_{p,v,B}(j^{1/3})$, absorbed by increasing $C$ and
decreasing $c_0$. The geometric convention omitting the first payment
also gives this lower-tail bound since that payment is nonnegative.
As $X(j,k_0+l)\geq X(j,k_0)+l$ for integers $l\geq0$, it follows that
\begin{equation*}
        \PP\{T(m,j)>k_0+u j^{1/3}\}\leq C' e^{-c'_0 u^3}
                  \qquad (u\geq0)\,.
\end{equation*}

\step{All time pairs}
Use the negative directed metric of \citet[Theorem 13.7]{DV}.
In the notation of their Proposition 11.3 take
$k(n)=\lfloor(3/4)\log_2 n\rfloor$.
At levels $i\leq k(n)$ the links between consecutive grids in
their (11.6) have vertical lengths $j\asymp n2^{-i}$ after
rounding, and $|m-vj|\leq B j^{2/3}$ for a fixed $B=B(p,v)$.
Indeed the two time offsets on consecutive grids differ by
between $2^{-i-1}$ and $2^{1-i}$, and the spatial error is
$O(2^{-2i/3})$ in scaled coordinates. Interpolation along the
Bernoulli lines costs at most two before scaling by the bound on
their slopes on page 101 of that paper. The same estimates hold
for the links to the finest grid. At that grid $j=O(n^{1/4})$
and $0\leq T(m,j)\leq m=O_{p,v}(n^{1/4})$, giving the two
deterministic final errors $O_{p,v}(n^{-1/12})$. In (11.8),
for each $\epsilon>0$ we may take
\begin{equation*}
        \beta_{i,n}(\epsilon)=C_1 2^{5i/3}
                   \exp\{-c_1\epsilon^3 2^i/i^6\}\,,
\end{equation*}
by the preceding bound, with constants depending on $p,v$.
Indeed $\epsilon n^{1/3}/i^2$ dominates bounded rounding errors
uniformly for large $n$. The series has vanishing tails.
Their Corollary 11.5 now gives graph convergence, using the
countable list containing the times of its dense set. The limit
is continuous, so this is uniform convergence on compact sets.
Restricting to grid points and interpolating again preserves it.
\end{proof}

\begin{proposition}[A change of input variables]\label{prop:bits}
\proved The same field law with bounded local payments and
independent fair bits admits two finite-range descriptions.
A common bounded-density change on one bit gives a linear
improvement in one description and cannot do so in the other.
In both descriptions the field has the locally uniform limit of
page one and passes \textup{(E)}.
\end{proposition}

\begin{proof}
Use Lemma~\ref{lem:sj} at $p=1/2$ and $v>1$.
In the first description each horizontal edge has cost equal
to its own bit. Conditioning every bit to be zero saves
$ng(v)+o_{\PP}(n)$, with $g(v)>0$ as in the proof of the lemma.
In the second, let $B_{x,t}$ be the independent bits. Charge
the horizontal edge from $(x,t)$ the cost
$\ind_{\{B_{x,t}=B_{x,t+1}\}}$. For fair bits the costs are
independent fair bits as well. In each consecutive run of $k$
edges of the column, prescribing the $k$ equality indicators
leaves two choices among $2^{k+1}$ bit strings, and separated
runs use disjoint inputs. All free and through trials have scores
of absolute value at most $16r$ at radius $4r$, so (E) holds.

Under a common new bias $a\in[0,1]$, compare the score of a fixed
pair one column at a time. Freeze all other columns. Each path
uses exactly one horizontal edge in this column. Hence the score
is $\max_t\{u_t-\ind_{\{B_{x,t}=B_{x,t+1}\}}\}$ with deterministic
offers $u_t$ over a finite set. For it to be at most $z$, no offer
may exceed $z+1$, and all offers above $z$ must have equal bits on
their edges. A consecutive run of $k$ such constraints has probability
\begin{equation*}
                 a^{k+1}+(1-a)^{k+1}\geq 2^{-k}\,.
\end{equation*}
Multiplying over runs and averaging over the other columns proves
stochastic domination of the new score by the fair score, for every
endpoint. In independent copies the chance of strict improvement
is at most $1/2$. In contrast, conditioning each disjoint vertical
pair of bits to be different makes every even row free, so already
a change on blocks of two raises the rate from the origin.
\end{proof}

The proposition concerns necessity of the change on \emph{one}
specified cell. It does not refute an implication whose scope has
already been restricted to laws passing that test.

\subsection*{Necessity of improvement by changing the interior}

One can test improvement without choosing a distinguished
representation on independent cells. Keep the inputs within fixed
distance $l$ of either end, and optimize only over the remaining
randomness in the sense of conditional essential supremum. We prove
necessity even when fairly long initial and final parts are fixed.

\begin{theorem}\label{thm:refill}
\proved Suppose the locally uniform conclusion on page one holds.
Write $z_t=(\lfloor vt\rfloor,t)$ for integer $t$. Suppose there are
translation-covariant lower bounds $L(p,q)$ on the scores, such that
\begin{enumerate}
\item for $h=t-s$ sufficiently large, $L(z_s,z_t)$ reads only
cells at times in $[s-r(h),t+r(h)]$ for deterministic $r(h)=o(h)$,
and for all $s<t$ on this grid
\begin{equation*}
  G(z_s,z_t)-L(z_s,z_t)=o_{\PP}(h^{1/3})
                   \quad\text{uniformly in }s\text{ as }h\to\infty\,,
\end{equation*}
where nonfinite entries count as exceptions,
\item $G(z_0,z_n)\geq\sum_i L(z_{t_{i-1}},z_{t_i})$
for every partition $0=t_0<\dots<t_m=n$ with sufficiently
large integer spacings.
\end{enumerate}
Then there exists $\delta>0$ such that, with probability tending
to one, resampling just the cells with time in $[n/3,2n/3]$
has positive conditional probability of increasing $G(z_0,z_n)$ by
at least $\delta n$. In particular \textup{(R)} holds.
\end{theorem}

For an exact superadditive score reading at most a bounded time
enlargement one takes $L=G$. For a positive density composing under
Lebesgue integration one can take the infimum of the log density
over unit intervals about both ends, if the limit holds also
off grid. Restrict the intermediate integrals to these intervals,
each of length one. For motion extending backwards in time one
can take a restricted score if the first condition is proved.

\begin{proof}
\step{Conditioning near the ends of a segment}
For large $h$ put
\begin{equation*}
       d_h=1+\max_{1\leq u\leq 64h}\lceil r(u)\rceil=o(h)\,,
\end{equation*}
setting $r$ equal to zero below its range of definition.
Write $I_t$ for the entire set of cells with integer time
within $d_h$ of $t$. Consider a segment from $p$ to $q$
of duration $h$ with spatial displacement $j$ within one
of $vh$. Put
\begin{equation*}
         Y_h=h^{-1/3}\{G(p,q)-bh-c(j-vh)\}\,.
\end{equation*}
Use zero at missing pairs.
For a bounded Lipschitz function $f$, the conditional expectation
of $f(Y_h)$ given $I_s,I_{s+h}$, where $s$ is the start time,
differs from its mean by $o(1)$ in $L^1$. To see this, test
against a function of these inputs bounded by one, translated
together with the segment by
$(\lfloor vk(2d_h+1)\rfloor,k(2d_h+1))$ for $0\leq k<J$.
For fixed $J$ all the translated $Y_h$ differ by $o_{\PP}(1)$
by the locally uniform convergence, since the time change is
$o(h)$ and the transverse displacement is at most one. The centered translated
tests are independent for large $h$ and their average has
second norm at most $J^{-1/2}$. Translation invariance bounds
the original covariance by $\|f\|_\infty J^{-1/2}+o(1)$ uniformly
in the test. Use the sign of the conditional difference as test
and then let $J$ grow.

The assertion persists for $L$ by the approximation in probability.
Take $0\leq f\leq1$ supported in $(1,\infty)$ with
$\E f(H\DL(0,0;0,1))>0$, using the unbounded upper support of
the one-point law. For all sufficiently large $h$, conditional
on the two end strips, the event
\begin{equation}\label{goodlink}
 L(p,q)>bh+c(j-vh)+h^{1/3}
\end{equation}
has positive probability except on a set of pairs of strips of
product measure less than $1/100$. This holds for each choice
of $j$. This holds also for smaller strips by conditioning again.
Fix $h_0$ so large that the assertion and $4d_h<h$ hold
for all $h\geq h_0$.

\step{Choosing the lengths}
Cut at $t_0=\lfloor2n/5\rfloor$ and $n-t_0$. Working inward
from both cuts, use lengths $2^j h_0$, then $2^{j-1}h_0$, down
to $h_0$, where $2^j h_0$ is the largest such length at most
$n/50$. This takes less than $2n/25$ in all. Divide the remaining
interval, of length at least $n/10$, into segments of length $h_0$
by adding a remainder less than $h_0$ to the last one.
All neighboring lengths, including the first and last lengths
$t_0$, have ratio between $1/64$ and $64$. At each interior cut
take a strip of time radius one plus the maximum of the two
neighboring values of $\lceil r\rceil$. The strips are disjoint,
lie inside the resampled interval for large $n$, and have radius
at most $d_h$ for each incident length $h$.
The short middle segments alone supply total surplus at least
$\alpha n$ for $\alpha=h_0^{-2/3}/20$.

\step{Concatenating the trials}
For each segment between the two outer cuts call two strip
values compatible if the conditional probability of
\eqref{goodlink} is positive at the prescribed endpoints
$z_s,z_{s+h}$. At least $9/10$ of first-strip values have
compatible successors of measure at least $9/10$, by Markov's
inequality. From every such value the measure of compatible
successors qualifying for the next segment is at least $8/10$.

For each of the first and last segments of length $t_0$ require
only that $L$ be at least its affine centering minus $\alpha n/4$.
Each failure has probability $o(1)$ by tightness and the approximation.
Given the cells outside $[n/3,2n/3]$, both conditional failure
probabilities are below $1/10$ except on a set of exterior
probability $o(1)$. Fix such exterior data. At either outer cut,
more than $9/10$ of strip values allow their corresponding end
event with positive conditional probability. The preceding
intersection argument therefore applies also to the first and
last joins. Successive integration gives positive product measure
to the set of compatible lists. Conditional on the strips and
the exterior, distinct segments use disjoint remaining cells.
The integral of the product of their success probabilities is
strictly positive since it is positive on this set. We require
no lower bound uniform in the number of segments.

Summing the scores gives at least the total centering plus
$\alpha n/2$. The original score exceeds its centering by
less than $\alpha n/4$ with probability tending to one. This
gives the assertion with $\delta=\alpha/4$. For fixed $l$ the
two endpoint neighborhoods lie in the exterior, so conditioning
on them alone can only increase the conditional essential
supremum, almost surely.
\end{proof}
