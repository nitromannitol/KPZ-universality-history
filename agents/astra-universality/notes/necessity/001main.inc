
\noindent
Put independent copies of a real pair $(\eta_0,\eta_1)$
on $\Z^2$. A step $(i,1)$ earns $\eta_i$ at departure,
or throughout at arrival. Let $G$ aggregate the path sums
by maximum or log sum of exponentials. With
$\hat\eta$ an independent copy, put
\[
 V=\max(0,\eta_0,\eta_1),\qquad
 D=\max\{\min(\eta_0^-,\eta_1^-),\min(\eta_0^-,\hat\eta_1^-)\}.
\]

\begin{principal}\label{nmain}
\proved Suppose for one $0<v<1$, some $A,H>0$ and
$\alpha,\beta\in\R$, writing
$p_n(x,s)=(nvs+A n^{2/3} x,ns)$, we have
\[
 \frac{G(p_n(x,s),p_n(y,t))-n\alpha(t-s)-\beta A n^{2/3}(y-x)}
 {H n^{1/3}}\ \tod\ \mathcal L(x,s;y,t)
\]
locally uniformly in law on $s<t$. Here $\mathcal L$ is
the standard directed landscape and one uses multilinear
interpolation on the physical grid. Then
\[
             \E V^5<\infty,\qquad
                     \lim_{u\to\infty}u^5\PP(D>u)=0.
\]
No independence of the two rewards at one site is needed.
\end{principal}

For a common vertex reward this is M, Theorem~51.1
\citep{M}. For two independent edges of one law it forces a
fifth moment on the gains and $o(u^{-5/2})$ on the loss
tail. A single edge can have infinite mean loss if the
other move is sufficiently cheap. The proof compares
two starts, giving one of them a variable price advantage.
It inserts independent \emph{pairs} on the boundary
where the preferred start changes. This avoids a
two-variable area calculation with competing moves of
uncontrolled relative size.

\smallskip\noindent
\textbf{Why five.} For the Flory prediction see
\citet[Section II, (6)--(7), Table I]{GLBR}, who credit
Zhang (1990) and Krug (1991), and
\citet[Section 3, (7)]{BBP}. See also the project
simulations \citep[Sections 1--3, 5]{Num}. The first
step here tests the same large rewards. That step alone
gives $u^5\PP(V>u)\to0$. The full moment comes from
adding gains on disjoint price intervals \emph{below}
the fluctuation scale. For example the theorem rules out
a gain tail $u^{-5}/\log u$ at either temperature.

\smallskip\noindent
\textbf{Status.} This is a proof using the companion papers.
It has not been independently verified. The theorem
is a converse. It leaves the sufficiency problem at
the fifth moment open for general pairs.
\clearpage

\section{Two starts and a free end}

Write $\oplus$ for the aggregate. By reflecting space
and time together one can take departure rewards. After this change we
use only tightness, the modulus of continuity, and
unbounded upper support at zero spatial displacement,
which persist under this reflection.
Use a centered step score $\eta_i+mi-P(m)$, with
$m=-\beta$. Here $P(m)$ is the limiting free rate with
price $m$ per unit displacement. We justify this choice
below. In particular when several starts are used we
apply the price correction along the steps, including
the actual displacement from each start.

\begin{lemma}\label{nbase}
\proved The conclusion about $D$ holds, as does
$u^5\PP(V>u)\to0$. If $V$ has unbounded support,
$P(m)=\alpha+mv$. For any fixed start and length $T$,
let $F$ be the centered score with free endpoint.
Then $\E|F|\le C T^{1/3}$ and for some $c,C>0$
\begin{equation}\label{nquad}
 c z^2\le P(m+z)-P(m)-vz\le C z^2
                         \qquad(|z|\le c).
\end{equation}
The analogous bounds hold for
$\psi(y)=P(m)-my-f(y)$ at $y=v+z$,
where $f$ is the shape.
\end{lemma}
\begin{proof}
From either end make one step of the recursion towards
a remote fixed point. The uniform modulus on adjacent
grid arguments shows that the best of the two incident
rewards divided by $T^{1/3}$ tends uniformly to zero
in probability in a window of $cT^{5/3}$ such stations.
Indeed the maximum and the log sum differ by at most
$\log 2$ and the plane corrections are bounded.
Keep every other station of each row for independence.
This proves both weak tails, as in C, Proposition~27
and Theorem~28 \citep{C}.

Use Q, Sections~1--3 \citep{Q}, with $r=5$ and
artificial summand $t^{1/3}$. In particular a point
score is replaced from below at uncentered value
$-C_*t$ \emph{only} for taking expectations, and
the negative part of this centered replacement is
used in defining $b_t$. The limit in probability
at speed $v$ gives $\alpha=f(v)$. Take any supporting
label $m_0$ at $v$, so $P(m_0)=f(v)+m_0v$. Then
$S_t=t^{1/3}+\max_{l\le t} b_l\le C t^{1/3}$.
Indeed otherwise take $l$ attaining the maximum along
a sequence with $S_t/t^{1/3}\to\infty$. At duration
$l$ the rounded contact score divided by $S_t$
tends to zero in probability. Its replaced loss in
those units is uniformly integrable by Q, (3.6),
at $s=S_t$, a contradiction. Q, (3.3), gives
$\E |F|\le C t^{1/3}$ at that label.
At one of the two displacements nearest $tv\pm t^{2/3}$
a difference between $m_0$ and $m$ would force a
positive score of order $t^{2/3}$ with high probability.
Hence $m_0=m$.

Both shifted displacements now give expected replaced
loss $O(t^{1/3})$ by Q, (3.6). By Q, (3.3), and
duality this gives the lower bound in \eqref{nquad}
by taking $t=\lceil(C'/|z|)^3\rceil$ with $C'$ large.
For the upper bound we record the estimates needed
also later. For labels $m'$ in compact intervals
the proof of Q, Proposition~4.1, holds at $r=5$,
with $C e^{-cu}+o_t(1)u^{-3}$ in the upper estimate
M, (4.8). Indeed Q, (3.1)--(3.6), Lemma~3.1 give
$t w_t\le C S_t^5$ and $S_t\ge t^{1/3}$. For each
small $\epsilon>0$ use the ceiling $\epsilon S_t$
and use $\sup_{a\ge\epsilon t^{1/3}}a^5\PP(V>a)$
in Q, (4.2). The coefficient there tends to zero.
The diameter bonus can be taken $\sqrt\epsilon$
in height units. Thus both the upper estimate and
the iteration over slabs in that proof apply, with
$\epsilon$ arbitrarily small in the near-linear
growth contradiction. All its other steps use only
Q, Sections~1--3, $S_t\ge t^{1/3}$ and unbounded $V$.
In particular uniformly in those labels,
\begin{equation}\label{nbasic}
 W_t\asymp w_t,\quad W_t\le C S_t^2,\qquad
 S_T/S_t\le C(T/t)^{1-\eta}\quad(T\ge t\ge1)
\end{equation}
for some $\eta>0$. Here $W_t$ is $t$ times the length
of the sublevel at depth $S_t/t$ of the corresponding
shape loss. At $m$ this implies $\psi(v+z)\ge c z^2$
by taking $t\asymp |z|^{-3}$ with sufficiently large
factor. By convex duality this gives the upper bound
in \eqref{nquad}. The lower bound there gives the
remaining upper bound on $\psi$, since $m$ is the
only supporting label at $v$ and optimizing labels
at nearby velocities stay bounded.
\end{proof}
