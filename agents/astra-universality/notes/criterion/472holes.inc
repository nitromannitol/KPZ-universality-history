
\subsection{An input test for arbitrary charges inside zero circuits}
\label{sec:filled}

The test (E) works for much more than prescribed squares.
The charges below can be arbitrary local functions of the inputs,
including dependence between the base costs and the charges. Their
size need not have a positive moment.

\begin{theorem}\label{thm:holes}
On the square lattice take i.i.d.\ finite nonnegative useful
base costs $\tau_e$, with independent auxiliary cells allowed.
Compute new finite costs $\tau'_e\ge\tau_e$ by a translation-invariant
function of a bounded input neighborhood. Require that each changed
edge lies inside a simple circuit of base zero edges, with the
open edge strictly inside and its ends allowed on the circuit.
For example, it suffices that both faces incident on every changed
edge have all sides of base cost zero. Then in the plane
\textup{(R)} and \textup{(Q)} hold and the following are equivalent.
\begin{enumerate}
\item The landscape limit holds in at least one direction.
\item The first limit in \eqref{windowtest} holds, equivalently (E).
\item The landscape limit holds in every direction, jointly
with the base field in the same units for each direction.
\end{enumerate}
In particular Theorems~\ref{thm:wall} and~\ref{prop:circuit}
are covered by the \emph{same} signed observation $W$ as in \eqref{windowtest}.
\end{theorem}

In this statement the local inputs may carry the base cost as a
coordinate on each edge, together with independent marks. Equivalently
one can locally sample the face construction above. Draw the base
costs independently, draw the two bits on each edge conditionally
on that cost using an independent uniform variable there, and draw
the face labels conditionally on the resulting bits using independent
uniform variables on faces. This gives exactly the prescribed joint
law. A certificate of bounded size such as the two faces in the
example needs only a local check. Any fixed certificate size also
works. For the example use the perimeter of the two faces.

\begin{proof}
If there are no base zero edges almost surely, the result follows
from the elementary criterion. Otherwise zero is the minimum with
mass strictly between zero and $1/2$. The unconditional cost grows
at least linearly by comparison with the base in the proof of
Proposition~\ref{prop:oneblock}. For (R) at fixed collars prescribe
a shortest lattice path, consisting of at most two straight runs.
Take a middle portion clear of the collars, with an additional
margin of more than twice the reading range plus ten. Require
all its base edges to be zero and all other incident edges
strictly positive. This event has positive conditional probability
and makes the path portion a simple zero component, with no
incident edges in that component except the path. If the portion
itself is surrounded by a different zero circuit, it could still
be charged under the general inside condition. We address this
point below.

\step{Zero components and their outer boundaries}
Almost surely every base zero component is finite. In fact the
probability a given vertex lies in one of diameter above $k$ is
at most $Ce^{-ck}$ by the base lower deviation proved above,
summing to distance $\lfloor k/2\rfloor$ and increasing constants.
Use the planar drawing of each such finite connected component,
including its edges. Fill its bounded complementary faces. Call
the resulting closed set its hull. Its exterior boundary consists
of vertices and edges of the component, and is connected by walks
along these edges. To recall this elementary plane graph fact,
a spanning tree has a single boundary walk, traversing each edge
twice. Inserting each remaining edge across a face splits the
boundary walk of that face into two walks along its two sides
by cutting at the two incident corners and adding the new edge.
This gives the exterior walk, including both occurrences of any
bridge. An isolated vertex has the constant walk.

The hulls of disjoint components are disjoint or nested. Indeed
the connected second graph lies in a single complementary face
of the first. In a bounded face its hull is contained there as
well, since the first graph together with its exterior connects
to infinity avoiding the second. If both graphs lie in each
other's exteriors, neither can enclose a point of the other's
hull. To see this last assertion the entire first hull avoids
the second graph and is connected, so lies in the face of that
graph containing the first graph. By the exponential diameter
bound, for each fixed station the probability of any containing
hull of diameter at least $k$ is at most $C'e^{-c'k}$, summing
over possible component vertices in squares of twice the diameter
and over integer diameters. Thus almost surely every containing
hull has an outermost one, simultaneously on the lattice.

Call a station exposed if outside all hull interiors. Every
outermost exterior boundary is exposed, and its edges have cost
zero also in the new rule. Indeed an open edge on it is in no
bounded face of a zero component, by maximality. Distances
between exposed vertices agree in the two rules. For any trial
between them, at each outermost hull where the trial uses
a changed edge, replace the part from first to last contact
with that hull by its exterior walk between the contact vertices.
Both contacts are on the exterior boundary by planarity, since
the lattice paths cannot pass through an edge interior. This
introduces no changed edges, removes at least one, and costs
zero. Take infima, and use monotonicity in the other direction.

\step{Completing the refilling argument}
Under the prescribed middle-portion event, any zero circuit
enclosing a middle edge must be disjoint from the entire
path portion and enclose it all. Such a circuit uses only the
remaining independent base edges, and its diameter is at least
that of the path portion, tending to infinity. The chance of one
under that event, before conditioning on the collars, tends to
zero by the hull estimate or by restoring the unused edges of
an independent base field. Thus the entire prescribed portion
has cost zero also after the change, with conditional probability
tending to one given the prescription alone. The finitely many
other edges of the trial have tight total cost given the prescription,
because the number of prescribed variables in any one of their
reading neighborhoods is bounded, each condition having probability
bounded below by a positive constant. For any such edge, conditioning
on the remote part of the prescription is irrelevant by independence.
The probability of a total trial cost above $\sqrt n$ given the
prescription therefore tends to zero. The prescription is
independent of the frozen data. By conditional expectation, for
a set of collars of probability tending to one it has a
positive-probability realization of cost at most $\sqrt n$.
This proves (R).

\step{Changing the cell law}
Here is a different proof for (Q). Use base costs and auxiliary
variables as the inputs, grouped in unit cells. Keep the conditional
law of the auxiliary variables given the base costs. Give each
base edge mass $p<1/2$ at zero, and on the positive part use
the old conditional law restricted further to $(0,B]$ where
$B$ is fixed large enough for positive probability. This is a
bounded-density change, also after grouping a bounded number
of edges per cell. The new base costs are i.i.d.

We check carefully that the requirement on the changed edges
survives this modification. For one edge fix a deterministic
finite box of cells determining its change, containing all
the base costs the function reads. Under the old law almost
surely a changed edge has a surrounding zero circuit
\emph{using just the base edges in that box}. Indeed if the
box data lack such a circuit, require every further base edge
meeting a much larger square to be positive. This has positive
conditional probability. Any surrounding circuit then has
to be outside that square. The chance of one using only
the remaining independent edges is less than $1/2$ for a
sufficiently large square by the hull bound. We would obtain
positive probability of a violation if the specified box event
had positive probability. Thus the local certificate holds,
and transfers by absolute continuity. The comparison
$\tau'_e\ge\tau_e$ and finiteness also transfer locally.
All assertions hold simultaneously at the countably many edges.

For each fixed $p<1/2$ with $p>0$ the new base is useful,
so the exposed-vertex argument above applies to it. From a
fixed vertex, passage to any selected closest exposed vertex
costs a tight amount in both metrics, since an exposed vertex
is at finite distance almost surely and the costs are finite.
Use a translation-covariant tie rule. Thus the two distances
differ by $O_{\PP}(1)$ on a specified pair, by comparison on
the two exposed vertices and both triangle inequalities.
The base time constant can be made arbitrarily small in
the prescribed direction by $p\uparrow1/2$. In fact at
$1/2$ it is zero by \citet{CT}. For any fixed nonzero integer
direction, choose a long fixed multiple giving small expected
cost per step, using convergence in probability and the
bound $B$ times lattice distance. Restrict to a finite box
large enough to retain this estimate by monotone approximation.
The finite-box mean is continuous in $p$ by conditioning on
the zero indicators, so concatenation gives the same small
upper bound for nearby $p$. It suffices to do this for the
two coordinate directions by the triangle inequality. The
positive lower bound under the original law now proves (Q).

\step{Passage to the field}
Implication 1 to 2 follows from Theorem~\ref{thm:windowtest},
since $U_{4r}=0$. Assume 2. The base incident minimum satisfies
its weak fifth test. Indeed the trial from any interior point
must pay this much and one can pack $c r^2$ independent base
tests, as for Proposition~\ref{prop:escape}. Hence the base
limit holds.

Fix $\epsilon>0$ and take the largest $i$ with
$h=2^i\le\epsilon n^{1/3}$. Cover the grid endpoints in a
fixed compact of scaled pairs by $O(n^{5/3}/r^2)$ translated
inner squares $Q_r$, $r=i^2$. This follows by the square grid
since the moving box has bounded shear and both side lengths
dominate $r$. By 2 and a union bound, with probability tending
to one every endpoint can reach its respective outer boundary
$\partial Q_{2r}$ at cost at most $h$ in the changed rule.
By the hull bound and $r\asymp(\log n)^2$, with the same
probability no endpoint belongs to a hull of diameter at least
$r/2$. Consequently from each endpoint $x$ we reach an exposed
vertex $x'$ at cost at most $h$. If the endpoint is not already
exposed, use the first contact with the exterior boundary of the
outermost hull along the indicated escape. All costs are
nonnegative. For any two such endpoints,
\[
    T_0(x,y)\le T'(x,y)
          \le 2h+T_0(x',y')\le 4h+T_0(x,y).
\]
Let $\epsilon$ tend to zero and interpolate. This gives 3,
which includes 1.
\end{proof}
