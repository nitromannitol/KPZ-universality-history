
\section{Comparison at selected positions}\label{bmatch}

Use the groups and selection of F, Sections~6--7.
The ordinary experiment has duration $T$ and terminal
$a$, the shortened experiment from an identity of
length $T+1$ with terminal $a+1$. Allow \eqref{bfloor}
and use the same floor on an independent fresh
row of pairs. In the enlarged choices, replace the
upper surrogate $U_x$ of F by $V(x)$ for this row,
so at the center the extra upper choice is
$2B+1+V(z)+V(z+1)$, with $B$ the fixed area
cutoff. This covers the whole square of offers
$[-2B-1,2B+1]^2$ and all unmarked choices.

When comparing two experiments all exchanges are
on the original pairs, also in the fresh row, and
the receiving floor is applied after the exchange.
This convention permits entirely different durations
and floors.

\begin{proposition}\label{bmatchprop}
\proved F, Corollary~4.3, Proposition~5.1 and
Proposition~6.1 hold with these conventions. The
two experiments in the last assertion may have
different floors satisfying \eqref{bfloor} at
their respective durations.
\end{proposition}
\begin{proof}
\step{Transfer and separation}
For the transfer use Proposition~\ref{bpair},
including its exponential estimate and uniform
integrability, and Proposition~\ref{bvalues}
at both ends as in F, Corollary~4.3.
In M, Corollary~60.3 one uses boundedness in
probability of payments on a fixed box about
the prescribed terminal, which holds also
without moments. In particular on counted centers,
for each fixed finite box, even the largest
\emph{individual} magnitude there before flooring
is bounded in probability for the expected count.
One can see this by stopping at a fixed height
large enough to include the box in the region
ignored by the exterior event. Discard the small
exception by the comparison estimate and uniform
integrability, and multiply the sum of exterior
probabilities by the tail probability in that
fixed region. The analogous fresh assertion
uses independence directly.

F, Lemma~5.2 applies to the actual scalar update
at a fixed floor, using the simultaneous positive
trial of Lemma~\ref{bbasic}. The upper tail M,
(61.1) in the upper limit follows from the
ceiling and walk estimates of that lemma and
Proposition~\ref{bvalues}. At length $d$ the
coefficient of the excess over $\epsilon_0 d^{1/3}$
vanishes at each fixed $\epsilon_0>0$ by the
weak fifth tail of $V$. All estimates apply
when $d\le C T$ with \eqref{bfloor}, as checked
in the proof of Proposition~\ref{bpair}.
For the lower links and the local forcing at
a fixed number of scales use Lemma~\ref{bslab}
and the forcing argument at ordinary comparisons
in Section~\ref{bcount}. Indeed the probability
of any of \eqref{bthree} exceeding a fixed
positive multiple of $d^{1/3}$ in an enlargement
of volume $O(d^{5/3})$ vanishes, and failure of
a conditional $.9$ test costs at most ten times
the unconditional failure probability. Fixed
common walls give the same argument when the
required tests and links fit inside, by restricting
both families in N, Section~5, as in F, Section~2.
The prices at the two faces in F, Proposition~5.1
are fixed separately. Thus all the tests in both
parts of its proof apply. This proves the asserted
separation and disjoint-pair estimates.

\step{An extra move far from the center}
Apply the proof of M, Lemma~62.2. At ordinary
comparisons use half-open links, the exterior
events and comparison estimate of
Proposition~\ref{bpair}. At the two boundary
comparisons use Proposition~\ref{bvalues}
for the increments. The lower tests at the pin
at distance $d$ and at the full length use the
moment with replacement in Lemma~\ref{bbasic}
and Q, (3.2), with additional failure probability
$O(d^{-5})$ or $O(T^{-5})$. Thus the outer price
bounds hold with $Q=h^{1+10g}$, $g=10^{-6}$,
and the same local tests are permitted. The
uniformly bounded averages over refill radii
cost only a constant, since all tested rectangles
about a center fit for every permitted rounding.

We give a replacement for M, Lemma~62.3.
The two stations $z,x$ in a violation are
separated by at least $h^2$ and at most
$4h^{2+10g}$. Both $t,T-t$ exceed
$\ell=\lceil h^{1.1}\rceil$ by reach and
the aspect bound on the starts as in that proof.
In its larger testing boxes of volume
$O(h^{5+30g})$ exclude two disjoint supports
from \eqref{bthree} of size above $h^{.9}$
within distance $5\ell$ in both coordinates.
This costs at most
\[
                   C h^{5+30g}\ell^2 h^{-9}.
\]
The last $\ell$ prefix layers leading to $x$
and first $\ell$ suffix layers from $x+e$ use
disjoint rows. On at least one side all relevant
values of \eqref{bthree} are at most $h^{.9}$.
Here include all reachable cones out to that
distance with three spare columns. For either
such side and any length
$h^{.94}\le d\le\ell$ we have the two chord
bounds of Section~\ref{bswitch} on its subarcs,
the lower one for lengths comparable to $d$ and
compact interior speeds, with error
\[
                            C d^{1-\nu}.
\]
Indeed use the local proof there on the scale $d$,
with $h^{.9}<d^{.998}$ in place of $b_r$. The
tests are local by using the failure of a chord
estimate on rows with the indicated bounds
in the reachable cone. For the lower bound the
short trials from each end and the middle
crossings stay within this cone for the chords
from the inner end, allowing a fixed margin
at the outer cut. Equivalently require the same
bound on all stations within moving or physical
distance $2\ell$ of $x$ on each side, including
the unused portion of these rows. Their union
still fits the $5\ell$ test. A union over all
lengths and stations costs only a polynomial
factor on a rapid error.

At length $\ell$ test the upper bound with a
fixed finite set of labels as in Q, (2.3).
A velocity outside a fixed compact interior
interval gives a centered loss at least $c\ell$.
Adding the other two pieces costs at most $2Q$
over the ordinary group score by M, (62.3)
in the notation of its outer price bounds.
Specifying the cut costs $O(\log h)$. This
excludes these velocities since
$Q=o(\ell)$ and the violation has loss at most
$h^{.93}+O(1)$. On the retained pieces we
descend from $d=\ell$ to $\lceil h^{.94}\rceil$
by replacing $d$ by
$\max(\lceil d^{1-\nu/4}\rceil,\lceil h^{.94}\rceil)$,
stopping on reaching the latter target.
The number of steps is bounded absolutely.
If the speed of the $d$-piece is interior
with label $p$ near $m$, comparison to the
lower bound at the same ends gives
\[
             P(p')-p'y'\ge P(p)-p y'-C d^{-3\nu/4}
\]
on the shorter piece adjacent to the free move.
Indeed the longer piece can be replaced without
changing that move. Apply the upper bound at
$p'$ on the shorter piece and at $p$ on its
complement. Each violating pair of specified
stations loses at least $d^{1-\nu}$ in its
aggregate by increasing $C$. As in
\eqref{bspeed}, the fraction lost is exponentially
small after summing the polynomial number of
choices. At the first step the same calculation
from the plane $m$, using the outer bounds
instead of the longer piece, gives an error
$O(Q/\ell+\ell^{-\nu})$ for the speed of the
$\ell$-piece. Thus the labels stay close to
$m$ and the velocities stay in a common compact
interior interval by Lemma~\ref{bholder} as
in Section~\ref{bswitch}.

At the last duration change the inner end by
one at cost $O(h^{.94})$ using the lower bound
and the upper estimate just as in the last
change in Section~\ref{bswitch}. This erases
the jump, giving a through value at $x$ or $x+e$
within $h^{.95}$ of the group value. This proves
the required version of Lemma~62.3.


\step{The remaining tests}
The subdivision and motion tests after M,
Lemma~62.3 apply as checked in F, Section~6,
using the walk estimate on $V$ and the upper
ceiling at $\epsilon_0 s$ for a part of length
$s^3$. The uniform exponential estimate for that
ceiling follows from the pressure comparison
at the lower floor and the ceiling argument
used in Proposition~\ref{bpair}. Thus the
exception $O(h^{.08} m_0^{-3})$ for
$m_0=\lfloor h^{.118}\rfloor$ and the last
conditional estimate $O(h^{-.019})$ with
F, Lemma~5.2 hold as there. The fresh version
uses $\sum_{k\ge1}\PP(V>k^{.46}/2)<\infty$.

Use the exterior events with walls for M,
Lemma~63.1. The half-open attachments to the
anchors and the far bound now give M, Lemma~63.2,
as in F, Proposition~6.1. At a fixed scale
one can impose an absolute bound on each old
payment as in the first step of this proof.
For the upper tests in M, Lemma~63.3, every
deterministic transfer of the raw pairs gives
the product law before applying the receiving
floor. In its fixed scaled region only the
upper surrogate on a fresh row is needed. Its
maximum is $o(r)$ with vanishing exceptional
count by independence and $O_D(r^2)$ stations.
Thus the same estimates hold for the pieces
between cuts, including the bounds for exterior
excursions. For the modulus on old samples,
on any fixed enlargement at fixed $r$ we can
discard all clipping by the transfer just
proved, taking durations to infinity first.
For its probability in the local comparison
one can do the same on a deterministic enlarged
box under the product law. Use
Proposition~\ref{bvalues} for the resulting
original field. The passage from the bounded
box to the full kernel in M, Lemma~63.3 uses
the transferred lower links and the already
verified upper penalty. These arguments also
apply to the preliminary proof of M, (64.1)
using the disjoint prefix and fixed scale.

For the change along the four lines, perform
the operation in F, Proposition~6.1 on the
original arrays. Generate independently of
the fresh pairs, with the same bounded output
density $C_*$ at prescribed centers. In particular
use the uniform choice from the proposed lists
there, with the identity allowed for a list
which does not fit. Existence of a suitable list
is used for the success probability and does
not prescribe a selection by fresh values.
At each fixed $r$ the changes read only a
finite region and use conditioned independent
trials of probability at least $p_0$ as in F.
Thus on that region we may require, with
vanishing exceptional count as the durations
increase, that all old and proposed individual
magnitudes are below the smaller of the floors
in magnitude. For the old data use the transfer
of the first step. For proposals there are
finitely many tubes at fixed $r$ for a specified
pair of centers. Generate independent proposals
for all of them. Each has bounded density
relative to the product law on its sites, with
a bound allowed to depend on $r$. Sum their
tail probabilities times the bounded expected
count. This argument applies also to the finite
list of possible integer stations of an anchor,
or to the predetermined grid version in F.
The operation and the exchange are still defined
on every input without these restrictions.

It follows that the lower crossings and
attachments used in F can be made exactly
as there on the common data. For the old
upper tests use the estimates just verified,
and for the new upper tests on the tubes
use the corresponding bounded densities on
original data as in F. Hence the old exterior
profiles, the estimates for lines and the
applications of separation with separate offers
in M, Section~64 are available. The middle
piece of a passing path reads the same data
in assignments with the same second index.
The tail exchanges on the common bands thus
preserve the pair score and multiplicities
exactly. Applying the last step of F,
Proposition~6.1 proves the assertion.
\end{proof}


