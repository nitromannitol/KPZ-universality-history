
\begin{proposition}\label{prop:kpois}
\proved Both Poisson rules in Corollary~\ref{cor:elementary}
satisfy \textup{(S,I,N,$\mathrm T_0$)} in their interior. In both examples
arbitrarily distant entire rows of the unit-time kernel can
be dependent.
\end{proposition}
\begin{proof}
Use the normalizations in the proof of the corollary. It
suffices to keep the clock intensity $\lambda>0$ arbitrary,
the stay reward one and the lateral reward in $[0,1]$.
For the action take cost $\dot x^2/2$, positive marks bounded
by $b$ and intensity $\lambda>0$. Multiplication cuts a path
at the integer times. Deterministic cuts have no marks almost
surely. The factors are stationary and independent across time.

\step{Deposition}
At a ring one can wait, or enter the marked station from either
neighbor. The only nondiagonal entries are jumps of size one
to the same station. Thus no two finite entries are strictly
crossed. The order passes to the product, first on bounded
regions, then on all finite queries by the following estimate.
The probability of a chronological sequence of $k$ usable
rings from one station in time $t$, in either orientation,
is at most $(3\lambda t)^k/k!$. Indeed there are at most $3^k$
station words and the ordered time simplex has volume $t^k/k!$,
also for repeated stations by the Poisson factorial moment
formula \citep[Corollary 4.10]{LP}. In unit time a departure
from an interval to outside its enlargement by $R/3$ requires
at least $\lfloor R/3\rfloor$ rings. A union bound over the
starting stations gives the coupling in (I), by keeping these
disjoint enlargements. Free scores are nonnegative by waiting.
The same word bound with $k=\lfloor h_i\rfloor$ gives \eqref{kwindow} and \eqref{kpositive}, hence ($\mathrm T_0$).

For $|v|<\lambda$ a route exists with probability tending to
one by taking the first possible jumps in the required direction.
Their waiting times are independent exponentials of rate
$\lambda$. The word bound gives a fixed linear upper bound
with probability tending to one. In one factor prescribe
arbitrarily many rings at the start and then a prescribed
finite sequence of jumps. This gives $b_1(v)=+\infty$ and (N).
For distinct starts $x<x'<y$, reachability of $y$ from $x$
in unit time implies reachability from $x'$, by waiting until
the path visits $x'$. Each event has probability strictly
between zero and one. This proves dependence at every separation.

\step{Poisson action}
Two crossing continuous paths exchange their tails at a meeting.
Allocation of any mark there to the departing portion counts
the same total on the pair. Taking approximate maximizing paths
proves the order. For finiteness and (I), take endpoints in
one interval of length at most $C R$. A path extending distance
$u$ beyond that interval has excess kinetic cost at least
$u^2/2$ relative to its straight chord in unit time, by applying
Cauchy--Schwarz to the difference from the chord. For maximum
excursion in $[j,j+1)$, the total reward is bounded by $b$
times the number of marks in the interval enlarged by $j+1$,
of mean at most $\lambda(CR+2j+2)$. Exponential Markov and
summation over $j\ge\lfloor R/3\rfloor$ show that, except with
probability $C' e^{-cR^2}$ for large $R$, one can restrict to
the enlargement by $R/3$ for all endpoint pairs. This proves
(I). In the trial at $h_i$ the unrestricted reward on the
corresponding enlargement has count of mean $O(L_i)=o(h_i)$,
so that positive failure costs $O(e^{-c h_i})$ plus the
restriction error. Constant paths give the other side of ($\mathrm T_0$).

For a direct linear upper bound, in each unit time interval
record the integer part of the starting position and the
integer part $d\ge0$ of the largest deviation from that
position. The next integer part has at most $2d+5$ choices,
all marks are in an interval of length $2d+4$, and kinetic
cost is at least $d^2/2$. Independence on the time intervals
and exponential Markov give
\begin{equation*}
 \PP(G_n>An)\le e^{-An}
 \left(\sum_{d\ge0}(2d+5)
           e^{\lambda(2d+4)(e^b-1)-d^2/2}\right)^n .
\end{equation*}
A straight path gives the linear lower bound at any fixed
velocity. To raise the entire infimum in either unit rectangle
of $b_1(v)$, put an arbitrary number $k$ of marks above a
common positive threshold in the middle third of the time
interval, separated by at least $1/(6k)$ in time and within
$1/(10k)$ of zero in space. This event has positive probability.
Straight joins to and from the endpoint intervals have cost
$O_v(1)$, and the total remaining cost is bounded independently
of $k$. Thus (N) holds.

Finally fix two starts and one common end, at any finite
separation. For each start let $E_j$ be the event that the best
score is minus the straight chord cost. It has positive
probability. Empty a sufficiently large bounded interval
containing both chords. Given this emptiness, the excursion
bound just proved still holds for paths leaving the interval,
since deleting marks only helps that bound. There is also a
set of positive finite intensity of marked points any one of
which would strictly improve \emph{both} chords. Indeed close
enough to time one the two lines differ by $O(1-t)$, and the
excess kinetic cost of visiting a point $z$ at time $t$ equals
its squared distance from the chord divided by $2t(1-t)$.
Use a small common neighborhood there and marks above a
fixed positive threshold. Let $F$ be emptiness of this set.
Both $E_j$ imply $F$. Conditional on $F$ they are decreasing
events of the remaining Poisson process. The Harris inequality
\citep[Theorem 20.4]{LP} gives
\[
       \PP(E_1\cap E_2)\geq
       \PP(E_1)\PP(E_2)/\PP(F)>\PP(E_1)\PP(E_2)\,.
\]
This proves the assertion about rows.
\end{proof}
