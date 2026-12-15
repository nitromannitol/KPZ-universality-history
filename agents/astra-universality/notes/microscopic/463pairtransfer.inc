
\subsection{What can be tested about a selected position?}

Use height $h$, time $h^3$ and moving width $h^2$, with real
$h\ge1$. In a box about a position $o$ write
\[
           (y,u)=\big((x-x_o-v(t-t_o))/h^2,(t-t_o)/h^3\big)
\]
for the scaled coordinates, using physical stations $x,x_o$.
An event $F_h(o)$ is local here if it reads only rewards in
$|u|,|y|\le A$ for some fixed $A$. The following formulation uses
a simultaneous estimate over a whole unit box of possible centers.
It also allows estimates made with arbitrary data outside an
interval held fixed.

\begin{proposition}\label{testtransfer}
Fix $b,D,A$. Use $N_b$ of Proposition~\ref{nearUI}. Suppose
that for any prescribed center of a unit box in the scaled
coordinates, with the exterior of its enlargement by $A+2$ fixed,
the probability of $F_h(o)$ for \emph{some} $o$ in that box
is at most $p$, uniformly for sufficiently large $h$.
We may use extra random variables in this test if they are
independent of the array, conditioning only on the exterior of
the array. Then the upper limit of the expected number of counted
positions satisfying $F_h(o)$ is at most $\omega_{b,D,A}(p)$,
where $\omega_{b,D,A}(p)\to0$ as $p\downarrow0$. Take $T$ and
initial separation to infinity first, with $h$ fixed, then take
$h$ to infinity. For local tests without exterior dependence
an unconditional probability bound suffices.
\end{proposition}
\begin{proof}
Use a second descent, stopping now with $h_N$ between $C_A h$
and $C'_A h$, with $C_A$ large. Fix $l$. Except with probability
$C e^{-cl}$ every counted cell has an ordinary or a boundary
comparison at one of $N-l,\ldots,N-1$, by
Proposition~\ref{nearcount} with $u=b$. We may use this assertion
separately for every near position of that cell by the subfamily
statement there. The contribution of the exceptional event tends
uniformly to zero with $l$ by Proposition~\ref{nearUI}. For fixed
$h,l$, boundary comparisons are negligible by
Corollary~\ref{bothfar}. At each ordinary comparison use the
necessary exterior event of Corollary~\ref{ordinarytransfer}.
The possible centers for one grid element are covered by a bounded
number depending on $A,l$ of deterministic unit boxes whose
enlargements stay in $E$. Indeed the rounding distances in that
corollary are at most $\tau t_i/10,w_i/100$, and the final cell
has dimensions $t_N/100,w_N/100$ with $i<N$. Use
\eqref{stepbounds} and the choice of $R$ there. The additional
margins fit by the choice of $C_A$ and \eqref{fifthsizecon}.
The conditional estimate in the statement can be multiplied by
the probability of the exterior event for each such box. A union
bound thus costs at most $C_{A,l}p$. Apply uniform integrability
again, then send $p$ to zero before increasing $l$.
\end{proof}

\begin{remark}\label{conditioning}
It suffices that the exceptional event for all centers in a unit
box can be covered by a fixed number of tests on different subsets
of its enlargement, with probability bounds conditional on their
respective complements. Sum those bounds for $p$. The event for a
single center need not then be local. For example, in an optimization
over a time interval one may condition on all rewards off a specified
rectangle in that interval. The entrance and exit offers computed
from the exterior may be entirely arbitrary. What is needed is
uniformity over the \emph{centers} of the unit box for the same
offers. A probability estimate for one prescribed site would not
justify the argument.
\end{remark}

