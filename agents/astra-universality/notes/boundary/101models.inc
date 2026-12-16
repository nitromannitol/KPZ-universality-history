
\subsection{Checking particular models}

Use M's convention that the centered score has
$b=f(v)$, $c=f'(v)$, where $f$ is the typical
limiting score per unit time. All direction
statements concern each fixed direction. These
checks use substantial earlier project estimates.
We give the stopping points in those arguments.

\begin{lemma}\label{modelsmost}
The tests of Theorem~\ref{main} hold with constant
units in each of the following examples.
\begin{enumerate}
\item At each site independently take a pair of
real directed rewards $(\eta_0,\eta_1)$, earned
on steps $(i,1)$ at departure, or throughout at
arrival, with arbitrary dependence in a pair.
Take maximum or log sum. Use $0<v<1$ with
$f(v)<s(v)$ where $s(v)$ is the limiting essential
supremum rate of C, Proposition 14. Write
\[
    V=\max(0,\eta_0,\eta_1),\qquad
 D=\max\{(-\max(\eta_0,\eta_1))^+,
                  (-\max(\eta_1,\hat\eta_0))^+\}
\]
with an independent hat. Require
$\PP(V>u)=O(u^{-r})$ for some $r>5$ and
$u^5\PP(D>u)\to0$. For $5<r<6$ require also
$0<-f''(v)<\infty$.
\item For ballistic deposition take independent
rate-one Poisson clocks on $\Z$. At a ring replace
the height there by the maximum of its previous
height plus one and both neighboring heights plus
$a\in[0,1]$. Start at one site and take $|v|<1$.
\item For Poisson forcing take the maximum over
absolutely continuous paths of the sum of bounded
positive marks collected less half the integral
of squared velocity. Use independent marks in a
homogeneous planar Poisson process of positive
intensity, with $v\in\R$.
\item For first passage take minus the minimum
cost on the square lattice with i.i.d.\ finite
nonnegative edge costs $\tau$. Use any direction
by the choice of axes. Require mass at the infimum
below $1/2$ if it is zero and below the oriented
bond threshold otherwise. Require
$u^5\PP(\tau>u)^4\to0$ for the plane.
For the closed and open strips of M, Section 1,
replace four by three and one respectively.
\end{enumerate}
\end{lemma}

\begin{proof}
For the plane and the first three models use
the proofs of T, Lemmas 8.4 and 8.6, through
the compact estimates, structural checks,
positive trial and scalar test with one Brownian
price. In particular the directed kernels have
the required order by exchanging tails, and
one layer uses just i.i.d.\ site marks at the
two ends of permitted steps. For the Poisson
rules actual paths are restricted to moving
strips. In the undirected case the comparisons
use open crossings for independence and the
plane for the exit extensions. These are the
checks of \textup{(S,I,T)} there. For the other
two strip conventions use the same comparison
on compacts with capped open crossings in M,
proof of Corollary 41.1. The end errors there
are negligible at the respective stated tails.
Thus the limiting families and checks coincide
with those for the plane, where the tail test is
also met. The same proof covers the unbounded
original costs without requiring an integrable
passage time between two specified stations.

For \textup{(N)} those estimates give \eqref{pos}
and T, (1.5), before identification. With the
uniform quadratic coefficient $\lambda=-f''(v)/2>0$
and closure under scaling, the scores over
displacement one in time $h$ are
$-\lambda/h+O_{\PP}(S_h)$. Apply
Lemma~\ref{checkpeak}. Thus Theorem~\ref{id}
applies. All resulting landscapes have
$H/A^2=\lambda$ by the same bound at duration one
as displacement tends to infinity. Use the scalar
test T, (8.3), from the cited checks. The proof
of T, Corollary 8.3, gives the same $2H^2/A$
for every such law by strict increase of the
expected maximum with the variance of the price.
These two constants determine the units, so both
measurements on page one converge.
\end{proof}

This includes the common reward, Gaussian and
perturbed exponential last passage, independent
edge rewards, and beta transition probabilities
away from the conserved velocity. For
$(\eta_0,\eta_1)=(\log(1-B'),\log B')$ with
$B'$ beta distributed with two positive parameters,
the tilted mass $1-B'+e^m B'$ is constant only
at $m=0$, so C, Proposition 14, excludes precisely
$v=\E B'$ in the log sum. The moment follows
from the beta density. For the twelve laws and
direction conventions see the checks in C,
Section on the twelve local laws. The third
model includes negative action for the Poisson
Burgers problem. For joint convergence with
the potential of the global solution in that
case use M, Section 42, after the field result.

\begin{lemma}\label{modelexact}
In the directed example of Lemma~\ref{modelsmost}
one may instead use
\[
    \E X^5<\infty,\qquad
    X=\max\{|\max(\eta_0,\eta_1)|,
                  |\max(\eta_1,\hat\eta_0)|\}.
\]
Assume the two-sided quadratic bounds B, (1.1),
at the specified speed. Then the tests hold for
bounded slowly varying units. For common site
rewards one may use just $\E V^5<\infty$ and
$u^5\PP(D>u)\to0$ with the same quadratic bounds.
The two measurements converge if and only if
$0<-f''(v)<\infty$.
\end{lemma}

\begin{proof}
For bounded gains use Lemma~\ref{modelsmost}
and the shape conclusions of \citet[Theorem 1]{L}
or M, Theorem 50.3. For unbounded $V$ use
B, Proposition 6.1, through its paragraph on the
original field. For the common reward with the
weaker loss tail use M, Theorem 59.1, through
Proposition 59.3 and its field argument. These checks give
ordinary tightness and \eqref{pos} in $1:2:3$
units. They also give the upper in condition 2
of \citet[Theorem 1.1]{IP}. In the units of
duration $h$ this bounds any one score above
by a variable tight uniformly plus a negative
multiple of the absolute displacement, with
constants uniform in $h$. Returning to the units
of duration one, at displacement $\pm1$ the bound
is $O_{\PP}(h^{1/3})-c h^{-1/3}$. The same holds
in the reversed orientation by stationarity and
reflection of both axes. Lemma~\ref{checkpeak}
and Corollary~\ref{forward} prove the tests.
No identification of the stationary row in
B, Sections 7--8, or M, Sections 60--66, is
needed for this part.

For the statement on \emph{fixed} units use the
additional row and mean computations in B, proof
of Theorem 8.2, or M, Theorem 66.2. They give
a common $2H^2/A$ and, along a convergent
subsequence,
\[
    n^{2/3}\{f(v)+f'(v)x n^{-1/3}-f(v+x n^{-1/3})\}
                         \longrightarrow (H/A^2)x^2
\]
locally uniformly in $x$. Thus the two measurement
limits exist under the derivative condition. If
they exist then Theorem~\ref{main} gives convergence
in constant units. Necessity of the curvature follows
from B, Theorem 1, or M, Theorem 51.1.
\end{proof}

\step{Scope}
Theorem~\ref{main} is one field criterion for all
these cases. Lemma~\ref{modelexact} leaves open
whether the two-sided bounds and the curvature
follow at every nonsaturated velocity at exactly
this moment. The upper power extension in
\citet[Theorem 1]{Q} handles $r\ge6$ without a
curvature assumption. The broader upper power
claims for common vertices in the project's
unified draft are not needed here. The fifth-moment
threshold for large positive rewards is the one
predicted by \citet[Section II, (6)--(7) and
Table I]{GLBR}. Only the single-location tail
test in the converse of M shares that scale
comparison. Necessity of the moment in M,
Theorem 51.1, uses many smaller sizes.

