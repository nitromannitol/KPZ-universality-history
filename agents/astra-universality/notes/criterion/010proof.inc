
\section*{Conventions and proof of the criterion}

This is a criterion for an elementary class of local rules. The
classification below is part of its proof. In particular, it
restricts both the allowable motion and the law inside a cell.
Section~\ref{sec:spde} treats Gaussian forcing.
Section~\ref{sec:ordered} extends the test to local updates by
comparison, internal states and finite networks. We use
\citet[Definition 10.1 and Theorem 10.9]{DOV} for the normalization
of $\DL$. In the necessity statement one may try any finite constants
in place of $f(v),f'(v)$. For lattice paths grid stations are the
ends of edges. Grid evaluation is extended by interpolation affine
in each of the four coordinates separately on unit boxes, with zero
assigned to infeasible grid entries before interpolation.

\begin{proof}[Proof of the theorem on page one]
\step{The lattice geometry}
Planarity means that elementary segments meet only at common
endpoints, with no site inside an edge. Connectivity refers to
the underlying undirected graph. Translations preserve all allowed
moves. Use unsigned generators first, identifying a vector with
its negative. Take two nonparallel generators $g_0,g_1$, which
exist by connectivity. They form a basis of $\Z^2$. Otherwise
write a site outside their integer span in this basis and subtract
the integer parts. The resulting lattice site is $r g_0+s g_1$
with $0\le r,s<1$, at least one positive. Neither can vanish by
the interior-site restriction. But the edge from zero along $g_0$
then intersects the edge from the resulting site along $-g_1$
in both interiors. This is impossible. Any third generator cannot
be parallel to an existing one, again by the interior-site
restriction. Applying the basis assertion to each pair shows that
the third generator has both coefficients in $\{-1,1\}$, creating
a triangle. Thus there are exactly two.

For directed motion orient the two generators in increasing time,
order them by their spatial velocity and use the linear map $L$
sending them to $(0,1),(1,1)$ in that order. The interior velocities
are those strictly between their two velocities. For reversible
motion map them, in a suitable order and with suitable signs, to
the coordinate unit vectors, choosing positive determinant and
positive time component for the direction of travel. Use the plane
convention for the reversible assertion on page one. The strip
versions in generating coordinates are in Theorem~\ref{allfpp}.
Both maps preserve the full lattice.

\step{The law in generating coordinates}
The transformed directed speed $w$ belongs to $(0,1)$. Association means that any two bounded increasing functions of one pair have nonnegative covariance. For absolute
exponential moments, Corollary~\ref{assoc} applies to associated
pairs. In its test the strict inequality in
\eqref{law} can replace the long path test. If using the balance
alternative, the independent shift gives Definition~\ref{orient}
by the last construction in Section~\ref{sec:product}, and
Theorem~\ref{product} applies. It already implies nonsaturation,
so the direction exclusion is redundant in that alternative.
The shape conclusion in the associated case follows from
\citet[Theorem 38.2 and Section 41.3]{M}.

For a common reward remove the deterministic step bonuses,
whose sum is a linear function of the total displacement. The
tail test on $B$ implies all adverse moments of order below five.
The nonsaturation criterion is unchanged by the bonuses. Under
these moments, in the maximum case it agrees with exclusion of the
closed oriented site cone by \citet[Theorem 2.10 and Remark 2.11]{GRS},
as checked in \citet[Sections 41.3 and 45]{M}. Indeed a bounded upper
endpoint allows a shift to one and the limiting score is strictly
below it exactly off the indicated set. A constant common reward
would be excluded in either rule. The homogeneous theorem on page
one of \citet{M} gives the conclusion. In the absence of an
upper envelope use Theorems 51.1 and 66.2 there for the
equivalence with the two tails and the curvature condition.
Even without that range, an adverse tail that fails the test
precludes a continuous field limit. We give the direct argument
below. For reversible edges use Theorem~\ref{allfpp} under its
atom condition.

\step{Returning to physical time}
Write $L(v,1)=(\gamma w,\gamma)$, $L(1,0)=(a,b)$, $d=a-bw$.
Then $\gamma>0$, $d=\det(L)/\gamma>0$. Use tildes in the new
coordinates, including any step bonuses. The appropriate conversion is
\begin{equation}\label{changebasis}
 \begin{gathered}
 f(v)=\gamma\tilde f(w),\qquad
 f'(v)=b\tilde f(w)+d\tilde f'(w),\qquad
 f''(v)=d^2\tilde f''(w)/\gamma,\\
 H=\gamma^{1/3}\tilde H,\qquad A=\gamma^{2/3}\tilde A/d .
 \end{gathered}
\end{equation}
Indeed $w'=d/\gamma$ and $\gamma'=b$. A physical transverse
displacement $z$ gives transverse displacement $dz$ and a time
shift $bz$. Use duration scale $\gamma n$ in the new coordinates,
rounding it if necessary. The time change in scaled arguments is
$O(n^{-1/3})$ on compacts. On grid arguments the centerings agree
by the first two identities. For interpolation, every corner changes
the new arguments by $o(1)$ and the linear centering interpolates
exactly. Tight uniform moduli on slightly larger compacts thus give
the same convergence. The same reasoning with $L^{-1}$ transfers
any purported continuous field limit back to the grid for testing
necessity. A positive change of units preserves all the local
continuity tests.

\step{Direct necessity at a paid site}
For departure payments use a box of starts, as in
Theorem~\ref{allfpp}, and a distant common terminal. At a start
with $\eta<-u$, each successor has another parent, one station
from the given start. If both other parents have rewards in a
fixed bounded interval of positive probability, their better score
exceeds the given score by at least $u-C$. Indeed compare through
the better of the two successors and allow $\log2$ for combining
two terms. Step bonuses are bounded. The events on a separated
sublattice are independent with probability at least
$c\PP(\eta<-u)$. The same count as in Theorem~\ref{allfpp}
gives the necessary test at $u=\epsilon n^{1/3}$.
Reverse for arrivals.

\step{Isolated events}
Continuing to wait past an event is allowed. Gains attach only to
using an event. Count marks from the starting time inclusive to the
final time exclusive. The integer-lane rule is the arrival update
at the marked station. Any entering jump from distance greater than
one would cross a waiting lane, so only the two neighbors are
possible. With central gain $c>0$ and gains $r_\pm$ for jumps of
increment $\pm1$, subtract $(r_+-r_-)/2$ times net displacement.
Divide the scores by $c$. The resulting rule has gain one for a
stay and $(r_++r_-)/(2c)\in[0,1]$ for either move. Scale time by
the rate $\lambda$ of each independent clock. The reachable interior
is $|v|<\lambda$, since the successive first rings needed to move
outwards give a Poisson count in each direction.

On the real line paths are absolutely continuous, so an isolated point
earns its mark only on a visit. If $L_0$ is the finite strictly convex
running cost, write $L_0(x+y)-L_0(x)=a(y)x+b(y)$. Comparison of two
successive translations shows $a$ is additive. It is continuous by
evaluation at $0,1$. Thus $a(y)=c y$, and subtracting $cx^2/2$
from $L_0$ leaves a continuous function with constant increments.
It is affine and $c>0$. Remove the resulting linear score terms
and divide scores and marks by $c$. This gives the quadratic kinetic
rule. Every real velocity is reachable.

In both cases arbitrarily many profitable visits in a bounded region
have positive probability. On lanes wait through as many rings as
desired at the start before making the required jumps in the remaining
time. On the line, for a fixed number of visits place disjoint small
boxes in order along the straight segment, with every mark above a
fixed positive threshold of positive probability. Make the boxes
small enough that straight joins cost at most one more in total
than the original segment, by continuity. Requiring a suitable mark
in each box has positive probability. In particular the best
compatible score has unbounded support. The number of marks in
a bounded cell has all exponential moments, and the possible earnings
from that cell are bounded by a constant times that count.

Use \citet[Theorems 38.2, 40.2 and Section 41.3]{M} for these
normalized rules, with the application to the global Burgers solution
in Section 42 there. To specify the grid for continuous time use
integer stations and integer times in the normalized variables
and interpolate back. For the lane rule put zero at unavailable
grid pairs when interpolating. After the time change use velocity
$v/\lambda$ and multiply the normalized height unit by $c\lambda^{1/3}$
and the space unit by $\lambda^{2/3}$. On the real line take
$\lambda=1$. The shape is $c\lambda$ times the normalized shape at
$v/\lambda$, plus the removed affine term. This proves the claim.
\end{proof}
