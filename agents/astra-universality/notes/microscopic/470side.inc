
\section{Changing the data at two selected positions}\label{sec:sidetest}

We continue under the assumptions of Theorem~\ref{fifthsize}.
The problem here is that the translation between two arrays may
be chosen using both of them. For example, after the exchange of
two rectangles one wants a bound on paths crossing their lateral
edges many times. The bound for a prescribed translation has a
small failure probability. A union bound over translations need
not be useful. We give an estimate which uses that probability
directly.

Use integer $r\to\infty$ and the coordinates
\[
     u=(s-t)/r^3,\qquad y=(x-z-v(s-t))/r^2
\]
at a point $o=(z,t)$, where $(x,s)$ is a physical station and
row. Take one or two independent experiments of
Proposition~\ref{nearUI}. We sum over points counted in $N_b$
in the first case or pairs of points counted in the respective
$N_b$'s in the second case. We can use their translates by at most
one station as centers, with bounded multiplicity. Write $\mu$
for the expectation of this counting measure and $\limsup_*$ for
the upper limit first as all durations and all initial separations
tend to infinity, then as $r\to\infty$. The directions and laws
are the same in the two experiments. There is no restriction on
the ratios of the two durations or of the two separations. One
may also sum over boundedly many choices of the initial pairs.

\begin{lemma}\label{lateral}
For each $A\ge2$ and $\epsilon>0$ one can take $D_0<\infty$ so
that for any fixed $D>D_0$ the following holds. At any prescribed
center or pair of centers let a test have conditional failure
probability at most $p$, fixing all rewards except those in the
respective sets
\begin{equation}\label{sidebox}
                  |u|\le A,\qquad D_0\le |y|\le D .
\end{equation}
Any additional randomness used in the test is independent and
integrated in this probability. Then
\[
             \limsup_*\mu(\text{failure})\le\epsilon+C p,
\]
where $C\le C_{A,b,\epsilon}(1+D)^5$ with the other parameters
of the experiments fixed. In particular there is no requirement of simultaneous success
over the centers of a unit box.
\end{lemma}
\begin{proof}
We describe three applications of Proposition~\ref{nearcount}
in a single experiment. They will give a cover by events which
ignore \eqref{sidebox}. Each application can discard a set of
arbitrarily small expected count. Indeed stop with $h_N$ between
a prescribed sufficiently large number $h$ and a fixed multiple
of it, using \eqref{stepbounds}. For $l$ large, absence of a
comparison on the last $l$ steps for \emph{some} near subfamily in
a counted cell has probability at most $Ce^{-cl}$. Use uniform
integrability at the original threshold $b$. A boundary comparison
can be discarded by Corollary~\ref{bothfar}, since the maximal
duration being tested is bounded for each fixed $r,l,h$. In the
case of two experiments multiply the discarded expected count by
the other bounded mean. In each use we fix $l$ before increasing
$r$.

\step{A wall}
First take $h=C_A r$ sufficiently large compared with $r$.
Use a grid of rectangles of dimensions $r^3,r^2$ in time and
moving position, and assign each center to its rectangle $Q$.
On one of the comparisons, the near family giving the counted
point can be restricted to the fit there with score at least
$-2h_N$. We need a restriction with \emph{bounded} loss. Apply
the comparison assertion to the subfamily that leaves a wall,
as follows. For every index on the last $l$ steps the fitting
time interval includes the times within $(A+2)r^3$ of the middle
time of $Q$, by \eqref{fifthsizecon}, increasing $C_A$ if needed.
The allowed widths $L w_i$ there are at most $C_{A,l}r^2$,
since $L\in\mathcal I_M$. Put a wall on each side of $Q$ at
moving distance $D_0 r^2/2$ from its middle position throughout
these times. Choose $D_0$ so large that every fit stays strictly
inside the walls and \eqref{sidebox} lies outside them.
If the subfamily leaving the walls had normalized score at least
$-b-2$, it would itself have a comparison and hence a nonempty
fit. This is impossible. We have used the count with threshold
$b+2$. The subfamily staying inside consequently has normalized
score at least $-b-1$, using $1-e^{-2}>e^{-1}$ for sums.
Wall restrictions concern both members of a pair, including the
two ends of an extra move.

\step{The exterior event}
Next take $h=C_{A,D}r$ large enough that the refill region $E$
of Corollary~\ref{ordinarytransfer} contains the whole of
\eqref{sidebox} for every center of $Q$, as well as $Q$ with
margins at least $r^3,r^2$. This is possible with
$C_{A,D}=C_A'\sqrt{1+D}$ by \eqref{fifthsizecon} and the
rounding margins in Proposition~\ref{testtransfer}. Use the
exterior event in that corollary. Each grid element there admits
at most $C_{A,b,\epsilon}(1+D)^{5/2}$ choices of $Q$ by
\eqref{stepbounds}. Thus we have
pairs $(Q,E)$, with events $B_{Q,E}$ off $E$, satisfying
\[
                      \sum_{Q,E}\PP(B_{Q,E})\le C .
\]
Unless discarded, each counted point requires at least one such
event. In particular this step can be taken at a larger scale
than the one used to choose the walls.


\step{Counting inside the walls}
Finally take $h$ fixed sufficiently large for threshold $b+1$.
The subfamily staying inside has an ordinary comparison at
dimensions bounded independently of $r$. All its testing boxes,
including the fine refill region $E'$, now lie in $E$, inside
the walls. Use the two prescribed endpoints of each path as before
and impose the walls on the entire optimization, at the times
where the walls were specified. The two unrestricted values
in the normalization can only go down. The anchors in the proof
of Corollary~\ref{ordinarytransfer} still satisfy
\eqref{anchorzero} in this problem. Indeed the fitted paths in
the subfamily already respect the walls, so their score gives the
same lower estimate after specifying the anchors, dropping
restrictions only within the permitted region.

Lemma~\ref{force} applies to this problem. All its lower links
and local tests fit inside the walls since their sizes are bounded.
The upper bounds by attaching to the anchors still apply to all
permitted paths, including the pieces between visits to $E'$.
The disjoint comparison uses the same restriction on both lists,
and after splitting the copies one keeps that restriction. Both
the disjoint prefix cost and the half-mass assertion thus have
exactly the same proof. Define $B'_{Q,E'}$ by the conditional
probability test of Corollary~\ref{ordinarytransfer}, now in the
problem with walls. This event ignores every reward in
\eqref{sidebox} for every center in $Q$. Conditional on any data
off $E$ one has
\[
                \sum_{E'}\PP(B'_{Q,E'}\mid E^{\rm c})\le C ,
\]
where conditioning on $E^{\rm c}$ means fixing the data there.
Indeed for each fixed comparison index and allowance the
disjointness drops have intersecting time intervals, and at each
time the same walled path measure is tested by all the spatial
windows. This bounds the number of successful refills in any
single sample. Integrate over the independent data in $E$, using
$E'\subset E$ and the lower bound $p_{\rm force}$. Sum over
the bounded lists of indices and allowances. Each $E'$ permits
only a bounded number of individual centers since this last scale
is bounded.

For each possible center we can now use the product of the two
indicators of $B_{Q,E}$ and $B'_{Q,E'}$. The sum of their
expected products, with all multiplicities just described, is at
most $C$. In two experiments use independent such covers and
multiply their totals. For each specified pair these indicators
are measurable off the two sets \eqref{sidebox}. The probability
bound $p$ can therefore be used before summation. Including all
discarded counts gives the lemma.
\end{proof}



\subsection{Upper bounds across a change}

We henceforth use the two groups of Section~\ref{sec:farshift}
with \eqref{startaspect}, and sum only over eligible centers for
a fixed $b_0$, or pairs of them. Thus $\mu$ for these selections
is dominated by a bounded sum of the measures just considered.
At each center use a fresh row of independent rewards $P_x$
as in Corollary~\ref{extrafresh}. Dependence of these extra rows
between different summands is immaterial. At the central time
allow the ordinary link or an extra move $e\in\{-1,0,1\}$
before paying there, with additional score $P_x$ from station $x$.
For $|x-z|\le2$ allow also the move with an additional score
$B+|P_z|+|P_{z+1}|$ for any fixed $B\ge1$. We call these the
enlarged choices. Take the plane correction $-me$ if needed
when summing separately centered pieces. Either sign convention
for this bounded correction is harmless in the upper bounds.
For sums each option occurs only once. Bounded duplications at
this row cost only a constant.

In the rest of this section positions, times and scores on the
local interval use the units $r^2,r^3,r$. To make clear which
terms are scaled we write the original scores $M_J,L_J,U$ in
physical units. Put $c_o=U(t,z)$. We say estimates hold with
small exception if their failure has $\limsup_*\mu$ less than a
prescribed $\epsilon>0$, with constants allowed to depend on
$\epsilon$. All the estimates apply to either member of a pair
with the same convention on errors.

\begin{lemma}\label{outerprice}
With small exception, the full group values in an old sample
allowing the enlarged choices are at most $M_J+C$ in physical
units. For any fixed $D\ge1$, at $|u|\le10,\ |y|\le 10D$ the
prefix including offers and the suffix, with the enlarged choices
allowed on either part when in its time range, are bounded above
respectively by
\[
               M_J-c_o+C\sqrt D\,r,\qquad c_o+C\sqrt D\,r .
\]
The score of a piece between any two such stations, without
spatial restriction and allowing the same choices, is at most
$C\sqrt D\,r$. The constant is independent of the fixed $D$.
\end{lemma}
\begin{proof}
First omit the extra choices. Use a comparison as in the proof
of Lemma~\ref{outercaps}, this time stopping at $h=C_*\sqrt D\,r$
with fixed sufficiently large $C_*$. The expected exception can
be taken arbitrarily small by taking the fixed number $l$ of
final steps large enough, by Proposition~\ref{nearUI} and
Corollary~\ref{bothfar}. At the comparison the earlier and later
anchors of Corollary~\ref{ordinarytransfer} are outside the
testing time interval and their open lower links to and from
every indicated station cost at most $C_l h$ by
\eqref{fifthsizecon}. In particular this construction gives upper
bounds on the two parts with the pin $c_o'$ equal to the suffix
of the first path at the later anchor. Indeed one obtains the
prefix bound for any group by appending this suffix, and the
suffix bound by using the first single start without its offer
and its earlier anchor, as in \eqref{endcaps}. Include or omit
anchor payments consistently using the absolute reward bound
at this comparison. Applying the bounds at $o$ gives
$|c_o'-c_o|\le C_l h+b_0$ by eligibility. This argument works
also on any fixed box in physical coordinates, taking $h$
sufficiently large and fixed, then sending the experiment
durations and separations to infinity.

For the first assertion use Corollary~\ref{extrafresh} outside a
sufficiently large fixed physical radius. On the remaining fixed
interval the just proved prefix and suffix bounds apply in
physical units with bounded errors. The fresh row payments there
are bounded with small exception by independence and bounded
expected count. The finitely many terms thus give the asserted
upper bound, paying also for their number in sums. Now repeat
the attachments from the first paragraph with no choice used
in the attachments themselves. For a piece with two local ends
use the earlier and later anchors of the same single start.

To justify this last argument and the suffix bound, the first
assertion is also available separately for both single starts of
the comparison. In fact at the \emph{fixed} scale comparison with
$h$ large enough, join each earlier anchor to $o$ and then to its
later anchor. By \eqref{anchorzero} and the open lower links both
single-start scores through $o$ are within a fixed constant of
their own optima. The use of either anchor payment and of the
payment at $o$ is covered by the absolute bound there. Thus
$o$ is eligible for these two singleton groups with a possibly
larger fixed threshold. Use Corollary~\ref{extrafresh} at this
threshold, and the fixed-box prefix and suffix estimates for
the remaining larger but bounded interval. All applications use
only boundedly many possible pairs. This proves the lemma.
\end{proof}

