
\section{An estimate for short score intervals}\label{anti}

\begin{proposition}\label{antiprop}
T, Proposition 5.1, holds with the matrices of
Proposition~\ref{matrixprop}. Thus for duration $l$
with $l/d,W_l/R_0\ge n^\nu$, separate prices in
bounded windows in $l$ units on the two faces and
a possible restriction to an interval containing
$[-H,H]$ in these units, the best total $V$ satisfies
\[
        \sup_z\PP\{|V-z|\le H^{-L} S_l\}\le H^{-D}
\]
for every $D>0$ with $L$ sufficiently large,
$H$ sufficiently large and $n\ge H^L$. We keep the
dyadic, grid and finiteness conventions of that
proposition.
\end{proposition}

\begin{proof}
In T the proof imposes estimates on the old optimizing
path. An improvement is forced by redrawing a box
touching it on one of many short intervals. We
verify the regularity requirements with the same
logarithmic powers. This matters because the probability
of an improvement must be bounded below by a power
of $1/H$ independent of the number of intervals.

Use the sizes in T. We may take $D\ge1$. Take
$g,b,m$ to be dyadic roundings up of $H,H^{B_0},H^A$,
respectively, $B_0=10(D+10)$ and $A>2B_0$ to be
increased later, and $k=l/m$. Take $L$ large
depending also on $A$, so $k/d,W_k/R_0\ge n^{\nu/2}$
and every fixed power of $H$ used for a scale margin
is below $n^{\nu/100}$. Use the coupling and
comparisons of Proposition~\ref{matrixprop}.

\step{Tests on dyadic subintervals}
Here are tests for a dyadic interval of length
$r\ge k$ with amplitude $B_r\ge1$ and a given
spatial range. Use \eqref{up} and \eqref{lo} at
scale $r$ with allowance $B_r^2 S_r$. Use the
upper for arbitrary pieces in that interval and
the lower for its two faces. We will also allow
pieces with one end outside the range in the upper,
summing with half of the penalty. The failure
probability is at most $C e^{-c B_r^3}$ times
a polynomial in one plus the length of the range
divided by $W_r$.

For each such interval considered as child test
every dyadic ancestor of duration $h\in[J r,J^2 r]$
in the time window of the tests. Use the bounds
in Lemma~\ref{shrink} on the parent, child and
complementary pieces with errors at most
$\epsilon_0 B_r^3/2$ in units $a=r/B_r^3$,
at the same spatial range. A nonempty complementary
piece has length at least $r$. Thus each duration
in $a$ units lies in $[B_r^3,J^2 B_r^3]$.
Apply Proposition~\ref{relative} with a fixed
sufficiently small tolerance, for example
$\epsilon_0/(4J^2)$, at each of these durations.
It suffices to take bounded velocities on the
parent, and one specified end in range for each
line estimate. Cover the spatial range by intervals
of length $W_a$ in physical units and include a
bounded multiple of the duration in the new units
for the other end of a parent with bounded velocity.
Thus the same failure bound applies with an extra
polynomial in $B_r$, which is absorbed into the
exponential. All tests use $K$ within the indicated
window.

\step{The full window}
For all dyadic divisions between $k$ and $l$ use
the preceding tests with $B_r=H^{1/20}$ and
spatial radius $2H W_l$, allowing the upper with
one end outside. For fixed $A$ the probability of
failure is smaller than every power of $1/H$.
All matrix optimizers for the prescribed endpoints
stay within $H W_l/4$, including their reading sets.
Indeed the full lower bound is
$-C(H^{1/10}+1)S_l$ by the fixed-end comparison,
whereas a visit outside would lose at least
$cH^2 S_l$ up to the same error. The reading radius
is negligible. Thus the spatial restriction has
no effect. Select one optimizer for $V$ with the
tie rule of T. Its slack for $K$ between its own
ends is at most $n^{-10}$.

On every interval of the dyadic divisions its
displacement and diameter at cuts are at most
$C H^{1/20} W_r$. To prove the displacement bound
start with the full interval, where the velocity
is bounded in $l$ units by the endpoint windows.
Descend to the desired interval using dyadic ratios
in $[J,J^2]$. This is possible when the overall
ratio is at least $J$, since $J$ is a power of two.
The parent velocity in the child's testing units
is at most $J^{-1/3}$. Apply Lemma~\ref{shrink},
using the remaining half allowance for the slack.
For an overall ratio smaller than $J$ use the
rough bounds on the whole and its pieces.
The diameter bound follows by splitting at any
cut, using the lower bound just for the chord
and the two upper bounds for the pieces. This
also gives the diameter bound in the next step.

\step{A short window}
On each time interval of length $bk$ record the
nearest multiple of $W_{bk}$ to the initial position
of the selected path. For a fixed list of such
centers, test each interval of length $gk$
independently using the spatial range of radius
$2H W_{bk}$ about its assigned center. Test all
dyadic divisions between $k$ and $gk$ within
this interval as above with
\[
             B_r=(C_0\log H)^{1/3}(r/k)^{1/15}.
\]
The probability of failure per $gk$ interval is at
most $H^{-2B_0}$ for a choice of $C_0$ independent
of $A$: the number of tested intervals and required
range in their own units are polynomial in $H$ with
exponents depending only on $B_0$. The tests are
independent for the fixed list by time independence.

On the list determined by the selected path, each
tested range contains the relevant path by the
global estimate. At duration $gk$, the displacement
bound $C H^{1/20} W_{gk}$ lies below $B_{gk} W_{gk}$
for large $H$. In the descent to $k$ the parent
velocity in the child's units is at most
$J^{-1/3+1/15}\le J^{-1/4}$. Thus on a passing
interval the displacement and diameter at every
one of its $k$ intervals are bounded by
\[
                  C (C_0\log H)^{1/3} W_k.
\]
The bound on the score of each is
$(C_0\log H)^{2/3} S_k+n^{-900}$. These are exactly
the powers in T, (5.3), and the associated upper test.

\step{Counting and changing trials}
The counting argument of T, Section 5, applies.
For clarity the number of lists is at most
$(C H m)^{m/b}$. The probability for a fixed
list of more than $m H^{-D-4}/g$ failures is
at most $\exp(-mH^{-D-4}/(2g))$ by the exponential
moment of the indicator sum. This pays for the
list enumeration with room for every power of
$1/H$. Thus except for the two end intervals
and at most $3m H^{-D-4}$ further intervals of
length $k$, each interval and both its neighbors
satisfy the new bounds. Call these trials regular.

On a touched regular trial use the box $Q$ of
T of radius $2W_k$. The two connections in unchanged
data to and from its center before and after the
middle interval cost at most
$C_1 (C_0\log H)^{2/3} S_k$ in total by
\eqref{lo} in the short tests and the matrix
comparison. Their velocities in $d$ units are
bounded by the margin at $k$. The center lies
within each tested range by the global bound at
$bk$ and the regular displacement bound. The
connections stay inside the outer restriction by
the global upper on pieces. Thus one may use
T, (5.4), with $Z=(C_0\log H)^{2/3}$ and an
increased fixed $C_1$. Its proof uses about
$C Z^{3/2}$ independent crossings from the center
to itself with gain at least $c_0/2$ in their
respective units. These have probability bounded
below by \eqref{pos}, the matrix comparison and
the diameter bound in T, Proposition 4.3, item 3.
The margin for the reading sets holds by increasing
$L$. Consequently the probability of the required
high crossing in $Q$ is at least $H^{-C_2}$ with
$C_2$ independent of $A$.

The remainder is the projection in T, Section 5.
In each time interval at least one box and at most
$C H$ boxes touch the chosen path. Conditioning the
data in a touched regular box on the high crossing
raises $V$ by at least $S_k$, and an untouched
box cannot reduce it. The loss count is bounded
by $O(m H^{-D-3})$ on the good event, discarding
the end intervals from the list of trials altogether.
The exceptional probability times the polynomial
number of trials is negligible. The sum of the
centered densities has second norm at most
$C(H^{1+C_2}m^{5/3})^{1/2}$ by bounded overlap
and independence. Choose $A$ so this is
$o(mH^{-D})$, and then take $L$ so large that
$S_k>2H^{-L}S_l$. Apply the indicator of the
upper half-line beyond the tested interval and
sum its expected changes. This proves the result
as in T, including conditional tests given the
data outside a deterministic restriction.
\end{proof}

