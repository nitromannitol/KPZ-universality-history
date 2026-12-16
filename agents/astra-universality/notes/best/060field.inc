
\section{The scale, the field and the stationary row}\label{bfield}

\begin{proposition}\label{bvalues}
\proved Assume \eqref{bq} and $\E X^5<\infty$ with
unbounded $V$. Then
\[
                       S_t\asymp t^{1/3}.
\]
F, Proposition~4.1 holds for the original field.
For the finite experiments with \eqref{bfloor} we
have M, (58.2) at either end and F, Lemma~4.2,
with constants uniform in this floor range.
The independent stationary row in F can be obtained
as a limit from one remote terminal with the
common floor in each averaging experiment.
\end{proposition}

\begin{proof}
\step{Second moment at fixed separation}
At durations in $[T/2,3T]$ use one fixed floor
from \eqref{bfloor}. The window moment of
Lemma~\ref{bbasic} holds on the actual floored
scores with the same height. For the positive side
use the upper estimate with floor verified in
Proposition~\ref{bpair}. For the negative side
use the replaced moment up to $C_* d$ in uncentered
units at length $d$. Above that use Q, (3.2)
and a union over $O(T^2)$ pairs of ends, giving
$C T^2(x^{-5}+e^{-cT})$ at loss $x$, up to the
deterministic $O(T^2)$ cutoff. This is sufficient
for the $5/2$ moment. Indeed the integrated power error in that
range is $O(T^{-1/2})$, and the exponential
one is negligible even up to the cutoff.

Use F, Lemma~3.1 at $g(x)=x$ and
Proposition~\ref{barea}. The signed difference
of the two outside integrals is bounded above
uniformly, because the subtracted term is
nonnegative. As in F, Proposition~4.1,
M, (58.3)--(58.5) therefore apply to the
experiments with floor. The limit superior
of the second moment of the centered difference
for two starts a fixed distance $k$ apart is
at most $C_D k$. In particular the pin estimates
M, (58.6) follow with the remote terminal uniform
in time on $[T,2T]$ and uniform displacement offset
in $[-w(T),w(T)]$. It is important here to use
the same floor throughout the average. The proof
by shifting the averaging intervals then changes
the first moments by $O_{s,x}(S_T/w(T)+S_T/T)$
at a fixed point $(x,s)$.

\step{Comparison to a positive trial}
There is one change needed in the proof by
contradiction of M, Theorem~58.1. For a fixed
short duration $t$, the score from a prescribed
start to the translated pin on its moving line
need not have an integrable negative part as
$T\to\infty$. In the notation of M the required
bound is
\[
       \limsup_{T\to\infty}\E Y_0(x)^+
                           \le C S_t+C\sqrt{|x|}
\]
for $x=0,j$, and the analogous bound at the
specified station on row $-t$. By the mean
estimate it suffices to bound the negative part.
Test the original short link to $x+\lfloor vt\rfloor$
on row $t$ unless it requires the uncentered
replacement. On success use Lemma~\ref{bbasic}
and the difference from this final station to
the pin, with limiting second moment at most
$C|x|$. On failure of probability at most $C t^{-5}$
use the greedy best move until row $t$. The loss
including centering has second norm $O(t)$ even
before applying the floor. The station reached
is determined by rows before $t$ and the future
gap bound applies independently to its displacement
of at most $|x|+2t+2$. For fixed $t,x$ there are
only finitely many possibilities. Cauchy--Schwarz
therefore gives the asserted bound. For time
$-t$ use the same argument over $2t$ steps.
No moment of a prescribed individual payment
has been used.

The rest of the comparison in M, (58.6) through
the proof of Theorem~58.1 uses the confined high
trial, the last high continuation test, and an
upper penalty on reaching the other strip. The
original high trial implies the floored one and
uses only the departure pairs before the pin in
its strip. A path avoiding these sites has score
independent of that trial, also after subtracting
the continuation at the pin. The fresh link in
the last high continuation test uses only earlier
layers, with the required lower bound in probability
by Q, (3.2) and Lemma~\ref{bbasic}. The penalty
is M, (51.5), already checked for the floor.
These bounds contradict $S_t^2/w(t)\to\infty$
along any sequence as in M. Thus $S_t\asymp t^{1/3}$
and the iteration of (58.3) there, now using the
window bound, gives (58.2) for two starts.

\step{The other end}
Apply the proof of F, Lemma~4.2. Its one-resolution
test uses Lemma~\ref{bslab} at $k=0$ and requires
that none of \eqref{bthree} exceeds the threshold
in the tested windows. The union bound in its
box of spatial radius $C L^3 d^{2/3}$ and time
radius $C d$ therefore costs the same
$C L^{-7+5\delta}$. For the exit bound use the
same upper estimate with the floor from
\eqref{bfloor} at length $d\le C T$. Thus its
descent, fixed-station substitutions, and
resizing for large thresholds up to $C T$ give
the same $13/6$ decay exponent. Above $C T$ the
positive bound there uses the visit count only for
$V$. For the negative bound use Q, (3.2) exactly
as above, now with at most $C T^2$ possibilities
for the varying end and deterministic cutoff
$O(T^2)$ on losses. The exponential error integrated
to that cutoff still tends to zero. This proves
the stated $21/10$ moment for the end variation
and hence the other half of (58.2).

\step{The original field}
For a fixed finite list of resolutions apply
Lemma~\ref{bslab} at $k=0$. The number of sites
in the enlargements at these resolutions is
$O(n^{5/3})$, and all thresholds are at least
a fixed multiple of $n^{1/3}$. Thus the raw
excess terms vanish with probability tending
to one by the weak fifth tail. This gives M,
Lemma~59.2 with its upper limiting bounds of
every fixed power in the spatial allowance,
both on the original data and with a floor as
above. The half-open convention keeps all payments
at departure throughout the argument. Apply M,
Proposition~59.3 and its field argument as in
F, Proposition~4.1. In particular the original
field is tight in the indicated units and
satisfies the first three and fifth hypotheses
of \citet[Theorem 1.1]{IP} after the same
reversal and reflection. The original simultaneous
high test gives hypothesis 5.1.

\step{The stationary limit}
Take the remote-terminal limit just obtained
with the floor, jointly with the original
environment as in M, Lemma~59.4. The recursion
at one step has uniformly bounded second moment
for the change at a fixed station. Indeed if
$\Delta$ is the next row's neighboring increment,
then
\[
   | -P(m)+(\eta_0\oplus(\eta_1+m+\Delta))|
          \le C+|\max(\eta_0,\eta_1)|+|\Delta|,
\]
also after flooring. Translation, the pin mean
estimate and the spatial variance bound apply
as before. On fixed finite lists the floor is
eventually inactive almost surely, so the full
limit relation uses the true payments. Thus M,
(59.5) and (59.7) hold, with stationary space-time
differences of mean zero and the stated independence
of earlier layers.

For the expected range in M, (59.6), at radius $l$
use $d=\lceil C l^{3/2}\rceil$ as there. On the event
that none of the $2(2l+1)$ links from and to the two
pins requires the replacement, subtract the minimum
of the lower trials from the maximum of the upper
bounds. The expected costs of the links are
$O(d^{1/3})$ by Lemma~\ref{bbasic}. The two offsets
from the pin at zero have zero mean on the full
space and second norms at most $C d$ by summing
the one-step estimates. On the exceptional event
of probability $O(l d^{-5})$ the range itself has
second norm on the full space at most $C l$ by
the sum of the spatial second moments. Hence
Cauchy--Schwarz bounds the total exceptional
contribution by $C(d+l)(l d^{-5})^{1/2}$.
This proves (59.6). The localization and invariance
argument at the end of M, Section~59 needs only
these bounds, the original field tightness, its
upper penalty and links from a pin in probability.
The last use follows from Lemma~\ref{bbasic}
and Q, (3.2) by a union over the window. This
finishes the proof.
\end{proof}

