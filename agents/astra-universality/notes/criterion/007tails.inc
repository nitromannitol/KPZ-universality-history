
\step{A fixed-box test (F)}
Use maximum norm in generating coordinates. In the same environment
take two concentric squares of fixed radii $r$ and $R=2r$.
Use $r=3$ for the elementary rules. For data read within $l$ cells
of each station use $r=2l+3$. Toss a fair coin independently of
the medium.
\begin{itemize}
\item Let $E_r$ be the score from the center up to first hitting
the inner boundary, with exit free. On tails reverse the trial,
using all passages from the inner boundary to the center after
the last hit, with the original payments.
\item For each two distinct stations on the outer boundary take
their score using paths otherwise in the open outer square.
Let $U_R$ be the supremum of these scores and zero.
\end{itemize}
The local variable is
\begin{equation}\label{twoexposures}
                         Z=\min(E_r,U_R).
\end{equation}
Equivalently, the adverse variable is $B=E_r^-$ and the favorable
one is $Z^+=\min(E_r^+,U_R)$. Here $a^\pm=\max(\pm a,0)$, with
an empty family scoring $-\infty$. Write (F) for the page-one tail test applied to $Z$ in
place of $W$, equivalently $\E (Z^+)^5<\infty$ and $u^5\PP(B>u)\to0$. The cap
avoids charging a gain confined to one end as a gain along a
path. Section~\ref{sec:ordered} will show why the gap between
the two boundaries matters. The elementary evaluations below
work for any fixed integer $r\ge1$.

In continuous time use all boundary points as stations, supremum
over choices of entrance and exit and the maximum rule. In the
lane rule a jump cannot skip the boundary. The passage experiments
are measurable. With finitely many Poisson events one can optimize
over finite lists of visited events. For each list and boundary
faces the feasible times for the ends are intervals with endpoints
included as specified by the visit convention, with continuous
straight-join costs for positive durations.
\begin{proposition}\label{prop:escape}
For directed i.i.d.\ real pairs with \emph{any} joint law let
$\hat\eta$ be an independent copy. Test (F) is exactly
\begin{equation}\label{pairtail}
 \begin{gathered}
 \E\max(0,\eta_0,\eta_1)^5<\infty,\qquad
 u^5\PP(D>u)\to0,\\
 D=\max\big\{\min(\eta_0^-,\eta_1^-),
              \min(\eta_0^-,\hat\eta_1^-)\big\}.
 \end{gathered}
\end{equation}
For a common reward up to two constants these are the positive
fifth moment and $u^5\PP(\eta<-u)\to0$. For reversible edges
(F) reduces to $u^5\PP(\min_{i\le4}\tau_i>u)\to0$ on independent
copies. The isolated events of Corollary~\ref{cor:elementary} always pass.
\end{proposition}

\begin{proof}
We will use that $u^5\PP(X>u)\to0$ for $X\ge0$ implies
$\sup_{s>0}s^5\PP(X>s)<\infty$. Thus a union over polynomially
many trials at threshold $u$ divided by a polynomial in $r$
preserves the limit at any fixed $r$, or even after averaging
over an independent radius with all polynomial moments, by
dominated convergence. A finite fifth moment implies the tail limit by
truncation.

For directed pairs the positive parts of every score in these
tests are bounded by a sum of $O_l((1+r)^2)$ copies of
$\max(0,\eta_0,\eta_1)$ plus $C(1+r)$ for the path count. This
proves the upper moment bound by the triangle inequality.
Conversely choose the orientation paying at the center.
Take a path vertically in time through the center with a single
step of the desired type there, displacing the rest of the path
if needed. Use a time reversal for arrival payments. Between the
outer time faces this is an admissible trial for $U_R$ and its
part from the center to the inner face is a trial for $E_r$
in the chosen orientation. Require the other pairs along the
path to be bounded in absolute value by a sufficiently large fixed
constant. This event has positive probability independently of the
central pair and leaves a fixed lower bound on the other payments.
Thus $Z$ dominates the chosen entry less a constant on that event.
Both positive parts must have finite fifth moment.

To see the negative test, at radius one the two directions of
passage at the center use a pair from the same cell on one side
and one entry each from distinct cells on the other. The aggregate
is between the larger entry and that entry plus $\log 2$. This
forces the two weak tail limits in \eqref{pairtail}. The same
necessity holds at larger fixed radii. Keep all other cells of
the square in a fixed bounded set of positive probability. The
tested payment enters every trial, the other entry of its cell
cannot be used in addition and all other payments and the path
entropy are bounded. Conversely
in either orientation try two paths, one entirely of type zero and
one entirely of type one. Each has length $r$ and the paths are
disjoint except at the center. If the free score is less than
$-u$, each has a payment below $-u/r$. For each of the $r^2$
choices of two such payments the joint probability is at most
$\PP(D>u/r)$, since the entries come from identical or independent
cells. This proves the desired bound. Constant bonuses change
the positive and negative tests only by bounded shifts.

For reversible edges all payments are nonpositive. At radius one
the escape cost is the minimum of the four adjacent costs. At
general radius the same minimum is a lower bound. For the upper
bound use the four independent straight rays. If the cost
exceeds $u$ then each has a payment of cost greater than $u/r$,
with probability at most $r^4\PP(\min_{i\le4}\tau_i>u/r)$.

For the Poisson rules the positive score of any trial is at most
a constant times the total number of events in the square plus
$C(1+r)$, since the running cost is bounded below. The fifth
moment of this bound grows only polynomially with $r$. Staying in
place gives both free scores at least $-Cr$.
\end{proof}
