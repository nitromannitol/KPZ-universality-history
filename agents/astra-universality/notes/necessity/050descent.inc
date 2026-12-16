
\section{Counting the possible meeting boxes}\label{nbook}

\subsection{A descending sequence of tests}

We prove Proposition~\ref{nloc}. We use an event
$\Omega$ of probability at least $1-\min(p/16,\epsilon/2)$
on which the normalized score of pairs having either
maximum absolute moving position above $M w_0/4$
is at most $-10a$. Such an event follows from the
free first moments and the diameter penalty in
M, (4.8), from Lemma~\ref{nbase}. The preferred line
differs from the moving line by $O(w_0)$ at this
duration. The entropy of the free ends costs
$O(\log T)$. For the first assertion one can fix
$\epsilon=p/8$ throughout. Take $R$ large enough
that for the rows $s_0<t\le s_1$ all boxes about
the meeting at indices $i\ge1$ are away from both ends.

Fix $N\ge1$ and divide moving space and time into
cells of widths $w_N/100,t_N/100$. For each use
its center $P$. Consider subfamilies as in the
proposition with normalized score at least $-h_N$,
meeting at a prescribed station in this cell.
We keep restrictions on both paths for times within
$t_i$ of $P$, requiring moving distance at most
$L_i w_i$ from $P$. This is called fitting at level
$i$. After the initial restriction to the window in
$\Omega$ the paths fit at $1$ with $L_1=MR^2$, and
only $C R^{5(N-1)}$ cells are possible. At a failed
test increase $L$ to $R^2 L$, so the restriction
persists by inclusion. At a good test decrease
to $\max(M,R^{-\beta_*}L)$ with
$\beta_*=1-2\Delta$, $0<4\Delta<10^{-5}$.
When $L/h_i>c_0$ declare success with no tests.
This last case uses the speed bound, since
$L_{i+1} w_{i+1}/t_{i+1}\ge R^{1-\beta_*} c_0$,
large by choice of $R$.

Here is the contraction at a tested success.
For paths fitting at $i$ and not at $i+1$ the
normalized aggregate is at most
\begin{equation}\label{ndiscard}
                         -c R^{-3} L_i^2 h_i.
\end{equation}
Use cuts at distances $.9 t_i$ on either side of
$P$, or $.4 t_i$ when the exceptional layer is at
distance at least $.5 t_i$. In the former case if
an exceptional layer is present retain the actual
step of each path on it, splitting immediately
before and after the step. All remaining long
pieces between these cuts have length at least
$.3t_i$. Fix the cut positions and any two retained
steps. Compare with independent ordinary paths,
using the \emph{same} steps at the exception and
joining by \eqref{nlow} on each long piece. In the
upper bound use \eqref{nupp} at a supporting slope
of $\psi$ at the speed of the piece. By the
quadratic bounds it has magnitude $O(L_i/h_i)$.
The deterministic terms agree since
$-p x+d q(p)=-d\psi(v+x/d)$ at such a slope.

A violation of the next fit entails, between
the meeting and a violation, moving displacement
at least $L_{i+1} w_{i+1}/2$ in time at most
$3t_{i+1}$. The moving error of the meeting station
from $P$ is at most $w_N/100$. Either before or
after the retained step there is thus a subpiece
with displacement at least
$R^{1-\beta_*}(L_i/h_i)t_{i+1}/5$, for $h_*$
large. Change the supporting slope on just this
subpiece by $\pm L_i/h_i$ with the appropriate
sign. This improves the bound by at least
$(R^{1-\beta_*}/5-C) R^{-3}L_i^2 h_i$ by
\eqref{nquad}. The needed multiple $D_3$ in
\eqref{nupp} is fixed before increasing $R$.
The errors $C\epsilon L_i^2 h_i$ and the cost
$O(\log h_i)$ for specifying all cut positions
are absorbed in this saving. For sums upper bound
the restricted aggregate by factoring at those
positions and ordinary outside sums, and compare
each with the unrestricted product using the same
positions except for the extra splits in the
upper estimate. This proves \eqref{ndiscard}.

Consequently every such subfamily retains normalized
score at least $-2h_N$ after all fits, since
$\sum_{i<N}\exp(-c R^{-3}M^2 h_i)\le e^{-h_N}/4$
with these choices. We use $M$ sufficiently large
after $R$. All the tests can be applied simultaneously
to any subfamily meeting in a given cell. No union
over the subfamilies is needed.
