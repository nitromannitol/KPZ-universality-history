
\section{Keeping the tests of low scores disjoint}\label{thinsec}

At different columns on one layer, two paths can depend
on common inputs. To separate certificates of low scores
we will bound differences of nearby prefix scores.
The next lemma is for a random axis. Compare
\citet[Theorem~2.4]{Mar} for the limiting shape with
i.i.d.\ vertex weights. We need the finite mean with
dependence between nearby columns.

\begin{lemma}\label{axis}
Let $\mu$ be the mean reward on step zero. For
$0\le j\le h$,
\[
               |g_h(j)-\mu h|\le C\sqrt{h(j+1)}.
\]
If this reward is nonconstant, then for some $0<b<\infty$,
as $j\to\infty$, $j/h\to0$,
\[
                 g_h(j)=\mu h+(b+o(1))\sqrt{hj}.
\]
\end{lemma}
\begin{proof}
Let $T(h,j)$ be the largest sum of the centered rewards
on step zero read on a weakly increasing list of $h$
columns in $[0,j]$, one per time, with arbitrary jumps.
If $M_0$ bounds the absolute rewards then
\[
     |G(0,0;j,h)-\mu h-T(h,j)|
                 \le 2M_0 j+\log\binom{h+j}j .
\]
For the upper bound take the departure columns of each
path, allowing for at most $j$ moves and the path count.
For the lower bound follow a maximizing list $x_i$ by
unit steps and stays. At step $i$ from station $x$ move
if $x<x_i$ or $j-x=h-i+1$, staying otherwise. Until a
forced step the path never overtakes the list, and after
a forced step all remaining steps are moves. Thus every
stay matches its column and the end is $j$.

Here is a uniform estimate for $T$. Take $1\le j\le h$.
At level $k\ge0$ round each list by copying the first
column of each of $j2^k$ nearly equal time intervals
throughout that interval. Use integer parts of exact
subdivision times as cuts, so the partitions are nested.
Ignore empty intervals and stop once all intervals have
at most one time. There are at most
$\binom{j2^k+j}j\le\exp(Cj(k+1))$ rounded lists.
The expected maximum of the sums on the initial lists
is at most $C\sqrt{hj}$ by bounded differences in
the time inputs. At level $k$ before stopping the change
by the next refinement involves at most $j$ intervals
of total length at most $2h\,2^{-k}$. For fixed lists
each change is centered. The expected maximum absolute
change is at most
\[
                         C\sqrt{hj(k+1)2^{-k}}
\]
by the same inequality and integration of the union bound.
This proves $0\le\E T(h,j)\le C\sqrt{hj}$, also for
$j>h$ by boundedness and for $j=0$ directly.

For fixed $j$ the limit $b_j=\lim_h h^{-1/2}\E T(h,j)$
exists, using $b_j$ locally in this proof. Indeed fix the
partition first and apply \citet[Theorem~3.10.7]{Dur}
to the vector of column sums on each interval.
The vectors are independent between intervals. After
division by $\sqrt h$, bounded second moments give
convergence of the expectation of the finite maximum
of sums. The errors just proved are summable uniformly
after normalization. Some $b_j>0$ when the direction
is random. Compare two constant lists at columns farther
apart than $2r$. Their limiting normal sums are independent
with positive variance. Put $b=\sup_{j\ge1}b_j/\sqrt j$.

For $j\to\infty$, $j/h\to0$, take any fixed integer
$L\ge1$ and $q=\lfloor j/L\rfloor$ nearly equal
time intervals. Using $T$ in each with column budget $L$
and each new left boundary at the preceding right boundary
gives lower limit at least $b_L/\sqrt L$ for
$\E T(h,j)/\sqrt{hj}$. For an upper bound maximize the
same sum with budgets $i_a\ge0$ summing to $j$ and consecutive
column intervals. One may take each internal boundary at the
last column used in the earlier interval. At a fixed list
of budgets the sum fluctuates on subgaussian scale $C\sqrt h$.
Maximizing over at most $\binom{j+q}q$ lists costs at most
$C\sqrt{h q\log(eL)}$ in expectation when $j\ge2L$.
For $i_a\le D$ and interval lengths $h_a$ the means are
bounded by $(b\sqrt{i_a}+o(1))\sqrt{h_a}$ uniformly at
fixed $D$. For $i_a>D$ their sum is at most
$C\sqrt{(h/q+1)j^2/D}$ by Cauchy--Schwarz and the count
$j/D$. Thus the upper limit is at most
\[
                     b+C\sqrt{L/D}+C\sqrt{\log(eL)/L}.
\]
Send $D$ and then $L$ to infinity. The entropy and step
corrections are $o(\sqrt{hj})$ in this limit and bounded
by $C\sqrt{hj}$ throughout $1\le j\le h$.
\end{proof}


\subsection{Prefixes at near columns}

Set $\gamma=\xi/2$, $\nu=\gamma/10$. Require all reachable
scores of durations $h\le t$ in a fixed polynomial box
to differ from their means by at most $t^{\nu/4}\sqrt h$.
This has failure probability at most
$C\exp(-c t^{\nu/2})$. At a fixed pair of endpoints call
a path good if on every subarc, prescribing its station at
any one cut costs at most $t^\nu$ in the log sum for that
subarc. In the path measure proportional to exponential
weight the probability of failure is at most
$C t^4 e^{-t^\nu}$. Indeed condition on both subarc
endpoints, apply composition at the cut, then sum over
the cut stations and times.

At a random lower axis consider a good path of duration
$h\ge t^\gamma$, displacement $j$, $j/h\ge t^{-5\nu}$.
Each initial or terminal portion of length
$h'\in[h/4,3h/4]$ has velocity at least
\begin{equation}\label{split}
                    \min\{u_0,(3/4)^\nu j/h\}
\end{equation}
for some fixed $u_0>0$ and all sufficiently large $t$.
Indeed on any subsequence with $j/h\to0$,
$j\to\infty$ and both the fluctuation errors and the
allowed deficit are $o(\sqrt{hj})$. Divide the comparison
of the three means after linear subtraction by $b\sqrt{hj}$.
If $h'/h\to a$ and the fraction of displacement in
the portion tends to $a'$, Lemma~\ref{axis} gives
\[
                  1\le\sqrt{aa'}+\sqrt{(1-a)(1-a')}.
\]
Use the upper bound there on portions with fraction
tending to zero. Hence $a'=a$. For a positive limit
of $j/h$ a limiting portion velocity zero would force
equality in concavity of $f$ between zero and a positive
velocity with mixing weights bounded away from zero.
This contradicts exclusion of finite supports at zero.
These two alternatives prove \eqref{split} by subselection.
Reflect for the other axis when random.

For a good path at any velocity in a fixed compact
interior interval this gives velocity at least $t^{-2\nu}$
away from each random axis on every prefix of length
$h\ge t^\gamma$. Indeed descend to the prefix by reversing
doublings from $h$, combining the last two extensions
if necessary to keep ratios in $[1/4,3/4]$. If the
desired fraction exceeds $3/4$, use instead the initial
half and monotonicity of displacement. The number of
reductions is at most $1+\log_{4/3} t$. Starting from
the minimum of $u_0$ and the velocity margin, the final
lower bound is at least $c t^{-\nu}$. The same descent
works for terminal portions.

\begin{lemma}\label{near}
Fix an initial interval of stations and use centered prefix
log sums $L$ from that interval, with no restriction on paths.
Consider vertices on paths which start there and satisfy
the preceding prefix inequalities at the random axes.
At any two such vertices on one layer within fixed distance
$D$ of each other, $L$ differs by at most $C_D t^\gamma$
on the simultaneous concentration event, for all large $t$.
\end{lemma}
\begin{proof}
Use the trivial bound, including $O(\log t)$ for initial
stations, up to duration $4t^\gamma$. At greater duration $h$,
first fix a vertex and consider the possible starting points.
They give an interval of feasible displacements.
At a random lower axis we may discard displacements
$j/h<t^{-3\nu}$ at cost at most one in $L$. Indeed
if any occur there is an available displacement within
one of $h t^{-2\nu}$ by the hypothesis at this vertex.
The two bounds in Lemma~\ref{axis}, including the tilt
term $mj$ at bounded $m$, show a gain at least
$c h t^{-\nu}$ over every discarded term, even after
the concentration errors. This dominates the logarithm
of the number of starts. Discard the analogous upper
extreme if random. One can make these two comparisons
to retained terms whenever they are needed.

To lower the terminal position by at most $D$ at a
random lower axis, keep good paths at each retained
pair. By \eqref{split} starting at velocity at least
$t^{-3\nu}$, the final $\lceil t^\gamma\rceil$ steps
have velocity at least $c t^{-4\nu}$, hence make more
than $D$ units of displacement. Reconnect only those
steps. The loss is $O_D(t^\gamma)$ including the log
multiplicity of the possible old continuations.
If the lower axis is deterministic, reduce the last
positive step by one and keep the subsequent stays.
This costs a bounded amount, with at most $t$ preimages
since the changed time recovers the old path. When
already at zero displacement, move the entire path of
stays one column to the left, still starting in the
interval since the lower endpoint is reachable from
that interval. Iterate, allowing $t+1$ preimages per
step. Reflect for increases and reverse the comparison
between the vertices to obtain the absolute bound.
\end{proof}


\begin{proof}[Completion of Proposition~\ref{first}]
For $s\ge c_0 t$ the tail bound follows by boundedness
at reachable pairs. Choose $c_0$ sufficiently small in
terms of the uniform pressure gap at the axes. Otherwise
the probability test puts the velocity in a fixed compact
interior by \eqref{mean} and concentration. Apply the
proof of M, Proposition 4.5, with the deterministic family
of paths obeying the prefix velocity inequalities
from Lemma~\ref{near}. On the common success event of
that proof discard paths outside this family and renormalize,
at cost at most $\log 2$ in M, (4.10), by the bound on the
mass of good paths. Use the full prefix log sums $L$ from
the specified start. The segment comparison of M, Lemma 4.4,
still holds and $-L$ increases along any step by at most
a fixed constant.

To apply the disjoint occurrence step in that lemma take
its bands of $-L$ separated by $s$. Although a uniform
can affect several departing stations, they are on the
same layer at mutual distances at most $2r$.
Lemma~\ref{near} and $t^\gamma=o(s)$ keep any two such
departures in different bands from sharing a uniform
on the concentration event. Thus the obstruction lists
in that proof are disjoint witnesses on the original
independent uniforms. Each witnesses failure of the
same path measure test by its specified segments, without
any condition on how the bands would be recomputed.
Use M, Lemma 19.1. The exceptional probability in
Lemma~\ref{near} is absorbed into \eqref{tail} with a smaller
exponent since only $u\le Ct$ matters. This proves the
point bound. At the preferred displacement it and M, (4.8),
give the moment bounds for the free score, adding at most
$\log(1+dt)$ for the number of endpoints.
The argument of M, Proposition 5.1, now uses just
the charge estimate on each slab, time independence,
the shape, and the negative mean bound on the hull of $I_t$.
All are available, giving the width comparison and M, (5.5).
\end{proof}

The same change gives M, Lemma 9.1, between initial and
terminal intervals. Use common source and sink and the whole
initial interval in Lemma~\ref{near}. By the polynomial
count of endpoints the success test at budget below
$c_0 t$ may use only interior velocities after losing
an exponentially small probability. Larger budgets are again
trivial since the success test requires at least one
feasible pair. In the smaller budget case use the measure
at any successful pair as in M. The band separations
there can be as small as $\epsilon t^\xi$ with $\epsilon>0$
fixed. Our error $O(t^\gamma)$ is still negligible, so
the constants are independent of $\epsilon$ for sufficiently
large $t$ depending on $\epsilon$.

