
For the remainder suppose $V$ is unbounded. Fix
$a=T^{1/3}$, $w=a^2$, and two starts $0,j$ on row
zero, $w\le j\le2w$. Use free ends on row $T$.
Write $F_1,F_2$ for the full centered scores,
$A_{q,s}(x)$ for the centered prefix from start $q$
to station $x$ on row $s$. Assign unreachable values
$-\infty$. Give start 2 a premium $z$. Compare
$A_{1,s}(x)$ with $A_{2,s}(x)+z$. Omit the finitely
many ties between finite offers. The first station
class precedes the second by ordering of the minors.
Extend the first to the left half-line with last
column $x_s$ the last station preferring start 1,
assigning any internal gap to the right.

Move all pairs of the left class one station left,
leave the right pairs fixed and insert an independent
fresh pair $\xi_s$ at $x_s$. For deterministic price
the result has product law, since the assignments
are made before reading the pairs of the current
layer. Use starts $-1,j$ in this array. Put
\[
 z_0=F_1-F_2,\qquad M=\max(F_1,F_2+z),\qquad
                        G_z=(M'-M)^+ ,
\]
where $M'$ denotes the new maximum. Use this
maximum also for logarithmic sums.

\begin{lemma}\label{nbudget}
\proved For each fixed $D_0>0$,
\[
      \sum_{w\le j\le2w}\int_{-D_0 a}^{D_0 a}\E G_z\,\dd z
                                                \le C_{D_0}a^2.
\]
\end{lemma}
\begin{proof}
This is the insertion of \citet[Section \texttt{sec:r5Binsert}]{Y}
with the flat data and signed weights of
\citet[\texttt{tails:flatbudget}]{U}. For maxima
a winning path stays on its side since its prefixes
are optimal. For sums the positive part of the
difference of the exponentiated offers at a station
is at most the first mass reaching it along left
stations. Indeed the signed differences propagate by
a linear update with nonnegative coefficients, so
dropping negative contributions gives this bound
by induction. Reverse the signs for the right side.
Summing at the free end and transferring the paths
of the winning side gives
$M'\ge M+\log(1-e^{-|z-z_0|})$. This costs a bounded
integral per $j$ by the logarithmic singularity
and exponential decay. Write $F(x)$ for the old
free-end score from $x$. By translation,
\[
 \E(M'-M)=\E[(F(j+1)-F(0)+z)^+-(F(j)-F(0)+z)^+].
\]
Summing over $j$ telescopes at cost $O(a)$ for each
$z$ by Lemma~\ref{nbase}. Since $w=a^2$, this proves
the bound.
\end{proof}

\subsection{The two path estimates used in the proof}

Use pairs of paths from the two starts with free
ends. Their normalized score is the total centered
score minus $F_1+F_2$. Aggregate over pairs with
$\oplus$. Write $D_s$ for the normalized score of
pairs disjoint through row $s$, and $d_{t,k}$ for
that of pairs disjoint through row $t-1$ and both
visiting station $k$ on row $t$. Subfamilies may
impose further restrictions including on both suffixes.
We use the next two propositions, versions of M,
Lemma~56.1 and Proposition~53.1, respectively.
They are proved in Sections~\ref{nlinks}--\ref{nbook}.

\begin{proposition}\label{nbulk}
\proved There exist $0<\alpha_0<1/10$, $C_0<\infty$
and $p>0$ such that with probability at least $p$
all three assertions hold.
\begin{enumerate}
\item $|F_1|\vee|F_2|\le C_0a$.
\item On row $s_0=\lfloor\alpha_0 T\rfloor$, paths
from either start with absolute displacement from its
moving line at least $w/2$ have aggregate at most
$F_q-a$ for that start $q$.
\item $D_{s_1}\le-a$ at $s_1=\lceil 3T/4\rceil$.
\end{enumerate}
\end{proposition}
