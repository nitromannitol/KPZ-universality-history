
\subsection*{A first-order law for general products}

There are two rates in (N). Both exist as limits. We prove this
before discussing examples. In particular the first-order rate
appearing implicitly in (N) does not require any shape input
in addition to interiority. We use spatial localization in (I) only to deduce
\eqref{kwindow} from the weak test. If given \eqref{kwindow},
we need no spatial mixing. We use the usual measurable interpretation
of stationarity. A kernel can be viewed in the frame of any
starting position by a measurable joint translation preserving
its law. Evaluations are jointly measurable, and we complete
probability spaces for selections. In a supremum one can select
a path meeting a strict threshold whenever one exists by
\citet[Theorem 2.20]{ET}, applied to the Borel space of finite
position lists.

\begin{theorem}\label{thm:kshape}
\proved Assume \textup{(S,I)} and the weak test in \eqref{ktests}.
On any open interval of interior velocities there exist a finite
concave function $f$ and a concave function $s$ taking values in
$\R\cup\{+\infty\}$ such that, at each velocity $v$ there,
\begin{equation}\label{kshape}
 \frac{G_{0,n}(0,\lfloor nv\rfloor)}n\ \pto\ f(v)\,,\qquad
 \lim_{m\to\infty}b_m(v)=\sup_m b_m(v)=s(v)\,.
\end{equation}
An undefined finite-length lower bound may be $-\infty$.
For each fixed $l\ge1$ keep just the first and last $l$ factors
and take the conditional essential supremum of
$G_{0,n}(0,\lfloor nv\rfloor)$. Dividing by $n$, it converges
in probability to $s(v)$. Thus \textup{(N)} says precisely
$f(v)<s(v)$, or equivalently that replacing the interior factors
can yield a fixed linear improvement with probability tending to
one. When $s(v)$ is finite there are $C<\infty$ and identically
distributed in $n$, almost surely finite errors $Z_n\ge0$ such that
\begin{equation}\label{ktop}
        G_{0,n}(0,\lfloor nv\rfloor)\leq ns(v)+C+Z_n
                     \qquad(n\ge2)
\end{equation}
almost surely, with $Z_n$ measurable on the two end factors.
For counting measure or maxima take $Z_n=0$.
\end{theorem}

\begin{proof}
\step{Finite scores in bounded intervals}
The bound \eqref{kwindow} and summability of $L_i h_i^{-5}$ show that on
every fixed compact interval, eventually in $i$, \emph{all}
the row and column aggregates with radius $L_i$ are in
$[-h_i,h_i]$, almost surely. This holds simultaneously on
an exhaustion and over the countably many factors. Thus from
any compact interval we have a uniform finite lower bound
for passage in either orientation to a sufficiently large
bounded interval with the other endpoint free. We also have
a uniform finite upper bound when both arguments are confined
to a given bounded interval. All these bounds may be random.
For a fixed number of steps the assertions persist if we enlarge
the allowed interval for every intermediate position sufficiently.
This follows by successive enlargement and aggregation. In the
integral case these assertions concern total mass, including
integration over the free endpoint.

\step{A point versus a spatial average}
For log integrals with length measure put $B(x,y)=e^{K(x,y)}$.
For every fixed $x$, almost surely for all $y$,
\begin{equation}\label{ksmoothing}
      B(x,y)\leq C_x \int_{x-1}^{x+1} B(z,y)\dd z
\end{equation}
for an almost surely finite $C_x\ge1$ depending on the factor,
with law independent of $x$. The transposed statement also holds.
To prove this, for each rational compact interval $J$ consider
the random measurable set of $z$ for which
$\int_{z+J} B(z,w)\dd w>0$. Almost surely the fixed $x$ is a
density point of each such set containing it, by the Lebesgue
density theorem, Fubini and stationarity. Since the row at $x$
has positive mass on a bounded interval, take two disjoint
rational intervals $J_-,J_+$ with a strict gap and positive masses
at $x$. Choose $c$ between the two translated intervals.
For some small rational $a>0$ and all $x<z<x+a$ the interval
$z+J_-$ lies below $c$. For $y\ge c$ integrate
\[
         B(x,y) B(z,w)\leq B(x,w) B(z,y)
\]
over $w\in z+J_-$ and those $z$. The double integral multiplying
$B(x,y)$ is positive by the density point property. The integrals
of $B(x,w)$ are uniformly bounded by the compact bound.
For $y<c$ use $x-a<z<x$ and $J_+$. Making choices by countable
enumeration in relative coordinates gives \eqref{ksmoothing}.
In particular for every $m\ge1$ the log mass from a given
point to within one of a given target is at least the log
density there minus an almost surely finite error with a fixed
law, by using the transposed estimate on the last factor.
The same assertion in reverse uses the first factor. In a
supremum or a sum with counting measure we can use the target
itself with no error.

\step{Trials of fixed duration}
A trial in $b$ steps observes $b$ fresh factors in coordinates
relative to its start. It chooses a random path of positions
$X_1,\ldots,X_b$ starting from $X_0=0$ and a real score $U$.
Use fresh auxiliary randomness. Require finite fourth moments
of $U$ and $J=\max_{0\leq j\leq b}|X_j|$. For maxima require
$U\leq\sum_{j=1}^b K_j(X_{j-1},X_j)$. For log integrals the
requirement on the conditional law $Q$ given the factors is
domination of measures on the positions,
\begin{equation}\label{kdom}
 \int_{\R} e^u Q(\dd X_1\cdots\dd X_b,\dd u)
 \ \leq\ \exp\left\{\sum_{j=1}^b K_j(X_{j-1},X_j)\right\}
                       \prod_{j=1}^b \dd X_j\,.
\end{equation}
Use the state measure also in this formula. Restricting the mass
on the right to a measurable set of paths and normalizing it
permits any score at most the logarithm of that mass. The
selection for maxima and the restriction for integrals can
depend on all the observed factors. Concatenation of trials
with addition of scores is again a trial, by conditioning on
the earlier path. In particular the relative displacements
and scores are independent across successive uses, by independence
of the factors and stationarity. The reversed experiment uses
transposed kernels in reverse order. Call its velocity the
negative of mean displacement divided by duration, so that all
velocities use forward coordinates.

There is a trial available without a prescribed target. Use the
first index $i$ with $-h_i\le A_i^+(K,0)\le h_i$, allowing the
first finite such index. Earn $-h_i-1$ with displacement at
most $L_i$, by a selection or by normalizing the restricted row.
The probability the chosen index exceeds $i$ is bounded by
$\PP(M_i^K>h_i)=o(h_i^{-9/2})$. Thus even fourth moments are
finite. For $b$ repetitions the second norms of total absolute
score and maximal displacement are at most $C b$. There is
also such a reverse trial. Below call these the default choices.

For any interior $w$ we can approach velocity $w$ in either
orientation by trials with finite mean score. Indeed start on
the corresponding side of the pair at displacement $\lfloor bw\rfloor$.
For any fixed $\zeta>0$, interiority and \eqref{ksmoothing} give
a constant $B$ so that for all large $b$, except with probability
at most $\zeta$, passage to within one of the required other end
has score greater than $-Bb$. Increase a fixed bound on all
positions, depending on $b$, until this holds with failure
probability at most $2\zeta$, by monotone convergence. On success
take this restricted trial and score $-Bb$.
On failure use the default choices throughout the block. Their
contribution in absolute mean per step, to displacement or
score, is at most $C\sqrt{2\zeta}$ by Cauchy--Schwarz applied
to the default trial sampled even on success. Thus the velocity
error is at most $2/b+2|w|\zeta+C\sqrt{2\zeta}$. In particular
there are forward and reverse trials on each side of $v$.

\step{Crossing two trials}
Take a forward trial of velocity $w_+>v$ and mean score per step
$r_+$ and a reverse trial with $w_-<v$ and $r_-$. By repetition
use the same fixed duration $b$. Put
\[
        \theta=\frac{v-w_-}{w_+-w_-}\in(0,1)\,.
\]
We claim that for every $\epsilon>0$,
\begin{equation}\label{kcross}
 \PP\{G_n/n\geq \theta r_++(1-\theta)r_- -\epsilon\}\to1\,.
\end{equation}
In the same $n$ factors sample independently given the factors
the forward trials from zero and the reverse trials from
$\lfloor nv\rfloor$. Use the remainder of $n$ modulo $b$ at
the initial end of the forward path, with the default choices.
Observe both paths at the resulting common block boundaries.
At physical time $j$ on this grid the two positions are
\[
      w_+j+o_{\PP}(n),\qquad nv-w_-(n-j)+o_{\PP}(n),
\]
and their accumulated scores from their respective ends are
$r_+j+o_{\PP}(n)$ and $r_-(n-j)+o_{\PP}(n)$, uniformly over the
grid by the maximal inequality for independent partial sums.
Each estimate uses just one orientation. With probability tending
to one there is a block at whose beginning the forward position
is strictly to the left of the reverse position and at whose end
it is weakly to the right. Every such block is at
$\theta n+o_{\PP}(n)$. In particular the sum of the scores
accumulated \emph{including} that block from each end is at least
\[
                 a_n=n\{\theta r_++(1-\theta)r_- -\epsilon/2\}
\]
with probability tending to one.

Take $i=\lfloor(4/5)\log_2 n\rfloor$ and $L=L_i\asymp n^{2/5}$.
With probability tending to one each block of either path stays
within $L/20$ of its own starting point by the fourth moment and
$n/L^4\to0$. All positions stay in $[-C n,C n]$ for a fixed $C$
large enough. Also, simultaneously at all layers and positions
there, the one-step row aggregates at radius $L$ are at most
$h_i$ with probability tending to one by the weak test and
$O(n^2/L)$ translates. On a crossing block the two starting
positions in their respective orientations are within $L/20$
of each other by the reversed order at its two ends. Thus both
whole pieces lie in a common interval of length at most $L$
from a fixed list of $O(1+n/L)$ overlapping intervals, enlarged
slightly in the preceding estimate.

Write $P$ for the product on that block restricted throughout
to one such interval. It is ordered, since restrictions of
factors preserve order. At the two ends of the block the
forward path uses $u\to z$ and the reverse path, written forward,
uses $p\to q$ with $u<p$, $q\le z$. We have
\begin{equation}\label{kdet}
             P(u,z)+P(p,q)\leq P(u,q)+P(p,z)\,.
\end{equation}
For maxima, $P(p,z)\leq b h_i$. Concatenating the retained
outer pieces via $P(u,q)$ gives $G_n\ge a_n-bh_i$ on this event.

For log integrals we give the mass argument. With probability
tending to one in the factors, conditional probability at least
$1/2$ of the sampled pairs satisfies the crossing and score
bounds, by Markov's inequality for the complement. For each
choice of block and interval retain only the forward and reverse
prefixes up to and including this block. Multiplying their
conditional mass by $e^{a_n}$ on the event of interest costs
at most weighting by the exponential of the sum of their scores.
Drop restrictions on the unused continuations and apply
\eqref{kdom} to both prefixes. Integrate out the internal positions
on the common block to get $\exp(P(u,z)+P(p,q))$. Use
\eqref{kdet}, then drop the order restriction. The integration
over $p,z$ in the unused factor is at most
$(1+L)e^{b h_i}$ by successive row integration within the
interval. The other integrals join the initial piece, $P(u,q)$
and the terminal piece and are at most $e^{G_n}$. At a fixed
original end omit integration over its position. There is no
point restriction at any internal joining position. Summing
over the polynomial list gives
\[
             \tfrac12 e^{a_n}\leq n^{O(1)} e^{b h_i+G_n}\,.
\]
This proves \eqref{kcross} because $b$ is fixed and $h_i=o(n)$.

\step{The typical rate}
Let $\mathcal C$ be the closed convex hull of the pairs
$(\E X_b/b,\E U/b)$ from all forward trials. The upper
boundary $f(v)=\sup\{r:(v,r)\in\mathcal C\}$ is concave and
greater than $-\infty$ at interior velocities, by the two
straddling trials. Every finite convex combination can be
approximated by a single forward trial by repetition, using
integer block counts with the desired proportions of total
duration. For every finite $(v,r)\in\mathcal C$, mix in a
vanishing share of a fixed faster trial and approximate from
the side $w_+>v$ with mean score rate tending to $r$. Fix a
single reverse trial with $w_-<v$ and apply \eqref{kcross}
to each of these choices. Since $\theta\to1$, this gives
$\PP(G_n/n>r-\epsilon)\to1$ for every $\epsilon>0$.
Tightness at $v$ proves finiteness of $f(v)$ and the desired
lower bound at $f(v)$.

Suppose for a contradiction that for some $\delta,p>0$
we have $\PP(G_b/b>f(v)+\delta)>p$ along arbitrarily large
$b$. By \eqref{ksmoothing} and the lower bound just proved,
one can take $\epsilon_b\downarrow0$ on that sequence so that
the score to within one of the target exceeds
$b(f(v)-\epsilon_b)$ with probability tending to one, and
exceeds $b(f(v)+\delta/2)$ with probability at least $p/2$.
Truncate positions at some deterministic radius depending on
$b$, losing at most $1/b$ in these two probability bounds.
Use the higher score as the trial score when possible, the
lower score on the remaining success event, and the default
choices only upon failure. The second norm bound for the
default gives $o(1)$ in its contributions to the two means
per step. Thus the trial velocities tend to $v$ while the
mean score rates are bounded and have lower limit at least
$f(v)+p\delta/4$. This contradicts the definition of
$\mathcal C$, proving convergence in probability.

\step{Attainable rates}
Write
\[
           a_m(j)=\operatorname{ess\,sup}
              \inf_{x\in I_0,\, y\in I_j}G_{0,m}(x,y)\,.
\]
Two finite strict lower bounds in this definition add over
concatenated durations and displacements. Indeed the corresponding
events have positive probability in independent blocks, and the
intermediate interval has measure one. Thus
$a_{m+m'}(j+j')\ge a_m(j)+a_{m'}(j')$ whenever the right hand
side is defined.

First, for some $\delta>0$ and all sufficiently large $m$,
$a_m(j)>-\infty$ simultaneously for $|j-mv|\le\delta m$.
To see this, take starts $p_-=-1,p_+=2$ and the two terminals
\[
       q_+=p_-+\lfloor m(v+2\delta)\rfloor,\qquad
       q_-=p_++\lfloor m(v-2\delta)\rfloor
\]
at nearby interior velocities. With probability tending to one
the two crossed entries are finite, so the four corner entries
are finite by order. For each such realization restrict intermediate
positions to a sufficiently large compact interval to retain
this property. We may increase the interval so that on the
rectangle $[p_-,p_+]\times[q_-,q_+]$ every row and every column
has a uniform lower bound for its aggregate with the free
variable allowed in the larger interval, by the first step.
All such aggregates have a uniform upper bound as well.
Denote the restricted product by $P$.

These bounds imply a uniform lower bound for $P$ on the
rectangle. For a column at $y$ split its free row positions
$z$ at $p=p_\pm$. For $z\le p$ use
\[
         P(z,y)+P(p,q_-)\le P(z,q_-)+P(p,y),
\]
and for $z>p$ use $q_+$ instead. Aggregate in $z$ and use
the upper bounds on the two outer columns. This gives a
uniform lower bound on $P(p_\pm,y)$. Now split the free
positions of the row through any $x$ at $y$, using $p_-$
on the left and $p_+$ on the right in the transposed
calculation. This proves the assertion. In particular every
indicated unit rectangle has a finite lower bound with
positive probability.

Define $s(v)$ as the upper envelope at velocity $v$ of finite
convex combinations of
\[
              (j/m,a/m),\qquad a\in\R,\quad a<a_m(j)\,.
\]
It is concave and greater than $-\infty$ near $v$. We claim
that for every integer sequence $j_n=nv+O(1)$,
\begin{equation}\label{rateboxes}
                  a_n(j_n)/n\longrightarrow s(v)\,.
\end{equation}
For the lower bound fix a combination at $v$ with coefficients
$\alpha_i$, durations $m_i$ and displacements $j_i$. Take
$\lfloor\alpha_i(n-M)/m_i\rfloor$ copies of each, leaving
between $M$ and $M+\sum_i m_i$ steps. The required remaining
displacement differs from $v$ times that duration by at most
$\sup_n|j_n-nv|+\sum_i|j_i-vm_i|$. Choose $M$ fixed large
enough to apply the preceding finite lower bounds. Only finitely
many remainders occur, so the lost score is bounded independently
of $n$. Add the strict lower bounds, divide by $n$ and take the
supremum. For the upper bound when $s(v)$ is finite, every point
in the defining set lies below a common affine supporting
line through $(v,s(v))$. Indeed the slopes of secants on the
right are bounded above by those on the left, with finite
points on both sides. In particular for some $c\in\R$
\begin{equation}\label{boxceil}
             a_m(j)\le ms(v)+c(j-mv)
\end{equation}
for all $m,j$. This proves \eqref{rateboxes}. Interpolating
the two possible roundings of $mv$ also shows $b_m(v)\le s(v)$,
which gives the supremum assertion in \eqref{kshape}.

\step{End factors}
Suppose first that $s(v)$ is finite. The score aggregated over
both endpoints in $I_0\times I_j$ is at most
$ns(v)+c(j-nv)+C$ almost surely, for one deterministic $C$
independent of $n,j$. Indeed pad the product on both ends
with independent blocks of the same fixed length $M$, each
with displacement $\lfloor Mv\rfloor$ and a fixed finite lower
bound on the entire corresponding unit rectangle, an event of
positive probability. The aggregate plus these lower bounds
is a lower bound across the resulting entire outer rectangle.
Apply \eqref{boxceil} there. Integer translates have the same
bound with the corresponding change in displacement.
For maxima and counting measure this proves \eqref{ktop}.
For length measure in a log integral apply \eqref{ksmoothing}
at the first layer and its transpose at the last. The resulting
double integral is covered by four unit rectangles, and the
two random factors have fixed laws on independent end layers.
Taking positive parts of their logarithms proves \eqref{ktop}.
It follows in particular that $f(v)\leq s(v)$.

For the conditional lower bound at fixed $l$, the initial
product from zero to some unit interval $I_a$ has a finite
lower bound after aggregation over that interval. So does
the terminal product from $I_{\lfloor nv\rfloor+b}$ to the
prescribed endpoint for some $b$. By the compact aggregate
bounds at the start of the proof and stationarity, with
probability arbitrarily close to one we may use a deterministic
finite set of integers $a,b$ and a deterministic finite lower
bound for both. The middle product can achieve every strict
lower bound for the unit rectangle in the definition of
$a_{n-2l}(\lfloor nv\rfloor+b-a)$ with positive conditional
probability. Apply \eqref{rateboxes} on this finite list and
join at the two intervals. This proves the lower bound also
when $s(v)=+\infty$. The upper bound when finite follows by
conditioning \eqref{ktop}, since its right side is then fixed.
Together with \eqref{kshape} this proves the equivalence with
refilling and completes the proof.
\end{proof}
