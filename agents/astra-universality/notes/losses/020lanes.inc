
\section{Interior chords}\label{llanes}

Put
\[
       f_B(z)=\inf_{m\in\R}(P_B(m)-mz),\qquad
       \psi_{B,m}(z)=P_B(m)-mz-f_B(z),\quad 0\le z\le1 .
\]
By \eqref{lrate} the pressure is convex, nondecreasing and
$1$-Lipschitz. At each $m$ its left and right derivatives
give contacts, that is, velocities with $\psi_{B,m}=0$.
For each $0<\gamma<1/2$, there is a constant $C_\gamma$
such that, simultaneously for all $B$,
\begin{equation}\label{lcompact}
  |f_B(z)|\le C_\gamma,\qquad
  |m|\le C_\gamma\ \text{at every support of }z,\quad
                         \gamma\le z\le1-\gamma .
\end{equation}
Indeed, for a fast trial take step one whenever its original
reward is at least $-K$, otherwise the better move. For
a slow trial interchange the steps. For large fixed $K$
their speeds lie above $1-\gamma/2$ and below $\gamma/2$.
Their expected scores per step without price are bounded
below by $-K-\E D$. The corresponding two lines bound
$P_B$ below, proving \eqref{lcompact} by the uniform bound
on $P_B(0)$. Thus $f_B$ is concave, uniformly Lipschitz on
compact interior intervals and decreases there uniformly to
$f_\infty$. Contacts are closed under simultaneous convergence
of $B$ to infinity, bounded prices and velocities, even at an
axis. Indeed the supporting inequalities for $P_B$ pass to
the limit for every comparison price.

\step{A cheap connection}
For a prescribed pair with duration $h$ and speed in
$[\gamma,1-\gamma]$, run the fast trial from the start and
the slow trial backwards from the end, measuring both speeds
in forward coordinates. Each uses independent increments in
its own time order. The two paths must meet if the fast
path ends to the right of the target and the backward path
starts to the right of the initial point. These inequalities
hold except with probability $C e^{-c h}$ by exponential
Markov on bounded increments with the indicated drift.
The sum of losses of each entire trial has mean at most
$C h$ and variance at most $C h$. Thus we can join the pair
with loss at most $C h+r$ except with probability at most
\begin{equation}\label{lcheap}
                C e^{-c h}+C h/r^2\qquad(r>0)
\end{equation}
by using initial portions up to a meeting. This holds with
the original payments and all floors together.

\begin{lemma}\label{ltube}
\proved Fix a compact interval in $(0,1)$. For each pair of
duration $l$ with velocity $z$ in that interval, in the
tube of radius $l^{9/10}$ about its chord the score at floor
$B$ is at least
\[
                     l f_B(z)-C l^{9/10}
\]
with probability tending to one uniformly in $z$ and $B$.
In particular $f_\infty=f$ on the open interval $(0,1)$.
\end{lemma}

\begin{proof}
For a block of $h=\lfloor\sqrt l\rfloor$ layers, take
\[
 b(m)=h^{-1}\E\max_{0\le j\le h}
           \{G_B((0,0),(j,h))+mj\}.
\]
This is a maximum over end positions even for sums, with
loss in the numerator at most $\log(h+1)$. The two greedy
lines still give lower bounds for $b$. A minimizing price
of $b(m)-mz$ thus lies in a fixed compact. At such a
price take the least or greatest attaining displacement
in each sample. The means of these two choices divided by
$h$ bracket $z$, by the left and right derivatives of
$b$ (difference quotients are bounded by one).
Mix the choices with fixed probabilities to have mean $hz$.
With $J$ the resulting displacement, the block score $R$
to that station satisfies
\[
        \E R\ge h f_B(z)-C h^{3/4}\log(2+h),\qquad
                          \E R^2\le C h^2 .
\]
Use \eqref{lrate}, the greedy lower trial, bounded prices
and \eqref{ltop}.

Take successive such trials, starting each at the preceding
terminal, until the time remaining is in
$[l^{7/8},l^{7/8}+h)$. Their displacement and score pairs
are independent by stationarity and fresh layers. With
probability tending to one the partial displacements differ
from the line by at most $c_0 l^{7/8}$ and the total score
differs from its mean by at most $l^{7/8}$. Indeed both
total variances are at most $C l h$, and we use the maximal
inequality for the centered displacements
\citep[Theorem 2.5.5]{Dur}. Choose the fixed $c_0>0$ small
enough that the remaining connection is in a fixed interior
interval. Use \eqref{lcheap} there with $r$ equal to the
remaining duration. Each whole block stays in the tube,
including all its paths, since its length is at most $h$
except for the short final link. The sum of the losses from
the mean rate is at most $C l^{7/8}\log(2+l)$, which proves
the bound. The auxiliary randomness causes no loss since
success implies the claimed inequality on the medium.
For the upper estimate use \eqref{lmgf} with
$\lambda=c l^{-3/4}$ and a supporting price in
\eqref{lcompact}, together with the upper bound on the
mean. This also proves the stated first-order limit at
$B=\infty$.
\end{proof}

\begin{lemma}\label{lsim}
\proved Fix a compact interval $I\subset(0,1)$ and $M<\infty$.
There is $\nu>0$ such that for each large $l$ and any floor
the following hold simultaneously in a box of diameter $N$,
except with probability at most $C N^C e^{-c l^\nu}$.
\begin{enumerate}
\item At each duration $d\le 2l$, for all displacements $j$
and all $|m|\le M$ the score is at most
$dP_B(m)-mj+C l^{1-\nu}$.
\item There is a set of stations meeting every directed
path of length $\lceil l^{.98}\rceil$. Between stations of
this set, at durations $l/2\le d\le 2l$ and speeds $z\in I$,
the score is at least $d f_B(z)-C l^{1-\nu}$.
\item If $B\le 2l^{1/8}$ the last lower bound holds at
all such pairs.
\end{enumerate}
\end{lemma}
\begin{proof}
Use \eqref{lmgf} with $\lambda=c l^{-3/4}$, the mean upper
bound and a mesh of prices spaced $l^{-1}$. This proves the
first assertion. At the finite floors of item 3 use the
proof of M, Lemma~43.1 and the following layer estimate.
For clarity, upper clipping at $l^{1/8}$ changes the mean
by $O(l^2 e^{-c l^{1/8}})$ in a cone of length at most $2l$.
The analogous change of rate per step is exponentially
small by the count of visited sites in M, Section~6,
applied to the upper excess of $V$. Revealing a layer
changes the conditional mean of a prescribed clipped score
by at most $3l^{1/8}$. Its mean is concave on the grid of
displacements by planarity and translation. Division into
blocks of size $d$, exponential Markov with parameter
$l^{-5/8}$ and the count of at most $(1+d)^k$ lists in $k$
blocks therefore bound the bias by $C l^{5/8}\log(2+l)$
as in that lemma. The same bounded differences estimate
gives the required probability bound. At finite floors the
dual shape used there agrees with ours by M, Section~3.1,
or by Lemma~\ref{ltube}.

\step{The selected stations}
Choose $0<\gamma<1/4$ with $I\subset[2\gamma,1-2\gamma]$
and use the fast and slow trials of \eqref{lcompact}.
Put $L=\lfloor l^{.94}\rfloor$. At a selected station
require connections of loss at most $C L+2 l^{.97}$ to
every station $L$ layers later at speed in
$[\gamma,1-\gamma]$, and likewise from every such station
$L$ layers earlier. Test this in the original law.
On a given row, a whole interval of $L$ consecutive stations
passes these tests with failure probability at most
\[
                     C L(e^{-cL}+L l^{-1.94}).
\]
Indeed all connections use the same fast trial from each
starting station and the same reverse slow trial from each
terminal, hence only $O(L)$ trials. In particular the
failure probability tends to zero. Follow any proposed path
at times $3L$ apart, recording the interval of a fixed
partition into such intervals. For any fixed list the failures
use disjoint time layers. Each next interval has at most
five choices. Summing the product bound over these choices
and all first sites proves the hitting assertion with a
stretched exponential error.

For a chord of item 2 shorten it by $L$ at each end.
Use its rounded positions on these cuts shifted by a
common integer in $[-\gamma L/2,\gamma L/2]$. Choose
shifts at spacing $\lceil 6l^{9/10}\rceil$. The trials in
Lemma~\ref{ltube} are on disjoint sets of sites, each with
success probability at least $1/2$ for large $l$. There
are at least $c l^{.04}$ trials. This estimate is before
testing the endpoints. On success and selection of both
ends, join by the two short links. The central speed differs
from $z$ by $O(1/l)$, so \eqref{lcompact} pays for
rounding. This gives item 2 after a union over pairs,
with, for example, $\nu=1/200$ for the three items.
\end{proof}

