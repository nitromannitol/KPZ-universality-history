
\section{General ordered rules}\label{sec:ordered}

Here are two extensions beyond isolated events. The first gives
a sufficient test using only a comparison over bounded time and
couplings of the noise. The second gives a sharp test for local
terms that can disappear on every long connection.

\subsection{Comparing local updates}

At each integer station allow a finite set $I$ of internal states.
At integer time $r$ let the rule $U_r$ update profiles on $\Z\times I$
with entries in $\R\cup\{-\infty\}$. It preserves order and commutes
with addition of a real constant. Take stationary local inputs.
For $s<t$ write $U_{s,t}=U_{t-1}\cdots U_s$, with the identity
at equal times. Let $\delta_z$ have height zero at $z$ and
$-\infty$ elsewhere. Read the field at $i,j\in I$ by
\[
 G^{ij}(x,s;y,t)=(U_{s,t}\delta_{(x,i)})(y,j).
\]

Use two reference updates $M_r^-,M_r^+$ on $\Z$. Each is the
one-step propagation of a directed rule satisfying the theorem
on page one in generating coordinates, with the endpoint test.
They may be different laws with the same velocity, two centering
coefficients and two multipliers. One may simply use the same
law. Each has its required i.i.d.\ data in its own marginal.
Couple them with the inputs of $U$. Use two maps from profiles
on $\Z$ to profiles on $\Z\times I$,
\[
  (L_r^\pm f)(x,i)
       =\bigoplus_{|y-x|\le R}
                         \{a_r^\pm(x,i,y)+f(y)\},
\]
with either aggregation, fixed integer $R\ge0$ and possibly absent
entries, denoted by $-\infty$. Each diagonal $y=x$ is finite.
All finite coefficients here have absolute value bounded by
$B_r(x)\ge0$. Require stationarity of the coupling, including
these maps and bounds, and
\begin{equation}\label{liftcost}
             u^5\PP(B_0(0)>u)\longrightarrow0 .
\end{equation}

\begin{theorem}[A comparison of updates]\label{order}
Suppose for all integer $r$, all profiles $f$ equal to $-\infty$
outside a finite set and all $x,i$,
simultaneously almost surely,
\begin{align}
 U_r L_r^- f &\ \ge\ L_{r+1}^- M_r^- f ,
   & U_r L_r^+ f &\ \le\ L_{r+1}^+ M_r^+ f ,\label{localorder}\\
 U_{r,r+l}\delta_{(x,i)}
      &\ \ge\ L_{r+l}^-\delta_x-B_r(x)
           \quad\text{for a fixed integer }l\ge0 .\label{enter}
\end{align}
Then every $G^{ij}$ has the landscape limit with the specified units
and centering, jointly with the same limiting field for all states.
\end{theorem}

\begin{proof}
By the diagonal entry,
$\delta_{(x,i)}\le L_s^+\delta_x+B_s(x)$.
Starting the two inequalities here and in \eqref{enter} and iterating
\eqref{localorder} by monotonicity and constant shifts gives
\begin{align*}
  (L_t^- M_{s+l,t}^-\delta_x)(y,j)-B_s(x)
     &\le G^{ij}(x,s;y,t)\\
     &\le (L_t^+ M_{s,t}^+\delta_x)(y,j)+B_s(x)
\end{align*}
for $t>s+l$, with the same composition convention. Use the diagonal
in the lower bound and a maximum over at most $2R+1$ positions plus
$\log(2R+1)$ in the upper bound. Both position and time changes cost
$O(1)$ in the affine centering. In a fixed scaled compact of pairs
with time gap bounded below the endpoint bounds cost
$o_{\PP}(n^{1/3})$ uniformly by \eqref{liftcost} and the union
bound over $O(n^{5/3})$ locations. The changes to scaled arguments
tend uniformly to zero. The resulting lower and upper fields, with
entries filled by grid interpolation, each converge in law to $\DL$
by tightness of the reference moduli. In particular they are finite
at the grid pairs used, with probability tending to one.

These two bounds are jointly tight on each compact. In any joint
limit the first is at most the second, with identical marginal laws.
At each point they agree almost surely by testing a bounded strictly
increasing function. Use a countable dense set and continuity.
Thus the distance between the bounds tends to zero in probability.
The inequalities extend by interpolation, proving the assertion
without any tightness assumption on $G^{ij}$.
\end{proof}

The comparisons concern a finite list of input sites at a time if
the maps use bounded neighborhoods. For a common aggregation and
matrix actions the first two comparisons can be checked on point
profiles by distributivity. The theorem does not require this property
of $U$. A coupling through the local inputs suffices. No coupling
of long scores is required as a hypothesis.

\begin{corollary}[Internal states]\label{states}
At each of the two incoming steps first combine all states at the
parent by any random increasing, constant-commuting map $F$ from
$\big(\R\cup\{-\infty\}\big)^I$ to $\R\cup\{-\infty\}$ satisfying
$F(c,\ldots,c)=c$. Allow different such maps for each step and
output state, including dependence on the step rewards. Add the
reward of that step, common to the output states, and combine the
two results by the reference operation. Assume for the step of
increment zero that
\[
                  F(\delta_i)\ge -C_r(x)\quad(i\in I)
\]
at its parent $(x,r)$ with $C_r(x)\ge0$ satisfying \eqref{liftcost}.
Assume stationarity of these local data and use reference rewards
as in Theorem~\ref{order}. Then the joint field conclusion holds.
\end{corollary}
\begin{proof}
Use $L^\pm f(x,i)=f(x)$ and identical reference inputs. The two
one-step comparisons hold with equality. The zero step gives
\eqref{enter} with $l=1$ and $B=C_r(x)+\eta_0^-$ at that step,
which satisfies \eqref{liftcost} by the union bound. A constant
step bonus does not affect the test.
\end{proof}

For example, take randomized weighted averages in exponential
coordinates with each incoming weight on the zero step bounded
below by a fixed positive number. A second choice is a maximum
with nonnegative transition costs, one of them zero for each
output and all bounded. The choices may use the same noise in
adjacent cells. They can even be different at different cells
under a stationary law.

\subsection{A sharp test for cancellation}

Let $G$ be any lattice field on page one for which the limit holds,
in generating coordinates. Let $\chi$ be any stationary real field
on sites of finite dependence range $r$. That is, restrictions
to sets at distance greater than $r$ are independent. Dependence on
the entire original medium is allowed. Change the reward on a step
from $z$ to $z'$ by $\chi(z')-\chi(z)$. For reversible motion do
this in the orientation of travel. Use original path admissibility.
Call the resulting field $G^\chi$.

\begin{theorem}\label{cobound}
For $G^\chi$ the locally uniform limit holds if and only if
\begin{equation}\label{cobtest}
                u^5\PP(|\chi(0)|>u)\longrightarrow0 .
\end{equation}
When it holds, both fields converge jointly with the same limit.
When it fails, no affine centering and fixed positive units give
tightness for local uniform convergence.
\end{theorem}
\begin{proof}
The new score is exactly $G(z,z')+\chi(z')-\chi(z)$.
The union bound proves sufficiency. For necessity compare starts
$z$ and $z+(k,0)$ with integer $k>r$ to a common later endpoint,
using $c n^{5/3}$ such pairs on a sufficiently spaced sublattice
in a scaled box. Take a fixed $M$ with $\PP(|\chi(0)|\le M)>0$.
If both scaled fields are tight then their uniform moduli make the
maximum difference of the two start potentials over these pairs
$o_{\PP}(n^{1/3})$. This holds also with different height and width
constants, by enlarging the compact and undoing the two scalings.
The linear centerings change by bounded amounts. The events
\[
       |\chi(z)|>2n^{1/3},\qquad |\chi(z+(k,0))|\le M
\]
are independent across the selected pairs and each has probability
$\PP(|\chi(0)|>2n^{1/3})\PP(|\chi(0)|\le M)$ by separation.
Thus $n^{5/3}\PP(|\chi(0)|>2n^{1/3})\to0$, implying
\eqref{cobtest} by monotonicity.
\end{proof}

\step{Failure of a fifth-moment test on every local gain}
Take an i.i.d.\ uniform $[0,1]$ vertex rule, and independent
i.i.d.\ nonnegative $\chi$ with tail $u^{-5}/\log u$ for $u\ge e$,
remaining mass at zero. On each edge both signs of the changed
reward have infinite fifth moment, by holding one potential at
zero. In particular the largest positive edge score in a cell has
infinite fifth moment. Yet
\eqref{cobtest} holds, so both temperatures converge. The rule
has independent raw cells and finite-range step rewards. This is
why the moment test must concern a gain which can be retained by
a path through the cell. M 51.1 applies to a paid vertex reward.

\step{Failure of an unqualified support test}
Use logarithmic summation, zero reference rewards and independent
standard normal $\chi$. Here no convergence of the reference field
is assumed. The changed field is exactly
\[
 \log \binom{t-s}{y-x}+\chi(y,t)-\chi(x,s).
\]
It has the entropy shape, strictly negative second derivative
$-1/(v(1-v))$ at every interior velocity, and all absolute moments
on individual steps. Changing one input affects any score by at
most its absolute change. The essential supremum at each fixed pair
of distinct reachable endpoints is infinite. Thus comparing the
shape with the best finite-box score, even for \emph{compatible}
fillings, gives a strict gap. But the random part vanishes uniformly
after scaling by the union bound, and on a central ray the error
from entropy centering is $O(\log n)$ by Stirling's formula. There
is no landscape limit. For a fixed bound on both endpoint
potentials the gap in score per length disappears. A support
test for finite-range media must first separate these contributions.

\subsection{Independent finite networks and the cost of escape}

A directed step may itself be a finite acyclic network between its
two ends. Assume each network has a path, its internal vertices
have no other connections, and the whole pairs of networks including
their rewards are independent and identically distributed over
departures, or over arrivals. Use the same aggregation throughout.
Internal dependence is arbitrary. Eliminate the internal paths by
computing their two scores. For each sequence of stations, internal
choices are a Cartesian product. Therefore its maximal score is
the sum of the maxima, and its partition function the product
of the partition functions. The full field on stations is exactly
that of the effective pair. All tests on page one apply to its
law, even if the individual internal variables violate the tail
or dependence assumptions there.

For costs replace every edge of the square lattice by a finite
connected network of nonnegative finite costs with the same
separation of interiors. Use i.i.d.\ copies over edges. The
distances on original vertices are exactly those for the least
crossing cost $\tau$ of one network. Indeed the expense between
successive original vertices is bounded below by this cost if the
vertices differ, with attainment by independently choosing a
cheapest passage for each traversal. Use the plane convention.

\begin{corollary}\label{escape}
At each original vertex attach another finite connected graph of
nonnegative finite costs through that vertex alone, with a designated
station in it. Let $C(z)$ be the least cost from the station over
$z$ to $z$. Allow any stationary finite-range joint law of these
attachments, even dependent on the edge networks. If the effective
costs satisfy \eqref{useful} for the plane, the field measured at
the designated stations converges locally uniformly precisely when
$u^5\PP(C(0)>u)\to0$.
\end{corollary}
\begin{proof}
For distinct vertices the distance between the two stations is
the original distance plus the two escape costs. Thus the same
comparison of nearby starts and the same union bound as in
Theorem~\ref{cobound} apply.
\end{proof}

In particular use single edges of uniform $[1,2]$ cost. From
each lattice vertex lead a bridge of cost $C$ to a new station
joined in turn to a leaf by an edge of cost one. Take independent
bridges with $\PP(C>u)=u^{-4}$ for $u\ge1$. This decoration embeds
in a small planar neighborhood of each vertex. Every cheapest
incident cost is at most two, yet the station field is not tight.
The limiting score per time at any fixed velocity is unchanged,
since the two extra costs divided by time tend to zero in probability.
The effective law has the strict loss of Theorem~\ref{allfpp}.
All step scores are nonpositive. Thus a test on the cheapest
\emph{first step} alone fails already with independent finite
decorations and strict curvature. The correct variable in this
case measures escape to the original lattice.
