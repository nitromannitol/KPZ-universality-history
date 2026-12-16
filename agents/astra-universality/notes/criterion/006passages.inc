
\section*{Two local passage experiments}\label{sec:experiments}

\step{A finite test of (R)}
For comparison, the \textbf{one-cell test} (Q) asks whether
there is a $Q\ll P$ with bounded density such that in independent
media with all cells sampled from $Q$ and $P$, respectively,
\begin{equation*}
   \PP\{G^Q(0,z_n)>G^P(0,z_n)+\epsilon n\}\longrightarrow1
                             \quad\text{for some }\epsilon>0\,.
\end{equation*}
Proposition~\ref{prop:bits} explains why (Q) depends on the choice of input cells.

Use generating coordinates, constructed below. Each cell supplies
the rewards of one local update. On an edge model the cells may
equally be single edges, grouped by their incident station when
testing an update. Index the elementary choices by $i$, the
displacement of a choice by $d_i$, its score by $g_i$. Use costs
with a minus sign. In a rule paid at arrivals read the choices
backwards, keeping the displacements in their original orientation.
For any nonzero direction $d$ put
\begin{equation}\label{onelimit}
 b(d)=\inf\{q(d): q\text{ linear},\
          \bigoplus_i[g_i-q(d_i)]\le0\ \text{almost surely}\},
 \qquad \inf\varnothing=+\infty.
\end{equation}
Thus the planes being minimized are the ones which no single update
can raise. In continuous time include all local updates, with
waiting and free running between events. A positive gain at zero
displacement already leaves no such plane.

On the lattice stop at the first station at graph distance $h$
from the origin. Use distance on the underlying unoriented lattice.
Write $D_h$ for the set of possible stops, $K_h(y)$ for the score
to $y$ with this stopping rule. For directed paths take the origin
at the paying end, with $y$ recording net forward displacement
in either convention. The following test uses one finite product of
the law whenever a witness exists:
\begin{equation}\label{oneblock}
 b(d)=+\infty\quad\text{or}\quad
 \exists\,h\in\N_{\ge1},\ 0<\lambda\le1,\ p\text{ linear},\
 p(d)=b(d),\quad
 \sum_{y\in D_h}\E e^{\lambda(K_h(y)-p(y))}<1 .
\end{equation}
Only the value of $p$ along $d$ is prescribed. Requiring $p$
itself to be an upper plane in \eqref{onelimit} can spoil the
test away from a saturated cone.

\begin{proposition}\label{prop:oneblock}
For the elementary rules above under (E), test \eqref{oneblock}
is equivalent to (R) and (Q) in the range of directions requested.
For reversible edges one can test just the diagonal in either
formulation. The statement about reversible edges also holds
without (E) in the plane. For directed pairs this equivalence needs
no association or balance. For a common reward it needs no sixth-power bound.
\end{proposition}

Here are details of the interior refilling test (R).
Use a fixed bounded
neighborhood of radius $l$ in maximum norm in generating coordinates
around each end. Keep all cell inputs there, including cells incident
on its boundary. Write $G^{[l]}$ for the essential supremum of the
original score conditional on these inputs. The condition is
\[
 \exists\,\epsilon>0\quad\forall\text{ sufficiently large fixed } l,
 \qquad \lim_{n\to\infty}\PP\{G^{[l]}-G>\epsilon n\}=1.
\]
Test at displacement $nd$ rounded to the lattice. Require a feasible
original connection in this event. Changing the norm or making bounded
adjustments to the neighborhoods makes no difference by inclusion.
In (R) only the conditional supremum and the ordinary experiment enter,
both determined by the input law. No limiting shape need be given.

\begin{proof}
\step{Change of the one-cell law}
For directed pairs the following argument also holds without
moment assumptions once a finite typical rate exists. The best
attainable rate in \eqref{ceiling} can be approached by a
single bounded-density change, used at every site. This proves
the comparison proposed in the two \texttt{criterion-search}
notes. We give a common proof for the two temperatures.

Put $\theta=0$ for maxima and $\theta=1$ for sums. By the
support calculation in Lemma~\ref{support}, for any $a<s(v)$
one can choose a finite list of pairs $(a_j,b_j)$ in the support,
probabilities $\alpha_j$, and choices $x_j\in[0,1]$ satisfying
\[
 \sum_j\alpha_jx_j=v,\qquad
 \sum_j\alpha_j\{(1-x_j)a_j+x_jb_j+\theta e(x_j)\}>a,
 \quad e(x)=-x\log x-(1-x)\log(1-x).
\]
Use $0\log0=0$. For a maximum or infinite ceiling one can
take just $x_j=0,1$ and choose the respective entries high enough.
Sample $j$ with weight $\alpha_j$ and condition the original pair
on a sufficiently small open neighborhood of $(a_j,b_j)$. The
resulting mixture $Q$ has bounded density. Keep the sampled
indices as auxiliary variables. All payments under $Q$ are
bounded in absolute value by a constant $B$. The strict inequality
persists with the conditional means in place of $a_j,b_j$.

At a visited site of index $j$ take step one with probability
$x_j$, using new coins. Write $\pi$ for this random path.
In the joint experiment the choices and payments encountered
in successive layers are i.i.d. The mean displacement is $v$
and the mean of the payment minus $\theta$ times the log of
the chosen transition probability is greater than $a$. Zero
probabilities are never chosen. Thus for $h'=\lfloor(1-\delta)h\rfloor$,
$0<\delta<1$, with probability tending to one this corrected sum
exceeds $a h'$ and the position is within
$\delta h\min(v,1-v)/2$ of $h'v$. With probability tending
to one over the environment and its indices, such paths have
conditional probability at least $1/2$, by Markov's inequality
for the complement. For a maximum use any such path. For sums
the total weight of the good prefixes is at least
$e^{a h'}/2$, since each weight is at least $e^{a h'}$
times its conditional path probability. Continue each prefix
deterministically to $\lfloor hv\rfloor$ at cost at most
$B(h-h')$, preserving distinctness. Thus any rate strictly
below $a$ is attained with probability tending to one by fixing
$\delta$ small. Marginalizing the indices is valid since the
score uses only the pairs. Reverse time for arrivals.

Conversely the tilted upper bound of Lemma~\ref{support}
holds under every $Q\ll P$. Therefore (Q) is equivalent to a
linear shortfall in probability under $P$ from $s(v)$ when
finite. With an infinite ceiling tightness alone would only give
bounded quantiles. In the applications here the ordinary score
is below one fixed finite rate with probability tending to one,
by Proposition~\ref{prop:kpair} and
Theorem~\ref{thm:kshape}. Thus (Q) holds then as well.

\step{The refilling and finite tests}
For the directed lattice set $d=(v,1)$ in generating coordinates.
In \eqref{onelimit}, writing $q(x,t)=ct-mx$ gives $c\ge C(m)$
in \eqref{ceiling}, hence $b(d)=s(v)$. Stopping uses exactly $h$
steps, so \eqref{oneblock} is \eqref{law} with $p(x,t)=s(v)t-m(x-tv)$.
For fixed $l$ the conditional best score divided by $n$ still tends
to $s(v)$ in probability. Indeed for finite upper endpoints use the
deterministic upper bound of Lemma~\ref{support} and take fixed
initial and final words of length $2l+4$ going into the free part.
Their payments are bounded in probability, and on the middle block
apply the construction of that lemma. A bounded change in displacement
there is absorbed by rounding. An unbounded upper endpoint gives
infinite conditional supremum by prescribing one path using that step
away from both ends. These statements hold for either aggregation.
Theorem~\ref{faces} proves the assertion under
\eqref{exp}. For arbitrary losses apply the proof of
Theorem~\ref{thm:allpairs} below, which uses just the
comparisons of (Q) and (R) with the rate shortfall
proved up to this point.

For a common reward subtract the two linear bonuses. The unbounded
upper case is already covered. Under (E) the negative part has
finite second moment by the escape test below. When the upper
endpoint $b_*$ is finite, the proof of \eqref{mgflayer} uses
just this second moment. For maxima, the first-order limit in the
interior and the cone test follow from
\citet[Theorem 2.10 and Remark 2.11]{GRS} as in
\citet[Section 41.3]{M}. The expectation at every rational
direction is bounded above by the limiting value times the length
by concatenation, including the axes with their single-path means.
Thus the support-line proof of \eqref{law} works unchanged. For
sums take $p$ tangent to the best entropy value
$b_* -v\log v-(1-v)\log(1-v)$, as a homogeneous function of the two
coordinates. At $h=1,\lambda=1$ the sum in \eqref{oneblock}
is $\E e^{\eta-b_*}$, strictly below one for every nonconstant law.
Iteration gives a linear gap in probability by Markov's inequality.
For a constant law neither test passes, by the binomial calculation
in Lemma~\ref{support} and the iteration of \eqref{law}.
The continuous event rules have infinite conditional supremum
by taking the repeated profitable visits in the proof below in
the middle of the time interval, clear of both collars. On the
lanes one can wait at each end. On the line the straight trial
can ignore all other marks.

For (Q), as in \texttt{CRITERION-neon.md}, condition a
\emph{unit cell} on a finite schedule, of arbitrarily small
but fixed positive probability. On lanes prescribe at least $M$
rings in the first half and at least one in each of $J>|v|+1$
successive equal slots in the second half, in every cell. Wait
through the first half and follow the integer parts of $vt$ at
integer times, using distinct slots for the lateral moves.
The gain per unit time is at least $Mc-O_v(1)$, where $c>0$
is the stay gain. On the line use normalized quadratic cost.
Choose a mark threshold $a>0$ of positive exceedance probability.
In the middle half of a cell prescribe a point of mark above $a$
in the middle third of each of $M$ equal time slots, at distance
at most $1/(10M)$ from the spatial center. Use the cell of spatial
index $\lfloor vj\rfloor$ in time interval $[j,j+1)$.
Successive visits within a cell have gap at least $1/(6M)$
and spatial difference at most $1/(5M)$, so their total
kinetic cost is bounded by a constant. Joining across cells
and to the endpoints costs $O_v(1)$ per unit time. Thus the
gain per unit time is at least $Ma-O_v(1)$. In both cases a
fixed large $M$ exceeds the original first-order rate by a
positive amount. The changed law need not be homogeneous under
a fraction of a cell translation. This proves the assertion.

\step{Reversible edges}
Here $b(d)=-a|d|_1$, with $a$ the essential infimum of the
cost, since $|q(e_i)|\le a$ for both unit vectors. The conditional
best score differs from $-a$ times the lattice distance by
$O_{\PP}(1)$ at fixed $l$. On one shortest path only boundedly
many payments are frozen. Use all others arbitrarily close to
$a$. For a change of law simply condition the cost of every edge
in the cell to lie below $a+\delta$ for any fixed $\delta>0$,
then use the same shortest path. The deterministic bound in
the other direction holds for every $Q\ll P$. The characterization
of (Q) and (R) now follows from
Theorem~\ref{allfpp} and its proof.

For a useful law, for some $c,C>0$,
\[
   \PP\{T(0,y)<(a+c)|y|_1\}\le C e^{-c|y|_1}
\]
for the unrestricted minimum cost $T$. Indeed, use
\citet[Definition 1.2 and Theorem 1.5]{Jaq} with a single
horizontal edge costing at least $a+\delta$, for $\delta>0$
of positive exceedance probability. Its ends have distinct
external normals along the edge. This is the single-edge argument
of \citet[Lemma 2.2]{AP}, applied directly to the original law.
A minimizing path exists. Choose $\rho>0$ with
$\PP(\tau\le\rho)<1/2$. Almost surely no infinite self-avoiding
path has finite cost since its tail would be in a finite cluster
of such edges. Arbitrarily long simple trials of bounded cost
would give such a path by taking successive subsequences with
common prefixes. Delete loops to minimize. Except on the stated
event of exponentially small probability, every minimizer thus
pays a positive density of the indicated excesses on top of at
least $|y|_1$ minimum costs. Take a plane $p$ attaining $b(d)$.
For $|y|_1=h$ we have $K_h(y)\le-T(0,y)\le-ah\le p(y)$.
With $\lambda=1$ the sum in \eqref{oneblock} is bounded by
$4h(C+1)e^{-ch}$ after decreasing $c$, proving strict inequality.

For the converse use $d=(1,1)$. Color the minimum-cost edges
open, with probability $q_0$. If $a>0$ consider the expected
number $F_h(q_0)$ of sites reached at level $h$ by open paths
using just the positive coordinate steps. If $a=0$ count sites
reached by open paths at their first visit to the distance-$h$
sphere without restricting the steps. Each such site has
$K_h(y)=-ah$. For $a>0$ average the exponential factors
$e^{\lambda(-ah-p(y))}$ for $y$ and the site with coordinates
interchanged. The exponents are opposite by $p(1,1)=-2a$.
For $a=0$ average instead at $y,-y$. In both cases probabilities
match by symmetry, so the sum in \eqref{oneblock} is at least
$F_h(q_0)$.

If $F_h(q_0)<1$, also $F_h(q')<1$ for some $q'>q_0$, by the
finite polynomial formula and $F_h(1)\ge1$. There is then no
infinite open path from the origin at $q'$. Indeed, in the
oriented case condition on the first $h$ levels and bound the
survival probability $\theta$ by $F_h(q')\theta$. In the
unoriented case explore the open component of zero strictly
inside the sphere, exposing all edges incident on this component.
The reached boundary sites are exactly the exterior ends of
its exposed open edges to the sphere. An infinite simple open
path must leave this component for the last time at one of these
sites. Its remaining edges are unexposed, with independent
original laws conditional on the exploration. Its conditional
chance at any one such site is at most $\theta$, by comparison
with the full lattice. This gives the same inequality. Thus the
original atom is strictly subcritical, including when survival
at criticality is unknown to the argument.
\end{proof}
