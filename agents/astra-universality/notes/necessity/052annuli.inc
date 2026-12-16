
\subsection{A single large value on many levels}

We first give the disjointness estimate of M,
Lemmas~53.5--53.6, in these conventions.
Let $s_i'$ be the row nearest to time $t_i/3$
before $P$. At $s_i'$ use the moving window of
radius $D_4 w_i$ about $P$. For fixed $D_4,D_5$
and any $p_0>0$ the following test has probability
at most $p_0$ for $j-i=m'$ sufficiently large and
fixed, and $h_j$ sufficiently large thereafter.
For some two ordered stations in each of the two
windows at $s_i',s_j'$, require that disjoint
pairs between these stations have aggregate within
$D_5 h_j$ of the sum of the two ordinary point scores.
One may also impose a common spatial restriction
to moving radius $D_6w_i$ on disjoint and ordinary
paths for fixed sufficiently large $D_6$.

Here is the proof. It suffices to use the two
extremes at each time. Indeed in sums the disjoint
fraction is $1-Z_{12}Z_{21}/(Z_{11}Z_{22})$ for
the two by two partition matrix by first-meeting
exchange. The fraction is nondecreasing on expanding
either pair of stations by ordering. For maxima
use this at integer multiples of the step scores,
take log and divide by the multiple, then take
the limit. This also works within the common
tube. For the two extreme chords the ordinary
scores are tight in units $h_i$ by the assumed
convergence and the tube restriction loses at
most one with arbitrarily high probability for
$D_6$ large, by the upper estimate of
Lemma~\ref{nbase}. Thus we need only prove the
unrestricted assertion with $D_5+2$.

Follow the fits from $i$ to $j$ using minimum
allowance $M_0$ arbitrarily large with $D_4,D_5$
fixed. Start at $M_0$ and treat even one large
value as a failure. At scale $i$ the whole
short experiment fits with loss negligible against
$\exp(-(D_5+2)h_j)$ in normalized mass, except
with probability tending to zero as $M_0$ increases,
by the preceding tightness and diameter bounds.
For the contraction use the terminal window as
the specified meeting location for each path.
At $i$ use the two full chords. At subsequent
levels take the earlier cut $.9t_k$ before $P$
and the terminal as second cut. The window
discrepancy is at most $D_4w_j$, absorbed by
$M_0\gg D_4$. Thus the same argument as
\eqref{ndiscard} with no retained step gives
a normalized score at least $-(D_5+3)h_j$
after all these restrictions on the test event.

At any tested index $k$ the probability of a
failure for any allowance $M_0 R^{d\Delta}$,
$d=0,1,\ldots$, is $o_{M_0}(1)$ uniformly.
Sum the link bounds and the single-value bounds
of Section~\ref{ngroups}. Include at allowance
$M_0$ the conditional test for center time $t_k/2$
before $P$ and moving position $P$. One can extend
the array independently for these local tests.
The number of steps above $M_0$ is at most a fixed
multiple of the number of failures, since a failure
adds two to the log allowance and a success above
the minimum subtracts $\beta_*$ or returns to the
minimum. Thus apart from probability $o_{M_0}(1)$
at least half the indices are successful at $M_0$.
For $i<k<j$ with these properties use the two cuts
at time distance $.2t_k$ on either side of the
indicated center. As in the exterior argument we
obtain \eqref{nanchors}, now with a constant
independent of $D_5$ since $M_0^2\ge D_5+3$.
The expected number of these implied exterior
events counted with the uniform radius weights
is bounded independently of $j-i$. Indeed in a
full sample at most one level can have \eqref{ndrop},
since the intervals are disjoint in increasing time
and $M_0^2h_k$ decreases. Choose $M_0$ large, then
$m'$ large by Markov's inequality, proving the
test. The final event for the test needs only the
layers $[s_i',s_j')$, also in the local version.

Now specify disjoint intervals $[a',b']$ of indices
in $1,\ldots,N-1$, numbering $s$ and totaling $n$
indices. Fix $q$ prescribed representatives with
their full pair data, having disjoint supports.
We use the following necessary conditions.
\begin{enumerate}
\item At the first and last index of each interval
there is a good step with $L_i<M R^{\beta_*}$.
Throughout the interval at most one prescribed
representative is large in each tested box.
\item Some normalized subfamily of score at least
$-2h_N$ remains after the indicated fits and its
paths are disjoint before a meeting in the final
cell. The choices may differ between intervals.
\end{enumerate}
Given the prescribed data the probability of these
conditions is bounded by
\begin{equation}\label{nexp}
                            C^{q+s}e^{-c n}.
\end{equation}
As in Section~\ref{ngroups}, the conditional assertion
bounds the intersection with the required selection
and large-value witnesses by events on unfixed sites.
The estimate still applies using only the tested
data and local disjointness tests. One can omit the
first fixed number $I$ of possible disjointness test
starts at cost a fixed factor.

Indeed at any failure inside an interval there
must be an additional large representative disjoint
from the fixed supports, or a link failure.
For the former, charge its group $j$. For each
$j$ take the largest $1+j-i$ among possible
charges to $j$ from intervals, allowing every
allowance, and zero if none. Include local link
charges except those omitted by \eqref{nfew}.
Call the result $X_j$. It is enough to use all
supports disjoint from the fixed supports in
this definition, without the representative test.
Then
\[
 \PP(X_j\ge r)\le C_R M^{-6}
     \sum_{i\ \mathrm{in\ intervals},\ 1+j-i\ge r}
                           R^{-2(j-i)} \quad(r\ge1)
\]
by summing over allowances and positions at level $i$
in group $j$ and using \eqref{nthreshold}. The
factor $(1+j-i)^{50}$ is absorbed by $R^{j-i}$
with a constant. The variables are independent
within each class modulo five. For small fixed
$\theta>0$, summing the tails and using H\"older
as in M, Lemma~53.6, gives
$\E\exp(\theta\sum_j X_j)\le\exp(C_R M^{-6}n)$.
For the innermost or seam charges the same tail
estimate at $j=N$ suffices on its own. Each maximum
bounds the number of indices charged to it. The
omissions cost at most $Cq$ indices. It follows
that apart from probability as in \eqref{nexp},
the number of failures is less than $10^{-4}n$,
using the trivial estimate if $q$ is a sufficiently
large fraction of $n$.

Consequently fewer than $n/100+2s$ indices in these
intervals are failures or above allowance $M$,
by the same decrease count as before. Use the
local disjointness test with $D_4=2M$, $D_5=10$,
$p_0=1/100$. For every two allowance-$M$ indices
$i,j=i+m'$ in the same interval with $j\le N-1$,
the test must hold. Indeed both paths fit the tube
on this part by the restriction at $i$. Split by
the four stations on its faces. Failure of the
test would give a gain of at least $D_5h_j$ on
replacing the disjoint aggregate on this interval
by ordinary independent path choices. For sums,
drop all remaining constraints on the exterior
portions and sum over the four stations. Every
ordinary pair is counted at most once, so the
original normalized score would be at most
$-D_5h_j$. This contradicts the assumed near
score. This step uses only the first-meeting
family, without the extra move of M.

By averaging, some residue class of starts modulo
$m'$ has at least $.9 n/m'-6s-I$ such blocks,
among at most $n/m'+s$ candidates. Drop blocks
containing prescribed data, at most $2q$. The
rest use disjoint time layers and have probability
at most $p_0$ each for a fixed list. Summing over
the $m'$ classes and all subsets costs at most
\[
              m' 2^{n/m'+s}p_0^{.9 n/m'-6s-I-2q}.
\]
This proves \eqref{nexp}.
