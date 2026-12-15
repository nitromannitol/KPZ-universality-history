
\section{Uniform integrability of the count}\label{sec:uicount}

We continue at the fifth moment under the hypotheses of
Theorem~\ref{fifthsize}. When a location is sampled proportionally
to a term of a boundary integral one cannot simply discard unlikely
events for the original array. The following estimate permits that
step. In particular, we will be able to use the counting argument
at \emph{two} different final resolutions without estimating
conditional histories between them.

Take any experiment of Section~\ref{sec:twoarms} with moving
positions in the prescribed windows of radius $D w(T)$ about zero.
For $b\ge1$ let $N_b$ count individual positions $(z,t)$ of either
family there with normalized score at least $-b$. Count a position
only once even if it admits both families or two choices of adjacent
station. We can include separate repeats at bounded multiplicity by
multiplying estimates accordingly.

\begin{proposition}\label{nearUI}
For each fixed $b,D$ the variables $N_b$ are uniformly integrable
over all these experiments with integer $T$ sufficiently large.
In particular, if events $F$ in the experiment, possibly with
additional randomness, have probability tending to zero, then
$\E[N_b\ind_F]\to0$.
\end{proposition}
\begin{proof}
Take the finest index $N$ of \eqref{descentunits} with
$h_N\ge \max(h_*,b)$, increasing $h_*$ if needed. At large $T$ this
gives $h_N\le C_b$ by \eqref{stepbounds}. Proposition~\ref{nearcount}
and \eqref{fivevol} give
\begin{equation}\label{nearmean}
                           \E N_b\le C_b .
\end{equation}
The notation includes dependence on $D$. For every fixed larger
threshold the same bound holds with its own constant, increasing it
to cover any bounded range of durations by the two full cones.

Fix an integer $l\ge1$. With $N\ge l+1$, the expected number of
positions for which the near family has no ordinary or boundary
comparison at the last $l$ steps is at most $C_b e^{-cl}$ by the
second assertion of that proposition. Indeed the counted cells
there contain at most $C_b$ lattice points each. For the remaining
positions one has a comparison at some $N-l\le i<N$. At any such
$i$, all dimensions $t_i,w_i,h_i$ are bounded by $C_{b,l}$.
Positions admitting a boundary comparison number at most $C_{b,l}$
deterministically, since one of the fixed outside ends must fit.

For ordinary comparisons fix the index and the allowance $L$ in
the finite list $\mathcal I_M$. Use the grid and regions $E$ of
Corollary~\ref{ordinarytransfer}. There are at most $C_{b,l}$ possible
positions per grid element. For each element with a comparison,
the old absolute rewards on $E$ are at most $2L^2 h_i\le C_{b,l}$.
Keeping the exterior fixed, the independent refill realizes the
conclusions of Lemma~\ref{force} with probability at least
$p_{\rm force}$. Choose $B_{b,l}<\infty$ so that we can impose
also the new bound $|\eta|\le B_{b,l}$ throughout $E$, at cost at
most $p_{\rm force}/2$ in probability. This is possible by the
bounded number of sites, with no assumptions on the exterior.
For every such old and new pair of arrays,
\begin{equation}\label{countpersists}
                     N_{b+C'_{b,l}}(\mathrm{new})
                                 \ge N_b(\mathrm{old}).
\end{equation}
Indeed every individual path reads at most one payment per row,
including for the extra move. Both a two-path score and the sum
of the two separate values change by at most twice the sum over
the rows in $E$ of the maximum absolute change in that row.
This gives a deterministic $C'_{b,l}$, since a uniform bound on the
change of the summands' scores also bounds the change of either
aggregate. All path restrictions here are geometric.

For each grid element the probability of an old comparison and
$N_b>K$ is therefore bounded by $2/p_{\rm force}$ times the
probability in an ordinary sample of the forced conclusions for
that element together with $N_{b+C'_{b,l}}>K$. This follows by
sampling the old data, then the refill, using \eqref{countpersists}
and dropping the old data. Sum over the grid \emph{after} this
change of probability. In a single sample the forced conclusions
hold at only a bounded number of grid elements by the proof of
Corollary~\ref{ordinarytransfer}. The additional event is now
common to all elements. Summing also over $i,L$, we get
\[
 \E[N_b\ind_{\{N_b>K\}}]\le C_b e^{-cl}
       +C_{b,l}\big(\PP(N_b>K)+\PP(N_{b+C'_{b,l}}>K)\big).
\]
Durations with $N<l+1$ are bounded in terms of $b,l$ and may be
ignored at large $K$. Use \eqref{nearmean} at both fixed thresholds,
send $K$ to infinity and then $l$ to infinity. Truncation gives
the last assertion.
\end{proof}


\subsection{A narrow end and the terminal boundary}

\begin{lemma}\label{pinch}
For each $D<\infty$ and $p>0$ there are $\delta,\theta>0$ with the
following property at any sufficiently large integer duration $d$.
Take the same deterministic center in moving coordinates for the
two ends. Allow two ordered starts within radius $D d^{2/3}$ at
one end and two ordered destinations within radius $\delta d^{2/3}$
at the other. With probability at least $1-p$, simultaneously for
all these choices, the score of the disjoint pairs is less than
the sum of the separate values by at least $\theta d^{1/3}$.
Either end can be narrow.
\end{lemma}
\begin{proof}
Apply Lemma~\ref{annularpair} with $D_4$ sufficiently large in
terms of $D$ and the comparison constants of \eqref{fifthsizecon},
$D_5=1$. Fix the resulting step difference $j=m_0$, increasing it
if necessary. We explain how to set the duration exactly. Start
the list of scales at a variable integer $t_0$, using the inverse
of the continuous strictly increasing $w$ at $R^{-2j}w(t_0)$ to
define $t_j$. At $t_0=\lceil3d\rceil$ the difference $t_0-t_j$ is
below $3d$, and at $t_0=4d$ it is above $3d$ by \eqref{stepbounds}.
Each upward step of the difference has size at most one, since
$t_j$ is nondecreasing. At the first crossing take $t_P=t_0/3$.
The two rounded rows in the lemma are zero and $d$. For this
fixed $j$ both $h_j/d^{1/3}$ and $w_j/d^{2/3}$ are bounded below
by positive constants. Take $\delta,\theta$ small enough. Reverse
both axes for the other orientation.
\end{proof}

\begin{corollary}\label{bothfar}
For each fixed $b,D$ and $r<\infty$ the expected number of counted
positions of $N_b$ within $r$ times of either outside time tends
to zero as $T$ and the separation of the starts tend to infinity.
\end{corollary}
\begin{proof}
Take $r$ integer by rounding upwards. A point on a row $t\le r$
would require initial separation at most $r+1$. For the other end
put $d=T-r-1$. At $d$ the two paths would still be disjoint, and
their positions must be within $r+2$ of the prescribed terminal
station $a$. The normalized scores on this last bounded piece of
the two paths use only a bounded number of rewards and are bounded
above in probability, including the possible extra move. More
precisely use the centered scores for the pieces without subtracting
the two full values, allowing the bounded discrepancy $|m|$.
For each start, its unrestricted prefix score to any such position
is at most its full score plus $O_{\PP}(1)$, uniformly as $T$
increases. Indeed compare with the prefix to $a$ itself by
\eqref{actualgap} in reverse and use the last $r+1$ straight steps
from there. The constants can depend on $D,r$. By Lemma~\ref{pinch}
at duration $d$ centered at $a-vd$, the sum of two such prefix
scores is reduced by at least $\theta d^{1/3}$ under the
disjointness restriction, with arbitrarily high probability.
The number of choices at the cut is bounded in terms of $r$.
Thus even one counted position there has probability tending to
zero. Apply Proposition~\ref{nearUI}.
\end{proof}

