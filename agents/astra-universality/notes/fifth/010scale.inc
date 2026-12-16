
\subsection{A comparison for clipping losses}

\begin{lemma}\label{ffloor}
\proved Give a finite family of paths fixed offers, and
use either aggregation for the paths. One may first
divide them into classes and take a maximum over these
classes of their aggregates. Every path uses at most
$t$ paid steps. If the number of sites is $N$ and
$b$ is sufficiently large, the expected increase on
replacing both rewards at every site by their maxima
with $-b$ is at most
\[
       C(t+N e^{-b/2})\,\E (U-b)^+ .
\]
This includes deterministic prohibitions and simultaneous
upper clipping at arbitrary nonnegative levels.
\end{lemma}
\begin{proof}
Keep a maximizing class in the floored problem, breaking
ties by a fixed order. Use an optimizer in this class
or the normalized exponential weights on the paths.
By testing in the old problem with this choice and
using Jensen's inequality for sums, the loss on removing
the floor is bounded by the sum, over paid moves, of their
mass times their excess loss. We estimate a move $i$ at a
given site conditional on all other pairs. If the floor
acts on it, fix the pair at its current value and compare
to any replacement by a pair with $U\le b/2$.

For maxima a used floored move would become strictly
better, and every new winner must visit the site.
For sums let $Z$ be the old winning mass, $p$ the
old fraction of it using this move, $Z'$ the new
winning mass and $a'$ its fraction using the site
by either move. Then
\[
             Z'\ge p Z e^{b/2},\qquad
                          (1-a')Z'\le Z .
\]
The first test uses the same class, the second its
possibly different successor, keeping only paths
avoiding the site. Thus $p\le 2a'+2e^{-b/2}$ in
either problem, by splitting at $a'=1/2$.
Average the replacement over the ordinary law
conditioned on $U\le b/2$, an event of probability at
least $1/2$. Its expected $a'$ is at most twice
the unconditional expected mass at this site given
all the other pairs. This bound is independent of
the original pair. Multiply by the excess and integrate
that pair. Now sum over the two moves and sites. The
unconditional expected masses at sites sum to at most
$t$. This proves the estimate.
\end{proof}

\subsection{Height, width and changes of price}

Use the height $S_t$ of M, (51.4), with
$\PP(U>x)$ for its tail. Thus
\[
 L(h)=\min\left\{1,
   \big(h^{-1/10}+\sup_{x\ge h^{1/4}}x^5\PP(U>x)\big)^{1/8}\right\},
 \qquad
 S_t=\sup_{1\le h\le t}h^{1/3}L(h)+\max_{j\le t} b_j ,
\]
where $b_j=\min_z\E K_j(z)^-$ at integer lengths and
displacements, from the origin. Use linear interpolation
in $t$. Write $S_{m,t}$ to show the price when needed.
Put $w(t)=\sqrt{t S_t}$, $a(t)=w(t)/t$ at the given
contact. The widths $W_t,w_t$ are respectively $t$ times
the length of the shape sublevel of depth $S_t/t$, and
the number of integer stations in the hull of endpoints
of the probability test M, (4.1)--(4.2).

\begin{proposition}\label{fscale}
\proved At a quadratic contact, M, Lemmas~51.2, 51.4
and 51.5, and (51.5) hold, with the payment convention
below. In particular for some $\eta>0$,
\[
 W_t\asymp w_t\asymp w(t),\quad S_t\ge c t^{1/3},\qquad
 c(T/t)^{1/5}\le S_T/S_t\le C(T/t)^{1-\eta}
                       \quad (T\ge t\ge1).
\]
Away from a contact we will also use M, (4.8) with
tail (51.5), (5.3)--(5.5), (6.3), (7.1) and
(8.1) at labels in compact intervals.
\end{proposition}
\begin{proof}
All moments of a point value are taken on the actual
score. In M, (45.3), and in its proof use
Lemma~\ref{ffloor} with $p=4.99$ as moment order.
The thresholds $b$ there are bounded below by a
positive power of $t$, and every family uses polynomially
many sites, so that $N e^{-b/2}=o(1)$. This gives the
same $C t b^{1-p}$ in the argument, even for maxima
over all prefix and suffix ends. M, Lemma~4.4, uses
disjoint occurrence on independent pairs by P,
Section~1, which quotes the Borel product inequality
of Arratia, Garibaldi and Hales. At a given step every
negative jump of a floored prefix costs at most $b+C$.
Thus we have (45.3), including its window version.
This also gives the negative second moment bounds
used in M, (45.4).

On the full price interval, the initial shape and
cost estimates of M, Section~45, apply. In the uniform
approximation by bounded laws one may use the visit
count Q, (1.3) for both tails, integrating it against
$\PP(U>x)^{1/2}$ as in M, Section~45. More explicitly
the expected maximum number of visits at level $x$
is at most $Ct\sqrt{\PP(U>x)}$ by summing the minimum
of one and $(C t^2\PP(U>x)/k^2)^k$ over $k\ge1$.
The iterated limit for all displacements thus uses
an error per unit time at most $C B^{-3/2}$ on
cutting at $\pm B$. All contacts of the enlarged
price interval are interior by Q, Lemma~1.1.
In the width argument with a remote end box use
M, Section~45, clipping at $\pm N^{2/5}$ for the
whole box deviation as there. For the single-profile
update, separation of increments, and uniformity at
a possible corner use the proof of Q, Lemma~3.1,
last paragraph on width. Here every payment has
finite first moment so no second floor or replacement
in the mean is needed. The unbounded coordinate
supplies the positive excess in maxima and prevents
a constant tilted total in sums. This proves
$w_t\le C S_t^2$.

We spell out the choice for restoring high values.
Put $B=L(t)^{1/2} S_t\ge t^{1/4}$ for large $t$. Then
\[
 t w_t B^{-5}\sup_{x\ge B} x^5\PP(U>x)
       \le C L(t)^{-3-5/2+8}=o(1).
\]
Q, Proposition~4.1, proof of (4.2), now uses this
coefficient at exponent five and gives the error
$o_t(1)u^{-3}$ in M, (51.5), in addition to its
exponential term. All applications of the disjoint
product inequality in the ceiling argument use pairs
as coordinates. This proves the width comparisons by
the same repetition with diameter bonus. The lower
variance estimate in Q, Proposition~4.1, uses a
single move with unbounded upper support and P,
Lemma~1.1. The confined mass estimate there follows
from (51.5) and (45.3), with bounded $5/2$ moments
in height units. These same estimates suffice for
the growth argument in Q, Proposition~4.1. The
zero limiting free loss alternative uses the arrival
orientation for association of \emph{one} profile
by P, Section~2. At fixed displacements the two
orientations have the same law by rotation. The added
summand of $S_t$ grows under dilation by $c\ge1$ by
at most $c^{1/3}$, so is negligible along a run of
nearly linear growth at its middle scale. On the last
iteration take diameter bonus $L(t)^{1/4}$ in height
units as in M, Section~51. This proves the asserted
compact-label estimates.

At the given price \eqref{fq} implies
$W_t\asymp\sqrt{t S_t}$ and hence $S_t\ge c t^{1/3}$
by the width bound. M, Lemma~51.2, is a consequence
of the estimates just verified, convexity and duality.
For the latter, the mean at fixed duration is concave
on the lattice by ordered paths and translation for
maxima and by the nonnegative two by two determinant
for sums. This holds for arbitrary pairs.


For M, Lemma~51.4, we give the checks at record
times of $S_t/t^{1/10}$. At the preceding records
of exponent $1/20$ in its proof one can use the
positive trial of M, Section~9. Indeed
$\sup_{h\le t}h^{1/3}L(h)=o(t^{1/3})=o(S_t)$, and
the smaller-scale estimates at those records hold
by definition. The window lower bound at any fixed
small multiple of $S_t$ follows from (45.3), and
the high-variation lists have the exponential limit
bound by the ceiling, diameter bonus and vanishing
coefficient in the walk estimate as in M, Lemma~45.3.
The free first moments are bounded as above. In
all stopping arguments assign steps by their time
intervals, so the next crossing always uses fresh
layers. The repetition and final chord calculation
in M, Lemma~51.4, uses only the mean bounds of
Lemma~51.2 and independent trials. This gives the
single-pair high test. The chains from both outer
windows have the stated $2+\nu$ moments by (45.3)
with $p=9/2$, exactly as there. For simultaneous
gain in all pairs use these lower bounds for two
outer thirds at fixed high probability, with one
anchor on each interior cut. Use an independent
single-pair high test joining those two anchors
on the middle third. Apply (51.5) to discard exits
as in Q, Proposition~4.2. For the projection use
P, Proposition~2.1, with this simultaneous confined
test. The three crossing tests of M, Section~12,
needed before that projection use the original
moments for the full score and the modified estimate
for lists of crossings. The proof at the end of Q,
Proposition~4.2, works with the present $B/S_t=o(1)$
and the same diameter bonus. Thus M, (12.2), gives
\[
          T/t\le C\sqrt{(T/t)(S_T/S_t)}(S_T/S_t)^2 .
\]
This proves the lower power at these records and
then everywhere by the last record argument in M,
Lemma~51.4. In particular the same proof now gives
the moment and simultaneous high tests at all times.

Always pay the departing steps, that is, exactly
the layers of $[a,b)$ on a segment from time $a$
to $b$. For the last assertion M, Lemma~51.5, we
need only forbid the entire pair at a prescribed
strictly interior site. Its first trial splits at
another station on that row, reaching it without
using the forbidden pair, and then paying there
on the next step. The two unrestricted bounds,
confinement and prefix and suffix tests apply as
stated with this convention. On this restricted
graph use Lemma~\ref{ffloor} for the final floor
comparison including any upper clipping. A split
of an ordinary path involves no omitted payment.
This proves all the assertions used here.
\end{proof}

\begin{remark}\label{fnec}
\proved If \eqref{fland} holds at an unbounded gain
law in the theorem, $-c$ is the unique supporting
label and \eqref{fq} holds by N, Lemma~1.1.
Use M, Lemma~51.2, now proved, to compare the
limiting mean and the shape as at the end of M,
Section~51.3. More precisely $S_t=O(t^{1/3})$
by the argument in N, Lemma~1.1, with (45.3)
at the true point values. At speeds rounded from
$v\pm Jt^{-1/3}$ use that same lemma on changes
of label, M, (51.8)--(51.9), with parameter a
fixed multiple of $J$ after the height comparison.
The mean in units $t^{1/3}$ converges by the moment
bound for each fixed $J$. The parabolic shift of
the landscape, cited in M, gives
\[
 \limsup_t\left|
 \frac{\psi(v\pm Jt^{-1/3})}{J^2 t^{-2/3}}-\frac H{A^2}
 \right|\le C J^{-\gamma}\quad(J\ge1)
\]
for $\gamma>0$. The constant is independent of
$J$ by using the actual duration $t$. Rounding
$t=(J/|z|)^3$ costs $o(z^2)$ by convexity and
\eqref{fq}. Let $J$ tend to infinity. For the ordinary
second derivative we check differentiability near
$v$ in the next paragraph.
\end{remark}


\begin{lemma}\label{fgrad}
\proved For unbounded gains $f$ is continuously
differentiable in the interior under the moment
assumption of Theorem~\ref{fmain}.
\end{lemma}
\begin{proof}
If there are two supports at a speed, use their
midpoint label. At this label $\psi$ grows at least
linearly away from the speed, so $W_t\asymp S_t$
and $S_t\ge c t^{1/3}$ by $t\le C W_t S_t^2$,
M, (6.3), verified in Proposition~\ref{fscale}. Hence every fixed
multiple of the length also has negligible added
summand. The profile argument of M, Lemma~51.3,
applies directly with the present height. Its
probability estimates at this one label are M,
(45.3), (51.5) and the moment and list estimates
checked in the proof of Proposition~\ref{fscale}.
In particular the proof of the sign assertions in
Q, Proposition~4.2, first step, needs here just
actual concave means and the fixed-list upper
truncation of M, Lemma~45.3. The latter works
because $t w_t\PP(U>S_t)=o(1)$. The ratios in
the deterministic profile argument use (5.5),
(8.1) and negligibility of the added summand.
Thus at dyadic indices in $[k,6k]$ the limiting
second slope is zero by $W_t\asymp S_t$, while
the limiting first slope has mean at least $1/5$
by $S_{2^{6k}}\ge c 2^{2k}$ and $S_{2^k}\le C2^k$.
This contradicts the sign conclusion of M,
Lemma~10.1, on the recurrent profiles. Concavity
now gives continuous differentiability.
\end{proof}

By Lemma~\ref{fgrad} we can apply the secant
bounds at $v+(1\pm\delta)z$ to the expansion
proved in Remark~\ref{fnec}, taking $z\to0$
then $\delta\downarrow0$. This gives
$-f''(v)=2H/A^2$.

