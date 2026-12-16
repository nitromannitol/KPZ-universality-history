
\section{Why a bounded number of observations cannot suffice}\label{sec:barriers}

\begin{theorem}\label{thm:wall}
There is a \emph{single} homogeneous planar maximum rule with
i.i.d.\ inputs on faces of the square lattice and two laws
$\mu,\nu$ of one input with
\[
                         \tfrac12\le\frac{\dd\nu}{\dd\mu}\le 2 .
\]
Both have the same strictly curved shape, satisfy \textup{(R)} and \textup{(Q)}
in every direction, even \eqref{oneblock}, and pass \textup{(F)}
for every fixed choice of radii. Each finite nonnegative edge
cost reads just the two adjacent cells. Every fixed-distance
free escape cost is deterministically bounded and distances
between neighbors have moments of all orders below five.
Yet $\nu$ gives the directed landscape at every velocity and
$\mu$ fails local uniform tightness at every velocity with every
affine centering and fixed positive units.

Consequently no tail test
\begin{equation}\label{boundedreads}
                  \lim_{u\to\infty}\E \Phi_u=0,\qquad \Phi_u\ge0,
\end{equation}
using a bounded number of input cells by a formula independent
of their law, can be necessary and sufficient under
\textup{the path assumptions and (R)} in general. This holds also for any collection
of such tests. In particular it holds for (E) with \emph{any}
such choice of $W$.
\end{theorem}

\begin{proof}
\step{The rule and two laws}
At each face of the primal lattice, centered at a dual vertex,
take four independent bits of success probability $b=1/128$,
one assigned to each side. Give the primal edge base cost zero
if either incident bit succeeds, and one otherwise. The base
costs are independent with common zero probability $2b-b^2$.
Write $T_0$ for their distances.

The face input also includes a label. For each
integer $m\ge4$ list the successive vertices
$z_{m,0},\ldots,z_{m,4m-1}$ of the boundary of $[0,m]^2$
counterclockwise, starting at the lower left corner, in unit
steps. Read the indices cyclically. Under $\mu$ give each
label $(m,i)$ for $0\le i<4m$ unconditional probability
$q_m=2^{-m-40}$. Allow a nonblank label only on four successes.
Thus on four successes use probabilities $q_m/b^4$ per label,
with remaining probability on a blank. Their sum is less than
one half. In all other cases use a blank. For $\nu$ halve each
nonblank probability and add the difference to the blank.
Use i.i.d.\ face inputs in each law. This gives the stated
density bounds. Mark an oriented dual edge from $z$
to $z'$ if the labels there are $(m,i),(m,i+1)$ and
\[
                   z'-z=z_{m,i+1}-z_{m,i}.
\]
One cell controls at most one incoming and one outgoing mark.
In a connected marked component the type $m$ and the translation
$z-z_{m,i}$ are fixed. Thus a component is an arc of one such
square or the whole boundary. All components are vertex disjoint.
Under $\mu$ a specified translated square is complete with
probability $p_m=q_m^{4m}$. Under $\nu$ this becomes $2^{-4m}p_m$.
Two distinct candidate squares either have disjoint boundary data
or cannot both be complete, since the label at any shared vertex
specifies the entire square.

Charge the additional toll
\begin{equation}\label{tolls}
                H_m=(m^4/p_m)^{1/5}
\end{equation}
on each primal edge crossed by a mark of type $m$, keeping these
same numerical values under both laws. Use negative passage times
as scores and all walks in the plane. Large terms have only the
adverse sign.

\step{An exact distance formula}
Every face of a marked component has all four sides of base cost
zero. For marked arcs the two ends of any crossed edge can be
joined at zero cost without using a marked crossing. Indeed
the unit
primal faces centered on consecutive dual vertices share the
crossed edge. On the two sides of the arc join the respective
endpoints of consecutive crossed edges around that face. For
opposite edges of a face these joins use the two remaining edges.
For adjacent edges one join has length zero and the other length
two. At the last face the two sides join along the three edges
other than the entering one. All the joins are unmarked by the
degree bound. This constructs a walk along the two sides to the
tip and back. On a complete circuit the endpoints on each one side of the
circuit are connected to one another in the same way, without
using the join at a tip.

It follows that for all primal stations $x,y$ simultaneously
\begin{equation}\label{walldistance}
 T(x,y)=T_0(x,y)+\sum_{Q\text{ complete separating }x,y} H_{m(Q)},
\end{equation}
where $m(Q)$ is the side length and separation means that just
one endpoint is strictly inside. Indeed every walk pays each
separating toll. Take a base minimizing walk, which exists by
integrality. Remove any crossing of an arc by the zero-cost
detour. For any two successive crossings of the same complete
square, replace the walk from just before the first to just after
the second by the join on that side. These changes introduce no
new marked crossings and never increase the base cost. They
terminate since the number of marked crossings decreases. The
remaining crossings occur exactly once on each separating circuit
by parity. This proves \eqref{walldistance}.

At a fixed point $x$ the number of size-$m$ squares enclosing it
is at most $m^2$. Thus almost surely finitely many complete squares
enclose it. The sum of their tolls has finite moment of each
order $1\le s<5$ by the $L^s$ triangle inequality, since
$\sum_{m\ge4} m^2 H_m p_m^{1/s}<\infty$. This proves the
neighbor moment claim. It also gives agreement of the limiting
shapes in probability and mean with the bounded useful base law,
since the excess is bounded by the sums at the two ends. The
strict curvature of this shape follows from
Corollary~\ref{cor:elementary} for the base costs.

\step{Every bounded escape test passes}
Fix an integer $r\ge1$. Delete primal edges crossed by marks
of types $m>2r+2$. Every starting vertex can reach distance
$r$ in maximum norm using undeleted edges. Otherwise its reachable
component would lie in the open square. The duals of edges leaving
the component form a nonempty finite graph with even degrees,
since membership in the component changes an even number of
times around each primal face. This graph contains a cycle. It
lies within distance $r+1$ of the start, whereas any cycle of
the deleted edges in the dual has side greater than $2r+2$.
This is impossible. A simple path stopped at the boundary uses
at most $(2r+1)^2$ edges, each of cost at most
$1+\max_{4\le m\le 2r+2} H_m$. The same bound holds in reverse.
Since $U_R=0$, the variable $Z$ has bounded support for every
fixed $r,R$.

\step{Strict linear loss}
The base costs are useful. By the exponential lower deviation
in the proof of Proposition~\ref{prop:oneblock}, the random
cost grows at least linearly with a uniform positive rate,
except with exponentially small probability. In (Q) condition on a blank face with four successes.
Under this law all costs vanish. The conditional
best cost is $O_{\PP}(1)$ at fixed collar size. Prescribe a
shortest lattice path and make all free incident faces blank
with four successes. The finitely many edges affected by frozen
cells cost a tight amount, since their costs are finite and a
blank cannot form a mark. Moreover $b(d)=0$ for every direction
in \eqref{onelimit}. Take $p=0$ and $\lambda=1$ in
\eqref{oneblock}, using the same deviation bound. This proves
both versions of the strict test.

\step{The two limits}
Under $\nu$ the sum of tolls on complete squares enclosing a
fixed point even has finite fifth moment since
\[
              \sum_{m\ge4}m^2 H_m(2^{-4m}p_m)^{1/5}<\infty .
\]
The union bound at the $O(n^{5/3})$ possible ends in any compact
in moving coordinates makes the extra term in \eqref{walldistance}
uniformly $o_{\PP}(n^{1/3})$. Apply the base limit and interpolate.
Under $\mu$ take $n_m=\lfloor H_m^3\rfloor$. In a fixed compact box of starts
of positive area in the moving coordinates retain at least
$c n_m^{5/3}/m^2$ size-$m$ square placements with disjoint
boundary data. Indeed a smaller box contains this many disjoint
squares by a grid of mesh $2m+2$, since $m=o(n_m^{2/3})$.
The probability none is complete is at most
$\exp(-c n_m^{5/3}p_m/m^2)\to0$. Use an interior primal point
as start with a common distant terminal later by order $n_m$.
Any shortest path to the terminal leaves the complete square
by an edge of cost at least $H_m$. At the first station just
outside it the score to that terminal is therefore better by
at least $H_m$. Both stations are within $2m+2$ of one another.
All tested pairs lie in one fixed compact in $\D$. Their scaled
separation tends to zero, their centering difference is $O(m)$
and their height difference after scaling stays bounded below.
This contradicts tightness for continuous limits.

\step{Any fixed number of observations}
If at most $k$ cells are read then
$2^{-k}\E_\mu\Phi_u\le\E_\nu\Phi_u\le 2^k\E_\mu\Phi_u$
by the product density bound. The conclusion still holds for
independent randomization or adaptive choices. Expose a fresh
cell whenever one is first requested, using at most $k$ draws.
Thus even a family of vanishing tests, each with its own fixed
bound on the number of draws, gives identical answers for the
two laws. This proves the claimed impossibility.
\end{proof}

\step{Why a prescribed exit face does not repair a fixed box}
There is also a direct failure of necessity for the conditional
median tests in \texttt{CRITERION-neon.md} and
\texttt{CRITERION-astra.md} (18:41 versions). Work under
the convergent law $\nu$. In any fixed rectangular box about
the start, consider paths confined to the box reaching its top
face. Across the first level above the start, cover the entire
width by a horizontal dual segment, extending past each side.
Its length $L$ is fixed. Prescribe the $L+1$ consecutive labels
on the bottom side of a size $m$ square, $m>L$, which mark the
segment. The probability is $(q_m/2)^{L+1}$. Every such upward
path must then pay at least $H_m$. At $u=H_m/2$ the weak fifth
test for this escape costs at least
\[
                    2^{-5}m^4 q_m^{-4m}(q_m/2)^{L+1}
                            \ \longrightarrow\ \infty .
\]
The other term in either proposed signed variable cannot cancel
this lower bound. The positive part of a conditional median
of a nonpositive crossing score is zero, and subtracting a
fixed finite median before taking the positive part gives a
bounded variable. Thus even testing every sufficiently large
\emph{fixed} box rejects this convergent law. In the plane an
incomplete arc has a free detour along its sides. A time face
can require an artificial crossing of the arc. The free exit
to the entire boundary at a fixed distance has the opposite
defect just proved, missing a complete circuit of larger diameter.
