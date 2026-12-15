
\subsection{Separated tubes and covers}

In a slab of length $n$, or any fixed multiple of $n$, use a
deterministic tube, specified by an interval of lattice stations
on each row. Say that the tube carries a score $V$ between its
ends if its restricted centered aggregate for some specified
endpoint pair is at least $V$. Require separation of tubes in
their given order at every row. For each fixed $H$ and $p>0$
there is $k<\infty$ such that, except with upper limiting probability
at most $p$, there are no $k$ such tubes carrying scores of sum at least
$-kHh$, with all starting stations in $[-Hw,Hw]$.
One may choose the tubes after seeing the data.

Here are the details of the passage from Lemma~\ref{packing}.
Take $m$ large and fixed, and use consecutive slabs of lengths
$l$ equal to within one. Use a common $b$ from the longer length,
shrinking the $\delta$ of \eqref{capdef} by a factor two for the
grid. Write $\delta'$ for the resulting cell width in these
units. We can work in a large fixed spatial range in units $w$,
with arbitrarily small error after fixing $k,m$. Indeed
\eqref{simplecharge} bounds all scores from the starting window
above, so the lower bound on the sum gives a lower bound for each
one. Discarding paths that leave a sufficiently large range then
costs less than one per tube, by the diameter penalty. Specify
stations at all cuts, losing $O_{m,k,H}(\log n)$ in the sum.
We have an ordered array of cell indices, and seek the bound
$-k(H+1)h$ on the sum of the scores carried between these cuts.

Use \eqref{capdef} on each individual slab and each starting
cell, imposing also that the cap does not act for the unrestricted
variables there. In the fixed finite range the latter restriction
costs arbitrarily little in probability by \eqref{simplecharge},
taking $B$ large after fixing the range. For a given ordered array
let $V$ be its sum of absolute index steps. The probability for
this array, including nonactivation of the caps, is at most
\[
   \exp\{-c_1 km/2-a_1 V\},\qquad a_1>0,
\]
for $m$ sufficiently large in terms of $H$, then $n$ sufficiently
large. Indeed use a common $s$ from the longer length in
\eqref{capdef}, with the corresponding $b$, decreasing $c_1$
slightly for rounding. This change is valid by the same proof,
or by the ratio of the units tending to one. For every choice of
tubes use as factors the capped exponentials with the actual
restricted scores on the pieces, replacing the supremum by the
individual endpoint term. Their expected supremum of products
over the separated choices is at most $e^{-c_1 km}$. To verify
this, write each product as the volume below its factors, take
the union of the rectangles to bound their supremum, and apply
Lemma~\ref{disjoint} at each threshold tuple, using as witnesses
the specified pieces of tubes. They are disjoint in the input
coordinates since one row at a cut is paid only on departure.
In independent copies drop the restrictions and bound each factor
by its full supremum in \eqref{capdef}. This proves the expectation
claim. On the event being estimated no cap acts on a restricted
factor. Their product is at least
\[
       \exp\{-\lambda k(H+1)h/s+\lambda e_0\delta'(V-km)\}.
\]
Use $h/s=O(m^{1/3})$ and $\lambda e_0\delta'<c_1/4$.
The sum over ordered arrays now works verbatim as in
Lemma~\ref{packing}: the large variation tail is summable with
its half penalty and each small variation column admits at most
$\exp(C\sqrt{km})$ choices, by the integer partition bound there.
Taking $k$ sufficiently large proves the tube assertion.


\step{Curves on a refining mesh}
In a fixed slab choose at most $n^{1/10}$ deterministic cut rows
including both boundary rows, with maximum spacing $o(n)$. A list
of stations there is assigned the sum of the unrestricted centered
scores on successive pieces. Through prescribed entries of a list
this is the true aggregate, with no entropy cost. Maximizing over
all the lists in place of integrating them costs $o(h)$ from
bounded starting windows by speed. Use piecewise linear interpolation
on such lists in the scaled coordinates.

With arbitrarily high probability all lists from a fixed window
of score at least $-Hh$ are confined to a fixed compact set and
have bounded absolute scores in units $h$ on all sublists, by
\eqref{simplecharge} applied to the total and to the complementary
pieces. They have a tight modulus of movement. In fact, on any
fixed compact spatial range, in intervals of length at most
$\alpha n$ the upper bound for any crossing in these units is
$C\alpha^{1/3}\log(1/\alpha)$, with the additional penalty
$c\alpha^{-1/3}$ times the absolute scaled moving displacement.
Cover with $O(\alpha^{-1})$ overlapping slabs of length
$2\alpha n$ and use \eqref{simplecharge} on the polynomial number
in $1/\alpha$ of initial cells there. This gives upper limiting
error $O(\alpha^2)$ at each small fixed $\alpha$. Apply at
successive dyadic $\alpha$, using any fixed number first. Thus
in a compactness argument we may require the bound down to a
deterministic scale decreasing sufficiently slowly to zero.
The estimates give equicontinuity along sequences, since sublists
have bounded scores and the mesh tends to zero.

Consequently the conclusion of Proposition~\ref{smallcover} holds
for these lists. Namely for each $H,p$ and fixed slab length
in scaled units there is $k$ such that for every $a>0$, with
probability at least $1-p$ at large $n$, lists of score at least
$-Hh$ between the windows of radius $Hw$ visit weight at least one
of a measure of mass at most $k$ on intervals of radius $aw$
at cut rows. To verify this, repeat the deterministic compactness
argument of that proposition with Theorem~\ref{fifthcompact} and
the movement estimates just proved. Every limiting list has length
at least $-H$ by testing finite partitions rounded to its grid,
since composition bounds the sum between two recorded stations by
the unrestricted score. The only required exclusion in the limit
is $k$ separated curves of total length at least $-kH$.
Their positive minimum separation would give disjoint tubes
carrying total score at least $-k(H+1)h$. Indeed take the same
sufficiently fine fixed partition as in that proposition, use
the lower bounds on each subarc there and discard between
consecutive cuts every connection moving more than a quarter
of the minimum separation from its start. By the short duration
estimate with the diameter in place of the displacement, the
discarded aggregate is below the required score by at least $h$
on each link, taking the partition sufficiently fine. The retained
tubes have the right total by convergence at the partition pairs.
Concatenate, allowing all paths inside each tube and rounding
each boundary to include the common cut station. This contradicts
the preceding tube assertion for $H+1$. Lemma~\ref{flow} and
rounding a finite net as in Proposition~\ref{smallcover} give
the conclusion, including measurable choice.

