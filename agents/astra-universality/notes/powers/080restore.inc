
\section{Returning to the given law}\label{afinal}

Fix a compact subinterval of labels as in
Proposition~\ref{acompprop}. Use its original plane
and units
\[
    C_m=2\Gamma^{\rm rev}(m),\qquad
    H_m=(C_m^2 P''(m)/2)^{1/3},\qquad A_m=2 H_m^2/C_m ,
\]
where the coefficient uses the rule with both axes
reversed, as in M, (40.3). Write $a=n^{1/3}$. At
size $n$ take $\tau<.01$ sufficiently small and
\begin{equation}\label{asplit}
 B_+=a n^{-7\tau/4},\qquad B_-=a n^{-5\tau/4},\qquad
                 h_0=\lfloor a n^{-3\tau/2}\rfloor .
\end{equation}
Both cutoffs are admissible in Lemma~\ref{awork} on
$[n^{1-\omega},n^{1+\omega}]$, decreasing $\omega$
as necessary, since the height is comparable with the
cube root uniformly on compact subintervals.

\begin{lemma}\label{amodif}
\proved The conclusion of Theorem~\ref{amain} for
the field holds on these intervals with $G^*$ in place
of $G$ and the given centering and units.
\end{lemma}
\begin{proof}
Apply M, Lemma~50.1, proof, for one fixed paid-end
convention, with the estimates of Lemma~\ref{awork} and
Proposition~\ref{acompprop}. For precision, in M,
Section~39, use only retained durations above
$n^{1-\omega}$ and endpoint mesh
$q_*=\max(q,n^{-\omega/6})$. This is possible because
$n q_*^3\ge n^{1-\omega/2}$ and we may now take
retained times within fixed factors of every large
duration by the proof of M, Corollary~38.3. Use the
bounds for boxes in Lemma~\ref{awork} up to $J l\le C n$.
The directed path comparison, including the use of
conditional probabilities (17.5), requires no
independence of two moves with the same paid site.
The resulting modulus in that proof tends to zero as
$n\to\infty$ and then $q\downarrow0$. The same holds
after interpolation.

In M, Section~40, at lengths $l$ comparable with $n$
use the longer range ending at
$\lceil l^{1/(1-\lambda')}\rceil$. Both cutoffs remain
admissible since $\lambda'<\omega/10$. The modified price
estimate (36.6) and modified mean estimate (37.3)
from Proposition~\ref{acompprop} apply with the same
cutoffs on both time intervals. They give M, Lemma~40.1,
by its two evaluations, in both directions since our
estimates hold in both directions. All uses of nearby
prices in the proof of M, Theorem~40.2, are inside
the same enlargement for large $n$. Independence of
time increments holds for these kernels using the
same paid end throughout. The composition error in
taking a maximum over a cut in a sum is at most the
logarithm of the number of stations. Thus all hypotheses
of that identification argument hold, giving the claim.
\end{proof}

\begin{lemma}\label{aavoid}
\proved Fix compact sets of scaled endpoints with
time separation bounded below by a positive constant.
Use all their grid pairs, including a fixed slight
enlargement. Except for a rapid error, all optimizers
of $G^*$ avoid every payment originally $\le-B_-$ at
distance at least $2h_0$ in time from either end.
There is $\delta\in(0,1/4)$ such that with
$h=\lceil4h_0/\delta\rceil$ the first and last $h$
steps each have displacement at most $(1-3\delta)h$.
For sums these conclusions hold for paths of total
modified mass fraction at least $1-e^{-c\log^2 n}$,
for every pair separately on the same event.
\end{lemma}

\begin{proof}
We use the scale reduction of M, Lemma~50.2, with
good endpoints as in Lemma~\ref{ashort}. Choose
$\nu'>0$ smaller than $\nu$ and sufficiently small
in terms of $\tau$. At each scale $h_0/3\le d\le Cn$
all the upper estimates of Lemma~\ref{ashort} apply
to the \emph{full} modified scores with $d^{1-\nu'}$
for the error. In fact $B_+\log^2 n\le d^{1-\nu'}$
by the power gap. In the proof of that lemma sum
levels up to $B_+$ to obtain the same bound on total
excess. Use $P_{B_-,B_+}$ and $f_{B_-,B_+}$ throughout.
For comparable chords with good ends the lower estimate
is available as stated. On the whole original chord
the lower estimate holds without testing the ends.
Indeed \eqref{atube} gives it for a median at cost
$O(n^{.98})$. Revealing the independent layers, a
change of one costs at most $B_++B_-$. The bounded
differences estimate used in M, Section~3.1, therefore
gives the simultaneous lower estimate with added cost
$C B_-\sqrt n\log n$, absorbed in $C n^{1-\nu'}$.
Equivalently apply the same estimate about the mean,
which is within $C B_-\sqrt n$ of any median by
integrating that bound.

Use \eqref{aprefix} for the full modified scores.
The supporting argument \eqref{aspeed} gives interior
speeds on subarcs of length at least $d^{1-\nu'/2}$
inside a parent at scale $d$, of interior speed with
the lower estimate. This uses the convergence of the
modified pressures on bounded label sets and the
contact margin of Lemma~\ref{apressure}. At every
descent choose nominal children of length
$\max(l_*,\lceil d^{1-\nu'/4}\rceil)$ for a desired
final length $l_*\in[h_0,h_0 n^{.001}]$. Stop when
that length is reached. The number of descents is
bounded by a fixed $J$ because $h_0>n^{.30}$.
Choose the bounded sequence of interior margins
as in Proposition~\ref{aisoprop}, independently of
$l_*$. This fixes $\delta>0$ such that all these
speeds are at most $1-4\delta$, before choosing $h$.

For a specified payment use $l_*=h_0$ with the nominal
intervals centered at the step, translated minimally
to stay in the original interval. For the displacement
test use $l_*=h$ and anchor all nominal intervals at
the indicated end. Integer rounding may be by rounding
down the initial cut before translating. These intervals
are nested. At descent $i\ge1$ move both cuts inwards
to good stations along the path by distances between
$3iD_n$ and $(3i+2)D_n$ from the nominal cuts, where
$D_n=\lceil h_0^{.97}\rceil$. This is possible by
Lemma~\ref{ashort}, item 3, used at $d=h_0$, with
the parameters for all the interior intervals. It
preserves nesting and the lower bound for lengths
needed for the supporting argument, since
$J D_n=o(h_0)$. At each step we thus have first the
interior speed and then the lower estimate on the new
parent. Only polynomially many scales and subarcs are
tested.

For the displacement test restore the shifted cuts,
changing displacement and duration by $o(h_0)$.
For the payment test the final interval contains the
whole specified step with room on both sides.
Its additive score is at least $-C h_0$. A payment
originally $\le-B_-$ gives an upper bound
$-B_-+C h_0$ by \eqref{aprefix} on the one step
and the upper bounds on its two complements.
This is impossible since $B_-/h_0\to\infty$.
\end{proof}


\begin{proposition}\label{arestore}
\proved In the setting of Lemma~\ref{amodif}, the
original field has the asserted limit.
\end{proposition}
\begin{proof}
Write $G^-$ for the field with just the floor.
For the upper comparison use \eqref{awalk} at scale
$n$ with ceiling $B_+$. The endpoint rectangles use
only a bounded number of initial cells and time slabs
in this estimate. Allow the first and last slabs to
be partly used, by including their entire cells as in
M, proof of Theorem~50.3. In particular all paths of
moving diameter $L W_n$ pay total upper excess at most
$C B_+(1+L+T)$ with $T$ bounded in probability
simultaneously. The tail comparison is valid since
$n W_n B_+^{-r}=o(1)$ by \eqref{acutbudget}. Here the
moving frame may use speed $v$ by M, (5.3)--(5.4).
The modified upper estimate from Lemma~\ref{awork}
bounds all centered scores restricted to moving
diameter at least $L W_n$ by $a(T'-cL)$, where
$T'$ is bounded in probability. Use one containing
time slab and a bounded number of initial cells.
By Lemma~\ref{amodif} all unrestricted modified scores
are at least $-aT'$ after increasing $T'$. Partition
paths by integer parts of $L$. For $L>C(1+T')$ half
the diameter penalty pays the $L$ term in the excess
bound. At smaller $L$ use that every class score is
below the unrestricted one. Thus, allowing $O(\log n)$
for summing the classes,
\begin{equation}\label{arestoreup}
   G\le G^-\le G^*+C B_+(1+T+T')+C\log n
\end{equation}
on the whole window up to an event of probability
tending to zero.

For the other inequality use the fast paths of L,
Lemma~6.1, from all endpoints with the $\delta$ of
Lemma~\ref{aavoid}, in both directions. There are
$O(n^{5/3})$ possible stations, so simultaneously
all $T$'s of that lemma are bounded by $h_0$ with
probability tending to one. The maximum of its
$Y$'s is $o_{\PP}(a)$ by the test on $D$.

In original coordinates put
\[
         \tilde p=p+(4h_0,0),\qquad
         \tilde q=q-(4h_0,0).
\]
These pairs remain in the enlargement of the compact.
A fast path from $p$ is strictly to the left of each
retained modified path from $\tilde p$ to $\tilde q$
for the first $2h_0$ steps. After $h$ steps it is
strictly to its right since
\[
                   (1-\delta)h-h_0>4h_0+(1-3\delta)h .
\]
Thus the paths meet. The fast path from $q$ in reversed
coordinates meets it also, within the last $h$ steps
and before the last $2h_0$. Use the two fast paths
and the middle portion between the meetings. Every
middle payment has original value at least its modified
value by Lemma~\ref{aavoid}. The abandoned portions
cost at most $C h$ in positive score by the upper
estimate in the proof of that lemma at duration scale
$h$. This applies also to any one path in a sum.
The new paths have at most $(h+1)^2 2^{2h}$ preimages,
by specifying meeting times and discarded steps.
At least half the mass was retained. Hence
\[
                G(p,q)\ge G^*(\tilde p,\tilde q)
                                  -C h-Y_p-Y_q .
\]
Both $h$ and $B_+$ are $o(a)$, and the change in
centering is $O(h_0)$. Uniform continuity in probability
of the rescaled modified fields on the enlarged window
makes their differences at these two pairs $o_{\PP}(1)$
after scaling. The bounds on grid scores pass through
the multilinear interpolation. This proves the claim.
\end{proof}

