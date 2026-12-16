
\begin{lemma}\label{need}
Suppose \eqref{up}--\eqref{lo}, \eqref{pos} and
\textup{(S,I)} hold on a family closed under rescaling.
Then \eqref{peak} holds.
\end{lemma}

\begin{proof}
Use the final interval $[1-h,1]$ at small $h$.
With probability at least $1/2$, uniformly in $h<1/2$,
all scores from the origin to the initial face of this
interval are at most $B$ and the one to position zero
is at least $-B$. Use \eqref{up} with half of the
quadratic cost for summation over terminal cells, and
\eqref{lo}. Fix such a $B>1$.

Write $K_h(x,y)$ for the last interval kernel.
For $M>0$ the event
\[
       K_h(0,0)>M+2B+5
\]
has probability at least $p_h=\exp(-C_{M,B}/\sqrt h)$.
Indeed divide into $m=\lceil A_{M,B}/\sqrt h\rceil$
equal parts and require an increase $c_0 S_{h/m}$
at position zero in each. Choose $A_{M,B}$ so
$c_0 A_{M,B}^{2/3}>M+2B+5$, and use \eqref{pos}.

We show this event with the threshold decreased by one
can be accompanied by
\[
                 \sup_x K_h(x,\pm1)\le 2
\]
for both signs, with probability at least $p_h/4$
for small fixed $h$. Choose $R=1/8$ and a fixed
$\delta\in(0,R/10)$ sufficiently small below. By
\eqref{up}, except with probability $C_\delta e^{-c_\delta/h^2}$,
the two suprema outside $|x-(\pm1)|<\delta$ are
at most zero. Indeed in $h$ units the distance is
at least $\delta/W_h$ and we sum over unit cells.
The unrestricted suprema are at most one with
probability tending to one, by the same bound at
threshold $1/S_h$.

Apply \eqref{strip} at width $R$ to the central
entry and finite grids of the two remaining ranges.
Except with probability $C e^{-c/h^2}$ all exit sums
are strictly below the corresponding full scores by
at least one, uniformly over the grids. For the exit
use \eqref{up} in $h$ units on the two pieces, each
of displacement at least $R-\delta$ in original
position. Use \eqref{lo} for the full step, taking
$C\delta^2$ small compared to $c R^2$ in those bounds.
Thus one has a margin of order $R^2/h$ in original
height. Only polynomially many cells in $1/h$ are used.
The approximants for the two ranges are independent
of the central one since the input regions are disjoint.
Choose tolerance below $\min(1/4,p_h/100)$.
The probability for the central approximant with threshold
decreased by $1/2$ is at least $9p_h/10$, and for
the two outer maxima of approximants with threshold
$3/2$ it is at least $3/4$ for small $h$. Multiply
and return to the full entries, subtracting the errors
just bounded. Pass to increasing finite grids with
dense union by continuity and include the outer ranges.
This proves the claimed joint estimate.

Intersect with the independent event for the earlier
interval and use \eqref{comp}. This gives \eqref{peak}
with probability at least $p_h/8$.
\end{proof}

