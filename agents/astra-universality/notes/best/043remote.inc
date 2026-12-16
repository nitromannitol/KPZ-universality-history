
\subsection{Forcing the competing path}

We now prove the first assertion of
Proposition~\ref{btwopath}. Use the descent about
$x$ and the sum of Section~\ref{bgaps}. We must
justify the count at its last ordinary comparison $p$.
For a boundary comparison or the initial test use
the direct count there. At $p$ write
$L=L_p$, $w'=w_p$, $t'=t_p$, $B'=L^2 h_p$.
Let $P'$ be the grid center used for $E$. Use
the two time cuts at distances $.6 t'$ about
$P'$. The ordinary priced path gives stations on
these cuts within moving distance $3Lw'$ and a
start $q\in\{1,2\}$ such that, with $L_q$ the
unpriced prefix to the first station, $U_q$ the
suffix from the second and $\lambda^{(q)}$ the
offer,
\begin{equation}\label{banchor}
          L_q+\lambda^{(q)}+U_q\ge Z^0-C_0 B' .
\end{equation}
Indeed the intervening fitted aggregate is at most
$\epsilon B'$ by \eqref{bup}. Choose the largest
contribution over the cut stations and starts,
paying $O(\log h_p)$ for their number. We also
have $L_q+U_q\ge F_q-C_0 B'$. We use an absolute
$C_0$ chosen before $D_3,\tau$. In the comparison
estimates that follow the constants other than
those in the fast displacement penalty are
independent of $D_3,\tau$.

\step{When the meeting is nearby}
Suppose first that $k$ on row $t$ lies within
moving distance $6Lw'$ of $P'$. Apply the first
descent to the second family at $k$, stopping
at index $p-I$ for a sufficiently large fixed
$I$. It has the required normalized score by
\eqref{bpaid}. Each resulting cell covers boundedly
many candidate grid centers for $x$ at $p$.
Here $I$ suffices to cover the fixed maximum
of $6L$ in units of $w_{p-I}/w_p$, and to
place the $x$ tests after $p$ inside each
passing region at the last ordinary comparison
of the first descent. If $p\le I$, use instead
just the initial bound for the first descent.
In that case a bounded range of initial allowances
costs a fixed factor, and for larger allowances
record the initial failure. Increase the bounded
range to exceed the largest possible $L$ by a
fixed large factor.

We justify multiplying the two sums, which need
not refer to independent events. Every specified
large representative in the first descent has
value greater than $M^{2-\delta}h_{p-I}$. The
representatives required by the second descent
after $p$ lie in the testing box at $p$, and
there the ordinary comparison requires that all
representatives have value at most
$M^{2-\delta}h_p$. The same separation holds
for an initial failure when used. Thus all the
specified representatives are distinct and their
supports are disjoint. Fix them together, using
the joint conditional bounds of Section~\ref{bgaps}
for all failure estimates. Use the exterior probability
sum, if needed, only for the first descent. Its
last comparison precedes $p-I$ so both lists
to be estimated are interior, by the choices of
$I,R$. For $p\le I$ the initial test uses a box
covering all the required points on choosing the
initial enlargement. The sums over supports for the
first descent now have a uniform bound by
Section~\ref{bgaps}, with at most an extra fixed
factor per representative in the second. These
factors are absorbed in that same calculation
for the second descent. For clarity, the number
\eqref{bnumber} for the first descent pays for
the possible cells at $p-I$. For each such cell
we have only a fixed number of grid centers and
allowances at $p$. For each center use
\eqref{bnumber} for the second descent to count
the final cells. No count over individual $k$
or over prices occurs. Sum over $p$ by the
length and first-record sum of the second
descent. This proves the required estimate
in the nearby case.

\step{When the meeting is far away}
Suppose instead that $k$ is farther than $6Lw'$.
We prove that a refill forcing the ordinary path
can leave a meeting in the second family on this
row with normalized score at least $-C_L h_p$.
This gives an exterior event with bounded sum
of probabilities.

For every station in the time range of $E$ enlarged
by $\tau t'$ on each side and within moving
distance $4Lw'+2$ of $P'$, the connections from
the first cut anchor and to the second cost at
most $C_2 B'$ in loss by \eqref{bdown}. In
the next estimates use centered scores, adding
the affine terms to the offers and totals, so
the comparisons \eqref{bpaid} change by at most
a fixed constant for the extra move. In particular
\[
           |L_q+U_q-F_q|\le C_2 B'
\]
by \eqref{banchor} and concatenation. Every prefix
to such a station from start $j$ is bounded above
by $F_j-U_q+C_2 B'$. Every suffix from it is
bounded above by $U_q+C_2 B'$ after increasing
$C_2$, using the first cut anchor. The corresponding
bounds for a priced path which uses the extra move
at $k$ with its specified continuation also hold,
using $Z^0$ instead of $F_j$ for a priced prefix.
Indeed for a part including that move, completing
at the two anchors as appropriate gives a trial
bounded above by $\max(c_{k-1},c_k)+y_*$ up to
the bounded affine change. Use \eqref{bpaid}
and \eqref{banchor}. We can increase $C_2$ to
cover all these bounds.

On the old tests any piece in this spatial region
of duration at most $4\tau t'$ with moving
displacement at least $L w'$ has centered score
at most $-1000(C_2+1)B'$. Use \eqref{bup}
with the signed tilt $D_3 L a_p$ as in N,
choosing $D_3$ large then $\tau$ small. Thus
paths of the priced family through $k$ with
a paid visit to $E$ have score at most
$Z^0-100(C_2+1)B'$ individually after aggregation.
For a prefix visit use the segment from the visit
to the first crossing of radius $3Lw'$ toward $k$.
For a suffix visit use the last crossing before
the visit. The time of the specified position
is within $\tau t'$ of the grid time by rounding.
These segments stay in the larger region and
have the required displacement. Their exterior
parts obey the preceding bounds. All choices of
visit and crossing cost $O(\log h_p)$, independent
of the location of $k$. The other path with the
extra choice allowed has aggregate at most
$Z^0+h_N+O(1)$ including its offer. Therefore
\eqref{bpaid} still gives normalized score at
least $-2h_N$ for the disjoint family at $k$
avoiding $E$, on removing the price. We have
used that the sum of the two ordinary values
plus the two offers is at most $2Z^0$.

\step{An upper bound during forcing}
In the old array any piece joining two of the
tested stations, even leaving the region in
between, has score at most $C_2 B'$ after enlarging
the constant, by the two attachments. Use the
same constants and order of choices as for the
fast displacement penalty. For a fresh filling
of $E$ let $A$ be as in N, Lemma~5.1, the maximum
over ends of the aggregate of all pieces beginning
with a paid visit to $E$ and ending just after
a paid visit to $E$. They may leave and return.
N, (5.3) gives
$\PP'(A\le20 B')\ge .9$, with $\PP'$ the conditional
refill probability. Its proof only needs the
two anchor comparisons of the one path on the
old array and the new conditional test.

We give a uniform upper tail in this conditional
law. Cap fresh gains at $B'$, changing the fresh
data with probability $o(1)$ for fixed $L$ by
$t'w'\le C h_p^5$. With the cap, read the fresh
layers in order and stop the first time the
running maximum $A$ exceeds $20 B'$. The probability
of stopping is at most $.1$. To bound the overshoot
by $(C_2+3)B'$, split at the preceding
paid visit, if any, use the old upper bound on
the connecting piece which sees no modified
payment, and add the new payment, counting
polynomially many choices of cuts. Restart on
strictly later layers, using only pieces from
that later interval. Conditional on the stopping
time these layers are still independent, and
the probability of each further stop is at most
$.1$ by restriction of the same test. For a
fixed integer $J$, on fewer than $J$ stops every
piece has score at most $C J B'$ after aggregation.
Indeed between the successive intervals that the
piece visits use the same unchanged connections,
with $O(J\log h_p)$ entropy for their ends and
the choice of intervals. Thus
\begin{equation}\label{bastop}
                 \PP'(A>C J B')\le 10^{-J}+o(1)
\end{equation}
uniformly on the indicated exteriors as $h_p\to\infty$.

The high event in N, Lemma~5.1 uses the same
two anchors, here for start $q$ only. In detail,
the fixed list of levels and the lower bound
on the height exceedance use only the trials
inside $E$, verified above. Failure to connect
a maximizing high piece to the two anchors has
disjoint witnesses with the exceedance, as in
that proof. Thus with probability at least
$p_L>0$ there is a piece of score at least
$100 C' B'$ attaining $A$ with the two connections,
where $C'=1000(C_2+1)$. There is no need for a
disjoint-pair condition in the new environment.
By the last-visit argument in N at least half the
new optimizing mass from $q$ is within moving
distance $4Lw'$ of $P'$ on the row just after
the last payment layer of $E$. For a maximum use
a fixed optimizer. Impose also $A\le C J B'$
using \eqref{bastop}, choosing $J$ large in terms
of $p_L$ and $h_*$ sufficiently large.

For either start $j$ the new full value is at most
$F_j+C_L h_p$. Indeed split at the first and last
paid visit, with the new middle piece bounded by
$A$, and use the old bounds $F_j-U_q+C_2 B'$ and
$U_q+C_2 B'$ for the unchanged exterior parts.
Use also the unchanged avoiding paths. This is
where the common terminal matters. The disjoint
family avoiding $E$ therefore has the asserted
new normalized bound.

Define the exterior event by requiring conditional
probability at least $p_L/2$ of the half-mass
conclusion for some one of the two starts and
a normalized second family of score at least
$-C_L h_p$ somewhere in the time window of this
grid element. The window can be taken of length
$2\tau t'$. To bound the probability sum observe that in
a fresh sample the expected number of the
possible time windows is bounded by the cell
count of Proposition~\ref{bpair} at $p$, allowing
a fixed multiple of $h_p$. Each cell meets a
bounded number of time windows. For any one such
time there is a single half-mass row and bounded
spatial overlap, for each of two fixed measures.
Integrate and divide by $p_L/2$, also averaging
over radii and using the factor two for the
passing radii. This proves the exterior estimate
for the far case. The sum of Section~\ref{bgaps}
now applies to the competing path, with the same
bounded sum over $p$. This proves the uniform
cell count.

