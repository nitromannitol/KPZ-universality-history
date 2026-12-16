
\section{Returning to every station}\label{lends}

It remains to use the true rewards in the short initial and
final portions. Even at a finite duration a prescribed
interior displacement can have infinite mean loss. For
example, in the first example on page one all the finitely
many type-one rewards in a cone can be less than $-u$
with probability equal to a fixed negative power of
$\log(e+u)$. We therefore allow the point of joining
the middle part of a path to vary.

\begin{lemma}\label{lfast}
\proved For every $\delta>0$, from a given station there
is a path with the following bounds on the displacement
$J_h$ and sum of losses $R_h$ of its first $h$ steps,
simultaneously for all $h\ge1$,
\begin{equation}\label{lfastbounds}
           J_h\ge(1-\delta)h-T,\qquad R_h\le C h+Y ,
           \qquad \PP(T>u)\le C e^{-c u} .
\end{equation}
Here $Y$ is finite almost surely, and
$u^5\PP(Y>u)\to0$ if $u^5\PP(D>u)\to0$. This works for
either payment convention, also in reversed coordinates
from a terminal station. Bounds are uniform in the station.
\end{lemma}
\begin{proof}
Use the column construction of C, Lemma~23, in reflected
coordinates $(x,t)\mapsto(t-x,t)$. Fix an integer
$b>2/\delta$. In each block of $b$ time steps use either
a stationary column or one move to the right and otherwise
wait, in these coordinates. Put the move last when paying
departures, first when paying arrivals. Thus the $b$ paid
sites are on one column at the departure or arrival station,
respectively. Call this column open if all $b$ pairs have
both rewards at least $-K$. The tests on the block lattice
are independent, with failure probability $q$ arbitrarily
small for $K$ large. If $q=0$, follow the fastest path.

Try to continue forever through open columns, from a
specified starting station. If the last reachable block
generation is $r<\infty$ (the initial generation is zero),
the failure is seen by the end of block $r+1$.
By the dual circuit count in C, proof of Lemma~23,
\[
       \PP(\text{last generation }r)\le C e^{-c r},
       \qquad
       \PP(\text{finite last generation})=\theta<1 .
\]
Indeed a surrounding circuit of length $j$ requires at
least $j/4$ failed sites of the block lattice, with at
most $C j^2 4^j$ choices. The circuit contains the
whole reachable set in its interior, so $j\ge c_0 r$
by the coordinate ranges. The first bound remains true
with a changed constant even conditional on arbitrary
data at two specified original sites, by omitting at
most two column tests in each circuit count, a factor
at most $q^{-2}$. All these statements apply to either
choice of paid end.

On failure, take an open path to a station of generation
$r$ and advance through block $r+1$ by always choosing the
better available move of the original problem. Restart
the experiment there. Since extinction at $r$ and the choice
of continuation up to the restart use only the first $r+1$
blocks, the successive attempts use fresh data in
translated coordinates. After finitely many failures
the construction succeeds almost surely. Use fixed
tie rules, choosing an infinite successful path by
successive tests for arbitrarily long extensions.
Each fully open block advances at least $b-1$ in the
original coordinates. Each failed attempt has just one
exceptional block of length $b$. Hence one may use
$T=b(1+N)$ where $N$ is the number of failures, with
$\PP(N\ge i)=\theta^i$.

Let $Y_i$ be the loss on the exceptional block of attempt
$i$, zero if it does not occur. Given the start of an
attempt and last generation $r$, its exceptional block
lies in a deterministic set, relative to its start, of
at most $C_b(r+1)^2$ possible stations. At each station
the greedy loss uses at most two sites and is bounded
in law by $D$. Use the conditional circuit estimate
given those two sites, then the union bound over the
possible stations and the sum over $r$. This gives
\[
         \PP(Y_i>u)\le C_b\theta^{i-1}\PP(D>u/b).
\]
Take $Y=\sum_i Y_i$. Then \eqref{lfastbounds} holds
with $C=K$ by the successful steps. For the tail test
sum the last probability bound with threshold
$u/(2i^2)$. After multiplication by $u^5$ each summand
tends to zero and is dominated by $C i^{10}\theta^{i-1}$.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{lost}]
The two rates and the assertion at saturation have been
proved in Sections~\ref{llanes}--\ref{lskip}. At the
specified velocity with a gap, the duality in
Propositions~\ref{lstrict}, \ref{lgradient} and
\ref{lapply} gives
\[
    m=-f'(v),\qquad P_\infty'(m)=v,\qquad
                     f''(v)=-1/P_\infty''(m)
\]
on a neighborhood, with local H\"older continuity by
inversion. Use
\[
 C_m=2\Gamma_\infty^{\rm rev}(m),\qquad
 H=(C_m^2P_\infty''(m)/2)^{1/3},\qquad A=2 H^2/C_m ,
\]
where the free values for $\Gamma^{\rm rev}$ use the
reversed rule as in P. Put $B=\log^R(2+n)$ with
$R\min(\zeta,\omega)>2$ using
Lemma~\ref{llong} and Proposition~\ref{lapply}.
For the floored field at the same $v$ the supporting
price and the two affine coefficients differ from their
limits by rapid errors by \eqref{lclose} and the uniform
lower derivative bound for $P_B'$. Its multipliers
converge to $A,H$. Thus the floored field has the
required local uniform convergence, in these fixed units.

\step{Changing both ends}
Consider a compact set of scaled pairs with positive
time separation, and a fixed slight enlargement. All
grid chords there have support at $B$ in the indicated
interval for large $n$, by the preceding estimates.
We use Lemma~\ref{llong} simultaneously. There is
$0<\delta<1/4$ such that every subarc of the retained
paths of length at least $B^8$ has displacement at most
$(1-3\delta)$ times its length.
Use the fast paths of Lemma~\ref{lfast} in the two time
orientations at all relevant stations. There are
$O(n^{5/3})$ stations. With probability tending to one
all their $T$'s are at most $\lceil B^8\rceil$,
and the largest positive reward on the enlarged
polynomial box is at most $\log^2(2+n)$.

For a pair $p=(x,s),q=(y,t)$ of original grid stations
use the floored problem with ends
\[
    \tilde p=(x+4r,s),\quad \tilde q=(y-4r,t),\qquad
               r=\lceil B^8\rceil,\quad h=\lceil 4r/\delta\rceil .
\]
The new scaled arguments remain in the enlargement.
From $p$ the fast path is strictly to the left of every
retained path through time $s+2r$, by the initial offset
and the step bound. At time $s+h$ it is strictly to
their right because
$(1-\delta)h-r>4r+(1-3\delta)h$. Hence it meets each
of them at a time between these two cuts. The same
argument backwards from $q$ with space reversed gives
a meeting with the other end. The intervening segment
uses only unchanged rewards. Follow the two fast paths
to the meetings and keep this middle portion.

This proves, simultaneously on the stated event,
\begin{equation}\label{lsand}
 G_B(\tilde p,\tilde q)-Y_p-Y_q-C h\log^2(2+n)
               \ \le G(p,q)\le G_B(p,q).
\end{equation}
Indeed the abandoned portions have score at most
$2h\log^2(2+n)$. For sums choose a meeting deterministically
in each interval. A resulting path has at most
$(h+1)^2 2^{2h}$ preimages by specifying the two meeting
times and the discarded step lists. This factor and
the loss of at most half the mass through retention
are covered by the displayed error.

On a finite list of pairs the endpoint charges divided
by $n^{1/3}$ tend to zero in probability by finiteness
and stationarity. Under the tail test this holds for
the maximum over the whole compact by the count of
stations and Lemma~\ref{lfast}. The deterministic error
and the change in centering are negligible in those units.
The two floored fields in \eqref{lsand} differ by a
quantity tending to zero in probability on the whole
compact after centering and scaling, by tightness with
continuous limits and $r=o(n^{2/3})$. Interpolation uses
a bounded number of grid neighbors for each pair. This
proves the two convergence assertions. For necessity use
C, Theorem~28 and Proposition~27, at radius one. In the
present lattice these give exactly the two weak fifth
tails defining the test on $D$.
\end{proof}

