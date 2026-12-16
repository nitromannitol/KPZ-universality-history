
\section{Two cutoffs for the comparison of prices}\label{acut}

Return to $1/(r-2)<\beta<1/3$ and $A_0=1$. Write
$a_t=S_t/W_t$ and let $v$ be a contact of $m$.
We use the finite hypothesis of M, (48.1), at this label,
\begin{equation}\label{aroom}
 S_l\ge c_0 l^{\beta+\epsilon_0}\qquad(1\le l\le H),
     \qquad c_0,\epsilon_0>0,\qquad \beta+\epsilon_0<1/3 .
\end{equation}
Here $H$ is a horizon, possibly infinite. We use $B_+$
for the upper cutoff, $B_-$ for the floor, and a superscript
$*$ for the resulting scores. All scales, planes and
retained durations refer to the original law.

\begin{lemma}\label{awork}
\proved Suppose \eqref{aroom} with $H\ge n$. Choose
$\tau>0$ sufficiently small and then $\omega>0$
sufficiently small. Use any
\[
           n^{-2\tau} S_n\le B_+,B_-\le n^{-\tau} S_n .
\]
For durations $h$ in $[n^{1-\omega},n^{1+\omega}]$
up to fixed factors we have the conclusions of M, Lemma~48.1, with both
cutoffs. In particular M, (4.8), holds for the modified
scores at this label and at $m'=m+z$ for $|z|\le D a_t$
at any retained $t$ in this range. With or without
this change of label we have
\begin{align}
 \PP(K'_h(y)\ge-s)\ge p_0,\ s\ge S'_h
   &\ \Longrightarrow\
       \PP((K'_h)^*(y)<-us)\le C e^{-cu}
                                &&(u\ge1),\label{acutlow}\\
 \|(U'_h)^*-U'_h\|_2&\le C n^{-c} S'_h,\label{acutfree}
\end{align}
where $p_0>0,D<\infty$ are fixed and in \eqref{acutfree}
$c>0$ can be chosen independently of small $\omega$.
The same upper and lower estimates hold without
\eqref{aroom} whenever the comparisons of scales and the
budgets below hold, with the same selected duration
hypotheses when used.
\end{lemma}

\begin{proof}
By M, (5.5), (12.1), and doubling, the primed scales
$S'_h,W'_h$ differ from $S_n,W_n$ by factors between
$c_D n^{-3\omega}$ and $C_D n^{3\omega}$. By
\eqref{awvol} we may fix $4r\tau<\beta(r-2)-1$
and $\omega<\tau/100$ to have
\begin{equation}\label{acutbudget}
 \frac{B_++B_-}{S'_h} + h W'_h B_+^{-r}
          + h B_-^{2-r}\le C_D n^{-c_1}
\end{equation}
for some $c_1>0$ independent of small $\omega$.
We suppress primes throughout the proof.

\step{An upper estimate with the floor}
First we show that the upper test M, (4.6), holds
with only the floor added. We give the argument since
uniform changes of a restricted partition function by
a lower cutoff can be large. For a single fixed start
and duration $j=h,2h$ we have, writing $-$ in a superscript
for the floor alone,
\begin{equation}\label{afreeup}
               U_j^{\, -}\le (U_j)^++1
\end{equation}
outside probability $C n^{-c_2}$ for some $c_2>0$.
Indeed for terminal speeds in $I$ use
Proposition~\ref{aisoprop} with $w=j+1$.
If $B_->j$ use monotonicity and floor $j$ there.
Outside $I$ the whole terminal row has scores below
$-c j$ with the floor, except with probability
$O(j^{2-.998r})$ plus a rapid error. Use the finite
comparison of prices from Lemma~\ref{aearly},
\eqref{acutpress} and Lemma~\ref{ashort}, excluding
$V>j^{.998}$ in the entire cone. This proves
\eqref{afreeup} also for sums.

Repeat the proof of M, Lemma~4.2. In its (4.7) the
incoming hull link can only improve. For the full free
upper estimate use \eqref{afreeup}, \eqref{afreemean}
and doubling. At the fixed thresholds used there the
added probability is $o(1)$. Both stopping arguments use
only unmodified preferred links as lower bounds on
floored links. In the final grid calculation each term
with displacement $c_h+w_h$ or $c_h-w_h$ satisfies
\[
         \PP\{ K_h^{\, -}(c_h\pm w_h)>-K_* S_h+1\}
                         \le p_*+o(1).
\]
For an interior displacement use the point comparison
and the definition of $I_h$, and outside $I$ use the
preceding linear gap. The positive errors at the
bounded number of grid points are bounded by the
corresponding original free positive parts plus one
on \eqref{afreeup}. Preferred losses use the replacement
and \eqref{acheap}. Thus the only change in the score
bound is $O(D_0)$ for the fixed grid parameter $D_0$
of that proof, negligible compared with $K_*D_0 S_h$.
The constants giving a final threshold $-K_* D_0 S_h/6$
still work. All probability errors vanish for each
choice of the fixed constants. This proves the test.
Imposing also $B_+$ preserves it. The positive overshoot
is at most $B_++C$, so M, Proposition~4.3, with the
disjoint occurrence bound of P, Section~1, proves the
exponential upper estimate.

\step{Lower estimates}
In the hypothesis of \eqref{acutlow} retain on original
success only paths of moving diameter at most
$C_{p_0} (s/S_h) W_h$. Their aggregate is at least
$-s-1$ with probability at least $3p_0/4$ by
Proposition~\ref{ascaleprop}. Apply \eqref{awalk} at
$B_+$ with $u=1$ on this family. By \eqref{acutbudget}
the entire upper cost is $o(s)$ outside probability
$o(1)$. Thus a modified trial succeeds at $-2s$ with
probability at least $p_0/2$. The modified upper test
just proved bounds prefixes and suffixes on the joint
success event of probability at least $p_0/4$ at a
cost $C_{p_0}s$. The jump bound on negative prefixes
is $B_-+C$. Use M, Lemma~4.4, as in its Proposition~4.5
to obtain \eqref{acutlow}.

For every $l\le h$ and $y$ in the hull of $I_l$ we have
\begin{equation}\label{alink}
         \PP\{K_l^*(y)<-u(S_l+B_-)\}\le C e^{-cu}
                         \qquad(u\ge1).
\end{equation}
To see this, use the original success at $-2K_* S_l$.
For sufficiently large $l$ restrict it to a fixed tube
of radius $C W_l$, losing at most one and less than
$p_*/8$ in probability. Require also the original upper
estimate for prefixes and suffixes at cost $C S_l$ and
failure probability at most $p_*/8$. By M, (5.5),
$lW_l\le C h W_h$, so the tube contains no upper
clipping with probability $1-o(1)$ uniformly. On this
event the measure on successful original paths in the
tube satisfies the segment weight bound M, (4.10),
with the modified weights, since they can only increase
there. The failure test uses modified prefixes on the
whole graph with jump bound $B_-+C$. This proves
\eqref{alink} by the same finite graph lemma. At bounded
$l$ the deterministic lower bound suffices.

\step{Free values}
Take $L=n^{c'}$ for small $c'>0$. Except on an event
of probability $O(n^{-c''})$ for some $c''>0$, the
following all hold. The original free value is at least
$-L S_h$ by \eqref{awvol}, the original paths outside
moving radius $C L W_h$ contribute below $-2L S_h$
by the upper test of Proposition~\ref{ascaleprop},
and the upper clipping in the tube costs at most
$C' L B_+$ by \eqref{awalk}. Here one can absorb the
logarithm of the number of final stations. The inside
and outside comparisons of terminal velocities in the
proof of \eqref{afreeup} give $U_h^{\, -}\le U_h+1$,
now using $L S_h=o(h)$ from \eqref{awvol}. We have proved
$|U_h^*-U_h|\le 2+C' L B_+$ on this event. Use
\eqref{acutlow} at the preferred displacement and the
upper estimate for the modified $5/2$ moment. Use
\eqref{awvol} for the original. H\"older gives
\eqref{acutfree} with $c>0$ by first taking $c'$
smaller than $c_1/2$ and the growth exponent in
\eqref{awvol}.


\step{Estimates on boxes}
For the simultaneous high test use
Proposition~\ref{amarks}, imposing no upper change
in the fixed enlarged tube. This costs $o(1)$ in
probability by \eqref{acutbudget}. For M, Lemma~15.1,
use the chains at all lengths from one as at the end
of M, Lemma~48.1, with \eqref{alink} and threshold
\[
                   C z\log^2(2+t/l)(S_l+B_-)
\]
for links of length $l$. They use aligned blocks, each
with at most two links of a given length.
The number of tests of a given length is polynomial
in $1+t/l$. A total of at most $C\log(2+t/l)$ links
of that length are used per end. By \eqref{achainbase}
and $B_-\log^4 t=o(S_t)$ this gives cost $Cz S_t$
and sum of moving displacements $O(W_t)$. The endpoints
on the fixed faces may use a second such chain landing
on a grid of spacing comparable with $W_t$. Its middle
connections, of which there are boundedly many,
use \eqref{acutlow} by Proposition~\ref{amarks}.
One can impose confinement on the resulting pairs by
the modified upper bound already proved. This proves
M, Lemma~15.1.

For M, Lemma~15.2, let $h=jt$, $s=S_t$ with
$j\ge1$. Its deterministic dual calculation (15.2)
can use the original point means with our replacement,
restricted to velocities in $I$. More precisely use
the convex function of moving displacement obtained
from the point means at the auxiliary floor $h^{1000}$
as in Proposition~\ref{amarks}. It differs at each
station from the function with our replacement by
$O(h^{-4}/s)$ by \eqref{alargemean}. Its lower bound
by $j F(\cdot/j)$ thus has additive error $O(h^{-3/2}/s)$
by \eqref{afreemean} and convex interpolation. The
upper bound on the conjugate has this same error.
The lower bound uses the original preferred station
at the changed label, still in $h I$. M, (11.5),
places the support at the desired station in the fixed
price interval for large $j$, since at the two price
extremes the expressions being maximized are negative
by order $j$ and at zero are at least $-O(h^{-3/2}/s)$.
For bounded $j$ use \eqref{acutlow} and
Proposition~\ref{amarks} directly.
For large $j$ the resulting mean lower bound and
\eqref{awvol} at the new label $m+a_t F'(x/j)$ give
an original expected replaced loss at that label at
most $C j^{1-\eta}s$. Its success test follows by
Markov and \eqref{acheap}. Use \eqref{acutlow} at a
large constant times this threshold, which dominates
the new height by M, (10.13) and (11.4). The upper
estimate at the new label has already been proved.
This gives M, (15.1). The proof of M, Proposition~15.3,
now uses only these estimates with $Jt$ inside the
upper end of the range up to fixed factors.
\end{proof}

