
\subsection{The cost of using strips of fixed height}

There is a first-order obstruction to a deduction from a fixed
product of open crossings. We give a quantitative version. Write
$T$ for unrestricted distance. For a path $\pi$ write $T(\pi)$
for its cost and $D(\pi)$ for the largest decrease in its second
coordinate between two successive or nonsuccessive vertices taken
in path order.

\begin{theorem}\label{thm:boundedreturns}
\proved Assume the costs are i.i.d., finite, nonnegative and useful.
For each fixed $v\in\R$ and $l<\infty$ there is $\delta>0$ such
that, with $z_n=(\lfloor nv\rfloor,n)$,
\begin{equation}\label{retgap}
 \PP\Big\{\inf_{\pi:0\to z_n,\ D(\pi)\leq l} T(\pi)
              \ge T(0,z_n)+\delta n\Big\}\longrightarrow1\,.
\end{equation}
In particular even the best concatenation of strip crossings over
all partitions into integer heights at most $l$ loses linear order.
This includes closed crossings, allowing motion along the cuts.
\end{theorem}

\begin{proof}
We may take $l$ a nonnegative integer. Put $d=l+1$. Choose
$0<c_1<c_2$ with $\PP(\tau\leq c_1)\PP(\tau\geq c_2)>0$.
Usefulness excludes a constant law. Choose an integer $a$ so large
that $c_2a>c_1(a+2d)$. In the box $[0,a]\times[0,d]$ take the
two bottom corners as entries. Require both vertical sides and
the top side to have costs at most $c_1$, and all other horizontal
edges to have costs at least $c_2$. This pattern is valid by
\citet[Definition 1.2]{Jaq}, with opposite horizontal exterior
normals. Any optimal traversal of the pattern must reach height
$d$ above the entries, since otherwise its cost is at least
$c_2a$. It must then descend by $d$ in either traversal direction.
Consequently, for any two prescribed endpoints with vertical
separation $m$, the probability of an unrestricted simple geodesic
between them with $D\leq l$ is at most $C e^{-cm}$ by
\citet[Theorem 1.5]{Jaq}.

\step{From minimizers to paths within a linear error}
Fix $C_0$ such that $\PP\{T(0,z_n)>(C_0-1)n\}\to0$ by joining
the two coordinate legs. Each leg of growing length has cost
divided by its length converging in probability to a finite
constant by \citet[Theorem 4]{CT} and stationarity. By
\citet[Lemma 2.1, part 1]{M}, except with probability $C e^{-cn}$,
all simple paths from zero of cost at most $C_0n$ have length
at most $C_1n$ for a fixed $C_1$. Indeed a longer path would
have a cheap prefix. Choose a fixed integer
$B>16(C_0+C_1+1)$.

For endpoints $p,q$ of height difference $m$ and horizontal
distance at most $Bm$ let $T_*(p,q)$ be the minimum using simple
paths of length at most $B'm$, with $B'>B+1$ a sufficiently large
fixed integer. Define a local bad event by existence of a simple
path from $p$ to $q$ with
\begin{equation*}
   \text{length}\leq Bm,\qquad T(\pi)\leq Bm,\qquad
   D(\pi)\leq l,\qquad T(\pi)\leq T_*(p,q)+\xi_m\,.
\end{equation*}
For $\xi_m=0$ this event has probability at most $C e^{-c m}$.
Indeed either that path is an unrestricted minimizer or there
is a simple path of length greater than $B'm$ and cost at most
$Bm$. Bound the latter using the same prefix estimate and choose
$B'$ large enough. The event involves only finitely many paths.
By continuity of probability from above one may choose $\xi_m>0$
with probability still at most $2C e^{-cm}$, uniformly over the
finitely many possible displacements. No bound on a density is
needed.

\step{Counting the cut positions}
Take the first visits of a simple path of length at most $C_1n$
and cost at most $C_0n$ to the levels $jm$ for
$0\leq j\leq k=\lfloor n/m\rfloor$. If $n\ge2m$ the signed
horizontal increments have sum of absolute values at most $2C_1mk$.
Hence there are at most
\[
       2^k\binom{\lfloor 2C_1mk\rfloor+k}{k}\leq(C_2m)^k
\]
possible lists. For a prescribed list consider only indices with
horizontal distance at most $Bm$. Local bad events for intervals
with indices in a common residue class modulo $2B'+3$ use
disjoint edge sets, by the length cutoff. Thus the chance that
some list contains at least $k/4$ bad events is at most
\begin{equation*}
 (C_2m)^k(2B'+3)2^k
     (2C e^{-cm})^{k/(4(2B'+3))}\,.
\end{equation*}
Fix $m$ large enough that this tends to zero. At most $k/4$
intervals on the actual path can violate either the short length
or low cost bound by the choice of $B$. If $D(\pi)\leq l$, on
at least $k/2$ intervals the actual subpath therefore costs
more than $T_*$ plus $\xi_m$. Replace those subpaths by the
local trials defining $T_*$. Their
union with the remaining pieces is an allowed walk, saving at
least $k\xi_m/2\geq n\xi_m/(4m)$. Deleting loops in the original
path only lowers its cost and cannot increase $D$. Taking
$\delta=\min(1,\xi_m/(4m))$ proves \eqref{retgap}. A concatenation of
the prescribed strip crossings has $D\leq l$, as claimed.
\end{proof}

\subsection{A product approximation with growing strip height}

\begin{theorem}\label{thm:tallstrips}
\proved In the same setting, suppose
$u^5\PP(\tau>u)^4\to0$. Fix $2/3<\alpha<1$, put
$d_n=\lceil n^\alpha\rceil$ and cap costs at $M_n=\log^2(2+n)$.
For every integer $j$ form the kernel of negative open crossing
costs between heights $(j-1)d_n$ and $jd_n$ in this capped plane.
They are i.i.d.\ inverse Monge kernels. Use their max-plus
products, with the plane centering and scales, on the time grid
of mesh $d_n/n$. Interpolate in the \emph{moving} positions
and scaled times. On each compact in $s<t$ the supremum difference
from the uncapped plane field tends to zero in probability.
Consequently either field limit implies the other. The product
uses no partial end strips.
\end{theorem}

\begin{proof}
The ingredients are the same-height excursion estimate in
\citet[Section 39, proof of Proposition 39.1]{M} and the
endpoint comparison in \citet[Lemma 13.2]{Apps}.
The unrestricted choice of partition in the following deterministic
comparison is from the Astra adviser note on open strips of
15 December. We work directly on one common grid.

Fix an enlarged compact with a positive time gap. With probability
tending to one all its capped plane pairs admit simple minimizers
on which the displacement between any two visits to the same
level is at most $\Lambda=C\log^C(2+n)$, simultaneously in the
pairs. This is the large-window estimate just cited. The change
of cap and velocity in its centering is permitted by
\citet[proof of Corollary 41.1]{M}. Take any partition of the
height interval at integer levels with gaps at least two.
For one such minimizing path record its first hits of interior
cut levels, and the prescribed endpoints. Between consecutive
recorded vertices use the first hit of the upper level and
the last visit to the lower level before that hit. The subarc is
an open crossing. Each of its two ends differs in position from
the recorded vertex by at most $\Lambda$. Replace its first and
last vertical edges by vertical edges at the recorded positions,
joining at the adjacent interior levels by horizontal segments.
This also works for a gap of two, when the interior levels coincide.
Any loops may be deleted. The total extra cost is at most
$2M_n(\Lambda+1)$ per interval. Conversely concatenating the
open crossings is allowed in the plane. Planar separation in
the strip gives intersection of crossed traversals, hence order
by exchanging tails. Different strips use disjoint edge sets,
including at common cuts where they use no horizontal edges.

On the common time grid this bounds the error on the given
compact in height units by
\[
        O\big(n^{-1/3}(1+n/d_n)M_n(\Lambda+1)\big)=o(1)\,.
\]
The capped plane fields have a tight modulus before identification
of their limit by the cited proposition. For interpolation
first interpolate in each moving spatial coordinate at fixed
grid times, then in each time at fixed moving positions.
All corners used are within $O(d_n/n+n^{-2/3})$ in scaled
coordinates. Hence the error relative to the capped plane
tends to zero also between grid times. Finally the endpoint
comparison bounds the error of removing the cap on the plane
side by $C n^{-1/3}(M_n+J_p+J_q)$ up to events of vanishing
probability. At $u=\epsilon n^{1/3}$ the bound there for
$\PP(J>u)$ is
\[
      C\PP(\tau>cu)^4+C\{M_n\PP(\tau>cu/M_n)\}^{8}
                    =o(n^{-5/3})\,.
\]
A union bound over $O(n^{5/3})$ endpoint positions proves the
assertion. The modulus used for interpolation is an input on
the capped plane. No field convergence theorem for a varying
sequence of kernel laws has been assumed.
\end{proof}

In particular this is a comparison to independent products in
a triangular array. A theorem for one fixed law cannot simply
be applied along that array. Theorem~\ref{thm:boundedreturns}
explains the need for a growing scale in this particular
comparison. It does not exclude some other representation.
