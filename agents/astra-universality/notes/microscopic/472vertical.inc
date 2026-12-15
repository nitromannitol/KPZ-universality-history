
\subsection{High scores with the original lattice payments}

We need the construction of Section~\ref{sec:lines} for aggregates
at both temperatures, at selected centers. Take $r$ even. Use
the four rows \eqref{rows} in the current coordinates with payments
on departure. Use constants $D_1\ge2$, $0<\delta<1$, $H>D_1+1$
and $0<\xi<\delta/20$. Take $D>4D_1+10$ sufficiently large for
Lemma~\ref{joinedest} with the required small exception. In each
row in each sample take one or two lines, with the same bounds
as in Proposition~\ref{lines}, including on the offsets, and
separation $\delta$ for two lines. Use the lines of sample $k$
on the two outer rows of assignment $(k,j)$ and of sample $j$
on the two inner ones.

\begin{lemma}\label{rawlines}
There is a randomized increasing change of the two samples,
with output density bounded by a constant for any specified
centers, using only the four rows and $|y|\le D_1+1$.
It does not use the lines or offsets. With small exception in
the input, for each such choice of lines and offsets there is
conditional probability at least $p>0$ of the following assertions
simultaneously in the four assignments. Both the density bound
and $p$ are uniform in $r$ and the experiments. Mark the steps
paying in the designated boxes of the operation, whether or
not the particular payment changes. In each row there is a
deterministic common level $S\ge10H$, depending only on the
parameters and the length of the row in local units.
\begin{enumerate}
\item Between the rounded ends of each line $i$ the new score
is at least $S+\omega_i-\xi$ in local units.
\item Consider a piece from a marked step to a marked step in
this row, including both steps, with no restriction on the
intermediate path. Fix the two steps, possibly the same.
If its aggregate is at least $S-H$, these steps are within
$\xi$ in space and time of the respective ends of the same
line $i$. The aggregate is at most $S+\omega_i+\xi$.
\end{enumerate}
\end{lemma}
\begin{proof}
We give details on uniformity in the center, and on summing
over repeated visits. Write $\alpha=1$ or $1/2$ for the row
length, divide it into $K$ parts rounded to rows, and use
\[
     s=\alpha r^3/K,\qquad b=s^{2/3},\qquad h=s^{1/3},
     \qquad P_K=K^\lambda .
\]
Here $\lambda>0$ will be sufficiently small, $K$ sufficiently
large, then $r$ sufficiently large. A deterministic grid in the
\emph{old sample} supplies candidate boxes of moving radius
$D_2 b$ and duration $\lfloor s/8\rfloor$. Use centers at spacings
$b$ in moving position and $\lfloor s/100\rfloor$ in time,
independently of the location of the selected point. For each
part take the time nearest its midpoint, using the boxes there
within distance $2b$ of the window $|y|\le D_1$. They lie in
the middle third of the part. For each line use the nearest box
at that time. At the faces of the part the anchors on the line
are within $C_{D_1}b$ of this box center in moving position.
Take consistent rounding of anchors, including under translation
in assignments. The boxes lie within $o_K(1)$ of the line in
local units, for its chosen list, and within $|y|\le D_1+1$
for all candidates. Here $o_K(1)$ tends to zero as $K$ increases
with $r$ sufficiently large depending on $K$.

In each candidate, impose a crossing between rounded central
stations gaining $a h$ in physical units, inside the box. This
increasing event has probability at least $\exp(-C a^{C'})$
for $a\ge1$ fixed and $D_2$ sufficiently large. Indeed concatenate
$\lceil C a^{3/2}\rceil$ shorter crossings confined as in
Lemma~\ref{fivereg}, using \eqref{fifthsizecon} for their gains
and widths. Couple by coordinatewise increase as in
Section~\ref{sec:projection}, separately for two levels $a_1,a_2$.


With small exception require the following on the old samples.
From every allowed anchor at the beginning of a part to each
station in the corresponding candidate, and from each such
station, also after one step, to every allowed anchor at the end
of the part, there are connections of score at least $-P_K h$
confined within distance $o_K(1)$ of the line. Use
Lemma~\ref{fixedplane} with parameter $K^{\lambda/4}$
at scale $s$ after translating, with an arbitrarily high power
in the exception. The velocities in those units are bounded.
There are polynomially many spatial and time windows in $K$
even for all possible centers in a unit box, and the test can
be made in a fixed enlargement since $K^{\lambda/4}b=o_K(r^2)$.
This justifies Proposition~\ref{testtransfer}. We can also use
the following upper bound in every assignment before changing
the payments, for pieces over at most $m$ consecutive parts with
ends in $|y|\le D_1+2$, of scaled moving diameter at least $L$:
\begin{equation}\label{linepiece}
       R\le C P_K m^{1/3}h-c (K/m)^{1/3}\min(L,D)\, r.
\end{equation}
Here $R$ is in physical units. Use Lemma~\ref{joinedest} with
the dyadic lengths down to order $1/K$, increasing $K$ to
absorb all fixed factors and logarithms in $P_K$.

For each candidate changed in isolation at level $a_i$, require
also an upper bound $B_i h$ on all pieces of duration at most
$2s$ with both ends in its one-step enlargement, staying
within $|y|\le D_1+1$ in that old sample. The probability of
failure in the original product experiment with the randomization
is at most $C\exp(C a_i^{C'}-c B_i)+o_r(1)$ for each deterministic
box. Use the density bound and \eqref{simplecharge}, on the
fixed number of slabs of length $4s$ about the time of this box,
and take a fixed enlargement in position for all possible
centers in a unit box. Take
\[
 a_1=P_K^2,\quad B_1=C(1+a_1)^{C'+1},\qquad
 a_2=20 B_1,\quad B_2=C(1+a_2)^{C'+1},
\]
increasing $C,C'$ as needed, then choose $\lambda$ so small that
$B_2=o(K^{1/30})$. These bounds allow a union over polynomially
many boxes in $K$. By Markov's inequality and
Proposition~\ref{testtransfer}, except for small input count the
conditional probability of simultaneous success of the generated
changes can be taken above $1/2$. To see the uniformity, generate
one randomization per absolute grid box and level for this test,
and require success for all boxes used by some center of the unit
box. Apply Markov before transferring this test. The operation
at a fixed center can use just the corresponding sublist.

The operation makes a uniform choice from all lists of disjoint
candidate boxes with levels, using at most two per part, and
applies the generated changes on that list. Use independent
choices in the samples and rows. Each fixed list has bounded
density by independence, as does the mixture, and the number
of possible lists is bounded for fixed parameters. It remains
to verify that one list gives the required effects on successful
generation.


\step{Tracking and switching}
In a tube of radius $\delta/10$ about a line define $U_j$ as
in Section~\ref{sec:lines} using the actual aggregate to anchor
$j$, and set $U_0=0$. The tube reads only common data and no
box chosen for another line in that row. Use one change in each
part for this line. As in \eqref{lineincrement},
\[
        a_i-2P_K\le (U_j-U_{j-1})/h\le B_i+C P_K
\]
if the change in part $j$ is at level $a_i$. For the lower bound
use the two anchor links and the crossing. For the upper bound
specify the last marked step before part $j$, say in part $d$,
or $d=0$ in its absence. The initial portion through that step
scores at most $U_d+P_K h$ by the attachment to its end anchor.
Specify also the first and last marked steps in part $j$, if
any. The piece between them including those steps scores at most
$B_i h$ by the single-change estimate. All remaining intervening
or final pieces are old and cost in total at most
$C P_K (j-d+1)^{1/3}h$ by \eqref{linepiece}. Subtract
$(j-1-d)a_1h/2$ using the lower bound. The logarithm of the
number of specifications is $O_K(\log r)=o(h)$, proving the
upper bound. Take $S=4 B_1 K h/r$, which does not depend on
$r$. Use the choice in \eqref{tracking}, giving
$|U_j-(S+\omega_i)r j/K|\le3 B_2 h$. In particular the first
conclusion follows.

Group successive marks as in \eqref{groupcost}, keeping in
one group only successive marks of the same line connected
inside its tube. For a specified group of line $i$ from part
$d$ through part $e$, with first and last marked steps fixed,
the aggregate is at most
\[
        U_e-U_{d-1}+2P_K h
             \le (S+\omega_i) r(e-d+1)/K+C B_2 h .
\]
Both attachments used here are within its tube. The remaining
pieces between groups and at the ends have the signed lengths
$m$ of Section~\ref{sec:lines}, so $m\ge-1$ and a piece lies
within $m+2$ parts. At either end it can be empty, in which
case $m$ counts the unused parts there. After subtracting
$4 B_1 m h$, its upper bound from \eqref{linepiece} is at most
\[
  \big(C P_K(m+2)^{1/3}-4B_1 m\big)h
          -c(K/(m+2))^{1/3}\min(L,D)\,r .
\]
This is $o_K(r)$ from above at either end and divided by $r$
tends uniformly to $-\infty$ for $m+2\ge K^{3/4}$. For shorter
internal pieces $L\ge\delta/20$, since the lines move by
$o_K(1)$ in the intervening time and a switch or departure
from the tube is required. Thus the same divergence holds,
by the choice of $\lambda$.

For $J$ groups the specification costs $O_K(J\log r)$ for
sums, including the choices of the endpoint steps of all groups
and their labels. The $4B_1 h$ terms add to $S r$, and the
other errors per group are at most $(D_1+o_K(1))r$. For large
$K$ the penalty for each internal piece exceeds
$10(H+D_1+1)r$. Thus the sum over $J\ge2$ is geometric after
paying for the specifications, with score below $(S-2H)r$.
The same bound works for one group missing at least $K^{3/4}$
parts at one end. With one remaining group the first and last
marks are within $o_K(1)$ of the two ends of that line. The
actual offset in the group bound gives upper score
$(S+\omega_i+o_K(1))r$. Since the first marked step determines
the line uniquely, this proves the second conclusion. The
assertions hold with the very same lists in the two assignments
sharing the changed parts of each row, by the common tube data
and \eqref{linepiece}. This proves the lemma.
\end{proof}

