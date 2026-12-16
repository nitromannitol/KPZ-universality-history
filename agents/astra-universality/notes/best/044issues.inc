
\subsection{Two specified large values}

\begin{proof}[Proof of the row bound in Proposition~\ref{btwopath}]
First take $r\le h_0$. We have
$r\le h_N\le R^2 r$, $t_N\ge h_N$, $w_N\ge h_N$,
increasing $h_*$ as needed. For the boundary
case every counted position is within $4r+2$ in
physical space of a fixed end by speed. Hence
there are at most $C r$ rows and at each at most
$C r^2$ supports for a large value. This gives
$C r^3\PP(X>b_r)$, sufficient for \eqref{bissue}.

For a fixed row of a fixed final cell, there are
at most $C w_N r^3$ choices of two disjoint
supports within $20r$ of the same position.
Indeed the first lies in a rectangle of sides
$O(w_N),O(r)$ and the second has $O(r^2)$ choices.
Both are inside every relevant passing region
at a last ordinary comparison, by the sizes
of that region and $p<N$. In the nearby case
of the preceding proof they too cannot coincide
with an earlier large representative of the
first descent. Denote $b_r$ by $b$. Prescribe
these two representatives and fix their data,
using the failure estimates in Section~\ref{bgaps}
with at most four additional prescribed sites.
If neither representative is used in any of
the records or failure witnesses in that calculation,
their probability factor is $\PP(X>b)^2$.
There are $O(t_N)$ possible rows. The expected
count in this case is thus at most
\begin{equation}\label{btwo}
 C t_N w_N r^3 \PP(X>b)^2
     \le C r^{-2}(r/b)^{10}\Gamma_N^{-3}a(b)^2 .
\end{equation}
Here and below all counts use a union over
rows of the final cell, without a union over
positions other than the specified supports.

Otherwise let $i$ be the first use of either
representative in the descent being counted.
We can drop all further tests in this descent,
including the remaining tests at $i$. Terminate
the record intervals at their last records
strictly before $i$. The same disjointness and
allowance rules apply to this shorter list.
For every fixed $i$ its description sum pays
for the portion of \eqref{bnumber} through $i-1$,
since it is precisely the sum of
Section~\ref{bgaps} with final index $i$.
The supports and row are still counted at $N$.
In place of one of the two probabilities in
\eqref{btwo} use just $\PP(X>h_i)$.
Including the remaining number of possible
final cells costs at most
\[
 \begin{split}
  C t_N w_N r^3 R^{\Omega[i,N)}
                  \PP(X>h_i)\PP(X>b)
   &\le C r^{-2}(r/b)^5 a(h_i) a(b).
 \end{split}
\]
This is \eqref{bvolume}, using $R^{-3g_i}\le1$.
It covers also $i=1$ with a bounded initial
allowance. For a first use at the initial
failure use instead the full threshold $A_0$
in this probability. The resulting factor
$C_R R^{-(10-5\delta)\lambda_0}$ absorbs
the initial spatial multiplicity, summing
the initial exponent at a bounded cost using
$\sup a<\infty$. A different initial failure
when $i=1$ pays for its own initial multiplicity
as before. Summation over $i$ uses
$\sum_i a(h_i)\le C\E X^5$. This proves the
first term of \eqref{bissue}.

The error with probability $C_A r^{-A}$ uses
only the indicated square. Take a geometric mean
with the link and moderate failure bounds on
unprescribed data. If large witnesses on the
square are prescribed, this operation by itself
would lose their fifth power. We give the
additional verification needed here.


Increase the radius in the two-value bound to
$22r$ and exclude its event. Every prescribed
large representative of the descent has size at
least $h_N>b$. Thus at most one such support meets
the square. This holds also in the nearby case
with two lists. The local error of Lemma~\ref{bswitchlemma}
has probability $C_A r^{-A}$ even given the data
of two specified pairs. Indeed in the count above
$r^{.998}$ allow two additional rows, and in
the upper estimate split also at the prescribed
pairs (on tested layers their positive payments
are at most $b$). Use an independent extension
at the prescribed sites for arcs avoiding them.
In the lower construction of Q, Lemma~1.2 omit
the bounded number of parallel trials whose
data meet them. The spatially separated middle
tubes and initial finite column tests in those
trials use disjoint sites. In the circuit estimates
for continuation and for the greedy starts lose
at most a constant from the two prescribed pairs
as in N, Lemma~3.1. This proves the claim under
these prescriptions. The geometric mean now
retains all original amplitude probabilities.
The union over $O(t_N w_N)$ possible positions
and rows and this fractional power of the
rapid error give $C r^{-10}$ on choosing $A$
large enough.

If $r>h_0$, first count positions within moving
distance $C(1+\sqrt{r/h_0})w_0$ of the line of
the endpoints. The number of rows is at most
$C T$. At each, as above, use at most
\[
       C\big((1+\sqrt{r/h_0})w_0+r\big)r^3
\]
choices of supports. Since $T w_0\le C h_0^5$
and $T\le C h_0^3$, this gives the required bound.
For the successive dyadic enlargements use the
initial test at allowance $L\ge C(1+\sqrt{r/h_0})$
up to the speed bound. Any specified position
farther away with the required score forces
failure of this test at some comparable or
larger allowance by considering the largest
excursion on the witnessing paths,
as in the initial test of M, Section~53.1.
One may sum the discarded masses over all larger
allowances since the discard exponent is $c L^2 h_0$
and the slack here is $r$. For the competing
path itself use its priced score, with just the
one path. With the two supports prescribed the
probability factor in addition to theirs is
at most $C L^{-8}$ by the single-value and link
tests and \eqref{bmod}, unless one prescribed
value itself exceeds $c_R L^{2-\delta}h_0$.
In this last case replace one probability by
$C_R L^{-10+5\delta}h_0^{-5}$ and retain
$\PP(X>b)$ for the other. The width factor
$L w_0$ is summable against this power, with
$T w_0\le C h_0^5$. For the width term $r$
use $T r\le C h_0^3 r$ and
$L\ge c\sqrt{r/h_0}$ to absorb $r/h_0$ as
well. The rapid error in this case needs only
a union over $O(T^2)$ positions. This proves
\eqref{bissue} in all cases.
\end{proof}

