
\section{Close crossings and first meetings}\label{pnoise}

We prove M, Propositions~29.1 and 30.2,
for separate offers at the two ends. These are exactly the
versions used by the later arguments. First we bound the
concentration of a single score with arbitrary such offers.
This step takes place on the original lattice. The argument
for meetings will use Proposition~\ref{pfirst} directly.

\subsection{Concentration in a short interval of scores}

Assume the estimates established through Section~24 of M with the preceding modifications in the ranges
used in Sections~25--30. Use the centered scores of M.
Consider a retained $l$ with the retained ancestors of
M, (24.1), and with $l\ge n^\nu$ for some fixed
$\nu>0$. Use two windows of radius $B W_l$ on a common
moving line on the two faces, for fixed $B\ge1$. Give
arbitrary initial and terminal prices separately, with
at least one finite price on each face. Delete all stations
outside a moving interval containing the radius $H W_l$
about this same line at all times. The remaining value
$V$ uses the true rule, including the aggregation over
both ends. In the statements with $n\ge H^L$ any fixed
power of $H$ can be kept below any prescribed positive
power of $n$ by a sufficiently large choice of $L$.

\begin{lemma}\label{psmall}
\proved For each $D>0$, some $L$ and all large $H$ and
$n\ge H^L$, uniformly in the restrictions and prices,
\begin{equation}\label{panti}
           \sup_{u\in\R}\PP(|V-u|\le H^{-L}S_l)\le H^{-D}.
\end{equation}
\end{lemma}
\begin{proof}
Keep only the deterministic domain reachable between
the two windows, enlarged to include the boxes below up
to the stated spatial restriction. All scores between
the windows are finite deterministically at large $l,H$.
Indeed the straight lattice approximation fits inside
the interval since $W_l=o(l)$, $W_l\to\infty$ and the
speed stays in a compact subset of $(0,1)$. Normalize
both price maxima to zero.

Except with probability smaller than every power of
$1/H$ we have $V\ge -H^{1/2} S_l$. Apply M, Proposition
11.3, item 1 at the two maximizing stations.
The spatial radius in that estimate fits by taking a
sufficiently small fixed multiple of $H^{1/2}$ for its
parameter. By M, (4.8), at the same cost the
score of all paths leaving the moving range of radius
$H W_l/2$ is at most $-c H S_l$, including the two end
prices and the endpoint entropy of at most $C\log(2+l)$.
Thus except with the same error at least $0.99$ of the
mass stays within this range.

Choose an earlier retained $k$ so that
\[
               H^{A_1}\le m=l/k\le H^{A_2},
\]
first taking $A_1$ sufficiently large and then $A_2$ by
M, (24.1). Increase $L$ afterwards. The
successive intervals of length $k$ are exact, being
dyadic. In moving cells of width $W_k$ write $i_j$ for
the index of the cut station at time $jk$, and let $R_j$
be the full score with the above spatial restriction
at the corresponding ends, before prices. With error
smaller than every power of $1/H$ there is mass at least
$0.9$ on lists of stations staying within the preceding
range at these cuts and satisfying
\begin{equation}\label{pvar}
 \sum_{j=1}^m (|i_j-i_{j-1}|+R_j^+/S_k)\le C m.
\end{equation}
Indeed M, (4.8), and independence of the slabs
bound the expectation of the exponential at a fixed small
parameter of the supremum of
\[
           \sum_j (R_j/S_k+c|i_j-i_{j-1}|+c R_j^+/S_k)
\]
over the lists by $C(1+W_l/W_k)C_2^m$. For each cell
transition reserve one exponential penalty in the index
difference for summation, bounding the remaining terms by
the upper tail, as for M, (29.1). The number
of initial cells is at most $C(1+W_l/W_k)\le C' m$.
Thus this supremum is at most $C_3 m$ with exponentially
small exception. Lists violating \eqref{pvar} then have
total score below $-3m S_k$ by increasing $C$, even
without the prices. The number of possible lists costs
$O(m\log l)$ in the logarithm, absorbed by $m S_k$ since
$k\ge l^{1/2}$ for large $L$. Use
$m S_k/S_l\ge c m^\eta$ by M, (8.1), taking
$A_1$ large. This proves the mass claim also for sums.

On at least half the intervals of each passing list the two
ends are within $C_4 W_k$ of the entrance cell center
and $R_j\le C_4 S_k$. Use Lemma~\ref{praise} with the
boxes for this crossing supplied by the uniform confined
boost, $B_Q=C_4 S_k$ and $D_Q=S_k$. Take all entrance
cells intersecting the range of radius $H W_l/2$. Their
boxes fit the allowed interval by retention, and their
overlap degree and exit multiplicity are bounded. There
are at most $C m H W_l/W_k$ boxes. We have just proved,
off the specified exception, that $\sum M_Q\ge m/3$.

Take $\phi$ the indicator of values above $u+H^{-L}S_l$.
Where $|V-u|\le H^{-L} S_l$, \eqref{pgain} counts a
change to one whenever $L_Q>2 H^{-L}S_l$. By
\eqref{pmissing} and $0\le L_Q\le S_k/2$, at least $c m$
changes qualify on the good event. Indeed the total
contribution of all smaller $L_Q$ is at most
\[
      C m H (W_l/W_k) H^{-L} S_l=o(m S_k)
\]
by $W_l/W_k+S_l/S_k\le C' m$ with $L>2 A_2+2$.
Use Cauchy--Schwarz on $\E[\phi(V)\sum Y_Q]$. The
desired probability, apart from the exceptions, is bounded
by
\[
               C\sqrt{H W_l/(m W_k)}\le C'\sqrt{H m^{-\kappa}}.
\]
The last inequality is M, (11.3), for the
velocity unit. Taking $A_1$ large enough in terms of $D$
and then fixing $A_2,L$ proves \eqref{panti}.
\end{proof}


\subsection{Separation}

Use the notation of M, Section~29, for a time interval $J$
and a possible spatial restriction. The initial and final
prices are separate. They may be conditioned on as part of
the exterior. Let $r$ be the indicated retained time,
$w=W_r$, $s=S_r$. We use the maximum of matrix scores
between cuts, including for logarithmic sums inside a step.

\begin{proposition}\label{psep}
\proved M, Proposition~29.1, holds with
these offers.
\end{proposition}
\begin{proof}
Use the proof of M through the choice of a band of length
$a$ comparable to $r H^{-A}$ and its box of radius
$w/(5H)$. These steps use only M, (25.2)
and (11.3). Thus except with exponentially
small probability up to rapid error, a failure at slack
$b_0=H^{-L}s$ gives a pair of paths of that slack, one
crossing this band within half the box radius with score
at least $-C H s$ on the band and the other reading no
data of the box. There are at most $C H^{A+2}$ boxes.
For each box write $Z$ for the best total avoiding its
data and $U$ for the best permitted total. On the event
in question $Z$ is finite and $Z\le U\le Z+b_0$.

As in M take $H^{A_1}\le r/l\le H^{A_2}$ for an earlier
retained $l$, with $A_1$ large relative to $A$, and
divide the band into $m=a/l$ intervals. Recall the
consequence of M, (29.1), for the first path.
All but an error smaller than every power of $1/H$ permit
choosing one of these intervals on which both end states
lie in a common moving window of radius $B W_l$ for a
fixed $B$. In fact $C H s\le m S_l$ by the choice of
$A_1$, so a bounded index change is available on at least
half. Use centers at the $W_l$ grid up to rounding. Keep
only windows whose centers are within two thirds of the
box radius. This suffices and leaves distance at least
$2H W_l$ to its sides by $W_l/w\le C(l/r)^\kappa$,
increasing $A_1$. There are at most $C H^{2A_2}$ choices
of interval and window per box for large $H$.

For each choice take the two lists of optimal prefix and
suffix offers at the window on the chosen faces, including
the exterior prices. They and $Z$ are determined outside
the part of the box in the chosen time interval. In fact
the prefix and suffix use disjoint time ranges from this
interval, and every step admitted for $Z$ has its data
outside the box. Discard empty lists. Compute $V$ using
the microscopic rule in this interval, between the windows,
with these two price lists. Restrict to the spatial box,
with room for one extra site at both sides by shrinking it
by two. On the event above,
\[
        V\ge U-b_0.
\]
Indeed the witnessing path through the windows stays in
half the box radius on the band. All its step data lie
inside the restriction by the tube bounds, and its
microscopic contribution between those stations is
included in $V$.

Conversely, up to an error smaller in probability than
every power of $1/H$,
\[
                V\le U+C(n/d)\Lambda .
\]
For this bound extend by independent data to the whole
lattice. At every pair in these windows the unrestricted
true score is at most its unrestricted matrix score plus
$(n/d)\Lambda$, by M, (17.3), since
$W_l/l\le C W_d/d$. Every such matrix score is at least
$-H^{1/2} S_l$ by the first boost and the same comparison,
with the indicated error in probability. By
(25.2) none of its optimizers read outside
the box at these ends, since that requires moving diameter
at least $H W_l$ up to the $o(W_l)$ tube margin. Thus
these connections are permitted for $U$. Taking maximum
over the two windows, and absorbing their $O(\log n)$
entropy for sums, gives the comparison. These error
estimates use only internal data and independent extensions
for their probability bounds. They require no price bounds.

Now apply Lemma~\ref{psmall} conditionally on the exterior
of the indicated part of the box, with target $Z$ and
exponent $D'>D+A+2 A_2+5$. Its size exponent $L'$ may
be taken with the smaller scale margins of $l$, by
taking $L$ large. We have
\[
      2 b_0+C(n/d)\Lambda\le H^{-L'} S_l
\]
by $s/S_l\le C H^{A_2}$, $d\ge n^{31/32}$ and
$S_l\ge c l^{1/5}$, for sufficiently large $L$.
Summing over the choices proves the claim. All
comparisons used only separate prices. In particular
the conditional distribution for the small interval has
exactly the independent pair inputs used in the lemma.
\end{proof}


\subsection{A meeting from the count of earlier possibilities}

\begin{proposition}\label{pcommon}
\proved In Proposition~\ref{psep} fix a closed band $J'$
of positive length strictly inside $J$. For each $D>0$
we may increase $L$ so that with the same probability
bound every two tested paths also meet in $J'$.
\end{proposition}

\begin{proof}
Take a subinterval of $J'$ of length $t=c_* r$ at cuts
for fixed dyadic $c_*>0$. Give its two faces the best
exterior prefix and suffix offers. They are separate
and determined off this interval. The restrictions of
the two paths have at most their old slacks since the
optimization with these offers has the same maximum.
If the two paths have no meeting in $J'$ their two
restrictions have no meeting from the beginning of this
interval.

Take an earlier retained $l$ with $H^{A_1}\le r/l\le
H^{A_2}$ and set $m=t/l$. We can take $A_1$ as large
as necessary in terms of $D$, then $A_2$ fixed and $L$
large for the scale requirements. In particular
\[
       H^{-L}S_r\le S_l,\qquad
       C H S_r\le m S_l,\qquad H W_l/W_r=o(1).
\]
Use M, (29.3), on both paths in $J$, which
bounds their positions and the absolute scores of all
their pieces by $C H$ in $r$ units. Use
Proposition~\ref{psep} with parameter $H^{2A_2+2}$ and
increase $L$ to meet its hypotheses. These estimates have
total exception at most $H^{-D}/4$ for large $H$, and give
distance at most $W_l/4$ between paths at every cut in
the subinterval, by $W_r/W_l\le C r/l$.

\step{A list of possible centers}
Use cells of width $\lfloor W_l\rfloor$ cut at a common
moving origin. Record the cells of the first path on
the $m+1$ faces of the successive intervals of length
$l$. Except with probability smaller than every power
of $1/H$, every such path has index variation at most
$C_1 m$ by M, (29.1), from at most
$C H W_r/W_l$ starting cells. The constant is independent
of $H$. Thus there are at most $e^{C_2 m}$ deterministic
lists to consider. This follows by summing the exponential
of minus the variation and using the polynomial bound on
the initial choices. Use as centers $z$ each interior
face time at least $21l$ from either end and the rounded
center of its indicated cell, keeping only centers with
$5 W_l$ spatial margin inside the restriction. A tested
path has the original margin $W_r/H$, so all its centers
qualify for large $H$.

\step{Local estimates simultaneously along these lists}
Fix $\epsilon_0>0$ sufficiently small in terms of $C_2$.
At each deterministic center we may impose the following
tests using only times within $21l$ of its time, in the
units at $l$. Their joint failure probability is at most
$\epsilon_0$.
\begin{enumerate}
\item Every piece on this time interval with a state
within distance two at the center time has score at
most $C_3$ if split at that time and each part is
considered separately. For each such part the score $R$ and moving diameter
$\Delta$ satisfy $R\le C_3-c_3\Delta$, with $c_3>0$.
\item Every pair from time $-2$ to a cut state of $Q_z$
or from that state to time $2$, with the other position
within distance $C_4$, has a connection of score at
least $-C_5$ within distance $C_5$.
\end{enumerate}
Here $Q_z$ is at size $l$ with $a=l$ in M,
(25.4). Choose $C_3,c_3$ by M,
(25.3) for a fixed number of intervals.
Take the fixed $C_4$ as specified below. For the second
test apply Proposition~24.1 at a sufficiently
large fixed level and on a fixed window. Its second item
confines the realizing paths using its first item.
The constants, including $C_5$, are independent of $H$.
We may extend to the full array for these probability
bounds. The tested connections are permitted whenever
the centers have margin $(C_5+2)W_l$, which holds for
the actual centers for large $H$ by $H W_l/W_r=o(1)$.
Include also the test $G_z$ from Proposition~\ref{pfirst}
with failure at most $\epsilon_0$, using the constant
$C_0$ fixed below. Each resulting failure probability
is at most $2\epsilon_0$.

For a fixed list these tests at indices in any one residue
class modulo $44$ use independent time intervals.
If more than $m/8$ centers fail, some class has at
least $m/352$ failures. Summing over classes, subsets
and all lists costs at most
\[
                 44 e^{C_2 m} 2^m(2\epsilon_0)^{m/352}
                       \le e^{-m}
\]
for the stated choice of $\epsilon_0$.

\step{A lower bound on the scores near many centers}
In each constituent interval of length $l$ write $R_i$
for the score of the first path divided by $S_l$. By
(29.1), $\sum R_i^+\le C_1 m$ after a fixed
enlargement of $C_1$. The total score is at least $-m$
in these units, so $\sum R_i^-\le(C_1+1)m$. At all but
$m/8$ centers the sum of negative parts over the surrounding
$40$ intervals is at most $400(C_1+1)$. This follows by
counting the multiplicities, each at most $40$. Hence on
the remaining passing centers both portions of the first
path of duration $20$ to either side have a fixed lower
bound. By the first local test they stay within a fixed
distance of the center line. Choose $C_4$ larger by two.
The second path stays in that range too, by the uniform
closeness. Both intervening scores between the cuts at
times $\pm2$ are bounded above by $2 C_3$ by applying
the same test at their common central time. This specifies
the order of choices $C_1,C_2,\epsilon_0,C_3,c_3,C_4,C_5$
and finally $C_0>\max(10,2C_3,C_4,C_5)$.

If there is no meeting we now have at least $m/2$
occurrences of $E_z(C_0)\cap G_z$ for the two copies of
the same optimization on the subinterval. Use all
deterministic centers just described, including all
possible lists but with each center counted only once.
Their multiplicity in every rectangle of the prescribed
size is bounded by a constant. The first moment in
Proposition~\ref{pfirst}, conditioning first on the
exterior of the subinterval, bounds the probability by
$C/m$. Take $A_1>D+2$ as well as meeting the preceding
requirements. Adding all the exceptions proves the claim.
\end{proof}

The only applications in M after Section~30 are to separate
offers. In Section~31 at $[0,q]$ the terminal prices are the
best continuations, with initial offers normalized within
each group. In Section~32 the optimization in each cylinder
uses its best exterior prefixes and suffixes separately.
Thus we need neither the comparison of compatible tuples
in Lemma~19.1 nor the covering argument of
M, Sections~28 and 30. The negative free mean of M,
Lemma~27.1, is still used for the Gaussian
test later. Its original proof uses only independent
slabs, a confined high crossing along a fixed chord and
division by the probability of the conditioning event.

