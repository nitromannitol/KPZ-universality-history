
\section{Uniform estimates in a box}\label{nlinks}

We give the local estimates needed to count places
of first meeting. M, Sections~52--54, use a vertex
reward. For edge pairs we allow one whole payment
layer to be exceptional, and make no tail assumption
on an individual loss. On long chords the estimates
will hold on every subinterval missing the exceptional
layer. A path using the layer can retain its step
there exactly.

\subsection{Tilts and cutoffs}

Write $q(p)=P(m+p)-P(m)-vp$. For $d$ large and
$1\le J\le c_* d^{1/3}$, use
\[
             V_d(J)=d^{1/3}J^{2-\gamma}
\]
with $\gamma>0$ small. For any fixed $C_*$, by reducing
$c_*$, the following estimates hold:
\begin{align}
 S_{m+p,d}&\le C V_d(J),&
 w_{m+p,d}&\ge c d^{2/3}/J^2
              &&(|p|\le C_* Jd^{-1/3}),\label{nangle}\\
 \E\widehat K_d(dy)&\ge-d\psi(y)-C V_d(J)
              &&&(|y-v|\le C_* Jd^{-1/3}).\label{nmean}
\end{align}
In \eqref{nmean} the displacement is integral. Use
the replaced point score at $m$. For the first line
take $r=\lfloor d/(C'J)^3\rfloor$ with fixed large
$C'$. At every $l\le r$ the preferred displacement
at $m$ differs from $lv$ by at most $C r^{2/3}$.
This follows from Q, (3.3), and the lower quadratic
bound on $\psi$, extended by convexity within the
interior interval used in Q, with a changed constant.
The price change on these trials costs at most
$C r^{1/3}$ by \eqref{nquad}. Thus $S_{m+p,r}\le C r^{1/3}$.
The sublevel of depth $S_{m+p,r}/r$ contains an
interval of length $c r^{-1/3}$ about $v$ by the
artificial summand and $C'$ large. Use \eqref{nbasic}
and M, (5.5), to pass to $d$, taking $\gamma<3\eta$.
The sublevel at duration $d$ itself lies in
$|y-v|\le C Jd^{-1/3}$ by the quadratic bounds.

For \eqref{nmean} use the negative centered point mean
on the interior interval of Q at floor $d^{1000}$,
centered using the original plane. This is convex in
the displacement on the integer grid by ordering and
translation invariance. Extend linearly. Q, (3.4),
gives error $O(d^{-4})$ in using it in place of the
replaced negative mean, at every tested price. The
replaced convention uses the same uncentered lower
bound at these prices. Its conjugate, in displacement
relative to $dv$, therefore lies between
$d q(p)-C V_d(J)$ and $d q(p)+C d^{-3/2}$
on the price interval of \eqref{nangle}, by testing
the preferred displacement and using Q, (3.3).
Here and below enlarge $C_*$ in the price estimate
before using the displacement estimate. As in M,
Lemma~51.2, at both ends of the enlarged price interval
the reverse dual objective is negative of order
$d^{1/3}J^2$ by \eqref{nquad}, first for $J$ sufficiently
large. At zero it is at least $-C d^{-3/2}$. By concavity
no price outside is needed. This proves \eqref{nmean}
by duality, increasing $J$ to a fixed large constant
if necessary. At a supporting price for the chord
the replaced expected loss is therefore $O(V_d(J))$
by Q, (3.3). The same gives a success in probability
with failure arbitrarily small on increasing the
constant, by Q, (3.2).

We will also use a uniform upper estimate with
negative floor $-B$, $B\ge c d^{1/3}$, and positive
ceiling $U\ge1$. Take $A_0\ge S_{m+p,d}+U$, $A_0=o(d)$.
The upper estimate M, (4.8), holds at height $A_0$
with exponential tail, with the width given by the
probability test M, (4.1), at height $A_0$ on the
original law. One may take that width enlarged by
using $2 A_0$ throughout. We detail the verification.
At $d,2d$ the upper comparison Q, (6.5), applies to
the floor by Q, Proposition~2.1 with $r=5,w=2d+1$,
since $B\ge(2d)^{1/3.02}$ for large $d$. The argument
for ends outside the compact speed interval in Q also
applies since all the tested labels are in a fixed
compact set. The preferred and hull probability
estimates of M, Lemma~4.1, hold at the enlarged
height by using the original preferred stations and
the two ends of this enlarged test in its proof.
In particular the cyclic group calculation bounds
the deviation of all shorter preferred displacements
from the preferred line by twice the new width.
In M, Lemma~4.2, the extension trials use those same
original stations, whose scores improve at the floor.
In its grid calculation the tests at a displacement
of one new width on either side of the preferred
station are outside the enlarged test. Apply the
point version of Q, (6.5), with error one in score
and $o(1)$ in probability as in Q, proof of Lemma~6.1,
first fixing all strip constants. The free positive
parts used there are bounded in probability on the
original scale by Q, (3.3). This proves M, (4.6).
Impose the ceiling, and use M, Proposition~4.3,
with P, Section~1 \citep{P}. The overshoot is at most
$A_0+O(1)$, absorbed by the fixed large $K_*$ in
that proof. The same argument works with $A_0$
a sufficiently small constant times $d$ as an upper
range, since increasing the height only enlarges
the hull, and the grid comparison outside the
interior interval has a fixed linear gap there.
We use the bound on ordinary centered scores
without its diameter penalty.

\subsection{The statement on one group}

Use a large $h$ and let $t=h^3$. Choose
\[
 0<\delta<\min(10^{-6},\gamma/100),\qquad
 R\ge 10,\quad l=t R^{-3k},\quad
 l\ge c_R h^{3-\delta/2},\quad k\ge0 .
\]
Rounding durations by bounded amounts is permitted.
For $L\ge M$, $L/h\le c_0$ with $c_0$ sufficiently
small, define
\begin{equation}\label{nallow}
   B_k=h L^{2-\delta}(1+k)^{-10},\qquad
   e_k=\epsilon h L^2(1+k)^{-2},\qquad
   Q_k=L^{\delta/16}(1+k)^3.
\end{equation}
The constant $\epsilon>0$ is arbitrary. A bad payment
row in a box means one of the following values exceeds
$C_R B_k$ in that row, with an arbitrary fixed positive
factor $C_R$:
\[
  V(x),\quad \min(\eta_0^-(x),\eta_1^-(x)),\quad
                 \min(\eta_1^-(x),\eta_0^-(x+1)).
\]
Use both pairs of the last test. We can use boundedly
many factors, taking the most restrictive for the
definition or the least restrictive when proving
estimates on unmarked rows.

\begin{lemma}\label{nslab}
\proved Work in a time interval of length at most $D l$
and a moving interval of radius $D L h^2$, $D$ fixed.
Enlarge the spatial radius to $D' L h^2$. For every
$A<\infty$, except on an event of probability at most
$C_A (L R^k)^{-A}$, the following estimates hold for
all chords whose payment rows have no bad row in the
enlargement. Write $x$ for moving displacement and
$d$ for duration.
\begin{enumerate}
\item For paths staying in the original box,
the centered score is at most
$-p x+d q(p)+e_k$ for all $|p|\le D_1 L/h$.
\item If $l/D\le d\le D l$ and the chord speed
$y$ satisfies $|y-v|\le D_1 L/h+10/d$, the centered
score using paths in the enlargement is at least
$-d\psi(y)-e_k$.
\end{enumerate}
Here $D_1$ is fixed. The exceptional event is measurable
in the enlargement alone. Its probability bound holds
also if at most $Q_k$ pairs there are prescribed
arbitrarily and the others remain independent with
the original law. Take $M$ large enough and then $h$
large enough for the stated constants.
\end{lemma}
