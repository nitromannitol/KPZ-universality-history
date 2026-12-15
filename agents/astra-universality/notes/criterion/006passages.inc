
\section*{Two local passage experiments}\label{sec:experiments}

\step{A finite test of (N)}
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
For the elementary rules above under (T), test \eqref{oneblock}
is equivalent to (N) in the range of directions requested.
For reversible edges one can test just the diagonal in either
formulation. The statement about reversible edges also holds
without (T) in the plane. For directed pairs with an absolute
exponential moment this equivalence needs no association or
balance. For a common reward it needs no sixth-power bound.
\end{proposition}

Here are the precise conventions for (N). Use a fixed bounded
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
Only the conditional supremum and the ordinary experiment enter,
both determined by the input law. No limiting shape need be given.

\begin{proof}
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
Theorem~\ref{faces} proves the assertion for the pair law.

For a common reward subtract the two linear bonuses. The unbounded
upper case is already covered. Under (T) the negative part has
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
can ignore all other marks. This proves the assertion for them.

\step{Reversible edges}
Here $b(d)=-a|d|_1$, with $a$ the essential infimum of the
cost, since $|q(e_i)|\le a$ for both unit vectors. The conditional
best score differs from $-a$ times the lattice distance by
$O_{\PP}(1)$ at fixed $l$. On one shortest path only boundedly
many payments are frozen. Use all others arbitrarily close to
$a$. The characterization of (N) now follows from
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
