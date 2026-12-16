
\section{Selection of lengths and changes of label}\label{ascales}

Assume $5<r\le6$. In this section we verify the hypotheses
used up to the projection on a collection of time scales in
M, Section~47. We specify the changes to those arguments
since neither association of the two rewards nor a first
moment of a point loss is available.

\begin{proposition}\label{ascaleprop}
\proved In both conventions of \eqref{aheight} the estimates
M, (4.8) with tail (45.8), (5.3)--(5.5), (6.3), (7.1)
and (8.1) hold. In (45.8) take $\chi>0$ for
$\beta>1/(r-2)$ and $\chi=0$ for $r=6,\beta=1/4$.
In particular
\begin{equation}\label{awvol}
 w_t\asymp W_t,\qquad W_t\le C S_t^2,\qquad
 c t/W_t\le \Var U_t,\qquad
 \|U_t\|_{5/2}\le C S_t,\qquad
 \frac{S_T}{S_t}\le C(T/t)^{1-\eta}\quad(T\ge t)
\end{equation}
for some $\eta>0$. The estimates before the last one
are uniform in large fixed $A_0$ for sufficiently large times.
\end{proposition}

\begin{proof}
\step{An upper ceiling}
For one duration $t$ work with $S_t,w_t,c_t$.
Use M, Lemma~4.2 at the original law. In the extension
from a subarc to the faces, the extra preferred connections
are tested in probability, hence the short-time convention
of Lemma~\ref{aearly} suffices. In the last grid comparison
the terms involving preferred losses use \eqref{aheight}
and a union over $O(D)$ replacements at fixed $D$, with
probability $O_D(t^{-5})$. The terms involving free positive
parts use \eqref{afreemean}. This proves M, (4.6)
with the same freedom to choose its constants.

Every upper ceiling below or equal to $S_t$ preserves
that estimate by monotonicity, at original centering.
M, Proposition~4.3 gives the exponential version of (4.8)
there. The positive overshoot is bounded by $S_t+O(1)$.
All disjoint occurrences can use P, Section~1, since
the events are on the underlying independent pairs.
Now if $\mu=t w_t B^{-r}$ is sufficiently small,
M, (45.6)--(45.7) apply to the total excess of $V$
above $B$. In particular, starting in a fixed moving cell,
with probability at least $1-C\mu u^{-3}$, every path in
$l$ consecutive slabs of duration $t$ pays excess at most
\begin{equation}\label{awalk}
             C B(u+l+D),\qquad u\ge1 ,
\end{equation}
where $D$ is the sum of its moving diameters in $w_t$
units. Count one pair per site and take the upper bound
before aggregation. For $\beta>1/(r-2)$ choose
$B=t^{-\eps_0}S_t$ with small fixed $\eps_0>0$ by
\eqref{awfirst}. In the sixth-power convention use
$B=\delta S_t$, so $\mu\le C\delta^{-6}A_0^{-4}$.
One can first fix a small $\delta$, then increase $A_0$.
Thus both $B/S_t$ and the error coefficient can be made
as small as required. As in M, Proposition~45.2, absorb
the diameter by the exponential penalty, partitioning
by integer parts for sums. This proves the stated version
of M, (4.8). Its constants can be fixed before increasing
$A_0$.

For repetition over $l$ slabs at a fixed $t$, keep the
same ceiling and add a bonus $\lambda S_t$ times each
moving diameter in cell units with $\lambda>0$ small
and fixed. The exponential row sum M, (5.7), with half
the penalty retained applies to these products by the
same proposition. In \eqref{awalk} set $u=l$. The
bonus absorbs the diameter, and $C lB$ gives only a
constant in the upper bound on the cost per slab.
Lemma~\ref{apressure} as $l\to\infty$ therefore gives
M, (5.3) in the interior, extending to a finite axis
value by continuity from inside (upper semicontinuity
and concavity). Conversely use \eqref{alow} at the two
extremes of $I_t$ and \eqref{afreemean} to place them
in the sublevel of depth $C S_t/t$. This proves (5.4).
The length comparisons (5.5) follow by dilating the
sublevels and using Lemma~\ref{aearly}.

\step{Free moments and variance}
Use the upper tail just proved and \eqref{alow} at the
preferred displacement. On the replacement event of
probability $O(t^{-5})$ use the greedy bound
$\|U_t^-\|_4\le C t$. By H\"older its $5/2$ moment
there is at most $C t^{5/2}t^{-15/8}\le C S_t^{5/2}$.
This proves the free moment estimate, and the same
bounds give confinement of at least $99$ percent of
the free path mass to a moving tube of radius $C W_t$
with probability at least $.99$, as in M, Section~6.
For maxima take one optimizing path.

For the lower variance bound there is a shorter choice
of the boxes of P, Lemma~1.1. Use an index $i$ with
unbounded upper reward. Every contact stays in a fixed
interior interval, so at least $\gamma t$ steps have
type $i$ with probability at least $.99$ under the
joint law of environment and free path, for some
$\gamma>0$. Indeed the velocities outside a slightly
smaller interior than the whole domain lose a fixed
linear amount by the simultaneous upper bound in
Lemma~\ref{aearly}. Use the free lower estimate and
sum over at most $t+1$ displacements. By \eqref{acount}
one may fix $M$ so large that on every path at most
$\gamma t/2$ sites have $V>M$, except with probability
$o(1)$. Use as boxes the individual edges of type $i$
inside the tube, each with a single entrance and a single
exit. Test for $\eta_i\ge M+L$ with fixed $L$ large,
using the threshold $M$ plus the centering.
The sum of expected passing masses is at least
$c\gamma t$ since all the preceding events hold jointly
with probability bounded below. P, (1.3)--(1.4)
give total covariance at least $c' t$ by choosing
$e^{-L/2}<c\gamma/2$, since each exit occurs at most
once on a layer. For departures reverse the graph and
use the original free endpoint prices as initial offers.
The $O(tW_t)$ tests are orthogonal as in that lemma,
even if the entrance profile depends on all previous
layers. Cauchy--Schwarz proves the variance bound.

\step{Growth}
Use M, Proposition~8.1 in the power-tail version of
Proposition~45.2 and the first part of Section~47.
Here are the checks for this use. In the running maximum
of $b_h+\E U_h^-$ use \eqref{afreemean}, giving the
upper comparison $2S_t+O(1)$. In dividing into $j$
parts each of length at least $l$, the error for
concatenating the preferred displacements is at most
$C h j l^{-5}$ at total duration $h$. All divisions
in that proof take $l$ at least a fixed multiple of the
base length, with the multiple allowed to depend on
the fixed dilation before taking the large length limit.
Thus the errors are negligible, just as for the clock
replacement there. The negative free expectations are
subadditive without change since the greedy bound gives
integrability. For exclusion of zero normalized free loss
use the arrival orientation and association of the one
profile by P, Section~2. A final hull link can fail the
replacement test with probability $O_\tau(t^{-5})$
for fixed $\tau$ there. A fixed positive success probability
at sublinear cost implies the final displacement is in
the interior of $t I$, so \eqref{alow} applies to its
capped loss, including the use of Cauchy--Schwarz on
the exceptional event. For a positive limiting free
loss use the free second moments above. In the row-sum
contradiction, on a sequence of near-linear growth the
ratio $S_s/(A_0 s^\beta)$ tends to infinity by M's
equal divisions at the middle size $s$. Hence also at
$r=6$ one can take $B/S_s\to0$ with
$s w_s B^{-r}\to0$ there. The diameter bonus can be
taken $\sqrt{B/S_s}$ in units $S_s$. It tends to zero
on bounded diameters and absorbs \eqref{awalk} in the
last iteration as in M, Proposition~45.2.
This verifies the proof of the last assertion of
\eqref{awvol}.
\end{proof}
