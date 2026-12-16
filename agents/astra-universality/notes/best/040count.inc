
\section{Counting rows with a competing path}\label{bcount}

In this section assume $\E X^5<\infty$. Take the two
families of F, Section~2. We recall the definitions.
The starts are ordered and distinct, and there is
one common terminal. In the first family the two
paths first meet at the specified station on row
$t$. In the second they have disjoint prefixes
through $t$ to the two stations $k-1,k$, then both
continue from a specified one of these stations.
The intervening free move precedes any payment
on row $t$. Subtract the two full values $F_1,F_2$
of the original paths in normalizing a pair score.
Use uncentered scores, or include the same affine
terms in both totals, also when making a free move.
All field estimates in this section have the
same optional floor \eqref{bfloor}.
A cell at index $i$ has time length $t_i/100$
and moving width $w_i/100$ on a rectangular grid.

\begin{proposition}\label{bpair}
\proved M, Proposition~53.1 and Corollary~53.4 hold
with the link tests of Section~\ref{blinks}, the
payment convention above and the comparison rules
below. In particular the expected number of cells
at $N$ admitting either family with normalized score
at least $-h_N$ is bounded uniformly in $N,T$.
For a threshold $-u$, $u\ge1$, the expected number
of rows is at most $C u^3$ and of positions at most
$C u^6$. At each fixed $u$ the counts are uniformly
integrable.
\end{proposition}

We need to count the rows in the second family even
if an exceptional event is required near a
\emph{different} path. Give the second start a premium
$\lambda$, using $c_x,C_x,Z^0$ of Section~\ref{bswitch}
with the two starts. Write $A_j(x)$ for the unpriced
prefix from start $j$. At the two stations of the
second family let $y_*=\max(C_{k-1},C_k)$. Let $D_k$
be the unnormalized aggregate of the disjoint prefix
pairs to these stations in order. We suppress $t$
in this notation. Use the conditions
\begin{align}
        &\max(c_{k-1},c_k)+y_*\le Z^0+h_N,\qquad
                     D_k+\lambda+2y_*\ge 2Z^0-h_N ,
                                                       \label{bpaid}\\
        & c_x+C_x\ge Z^0-h_N .                         \label{bcompetitor}
\end{align}
All the indicated scores must be finite. Equation
\eqref{bpaid} implies the normalized bound on the
second family, since $2Z^0\ge F_1+F_2+\lambda$.
The station $x$ in \eqref{bcompetitor} can be
arbitrarily far from $k$.

\begin{proposition}\label{btwopath}
\proved The expected number of final cells containing
a position $(x,t)$ as in \eqref{bcompetitor}, with
\eqref{bpaid} on the same row for \emph{some} $k$
and \emph{some} $\lambda$, is bounded uniformly.
The same holds when counting the positions of the
second family instead of $(x,t)$, by
Proposition~\ref{bpair}.

For either count impose in addition that at the
position being counted one of the three errors of
Lemma~\ref{bswitchlemma} occurs at a specified
$r\ge K l$, $r\le 4T$. Choose the last $N$ with
$h_N\ge r$, taking $l$ large enough that $r\ge h_*$.
The expected number of \emph{rows}, counting once for
each qualifying final cell on that row, is at most
\begin{equation}\label{bissue}
    C r^{-2}(r/b_r)^{10}\,a(b_r)+C r^{-10},
                     \qquad a(b)=b^5\PP(X>b).
\end{equation}
In the boundary error requiring only one large
representative we count the row just once. If $r>h_0$
use the conditions with $r$ in place of $h_N$ and
count the row just once. In \eqref{bissue} we may
take the test square about either of two adjacent
stations at the cost of a fixed enlargement.
For the second family alone we can use the normalized
bound without any price condition.
\end{proposition}

\subsection{Path comparisons}

We first verify the deterministic descent of M,
Section~53 for the conditions here. Center the nested
boxes on the final cell. For Proposition~\ref{bpair}
use the two paths. For \eqref{bcompetitor} use an
ordinary path through $x$ with its offer, initially
allowing both starts. Fit means the paths stay
within moving distance $L_i w_i$ of the center
at all times of the box inside the experiment.
Use the same rule at both stations of a free move.
Take $\beta_i$ as in M, (52.10), so that
$u_i-2-\rho\le\beta_i\le u_i-2-\rho/2$ with
$0<\rho=4\Delta<10^{-4}\eta_0$.
At success take $\lambda_{i+1}=\max(0,\lambda_i-\beta_i)$,
at failure take $\lambda_{i+1}=\lambda_i+2$.
This subscripted $\lambda_i$ denotes the exponent
of the spatial allowance and has no relation to the
price $\lambda$. Use success automatically if
$L_i a_i>c_0$, since bounded speed alone then
gives the next fit when $c_0 R^{\rho/2}>10$.
At a level with $\lambda_i<\beta_i$
record a boundary comparison whenever within $t_i$
of an outer time. Otherwise record an ordinary
comparison when all tests pass with no large
representative. A remaining successful step in this
allowance range records a large representative.
The ranges with $\lambda_i<\beta_i$ use actual
tests since $h_*$ is large. Include the conditional
test only at a possible ordinary comparison.

In M, Lemma~53.2 use the whole exceptional layer
in place of the exceptional site. Retain the exact
step of each path on this layer if between the two
cuts. This is the comparison in N, Section~6.1,
and F, Section~2, with one additional choice of
the position of each retained step. These choices
cost $O(\log h_i)$, since on tested steps the
time and moving widths are polynomial in $h_i$.
The chords on both sides have length at least
$.3t_i$, using the $.9t_i$ or $.4t_i$ cuts.
At a boundary no exceptional layer is allowed,
and the comparison on the whole chord with
\eqref{bdown} works even with an initial free move
because the upper estimate starts after this move
and the ordinary lower link starts at the
prescribed start. The changed displacement costs
only a bounded price term. Thus the upper estimate
at the supporting slope and the lower estimate on
each long chord agree up to $C\epsilon L_i^2 h_i$
and cut entropy. A violation of the next fit
saves at least
\[
          (R^{\rho/2}/5-C) R^{-u_i}L_i^2 h_i
\]
by the additional tilt $\pm L_i a_i$ in M,
Lemma~53.2, allowing both the one retained step
and the free move. This proves its discard estimate.
It uses only a single path in the case
\eqref{bcompetitor}, comparing each restriction
to the full score $Z^0$ and keeping the starting
offer. The initial test at zero of M, Section~53.1
uses \eqref{bup}--\eqref{bdown} without an exception,
with the same fixed changes of constants as there.
If the initial spatial parameter has to be enlarged,
one records a large representative, a link failure
or failure of the moderate sum bound. As there take
the least dyadic multiple of $M$ working also for
all larger multiples, round upward to the allowance
mesh and set $L_1$ to $R^2$ times this value.
The threshold and radius for recording an initial
failure can use this rounded parameter, by reducing
the error in the tests before choosing $M$.
In particular the sum of discarded masses as fractions
of the unrestricted product or ordinary priced mass
is at most $e^{-h_N}/4$. This holds for every
subfamily at a specified position with the same
tests. At the cuts of any comparison a normalized
score at least $-2 h_N$ remains.

For an ordinary comparison of the two paths use the
exterior events of M, Corollary~53.4 averaged over
the radii in Section~\ref{blinks}. Their probability
sum is bounded at each index and allowance.
Indeed the two cut anchors for each path at time
distances $.6t_i$ give N, (5.1) by \eqref{bup},
with a split at a free move. Use N, Lemma~5.1,
including its disjoint occurrence test on the
independent pairs. In this application the full
link bounds for the original and new data are
\eqref{bup}--\eqref{bdown}. The variable units
in the high trial and fast displacement test are
those checked in F, Section~2, using
Lemma~\ref{bbasic} for the simultaneous high trial.
Clipping from below at \eqref{bfloor} preserves
that trial. The drop in the disjoint score through
the tested row is monotone in the row, so in a
single experiment successful time intervals must
intersect. On their last rows the half-mass windows
have bounded overlap for a given time. This proves
the assertion by integration and also proves the
same bound with fixed exterior data whenever the
necessary tests and trials use only an independent
interior. The last assertion concerns the conclusion
for one collection of forced drops in the same
optimization.

