
\section{Comparison of the exterior prices}

Take the two ordered groups of M, Section~62,
with bounded total number of starts and arbitrary
offers. Assume condition (62.1) there, namely
the diameter of all starts is at most a fixed
multiple of the separation of the two groups.
In this and the next section the ordinary
experiment has duration $T$ and terminal $a$.
In Section~\ref{fareas} this is the shorter
experiment obtained from duration $T+1$ with
terminal $a+1$. Use center $o=(z,t)$ where $z=k-1$.
Assign a fresh row of independent pairs to each
time, independent of the ordinary experiment.
For the enlarged choices of M, Section~63.1,
use the additional reward $U_x$ for an extra move
from $x$ and, at distance at most two stations
from $z$, allow also $B'+U_z+U_{z+1}$ for any
fixed $B'>0$. The move of size $-1,0$ or $1$
occurs before the ordinary departure. Thus the
enlargement bounds both unmarked choices in
\eqref{frow} and, with $B'=2B+1$, the two marks
on the entire square of offsets used after
truncation, allowing bounded duplication.
The correction to the affine centering is
bounded by $|m|$.

\begin{proposition}\label{fmatch}
\proved The conclusions of M, Proposition~62.1,
Corollary~62.4, Lemmas~63.1--63.4 and
Proposition~64.3, hold with these conventions,
omitting the requirement that the changes in
Lemma~63.4 increase individual payments.
\end{proposition}
\begin{proof}
We give the verifications in the order of M.

\step{Far competitors}
The comparisons in M, Lemma~62.2, use the
early estimates, the exterior probability sums
and the transfer of Section~60. At an ordinary
comparison use the half-open links as above.
In the boundary comparisons use
Proposition~\ref{fsize} and Lemma~\ref{fend}
for the second moments of increments in each
of the two directions. In M, Lemma~62.3, test
the entire pair at each site for the isolation
of values above $h^{.9}$. For any segment
under consideration the clipped payment sum
is within $h^{.92}$ of the sum of its step
means $\E\eta_i$ with the same exception bound,
since along a specified segment the pairs are on
distinct layers. The deterministic sum of means
changes by at most $|\E\eta_1-\E\eta_0|$ on the
change of one step. The centered axial means
are strictly negative because both axes have a
strict pressure gap by Q, Lemma~1.1. This gives
the same erasure of the extra move.

For the variation calculation after that lemma
use (4.8) of M at the upper ceiling
$\epsilon_0 s$ and use the walk estimate of
Proposition~\ref{fscale} at this ceiling,
with the excess of $U$. On a part of length $l$
and width $l^{2/3}$ the tail coefficient tends
to zero for fixed $\epsilon_0$, since
$s=l^{1/3}$. Hence the exception
$O(h^{.08}m_0^{-3})$ with $m_0=\lfloor h^{.118}\rfloor$
still holds. The motion test uses the same
inverse third power in (51.5), with the same
union over initial cells. At the last conditional
test in the proof of M, Proposition~62.1, use
Lemma~\ref{fproject} with the restricted band
value and the exterior prefix and suffix offers.
The list has value at least $Z-3h^{.95}$ and
the full value is at most $Z+3h^{.95}$. Here
$s\asymp h^{.96}$, so we may use $e=3h^{.95}$.
The number of crossing boxes is $O(m_0 h^{.08})$,
giving the required $O(h^{-.019})$ bound.
This proves the far estimate and the fresh
version by $\sum_{d\ge1}\PP(U>d^{.46}/2)<\infty$.

\step{The four assignments}
Use the same two independent samples, with their
centers identified, and the assignment $(k,j)$
using the second indicated sample in the box
$\C_r$ and the first elsewhere as in M,
Section~63. In the exterior probability test of
Lemma~63.1 use the version with walls of the
forcing argument in Proposition~\ref{fcount}.
The event inside these walls reads no departure
pair outside, including when a step ends at a
boundary of the permitted region. All count,
comparison and independence requirements in
that proof are thus unchanged. Lemma~63.2
uses the far estimates just proved and the
anchor comparisons at fixed and growing heights.
In particular at the fixed comparison, the
two ordinary scores through $o$ are close to
the corresponding single-start scores by
concatenating without a free move. All payments
at a fixed comparison are bounded by a fixed
constant on its testing box. At growing heights
the same links give the required upper estimates
with error $C\sqrt D\,r$ in the notation of M.

For Lemma~63.3 every prescribed assignment on
the tested sides has the ordinary product law
there since a whole pair is interchanged. The
fresh pairs on a fixed scaled window are $o(r)$
in maximum norm with vanishing exceptional count,
using independence and $O_D(r^2)$ stations.
For every cut on an excursion, specify its
station and take the earlier half-open interval
and its complement. The three estimates of that
lemma thus follow from Lemmas~63.1 and 63.2,
M, (61.1), the short interval bounds and
Proposition~\ref{fsize} exactly by its proof.


\step{Changing the payments along lines}
We verify the modification of M, Lemma~63.4,
using P, Proposition~6.1. Retain the notation
$K,s,h,b,P_K,a_i,B_i$ of M, Section~63.3.
Here $s$ is the duration of one of $K$ parts
in a row of the operation, $h=s^{1/3}$,
$b=s^{2/3}$, and $P_K=K^\lambda$. The candidate
box in a part occupies a time interval of
length $\lfloor s/8\rfloor$. Instead of an
increasing coupling for a gain $a_i h$, split
that interval into $J$ almost equal successive
intervals with
$J=\lceil C(1+a_i)^{3/2}\rceil$
and $J\ge4$. Resample the pairs in a moving
tube of radius $C_6 l^{2/3}$ on each interval
of length $l$, independently, conditioned on a
crossing between rounded central stations confined
there with gain at least $l^{1/3}$. By
Proposition~\ref{fscale} the probability of each
test is at least $p_0>0$ independent of the
parameters when $r$ is sufficiently large after
$K$. All tubes fit by the choice of the candidate
width. The crossing gains add to at least $a_i h$.
The full density is bounded by $p_0^{-J}$ and the
density on up to three consecutive small intervals
by $p_0^{-3}$.

We check attachments after resampling. For each
station in a changed tube or just after a step
there, require links to the central station at
the end of the next small interval going forward,
and to the central station at the beginning of
the preceding one going back. Continue with
one extra interval outside the candidate as
necessary. The lengths are between $l-O(1)$
and $2l+O(1)$. We may demand loss at most
$C P_K l^{1/3}$ and moving range $C P_K l^{2/3}$
on all these links. In the original law use the
bound M, Lemma~59.2, at parameter $K^{\lambda/4}$
and arbitrary power error in $1/K$ in the upper
limit. Apply the marginal density bound to each
of these tests inside its time range. They are
also valid with high probability in the changed
sample. The links from the anchors of the part
to the faces of the candidate or the extra
intervals use only unchanged time intervals
and have cost at most $C P_K h$ by the same
argument at scale $s$. Concatenate with the
designated crossings. This proves the two
attachments, at cost $C P_K h$, at every step
in a changed tube. If the initial desired cut
is elsewhere in the candidate, retain the old
link up to the first step reading a changed tube
or the portion after the last such step in reverse.
The discarded part has old upper bound $C P_K h$
by M, (63.4). In sums one may first specify
the first or last such step, or absence of any,
at cost $O_K(\log r)=o(h)$. The attachment just
proved now suffices at that step. Each link
stays in the prescribed line tube, since
$P_K b=o_K(r^2)$, so another change along
a separated line cannot affect it.

The full density bound gives the same upper tests
at $B_i h$ as in M, by the exponential part of
(61.1) in the upper limit. Choose the powers in
those caps for $p_0^{-J}$, and $\lambda$ so small
that $B_2=o(K^{1/30})$. Increase the multiplicative
constant in the attachment cost before fixing
the levels, if needed. The marginal tests just
proved cost less than any fixed inverse power
of $K$ in the upper limit on raising the initial
test exponent. This covers the polynomial number
of candidates, the two levels and all their
small intervals. All tests of individual changes
can be made for the deterministic grid of candidates
before selecting a center, with one independent
generation per box and level. Thus the conditional
probability and bounded density argument of M
using Markov, the transfer in Corollary~\ref{flocal}
and a uniform mixture over lists of disjoint
candidates applies without change. As in M,
mark the entire designated candidate, including
the unchanged parts. In the tracking argument
use the new attachments both at the last marked
step of an earlier part and at both ends of a
group. All intervening unmarked pieces read the
old data. In particular the loss on switching
lines and the common increment bounds in the
four assignments are unchanged. This proves
the required version of Lemma~63.4.

\step{Matching}
The prices in M, Lemma~64.1, obey the same
bounds by the comparisons just verified.
For items 2 and 3 the application of M,
Proposition~61.1, uses as prices the group
prefixes and continuations at the two faces,
so Proposition~\ref{fcommon} suffices. The
preliminary assertion (64.1) uses the fixed
comparison with the disjoint prefix retained,
as in Section~2 above. For Proposition~64.3
use the lines just constructed. The lower
construction connects outside the four rows
by unchanged data. Every gap between pieces
removed at the first and last marks uses only
unchanged data. The comparison on the common
bands away from the changes exchanges tails
at actual meetings. This preserves the total
of the two scores, including the moves at the
meeting by exchanging them with their tails.
Thus the same ratio comparison for sums and
the same equality with multiplicity for maxima
hold. These are all the uses of the payment rule
and the change in M, Section~64. No increase of
the old scores is required.
\end{proof}

