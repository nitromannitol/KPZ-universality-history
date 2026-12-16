
\section{Counting locations by replacing one region}\label{pcount}

Work with the directed matrices and conventions of M, Sections
24--26. For this section we need the estimates there, the high
crossing at retained times in the corollary labelled \texttt{regular}
and the estimate \texttt{meshnear}. As in M the score of a
sequence of stations on the cuts is the sum of the entries of
the step matrices. A meeting means distance at most $3R_0+10$
at a cut. With no meeting, the regions of data of two sequences
are disjoint, by the bound $R_0+2$ about each entrance. Use
\citet[Theorem 6]{AGH} on the independent pairs whenever we
test disjoint occurrence.

We allow a fixed interval in the moving coordinate and require
each step used by a competitor to stay and read data within it.
It may also be the whole line. The offers at the two
ends are separate functions, allowing $-\infty$ as a value.
When requiring connections we include the spatial restriction.
Use the definitions of $a,z,Q_z,E_z(C_0)$ in M, Section 26,
with $Q_z$ and one additional $W_r$ on either side contained
in the permitted interval. We use $G_z$ for a test on the
inputs of $Q_z$.

\begin{proposition}\label{pfirst}
\proved Under these estimates, for each $\epsilon>0$ we can
take $\PP(G_z)\ge1-\epsilon$ and obtain
\[
 \E\left[\left(\sum_z\ind_{E_z(C_0)\cap G_z}\right)^j
          \ \middle|\ \text{exterior of }\bigcup_z Q_z\right]\le C,
       \qquad j=1,2 .
\]
The time margins, multiplicity and uniformity are as in M,
Proposition \texttt{countmeet}. This includes taking the two
problems equal.
\end{proposition}

\begin{proof}
We give details of the change of law. A new high piece has
to be accessible on both sides. The test for failure of access
at its initial state reads only earlier steps. The test at the
other end reads only later steps.

\step{Link estimates}
In units $r,W_r,S_r$ about $z$, take a band of time $[0,h]$
with $0<h<1/2$ on cuts. We use two estimates, both within
spatial distance $3$ of the central line.
\begin{enumerate}
\item For every $\delta>0$ and all sufficiently small $h$, with
probability at least $1-\delta$, every cut state within distance
one in this band is reachable from the first face, and can
reach the last face, with scores at least $-1$. The position
on each face is free within distance three.
\item For each fixed $\delta>0$, with probability at least
$1-\delta$, the same conclusions hold for every state in the
same band with scores at least $-C_\delta$, uniformly for
$h<1/2$.
\end{enumerate}
The tests use only the steps of the band within $Q_z$.

Indeed take an earlier retained size $l$, with $J=r/l$ as
large as necessary within fixed bounds, by M, \texttt{between}.
Use a further halving of the retention parameter and reduce
the fixed lower exponent in the scale margins of M if needed.
For the estimates of M, Proposition \texttt{compact}, at $l$
use centers on a grid of spacings $l,W_l$, rounded to stations,
covering this band enlarged to time $[-1,1]$ and space
$[-2,2]$ in the original units. Apply the proposition on
fixed windows, say of radius ten, with $Z=(C\log J)^C$.
There are $O(J^2)$ centers by M, \texttt{ratios}. By M,
\texttt{singlefreq}, the probability of any failure is as
small as desired. We may extend by independent data to make
these estimates. Write $P=(C'\log J)^{C'}$ for an upper bound
on the constants. For a duration at most $l$, from a given
state in the range, item 3 of \texttt{compact} gives a
connection of score at least $-P S_l$ with other end within
$P W_l$, in either orientation. To bound the whole spatial
range of this connection, apply item 2 on an enlarged window
of size $P+10$ at the same center, on the same passing event.
This costs another fixed power of $P$. All such bounds are
less than $W_r/4$ in space and $S_r$ in score for large $J$
by M, \texttt{pastpower}. There is room for the data regions
by M, \texttt{thin}. This proves the first assertion when
$h\le1/J$. For the second join consecutive durations $l$
at the same moving position up to rounding, using item 1
and then item 2 of \texttt{compact} on each, and the preceding
free connection for any final partial duration. The sum of
the losses is at most a fixed multiple of $(1+J)P^C S_r$.
Taking the bound over the fixed allowed range of $J$ gives
the second assertion. The actual existence tests just obtained
are internal even though independent extensions were allowed
for their probability estimates.


\step{Changing a short band}
Keep $M_0=200C_0$, the two regions $N_0,N_1$ of radii
$W_r,3W_r$, the earlier scale $s$, the integer $k$, the
function $F$ and the choices $B,B_1,D,\theta,b$ of the
proof of M, Proposition \texttt{countmeet}. Thus $h=ks/r$,
$H=b k S_s$, $H_* S_r=B_1 k S_s$ and
\[
 F=F(b)\ge e^{-C_B k},\qquad
 F(b-\theta)^2\le e^{-c_2 k/2} F,\qquad
     \theta k S_s>M_0 S_r,\qquad H>2 M_0 S_r .
\]
Those choices use the single high crossing and the estimate
\texttt{bandupper} of M, valid here by concatenation,
independence on time intervals and the estimate
\texttt{diamcharge}. In particular the probability of any
piece within $N_1$ scoring strictly above $H$ is at most
$C F+e^{-3 C_B k}$. Indeed a piece of diameter less than
$W_r/2$ is covered by a fixed number of translates of the
search for $F$ in the sense that one translate suffices
from this list. The identical estimate holds for $b-\theta$.
One may and does require $k$ sufficiently large and $h$
sufficiently small, both within fixed scale ratios. The
translation count here is absolute.

Replace the entire region within moving distance $4 W_r/5$
in the band by an independent draw conditional on the event
defining $F$. This event uses only the replaced data. The
density of the output is its indicator divided by $F$, also
given all inputs outside $Q_z$. The three conclusions of
M, \texttt{countmeet}, in the step forcing a high piece, hold
with arbitrarily high probability for that output. More
precisely a piece within $N_0$ scores strictly above $H$.
The bounds $H_* S_r$ on scores and $-8 H_* S_r$ for pieces
of diameter at least $W_r/2$ within $N_1$ have failure
probability at most $e^{-3C_B k}/F$. Two nonmeeting pieces
in $N_1$ scoring at least $H-M_0 S_r$ would give disjoint
occurrence of two strict exceedances at $b-\theta$, of
probability at most
\[
                 (C F(b-\theta)+e^{-3C_B k})^2/F
\]
under the new law. All these errors can be taken smaller
than any fixed positive number.

We add two conclusions. Every piece in $N_1$ with ends in
$N_0$ scoring strictly above $H$ admits the two links of
the first link estimate, to its beginning and from its end.
Indeed failure implies disjoint occurrence of a strict
exceedance in $N_1$ and failure of the first link estimate.
The latter has a witness using only steps strictly before
the piece, or only steps after it, using the respective
half-open intervals of payments. This includes the entire
range of possible links allowed by the test. Hence under
the new law this exception has probability at most
\[
                   (C F+e^{-3 C_B k})\delta/F .
\]
Take $\delta$ small enough first and then $h$ small enough.
Finally require the second link estimate on the whole band
with a possibly much larger constant. Now $F$ has a fixed
positive lower bound, so even division of the exception
probability by this lower bound suffices. All tests use
only $Q_z$. Choose the total exception smaller than
$\epsilon/4$. Therefore on an input test $G_z^0$ on $Q_z$
of probability at least $1-\epsilon/2$ the conditional
success probability of the change is at least $1/2$.

\step{Comparison of maxima}
Write $B_0=C_0 S_r$. Suppose $E_z(C_0)$ and let $l_J,r_J$
be the prefix and suffix values of the two witnesses, through
their states $a_J,b_J$ at times $t_z-2a,t_z+2a$ respectively.
They include their offers. For the old maximum $M_J$,
\[
 l_J+r_J\ge M_J-2B_0 .
\]
Every old prefix to a state in $Q_z$ has value at most
$M_J-r_J+B_0$, every old suffix from such a state has value
at most $M_J-l_J+B_0$, and every old piece between such
states scores at most $4B_0$. These follow by the required
connections and use separate offers.

Let $H'$ be the largest score within the band on a piece
in $N_1$ with ends in $N_0$ after the change. We have
$H<H'\le H_* S_r$. Every step reading the replaced region
has both ends within distance $9 W_r/10$, since $R_0=o(W_r)$.
As in M, a piece between such ends in the band leaving $N_1$
has nonpositive score. To verify this, split off the
portions between visits to $N_0$ that leave $N_1$. On
each such excursion the legs out to distance $2W_r$ and
back from that distance have scores at most $-8H_* S_r$
each by the diameter test, including overshoots of size
$o(W_r)$. The intervening part uses unchanged data and
scores at most $4B_0$. The remaining portions between
excursions cost at most one upper bound $H_* S_r$ each.
There are at most one more of these than excursions.

To obtain a new crossing through the piece of score $H'$,
use the first links to the faces of the band. From $a_J$
to the first face and from the last face to $b_J$ use the
old connections in $E_z(C_0)$, which read no changed steps.
Thus the new maxima satisfy
\[
              M_J+H'-5 B_0\le M'_J\le M_J+H'+4B_0 .
\]
Here the lower bound uses $2 S_r\le B_0$, and the upper
bound uses the old prefix and suffix estimates up to the
first and after the last step reading the replaced region.
The new witnesses retain the prefix through $t_z-4a$,
the indicated position bounds and slack at most $9 B_0$.
Every path of that slack must use the replaced region and
its piece between the first and last such uses inclusive
scores at least $H'-18 B_0$. By the excursion bound it stays
inside $N_1$. Every pair of paths of this slack therefore
has a meeting in the band within $3W_r$ of its center line.
This argument remains valid with the spatial restriction
since all new links are permitted.

Define $F_z$ to require existence of the new witnesses with
these prefix, position and slack properties and the forced
meeting for all pairs of this slack. At most a bounded number
of $F_z$ can hold at once. Their times differ by at most
$5a$ since the later witnesses otherwise have no earlier
meeting. The meeting of one pair within the other band
then bounds the distance of the center lines by
$(C_0+4)W_r$. Counting with the prescribed multiplicity,
and using the density bound and the conditional success
probability, gives the first moment bound with $G_z^0$.


\step{Earlier centers}
For the second moment we count only centers $z'$ with
$t_{z'}\le t_z$ when changing the data at $z$. We claim
that on a successful change all but a bounded number of
these occurrences of $E_{z'}(C_0)$ persist with a larger
fixed constant $C'_0$. The second link estimate is used
only for this claim.

Keep each old witness at $z'$ if none of its steps read the
changed region. Otherwise keep the prefix up to the entrance
of its first such step. From this entrance within $N_0$
use the second link estimate to the last face of the
band. From there use the old connection to $b_J$ at $z$
and then the old suffix worth $r_J$. This new suffix is
worth at least $r_J-B_0-C_\delta S_r$, whereas the old
suffix was worth at most $r_J+3B_0$ by the prefix and
suffix comparisons at $z$. Together with the upper bound
on $M_J'$ this costs a fixed multiple of $S_r$ in slack.

Discard the earlier centers within time $22a$ and moving
distance $(C_0+10)W_r$ of $z$, a bounded number. For every
remaining $z'$ the prefix through $t_{z'}-4a$, the positions
in its prescribed time window, the crossing between its
two cuts and the connections there are unchanged. Indeed
if the time windows are close but the center lines far
apart, none of the specified paths in that window read
the change, by their old position bounds. Any first use then
comes after the window. Also $Q_{z'}$ is unchanged. This
proves the claim, with $C_0'$ taken uniformly for the fixed
choices of scale ratios above.

Use $G_z=G_z^0\cap G_z^1$, with $G_z^1$ the first moment
test for $C'_0$ of probability at least $1-\epsilon/2$.
Let $Z_0$ count the original tests with $G_z$, and $Z_1$
count the enlarged tests with just $G_z^1$. Bound $Z_0^2$
by twice the sum over its occurrences of the number of its
occurrences at the same or earlier times. On success at $z$
this last number is at most $C+Z_1$ on the output. Hence
conditionally on the prescribed exterior
\[
            \E Z_0^2\le C \E\left[(C+Z_1)\sum_z\ind_{F_z}\right]
                        \le C'
\]
by the density bound, the bounded count and the first
moment estimate. This completes the proof.
\end{proof}

In particular M, Corollary \texttt{detect}, holds verbatim.
Its independent refresh uses the simultaneous original and
refreshed bounds of Proposition \texttt{compact}. The only
input from the preceding change of law is the first moment.
The second moment will be used in M, Section 32.

