
\section{Isolating large gains on a path}\label{aisolate}

\begin{proposition}\label{aisoprop}
\proved Let $I\Subset(0,1)$ and
\[
          n^{1/(r-2+.02)}\le b\le n,\qquad 1\le w\le C_0 n .
\]
Take intervals of at most $w$ stations on rows at times
$0,n$. Except on an event of probability at most
\begin{equation}\label{aisoprob}
 C\left[n^2 b^{-1.97(r-1)}+
                b^{2-.985r}+w b^{1.15-r}\right],
\end{equation}
for every chord between these intervals of speed in $I$,
\[
          0\le G_b-G\le e^{-c\log^2 n}.
\]
In a maximum all optimizing paths at floor $b$ avoid
payments originally $\le-b$. In a sum this holds for paths
of relative mass at least $1-e^{-c\log^2 n}$.
\end{proposition}

\begin{proof}
The idea is to keep a large paid step while treating the
arc before it and the arc after it separately. Paying at
one end only is important. Data on the other steps of
either arc are independent of the pair giving this payment.

\step{Scales and good ends}
Take $d_0=n$, $d_J=b^{.99}$ and $d_{i+1}=d_i^{1-\alpha}$,
with $\alpha$ between $\nu/16$ and $\nu/4$ and
$\nu$ from Lemma~\ref{ashort}. The number $J$ can be chosen
bounded independently of $n,b$ since $\log d_J/\log n$
belongs to $[.99/4.02,.99]$. For instance round up
$\log(\log n/\log d_J)/(-\log(1-\nu/4))$ to get $J$,
then choose $\alpha$ for equality. Radii are real,
with integer station tests. Put $u_i=d_i^{.998}$.

Use the lemma at every such scale with floor $b$.
We will need a bounded number of successively larger
compact interior intervals and bounded price sets,
chosen below. For the good path tests take a common
small $\delta$ and $\eps=1/10$. At a station called
regular in a time direction require both paths in that
direction with $T\le b^{.8}$ and $Y\le b^{.97}$.
These bounds suffice for every scale. By the proof of
L, Lemma~6.1, with $O(u^{-5})$ in place of the little-oh
tail, the probability of failure is at most $C b^{-4.85}$.
The tests can be made from the original data on the
indicated side only, using the paid-end convention.

Take a square of side $O(n)$ containing the path cones
of interest. We impose the following requirements.
\begin{enumerate}
\item No site in the square has $V>u_0$. At each
$i\ge1$ there are no two distinct sites with $V>u_i$
at maximum distance at most $20d_{i-1}$.
\item Each original endpoint is regular into the time
interval. There is no site with $V>u_i$ within distance
$12d_i$ of an original endpoint for any $i\ge1$.
\item At every possible step whose paid site has $V>u_J$
the tail is regular backwards and the head is regular
forwards.
\end{enumerate}
The probabilities lost are at most
\begin{align*}
 &C n^{2-.998r}+C\sum_{i=1}^J n^2 d_{i-1}^2 d_i^{-1.996r},\\
 &C w b^{-4.85}+C\sum_{i=1}^J(w+d_i)d_i^{1-.998r},\\
 &C n^2 b^{-4.85}u_J^{-r},
\end{align*}
respectively. In the last line each regularity test uses
layers disjoint from the paid pair, even when its unused
coordinate is arbitrarily bad. In the first line use
$d_{i-1}^2\le d_i^{2.001}$ and
$.99(1.996r-2.001)>1.97(r-1)$. All terms are bounded
by \eqref{aisoprob} for $5\le r\le6$.

\step{Path scores}
For sums use the increment $R$ of the log partition
function from the prescribed start on a segment of a path
drawn from the floored weights. For maxima use the
accumulated score on an optimizing path. These increments
are additive. Write $G_b^{\le u}$ for the aggregate
restricted to steps with floored payment at most $u$.
For every retained path and every segment whose payments
are at most $u_i$ we have
\begin{equation}\label{aprefix}
        G_b\le R\le G_b^{\le u_i}+2\log^2 n
\end{equation}
at the ends of that segment. For maxima this is immediate.
For sums, conditional on the later cut position, the
probability of a specified earlier position is
$\exp(G_b-R)$. The probability with the payment restriction
included is $\exp(G_b^{\le u_i}-R)$. Sum the latter bound
over the polynomially many choices of cuts, positions
and thresholds to discard relative mass at most
$e^{-\log^2 n}$. These choices are made separately for
each pair of original endpoints.

\step{The interior speed condition}
A parent arc at scale $d_i=d$ has length $l\in[d/2,5d]$,
all payments at most $u_i$, and good ends inwards.
Suppose its velocity $z$ is in the current compact interior
interval. Take $m$ supporting $z$ for $P_b$. For any subarc
of duration $l'\ge d_{i+1}/2$ and velocity $y$, the parent
lower estimate of Lemma~\ref{ashort} and the upper estimates
on the complementary arcs at $m$ give
\[
 R_{\rm sub}\ge l'(P_b(m)-my)-C d^{1-\nu}.
\]
This uses \eqref{aprefix} at the parent scale also for
the complementary arcs. Use it again at the same scale
for an upper bound on the subarc at a bounded $m'$.
It follows that
\begin{equation}\label{aspeed}
          P_b(m')-m'y\ge P_b(m)-my-C d^{-\nu/2}.
\end{equation}
By Lemma~\ref{apressure} every limiting $y$ belongs
to the contact interval of the limiting $m$, away
from both axes. More explicitly $m$ stays bounded,
and all contacts of that compact set of prices belong
to a new compact interior interval with some margin.
Outside it each $(m,y)$ violates a supporting inequality
at some finite $m'$, strictly on a neighborhood.
A finite cover supplies comparison prices with a common
strict margin. This contradicts \eqref{aspeed} for large $n$
by uniform pressure convergence. Repeat for the bounded
number of scales to choose all price ranges, velocity
intervals and the common path parameters in advance.

\step{Where to cut}
Maintain also the following assertion about a parent of
index $i$. For each $k>i$, the first and last $10d_k$
steps of the parent contain no payment above $u_k$.
This holds initially. The first requirement on the square
implies that there is at most one paid step above
$u_{i+1}$ on this parent. If there is one, remove just
this step from further subdivision and put a cut at each
end of it. Its adjacent portions have length at least
$9d_{i+1}$. The new endpoints are regular inwards by
requirement 3. Moreover for $k>i+1$ any payment above
$u_k$ within $10d_k$ of such an endpoint would violate
the pair exclusion at $k$. Thus these cuts satisfy the
assertion on both remaining portions.

Subdivide each remaining portion into lengths between
$d_{i+1}/2$ and $5d_{i+1}$. For example divide into
nearly equal parts with the number obtained by rounding
down the ratio of its length to $2d_{i+1}$, then adjust
each internal cut by at most $d_{i+1}/10$. In the case
of no removal the ratio tends uniformly to infinity.
Choose each adjusted cut at a position good with fixed
bounds in both directions, as in Lemma~\ref{ashort},
item 3. This meets all present and future endpoint
regularity requirements. In addition avoid distance
$10d_k+2$ in time from any payment of the path above
$u_k$, $k>i+1$. To see that this is possible, apply
\eqref{acount} in every window of length $O(d_{i+1})$
under consideration. Outside a rapid error, even on
an adaptively chosen path the number of excluded integer
positions for one $k$ in the adjustment interval is at most
\[
       C d_k\big(d_{i+1}d_k^{-.499r}+\log^2 n\big)
                    =o(d_{i+1}).
\]
Use a union over the polynomially many possible window
origins and thresholds. There are only boundedly many $k$.
Item 3 still leaves an admissible cut. The children now
have clean ends at all smaller scales and all payments
at most $u_{i+1}$. Their speeds are interior by
\eqref{aspeed}. The descent therefore continues.

At the final scale the lower bound gives $R\ge-C b^{.99}$.
If a payment originally at most $-b$ occurs there,
\eqref{aprefix} on that step and the two complementary
upper bounds give $R\le-b+C b^{.99}$, a contradiction.
Removed steps were large positive payments. This proves
the avoidance statement, and retaining just these paths
proves the asserted comparison of the two aggregates.
\end{proof}
