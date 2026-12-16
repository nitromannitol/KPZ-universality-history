
\section{Uniform estimates at selected centers}\label{shell}

Use M, (23.1)--(23.3), at a center $o$ and radius
$r$ with $L_0/d,r/L_0\ge n^\nu$, for fixed $\nu>0$.
The independent time intervals are the two lists of
consecutive lengths $L_0,L_0,2L_0,4L_0,\ldots$
on either side of the time of $o$. All fine steps
in this part are of duration $d$. A test at level $Z$
uses the data of each indicated interval separately,
allowing its thresholds to grow by a small power of
the ratio of its length to $r$ or the reciprocal.
The conclusion needed is deterministic when the
tests pass. We verify the comparisons to M here
including the modifications for a merely convex cost.

\subsection{Testing and joining}

We obtain M, Lemma 23.1. For its long duration
bounds M, (23.5)--(23.6), take units $l,W_l,S_l$
at any tested dyadic $l\in[L_0,n]$ and apply
\eqref{meanbox}--\eqref{linebox} on dyadic
duration ranges from $1/32$ up. The estimates
with lower cutoff $1/32$ follow by
Proposition~\ref{roughquad} at bounded durations.
For an interval of length $h$ there are polynomially
many boxes in $2+h/l+|y|$ up to distance $|y|$
from the center in the tested units. The bound on
the line needs only one end localized. Thus a union
gives errors
\[
      C z(1+\log(2+h/l+|y|))^{C'} (1+j)^{1-\beta}
\]
for duration $j$ in $l$ units, with probability
of failure at most $C e^{-c z^\theta}$ for $z\ge1$.
Use summation over each possible unit range for $|y|$.
At short durations use the proof in T, Section 6.1,
with \eqref{up} on the whole interval of size
$\min(h,l)$ and \eqref{lo} at zero displacement on
dyadic subinterval sizes. Specifically, absorbing
the bounded linear term by the quadratic gives
the factor $C(\min(h/l,1))^{1/3}$ in the upper
error on pieces of duration at most one in $l$ units.
For the lower trial take zero displacement at the
actual requested duration, gaining the factor
$j^{1/3}$. Use a smaller exponent, say $1/8$,
to pay the polynomial counts by the stretched
exponential estimates, as in T. This gives
M, (23.7), and the short line estimates.

Proposition~\ref{matrixprop} transfers all the bounds
to the matrices, since lower tests at bounded velocity
in $l$ units have bounded velocity in $d$ units.
The errors $n^{-15}$ are smaller than the smallest
allowance. Use the first integer level passing these
matrix tests as the variable $Z_{I,l}$ of M, with
infinite value on failure of all tests. This proves
the required tails up to rapid error, and the tests
are measurable from each interval's own independent
inputs. The same applies after each deterministic
translation and transposition of the arrays in
M, Proposition 23.3. Consequently the frequency,
conditional refresh and multiple exchange bounds of
that proposition apply by its proof. In particular
one has the augmented tests of M, Section 34, since
the interval with the redraw has length $L_0$ and
$r/L_0$ exceeds a power of $n$.

Use M, Lemma 23.2, joining these tests on its
passing event. Write $P_0\ge2$ for a bound on
the absolute time distances of both ends from $o$
in $l$ units, on one absolute position relative
to $o$ in these units, and on
$\max(r/l,l/r)$. Then for every sufficiently small
$\epsilon>0$ and a sufficiently small choice of
the growth exponent of the testing thresholds,
the joined upper lines and lower chords hold
with error
\begin{equation}\label{joined}
       C Z^2 P_0^\epsilon (1+j)^{1-\beta_0}
\end{equation}
in $l$ units. Here $\beta_0>0$ is fixed, for
example half the exponent used for $\eta$ in M.
Lower chords require $j\ge1$ and bounded velocities.
The slopes of lines and velocity ranges are any
fixed ones chosen before fixing the tests. Indeed
the proof uses convex duality and the local
Lipschitz bounds from \eqref{Fbound}, a geometric
sum of errors and one longest piece for the
lower bound. It applies also to $l>r$ here:
for a participating interval of length $h$ the
two threshold factors in that proof have product
at most
\[
    \max(h/r,r/h)^\omega\max(h/l,l/h)^\omega
          \le C P_0^{3\omega}\max(1,l/h)^{2\omega}.
\]
This is exactly the same estimate since $h/l\le
C P_0$. The later absorption of logarithms and
rounding of positions are unchanged. The allowed
range is $P_0\le n^3$ with all participating
stations as in M. A nearest dyadic change of $l$
is permitted by Remark~\ref{unitschange}.

\subsection{Window estimates and a visit of a long path}

\begin{proposition}\label{window}
On the passing tests one has M, Proposition 24.1,
including a positive power modulus for changes
of either endpoint. In M, Lemma 24.2, one has the
same conclusions for the following long arcs from
a visit in a fixed box in $r$ units. The slack
on each subarc is at most $B S_r$ for fixed $B$.
At a duration $h$ with $h/r$ larger than a fixed
positive power of $n$, $h\le n$, require displacement
of magnitude at most $\Lambda W_h$. This works in
either time direction, with fixed $Z$.
\end{proposition}

\begin{proof}
The absolute bounds, displacement modulus for
all paths of bounded loss, short upper and short
free trial of M, Proposition 24.1, use only the
joined estimates, the short trials in the individual
intervals and the scale ratios. Thus the proof in
its paragraphs on absolute bounds and short arcs
applies. It includes the possible extra position jump
with no score. In particular for endpoints in
$[-B,B]^2$ in $r$ units at duration at least $1/B$,
the optimal scores, all positions on optimizers
and absolute scores of their pieces are bounded
by a polynomial in $B+Z$. The corresponding
motion and short score bounds for durations below
$q'$ include a factor $(q'+L_0/r)^{\varrho}$
for some $\varrho>0$. We keep the size restrictions
of M, with $B,Z\le n^{\delta_0}$ and $\delta_0$
sufficiently small.

\step{Comparing nested chords}
Put $\omega_1=1/24$ and for duration $j$ define
\[
 z=j/r,\quad U(z)=z+1/z,\quad
              B_j=P\,U(z)^{\omega_1},\qquad a=j/B_j^3,
\]
where $P=C(B+Z)^C$ is a sufficiently large
polynomial, fixed below. Follow a nested list of
prefixes from an endpoint of an optimizer in the
preceding box or from the indicated visit. Use
length ratios in $[J,J^2]$ with $J$ of
Lemma~\ref{shrink}. If a parent of duration $h'$
has velocity of magnitude at most $B_{h'}u_{h'}$,
then in the child's units $a$ the parent velocity is
bounded by
\[
        (j/h')^{1/3-\omega_1}\le J^{-1/4}.
\]
We use these units when $L_0\le a\le n$.

The tests for the comparison are valid with
$P_0=C_J(B+1) B_j^4 U(z)^2$ in \eqref{joined}.
Indeed the parent has duration at most $J^2 B_j^3$
in these units and bounded velocity. The common
end lies in the fixed box, or the box of radius
$B$, in $r$ units. The factors for converting its
coordinates are $r/a=B_j^3/z$ and $(r/a)^{2/3}$.
Each upper line test needs only the near child
endpoint or the far parent endpoint. The same
bound covers $a/r$. These parameters are within
$n^3$ for small enough $\delta_0$: $U(z)\le
2n^{1/32}$ on the ranges used. Thus the errors,
including any slack of $B S_r$, are at most
\[
 C_J Z^2\big((B+1)B_j^4 U(z)^2\big)^\epsilon
            B_j^{3-3\beta_0} + B B_j z^{-1/3},
\]
where the slack term occurs only for the visit
and there $z\ge1$. Choose
$\epsilon<\beta_0\omega_1/10$ and then $P$ with
sufficiently large constant and exponent. This is
at most $\epsilon_0 B_j^3$. Lemma~\ref{shrink}
applies to matrix paths by substitution and proves
the required velocity bound $B_j u_j$ at the child.
All fixed test ranges here can be chosen from
Lemma~\ref{shrink} and the scale comparison, before
choosing $P$.


\step{Endpoint changes}
Write $e=q'+L_0/r$ where the change in position
and time is at most $q'$ in $r$ units and both
pairs obey the box and duration conditions.
Assume $e\le (C P)^{-C'}$ for large fixed constants.
Otherwise the absolute bounds imply the claimed
modulus with a larger polynomial. The initial
velocity condition holds on the full optimizer by
the endpoint bounds and the choice of $P$.
Descend to a prefix of duration $j$ between
$e^{1/3}r$ and $2e^{1/3}r$ in physical time.
Use lengths at cuts. The duration ratio from
the whole exceeds $J^2$. One may repeatedly take
a child of length the parent length divided by $J$
rounded down to a multiple of $d$ until the
remaining ratio to the requested length fits
$[J,J^2]$, choosing at the one rounding near
$J^2$ the next multiple if necessary. More
explicitly for integer lengths in steps and
target $k$, when the current length $m>J^2 k$,
use $\lfloor m/J\rfloor\ge Jk$ and continue.
The smallest $a$ occurs at the last length and
\[
     a/r\ge c P^{-3}e^{(1+3\omega_1)/3}\gg e
\]
by the choice of the cutoff on $e$. All tests
therefore fit and moving the endpoint changes
space and time by bounded amounts in the last
units. The original and replacement prefix have
bounded velocities there. The upper line at
zero on the first and lower chord on the second,
with \eqref{joined} as above, give a loss at most
$C B_j^3 S_a=C B_j^2 S_j$. In $r$ units this is
at most $C P^2 e^{(1/3-2\omega_1)/3}$. Reverse
the change. A suffix uses the same argument in
the other direction.

\step{From a visit}
At the large initial duration $h$ the hypothesis
gives the starting bound since $B_h$ dominates
every logarithmic power. Descend to a duration
between $C_* r$ and $2C_* r$, for any desired
fixed $C_*\ge1$. All $a$ used are at least $c_P r$,
which exceeds $L_0$ for large $n$. Thus the terminal
position of this portion is bounded in $r$ units.
By the lower chord and slack, or the absolute
bounds already proved in this section with an
enlarged fixed box, its score is bounded below.
Apply the short arc and absolute bounds to the
portion between the visit and that position.
Taking $C_*$ large enough proves the last assertion.
\end{proof}

