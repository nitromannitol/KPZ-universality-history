
\section{A loss for disjoint paths in a common optimization}
\label{sec:fixedcross}

We give the version of Sections~\ref{sec:negative}--\ref{sec:common}
needed at the fifth moment. There are two changes. Only fixed
subdivisions are used before the size goes to infinity, so that
upper limiting exponential tails suffice. More importantly, for
logarithmic sums we have to exclude a large \emph{aggregate} of
disjoint pairs at the original lattice scale. An estimate just for
maximizing cut positions would not suffice to compare ratios of
partition functions. For comparison, see
\citet[revision \texttt{dac66ce}, \texttt{tails:pressureflags},
\texttt{tails:relinterval} and \texttt{tails:flagbridge}]{Unew}
for a common visit under positive limiting upper-tail intensities
at the selected scales. Its proof uses high individual sites
in the comparison interval. At the quadratic contacts here,
$n^{5/3}\PP(\eta>c n^{1/3})\to0$ at every fixed $c>0$. We use
gains on entire subintervals and prove a cost for disjointness,
without specifying a single site shared by every near path.

Take a deterministic interval of $n$ rows, and put
$h=n^{1/3}$, $w=n^{2/3}$. Use moving positions about a fixed
reference line. Allow arbitrary offers $\chi(x,y)$ on pairs of
stations at the two faces, including $-\infty$. The score is the
centered departure score plus the offer. We can use all paths
or restrict to a deterministic moving spatial interval. Allow only
finitely many finite offers, with no bound on their number. Both
the interval and the offers may be fixed by the data outside the
permitted region. In that case the probabilities below are conditional
on these data. We take a fixed $D\ge1$, testing paths in
$[-Dw,Dw]$ which also stay at distance at least $w/D$ from any
wall. The total $M$ uses all permitted paths, with no test on
position or distance from a wall. We call a class of tested paths
near with tolerance $\theta$ if its aggregate is finite and at least
$M-\theta h$.

\begin{proposition}\label{fixedcommon}
Fix also $0<\epsilon<1/3$. For any $p>0$ there exists $\theta>0$
such that with probability at least $1-p$ for all sufficiently large
$n$, the following hold.
\begin{enumerate}
\item At every row between fractions $\epsilon,1-\epsilon$,
any two stations through each of which there is a near class
are at distance at most $\epsilon w$.
\item The aggregate of ordered pairs of tested paths disjoint
throughout this middle interval is either $-\infty$ or less than
$2M-\theta h$. Each path has its own offer from the same list,
with no restriction on their order.
\end{enumerate}
The estimates are uniform in the permitted interval and offers.
\end{proposition}

We first give the estimates used in the proof. A crossing of a
slab below may carry a restriction, with aggregate taken only over
the permitted paths. For an upper bound one may always extend
the rewards by independent ones and use unrestricted crossings.
Tests using only the given data have their original probabilities.
A statement about fixed subdivisions allows lengths rounded to
integers. With a fixed number of cuts inside a bounded multiple
of $w$, passing from the aggregate on the cut lists to a maximum
costs $O(\log n)$, with a constant depending on the subdivision.
When we consider tilted sums on the full reachable set of a single
station or a bounded window the same convention applies since
the number of stations at each cut is polynomial in $n$.

\subsection{Costs of subdividing}

For a slab of length $l$, write $s=l^{1/3}$, $b=l^{2/3}$ within
this subsection. By \eqref{fifthcharge} and \eqref{fifthsizecon},
for paths starting in a cell of width $b$, the variable given by
the supremum of
\begin{equation}\label{simplecharge}
               K_{\ge L}/s+c L
\end{equation}
has tail at most $C e^{-cu}+o_l(1)u^{-3}$ at $u\ge1$.
Here one takes the supremum over $L\ge0$, endpoint pairs and
durations in the slab, using the centered aggregate for paths
of moving diameter at least $L b$ with the specified endpoints.
The bound applies also with the final end specified. We record
two consequences for $m$ successive slabs of length $l$, taking
$l\to\infty$ with $m$ fixed. Use cells of width $b$ throughout.
The following bounds hold for each $m$, with constants independent
of it. For adjacent integer lengths use the same units, say those
of the shorter length.
\begin{enumerate}
\item For paths starting in $J$ given cells in the first slab, the
upper limit of the probability that some crossing of moving diameter
at least $L b$ has score greater than
$ s(C_0 m-c_0 L+z)$ is at most
$C J\exp(-c(m+L+z))$, for $L,z\ge0$ fixed. One may aggregate
over such paths with fixed endpoints and over the terminal stations.
\item With upper limiting exception at most $C J e^{-c m}$, on
every list of cut stations beginning in those cells with sum of
the $m$ crossing scores at least $-m s$,
\begin{equation}\label{roughvar}
       \sum_{i=1}^m (|j_i-j_{i-1}|+K_i^+/s)\le C_1 m .
\end{equation}
Here $j_i$ are cell indices and $K_i$ are the centered scores
between consecutive stations.
\end{enumerate}


Indeed for each fixed $m,J$ first restrict all positions to a
large finite set of cells around the initial cells. Omitting paths
that leave them costs arbitrarily little in probability by
\eqref{simplecharge} on the whole duration and its diameter
penalty. In the second claim \eqref{simplecharge} applies because
the products of the indicated crossings contribute to the full
score, and a distant cut implies the required diameter. For the
first claim use a margin of $s$ on the score threshold for the
retained paths to pay for aggregation with the omitted paths.

On the finite set of cells truncate \eqref{simplecharge} from
above at a large fixed number $B$. The probability that any such
cap acts tends to zero as $B$ increases \emph{after} the upper
limit in $l$. For small fixed $\lambda>0$ the upper limiting
expectation of the exponential of $\lambda$ times the positive
part of a capped variable is bounded by $C$ independently of $B$,
by integrating the tail through $B$. Use independence in time.
For a fixed cell list and fixed integer parts $L_i$ of the
diameters in individual slabs, \eqref{simplecharge} pays a penalty
$c L_i$ and $|j_i-j_{i-1}|\le L_i+2$. Also $\sum_i L_i\ge L-m$
in the first claim. Use exponential Markov, keeping a third of
the penalty for $L$ and a third for the cell steps, and sum the
remaining geometric factors for all $L_i$ and cell steps. This
gives the first claim for sufficiently large $C_0$ and sufficiently
small $c_0$, since the logarithm of the number of detailed cut
positions costs $o(s)$ for fixed parameters. In the second claim
use that a sum at least $-m s$ and \eqref{simplecharge} bound both
sums on the left of \eqref{roughvar} by a constant times $m$ plus
the sum of the positive parts, in units $s$. To sum the lists keep
a positive multiple of $\sum_i |j_i-j_{i-1}|$ on the left as well,
using that same estimate twice. Taking $C_1$ large gives the claimed
exception by exponential Markov. Remove the two restrictions in
reverse order.

\subsection{A strict free deficit with no exponential moment}

\begin{lemma}\label{cappeddeficit}
For some $\delta,\lambda,e_0,c_1>0$ and for every fixed cap $B\ge1$
the following holds at all sufficiently large $l$ depending on $B$.
For a starting cell $I$ of width $\delta b$,
\begin{equation}\label{capdef}
 \E\exp\left(\lambda\min\left(B,
     \sup_{x\in I,y}\{K(x,0;y,l)/s+e_0|y-x-vl|/b\}\right)\right)
                                 \le e^{-c_1}.
\end{equation}
We can require $\lambda e_0\delta<c_1/4$.
\end{lemma}
\begin{proof}
We detail the changes to Lemma~\ref{negative}. Write
$U_l^\vee(x)=\max_y K(x,0;y,l)$, where the maximum is used
only on the last row. Its mean is nonpositive by the definition
of pressure, for either rule. It has bounded second moment in
units $s$ by \eqref{simplecharge} and Lemma~\ref{fivereg}.
Take the greedy value at length $2l$ from station zero, maximizing
at the two successive steps of length $l$. Its expected value is
$2\E U_l^\vee(0)$. On a first-slab event of probability at least
$3/4$ the chosen first endpoint $y$ satisfies
$|y-vl|\le C b$, the first score is at most $Cs$ and the score to
$z$, the nearest station to $vl+(C+10)b$, is at least $-C's$.
Use the same two bounds to choose first $C$, then $C'$.


Fix this first slab. At the start of the second slab take
$k$ intervals of length $d=\lfloor l/B_0\rfloor$, with
$k=\lfloor B_0^{2/3}/D_0\rfloor$, where $D_0$ is large and
then $B_0$ sufficiently large. From $z$ require gain at least
$d^{1/3}$ in each successive interval along a rounded line,
confined to a tube of radius $C_* d^{2/3}$. This event has
probability at least $p_*^k$ by Lemma~\ref{fivereg}, item 2.
In the same band a path from $y$ entering the tube has moving
diameter at least $b$. Except with conditional probability at most
$1/8$ given the required gains, the score for such paths of diameter
at least $L d^{2/3}$ is at most
\[
                   -d^{1/3}(k+c' L)
                  \qquad(L\ge0).
\]
Indeed use the first subdivision estimate at integer thresholds
from $\lfloor b/d^{2/3}\rfloor$ upwards, paying for both the loss
$k$ and a small multiple of the diameter by the penalty there.
One may sum up to a fixed large cutoff and control all farther
diameters by \eqref{simplecharge} on the full band, dividing the
farther range dyadically. Thus the upper limiting unconditional
cost is at most $C e^{-c B_0^{2/3}}$ with constants independent
of $D_0,B_0$ for $D_0$ large. Choose $D_0$ so division by $p_*^k$
is affordable, then increase $B_0$.

The continuation from any final station of the band at moving
distance $a b$ from the initial line from $y$ scores at most
$(C_2+a)s$ with conditional probability at least $7/8$
simultaneously. Indeed the later data are independent and
\eqref{simplecharge} is summable over these cells. The penalty
in the band pays $a s$ since $b/d^{2/3}\gg s/d^{1/3}$ as $B_0$
increases. For paths avoiding the gain tube in the band the full
second score from $y$ is bounded by $C_2 s$ with conditional
probability at least $7/8$, increasing $C_2$ by \eqref{simplecharge}
since this aggregate is independent of the gain event. Finally
the continuation from the end of the gain trial scores at least
$-C_3 s$ with conditional probability at least $7/8$ by
Lemma~\ref{fivereg}. The constants $C_2,C_3$ can be taken
independent of $B_0$. Thus for $B_0$ large enough, since
$k d^{1/3}/s$ can be made arbitrarily large, the free value at
length $2l$ exceeds the greedy value by $s$ with probability
bounded below. This absorbs the $O(\log l)$ cost of maximizing
over diameter classes, over end stations of the band and over
visiting and avoiding contributions in sums. The full value is
always at least the greedy one. We have proved
$\E U_l^\vee(0)\le -c_2 s$.

As $\delta\downarrow0$ the gain by allowing all initial positions
in $I$ rather than a single one tends to zero in first norm in
these units, in the upper limit in $l$. Indeed restrict to a large
compact set of final positions by \eqref{simplecharge} and the
fixed lower trial, then use Theorem~\ref{fifthcompact}. The same
bounds give uniform second moments for this difference. Adding
the displacement price costs $O(e_0)$ in expectation for small
$e_0$ by the diameter penalty and the trial. Thus the supremum
has strictly negative mean bounded away from zero and bounded
second moment. After capping it still does. The upper limiting
second moment of its positive part times the exponential of
a sufficiently small multiple of that part is bounded uniformly
in the fixed cap, by \eqref{simplecharge} integrated to the cap.
Taylor expansion with the remainder bound used in
Corollary~\ref{expnegative} proves \eqref{capdef}. Shrinking
$\delta$ ensures the last requirement.
\end{proof}

