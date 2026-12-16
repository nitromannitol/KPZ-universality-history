
\section{The exchange and identification}\label{bfinish}

For the position $o=(k-1,t)$ use the weights
$X_o^\pm$ of Section~5 and the ordinary
first-meeting weights $Y_o$ of F, Section~7.
In particular $\sum_o Y_o=1$ in each sample.
Let $\Delta$ be the gap of the two ordinary
group values. For a test $\phi$ write
$X_o^\pm[\phi]$ for the weights with the test
of the modified gap inside the integrals.

\begin{theorem}\label{bexchange}
\proved There exist finite constants $q^\pm\ge0$
depending only on the law, aggregation and speed
such that
\[
              \sum_o\E X_o^\pm[\phi]
                        -q^\pm\E\phi(\Delta)\longrightarrow0
\]
as the duration and group separation go to infinity
under M, (62.1), $|\phi|\le1$, $\Lip(\phi)\to0$,
for any permitted choice of floors in \eqref{bfloor}.
\end{theorem}

\begin{proof}
\step{One fresh choice}
Consider any ordinary assignment, and suppose
the ordinary prices and paths are specified
independently of the fresh row. Form an auxiliary
score as follows. At the two marked stations
keep the ordinary continuation and subtract
$2B+1$. For each other station keep the ordinary
continuation and pay the fresh reward corresponding
to it. Thus in Section~5 we use move zero at
$x<z$ and move one at $x>k$. This is a lower
bound on the modified score throughout
$[-2B-1,2B+1]^2$. Let $H_J$ denote the
auxiliary group value and $M_J$ the ordinary
group value, in the same centering. For
$u\ge 4B+4$,
\begin{equation}\label{bfresh}
  \PP\{ H_J<M_J-u\mid\text{ordinary data}\}
       \le 2\sum_{i=0}^1\PP\{\eta_i<-u/2\}.
\end{equation}
Indeed the expected ordinary probability mass
on stations whose prescribed move costs more
than $u/2$ is at most the sum on the right
without the factor two. At least half the
ordinary mass with at most that cost suffices.
Use any ordinary winner in maxima. This
estimate tends to zero without any individual
moment assumption.

\step{Selecting the positions}
The proof of F, Lemma~7.1 now gives all its
conclusions by Proposition~\ref{barea} and
Proposition~\ref{bmatchprop}. In the lower
estimate at a selected position use \eqref{bfresh}
at large fixed $u$ in place of the first
moment of the unused payments. The preliminary
count is determined by ordinary data and has
bounded mean. In particular one may use
$\phi(\Delta)$ outside the integrals up to an
error tending to zero. For fixed $B$ the stability
bounds of F, Lemma~7.2 apply without any change.
They are deterministic for arbitrary real payments.
In using those bounds for two assignments require
equality of the actual central data as specified
below.

\step{Invariant tests}
Use the notation of F, Theorem~7.3 and
M, Theorem~65.3. For two independent experiments
with their centers identified let
$P=X_o^\pm(B)\bar Y_{\bar o}$,
$Q=Y_o\bar X_{\bar o}^\pm(B)$ and let $\nu$
be summation over the two centers and expectation.
With arbitrarily small loss of mass, each product
can be restricted to the ordinary selection
in M, Section~64 with fixed threshold, eligibility
and its own value at least $\beta_0>0$.
The expected count on this selection is bounded.
Fix the constants in M, Proposition~64.3 from
Proposition~\ref{bmatchprop}, including $c,C_*,p_*$,
before the number of radii.

Use the first three full tests of M, Section~65.3
in all four assignments at radius $r$, with the
enlarged choices of Section~\ref{bmatch}.
In place of the fourth test require
\[
                        H_J\ge M_J-c r/1000
\]
for both groups in each of the four assignments.
Also require the original pairs in both exchanged
regions $\C_r$, including the fresh portions, to
have magnitudes at most the smaller of the two
floor magnitudes. Require also the time margins
as in M. Use the decreasing list of radii
$r_1,\dots,r_m$ there, and in the tests at $r_j$
zero the two smaller boxes of that proof,
including both entries of every fresh pair there.
Call this test $G_j$.

Exchange the two raw boxes at the first success,
subject to the subsequent size test
\[
 L_j\le c r_j/10000,\qquad
 L_j=\sum\max(|\eta_0|,|\eta_1|)
\]
over all positions zeroed for that index, including
the fresh positions. Use $L_m=0$. If there is no
success or the size test fails, do nothing.
For each fixed pair of centers this is a
measure-preserving involution. Indeed the
exchange at $j$ interchanges the second indices
even when the floors differ, since the first
index determines the applied floor. It preserves
$L_j$ and the raw magnitude test after zeroing.
The auxiliary values are recomputed inside
each assignment, so their tests also permute.
The earlier zeroed tests ignore the whole
exchanged region. As in M it is essential to
impose the size test after finding the first
successful index.

At any success with this size test take the
durations large enough that both floors in
magnitude exceed all the bounds $c r_j/10000$.
The raw magnitude test then holds on restoring
the zeroed data. On any path both the auxiliary
and ordinary score and every enlarged choice
score change by at most $3L_j$. Thus on restoring,
the gap for nonpassing paths is at least $c r_j/3$,
and $H_J\ge M_J-c r_j/12$. The exterior prices
on the windows are unaffected. The middle data
including the fresh pairs agree exactly for
common second index since the floors are
inactive there. Apply F, Lemma~7.2 at
$\kappa=c/3$. For the involution $\sigma$ we
have, on actual exchange,
\[
     |P-Q\circ\sigma|+|Q-P\circ\sigma|\le C_B e^{-c' r_j},
           \qquad |\Delta-\Delta\circ\sigma|\le6 r_j
\]
as in M, for some $c'>0$.

\step{Probability and summation}
For a fixed list length choose the radii
starting at the smallest. Given the following
radius, $L_j$ is bounded in probability on
the ordinary selection, by the first step of
Proposition~\ref{bmatchprop} and independence
of the fresh row. Make its exceptional mass
at most $\epsilon/m$ by increasing $r_j$.
The time margins hold with vanishing exceptional
count for fixed radii. The raw magnitude tests
at every fixed radius, including on proposed
data after the change $\Xi_{r_j}$ of M,
Proposition~64.3, were verified in
Proposition~\ref{bmatchprop}. That change
preserves $L_j$ and the earlier zeroed tests.

For the new fourth test use \eqref{bfresh} with
$u=c r_j/4000$ on each assignment before and
after the proposed change, prior to zeroing.
Here the only conditions used to count the
centers are the preliminary ordinary selections.
For fixed centers, condition on both ordinary
arrays and the independent randomness for
proposing the change. Each assignment uses
a row of fresh independent pairs after the
indicated transfer, independent of this
conditioning. Thus the expected count of
failures, including the operation randomness,
tends to zero as $r_j\to\infty$. Markov's
inequality discards inputs with conditional
probability of failure exceeding $p_*/2$,
at arbitrarily small cost. This argument can
also include the raw magnitude exceptions.
It uses no independence given success of
the operation or given the area weights.

On the remaining selected inputs with the
required size, a probability at least $p_*/2$
of the operation gives $G_j$, since the
$3L_j$ errors on zeroing leave the required
margins. It also gives $P\circ\Xi_{r_j}\ge P/2$
when $P\ge\beta_0$ on the retained set, and
likewise for $Q$. Indeed before the change
the lower comparison over the offer square
holds by eligibility, keeping the central
station with loss at most $2B+1$. Use item 3
of M, Proposition~64.3 and the one-sided
comparison of F, Lemma~7.2. After the change
the two-sided comparison holds by the fourth
test and the nonpassing estimate. The change
does not touch the intervening data or fresh
row and the prices agree to the required
tolerance by item 2. This costs at most
$C_B e^{-c' r_j}$, less than $\beta_0/2$ for
the smallest radius sufficiently large.

Write $j_*=m+1$ on failure. For each $j\le m$
the density bound at prescribed centers gives
\[
 \nu(P\ind_{\{j_*>j\}})\le C\epsilon+
        (4C_*/p_*)\,\nu(P\ind_{\{j_*=j\}})
\]
by applying this operation, since it preserves
the earlier failures. The allowed exceptions
in this inequality are for this index alone.
Sum and divide by $m$, and use the same bound
for $Q$. Fix $m$ large enough, then choose
the radii as specified and the durations and
separations large enough. The two masses
without exchange are $O(\epsilon)$ including
the sum of final size exceptions. On the
retained mass with $P\ge\beta_0$ the exchange
error is at most $\epsilon P$, and in reverse
the same holds for $Q\circ\sigma$. Integrating
the two positive parts and then using the gap
bound proves $\nu(\phi(\Delta)(P-Q))\to0$ as
in M. Remove $B$ by Proposition~\ref{barea}.
At $\phi=1$ comparison of any two experiments
gives common limits by the Cauchy criterion,
using $\sum_o Y_o=1$. At a general test,
independence of the second experiment gives
the claimed formula.
\end{proof}



\begin{theorem}\label{bslow}
\proved Under \eqref{bq} with $\E X^5<\infty$
and $V$ unbounded put $D_*=m^2+2(q^+-q^-)$. Then
$D_*>0$ and
\[
 \lambda(n)=n^{2/3}\psi(v+n^{-1/3}),\qquad
 H(n)=\left(\frac{D_*^2}{4\lambda(n)}\right)^{1/3},
                    \qquad A(n)=2H(n)^2/D_*
\]
are eventually bounded above and away from
zero and slowly varying. We have \eqref{bland}
with $c=-m$ and $H(n),A(n)$ in place of the
two constants.
\end{theorem}
\begin{proof}
Use F, proof of Theorem~8.1 with the following
checks. For the two groups of any fixed finite
sizes apply its Lemma~3.1 with the common floor
for remote durations in $[T,2T]$ and set
\[
              \Psi(x)=s^2\E(x/s-\sqrt h\,Z)^+,\quad
              g=\Psi',\quad s=n^{1/3},\quad h>0
\]
with $Z$ standard normal. The estimates on both
outside integrals hold by Proposition~\ref{bvalues}.
At fixed $s$ first take the remote-terminal limit
there. Shortening by one row and shifting the
terminal by one costs vanishing total variation
in this average, including for the comparison
of stationary laws, since the floor is unchanged.
Next take $s\to\infty$ with group separation
at least $\delta s^2$ and diameter at most
$D s^2$. Apply Theorem~\ref{bexchange} at the
bounded test $g'$ after rescaling by a fixed
constant depending on $h$. The error tends
to zero uniformly, by taking arbitrarily large
terminals on any violating sequence. This gives
M, (66.5) with coefficient $D_*/2$ as in F.
Only second moments at fixed separation and
stationarity enter the Taylor estimate.

The summation and identification in M, Section~66
now give the stationary Brownian row of rate
$D_*$, initially allowing zero. It satisfies
the prediction identity there. Together with
Proposition~\ref{bvalues} this gives all
hypotheses of \citet[Theorem 1.1]{IP} for the
original field. Thus $D_*>0$, and every sequence
has a subsequence giving a landscape in fixed
positive units $H_*,A_*=2H_*^2/D_*$. These
arguments after the row limit use no floors.
For identifying the units use the replaced
means of Lemma~\ref{bbasic}. Their uniform
integrability after rescaling and the vanishing
replacement probability give the same convergence
at a fixed displacement and duration as in F.
The extra upper error $O(d^{-3/2})$ at length
$d$ is negligible. Thus along this subsequence
\[
       n^{2/3}\psi(v+x n^{-1/3})\longrightarrow
                         (H_*/A_*^2)x^2
\]
locally uniformly in $x$ by the last step of
F, Theorem~8.1. The assertion follows by taking
$x=1$ and $x$ tending to $b^{-1/3}$ for each
$b>0$, and using subsequences.
\end{proof}

\begin{proof}[Conclusion of Theorem~\ref{bmain}]
The derivative condition gives \eqref{bq} and
$\lambda(n)\to-f''(v)/2$. Apply
Theorem~\ref{bslow} and Remark~\ref{bnec}
in the unbounded case. The bounded gain case
follows from L, Theorem~1, with the identification
of units in F, Section~8.
\end{proof}


