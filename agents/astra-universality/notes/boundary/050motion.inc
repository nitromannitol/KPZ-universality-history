
\section{Control of velocity without derivatives}\label{motion}

This section replaces T, (4.2)--(4.3), and the
differentiability argument in M, Lemma 16.1.
We use two comparisons. For paths whose overall
displacement is typical of their duration we get a sharp
probability bound, also with slack. At general bounded
velocity we allow losses by powers of logarithms.

\subsection{A comparison on nested intervals}

By an arc of a path of slack $\psi\ge0$ we mean
a subinterval of a continuous path with additive
scores on pieces, each score no larger than $K$
between its ends, whose whole score is at least
the full $K$ less $\psi$. Then every arc satisfies
the same slack bound by substitution. We may work
with finite lists of cuts by inserting optimal paths
on each step.

\begin{lemma}\label{shrink}
There are $J\ge 4$, $\epsilon_0>0$ and $D_0<\infty$
depending only on \eqref{Fbound} with the following
property. Let a parent arc of duration $h$ contain
a child of duration $j$ where
$J\le h/j\le J^2$. Take $B\ge1$ and units
$a=j/B^3,W_a,S_a$. Suppose the parent velocity in
these units has magnitude at most $J^{-1/4}$.
In the same units require the lower chord bound
$-l F_a(w/l)$ on the parent and the upper line
bounds $-p w+l F_a^*(p)$ for $|p|\le D_0$ on
the child and on the at most two complementary arcs.
Here $l,w$ denote the respective durations and
displacements in these units. Allow errors at most
$\epsilon_0 B^3$ on each bound including slack in
the lower bound. Then the child velocity has
magnitude at most one in these units, that is, at
most $B u_j$ in the original units.
\end{lemma}

\begin{proof}
Take a support $p$ at the parent velocity $v$. Then
$|p|\le C'J^{-1/4}$. Apply that line to the
complementary pieces. The child's score is at least
\[
            -p w+B^3 F_a^*(p)-3\epsilon_0 B^3 .
\]
If $|w|\ge B^3$ apply to the child the line of
slope $q\,\operatorname{sign}(w)$ for a fixed small
$q>0$. Choose $q$ so $F_a^*(\pm q)\le q/4$ by
\eqref{Fbound}. Take $J$ large so $|p|\le q/4$.
The two estimates contradict one another since
$F_a^*(p)\ge0$ and we can take
$\epsilon_0<q/16$. Choose $J$ a power of two.
\end{proof}

\begin{remark}\label{unitschange}
\proved The cost $l F_a(w/l)$ multiplied by $S_a$
is independent of the units at given physical velocity
and duration. The same holds for each line after a
corresponding change of slope. Indeed a slope $p$
in these units has physical slope $p u_a$, and
$F_a^*(p)=a^{2/3} F^*(p u_a)$. Hence a nearest
dyadic time unit may be used in applying estimates,
at the cost of enlarging fixed velocity and slope
ranges and multiplying errors by constants.
\end{remark}

\subsection{Simultaneous estimates on polynomial ranges}

Here $n$ is a large auxiliary parameter. A rapid error
means $O_b(n^{-b})$ for every $b>0$. Write $\Lambda$
for a constant times a fixed power of $\log(2+n)$,
allowing increases. Take positions and times of
magnitude at most $n^{10}$, positive durations
$h$ between $n^{-400}$ and $100n$, and displacements
$w$. With rapid error
\begin{equation}\label{global}
  -C w^2/h-\Lambda S_h\le K(p,p')
                   \le -c w^2/h+\Lambda S_h .
\end{equation}
In units $a\in[n^{-300},100n]$, for any fixed
bounded velocities we have the two chord estimates of
\eqref{meanbox} at durations $l=h/a\ge1/32$ in these
units with error $\Lambda(1+l)^{1-\beta}$,
$\beta=\eta$ from Lemma~\ref{entropy}. Also for
\emph{all} durations in the physical range above
we have the upper line estimates for any fixed
bounded slopes with that error. These assertions
follow by Proposition~\ref{roughquad} and
Proposition~\ref{rate}, using dyadic units and
duration ranges, translated boxes, and enlarging
$\Lambda$ for the polynomial counts. For $l\le1$
the upper line follows also from \eqref{global} by
absorbing the linear term with half the quadratic
penalty. We may include any fixed larger polynomial
ranges by the same reasoning.

For applications to paths with both ends of
magnitude at most $n^5$, duration in $[1,100n]$
and slack at most $n^3$, we may assume all positions
lie within $n^8$ with rapid error, as in T,
Section 4.1. Indeed the penalty to such a distant
position is at least $c n^{15}$ by \eqref{up} at
scale $100n$ with half the penalty for summation,
while \eqref{global} gives a lower bound of order
$-C n^{10}$. The same argument from one specified
end and the trial of no displacement exclude free
end displacements over $n^3$ for slack at most $n^3$.

\begin{lemma}\label{natural}
For a path of duration $h$ and slack $0\le\psi\le
n^3$ within these ranges, suppose its whole
displacement has magnitude at most
$\Lambda W_h+C\sqrt{\psi h}$. In particular this
holds when it is within $\psi$ of optimal with
one end free. Every arc of duration $j\ge n^{-90}$
has displacement and absolute score bounded respectively by
\begin{equation}\label{naturalbound}
        \Lambda W_j+C'\sqrt{\psi j},
            \qquad \Lambda S_j+C'\psi,
\end{equation}
on the preceding estimates.
\end{lemma}

\begin{proof}
For a free end compare with the trial of zero
displacement using \eqref{global}. Take
$B_j=L+C_2\sqrt{\psi/S_j}$, with $L$ a sufficiently
large power of the logarithm times a constant and
$C_2$ large. Starting with the full arc, propagate
the velocity bounds $B_j u_j$ from each parent of
duration $h'$ to a child of duration $j$ with
$J\le h'/j\le J^2$. In the units of Lemma~\ref{shrink}
the parent velocity has magnitude at most
$(j/h')^{1/3}$. Errors from the simultaneous estimates
are bounded by $C_J\Lambda B_j^{3-3\beta}$, which
fit by the choice of $L$. The slack is at most
$B_j^3/C_2^2$ in these units. Thus the induction
holds. All units used lie in the specified range,
since $a=j/B_j^3\ge n^{-300}$ for large $n$.
One can compare down to any requested arc with
$h/j\ge J$ by successive extensions with duration
ratios in $[J,J^2]$. For $h/j<J$ use
\eqref{global} on the parent, the child and the
remaining pieces to get the bound directly.
Zero length pieces are omitted. For complementary pieces shorter than $n^{-400}$
use
\[
          K(p,p')\le \Lambda S_{n^{-400}}
                           -c w^2/n^{-400}
\]
by \eqref{up} and the same union. This gives the
same upper line allowance since $n^{-400}/a\le1$.
Finally \eqref{global} and slack give the absolute
score bound.
\end{proof}

