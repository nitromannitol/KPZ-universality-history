
\subsection*{A direction test with no integrability on losses}

The following strengthens the reduction for pairs. We use the
binary reference path and the count of nearly axial blocks from
\texttt{criterion-search/notes/astra/change-of-law.md}, subsection
\emph{Maxima with nonintegrable individual losses} (15 December,
18:51 Eastern time). That proof follows the reference with a
path whose expected correction cost is finite. Here we repair
whole intervals, so \emph{even the cheaper step can have infinite
mean loss}. For sums we use the same bounded-cost connections at the final end.

\begin{theorem}\label{thm:allpairs}
At $0<v<1$ take any law on real pairs in generating coordinates,
i.i.d.\ across sites. If both upper endpoints $b_0,b_1$ are finite,
then \textup{(R)}, \textup{(Q)} and \eqref{oneblock} agree without
any other hypothesis. For maxima the test uses only the joint law
of the two top indicators. With $P_h(j)$ the probability of a
path to $(j,h)$ making only steps attaining their respective
upper endpoints, the test is
\begin{equation}\label{onlyatoms}
       \sum_{j=0}^h e^{a(j-hv)}P_h(j)<1
                  \quad\text{for some }h\ge1,\ a\in\R .
\end{equation}
For sums the test is absence of \eqref{propagate}. Whenever
the test fails in the finite upper case,
\[
            G_n(\lfloor nv\rfloor)/n\ \pto\ s(v)
\]
and no fixed-unit landscape limit is possible. If either upper
endpoint is infinite, all three tests pass provided that the
original score is below a fixed linear bound with probability
tending to one. In particular the reductions apply under
\textup{(E)} with no restriction on the pair law.
\end{theorem}

\begin{lemma}[Bounded-cost connections]\label{lem:cones}
On the two-step directed lattice pay at departures. Given
$0<\gamma<1/2$, take a field of independent good sites of common
probability sufficiently close to one. There is a translation
equivariant choice of a random set of sites, called anchors,
with probability of containing zero tending to one with
the good probability, with the following properties.
\begin{enumerate}
\item Two anchors at times $t,t+l$ with displacement between
$\gamma l$ and $(1-\gamma)l$ are connected by a path of good
departure sites, for all $l\ge l_0(\gamma)$.
\item The chance that a deterministic list of $m$ sites at
distinct times contains no anchor tends to zero uniformly in
the list. One may also take a random list independent of the
good sites.
\end{enumerate}
\end{lemma}
\begin{proof}
First recall the high-density estimate on the oriented square
lattice in coordinates with steps east and north. Put independent
failures of probability $q$ on sites. Require success either at
every departure or at every arrival, throughout using one
convention. If the reachable set from the origin is finite,
its edge boundary drawn in the dual lattice is even and contains
a simple circuit surrounding the origin. Indeed membership
changes an even number of times around each face. Decompose
into simple circuits and count intersections with a horizontal
ray starting at the origin, an odd number in total. The connected
reachable set stays inside the selected circuit, as none of
its internal paths can cross an edge of the dual boundary.
Hence the inner end of each crossed edge is reachable and the
outer end is not. Exactly half the boundary edges of a circuit
of length $j$ are oriented outwards, by equality of the two
counts of horizontal steps and of vertical steps on the circuit.
These require at least $j/4$ different failures. There are at
most $C j^2 4^j$ such circuits. For small $q$ the sum of
$C j^2 4^j q^{j/4}$ is less than one. An infinite reachable
set gives an infinite path by successive choices among finitely
many first steps with arbitrarily long extensions.

Fix an integer $b>4/\gamma$. Require at an anchor a forward
infinite path of good departures with displacement at least
$(1-1/b)l-b$ in its first $l$ steps and a backward infinite
path with displacement in the original direction at most
$l/b+b$ in its last $l$ steps, for every $l\ge1$.
Both requirements use good sites at the original departures.
For the forward path reflect space by $(x,t)\mapsto(t-x,t)$.
In these coordinates use blocks of $b$ steps, waiting until
the last step and then moving by zero or one. The full column
of $b$ departure sites must be good. Columns indexed by
the block time and spatial coordinate are disjoint. Thus
the forward event has positive probability by the preceding
departure estimate. For the backward path in the original
coordinates move by zero or minus one first, then wait.
This requires a column of $b$ good sites at the landing
position, an arrival test in block coordinates. The two events
use disjoint time layers and their intersection has positive
probability. They imply the required inequalities also within
blocks. For $l$ sufficiently large the forward path from the
first anchor is to the right of the second at time $t+l$,
while the backward path from the second is to the right of
the first at time $t$. Since the paths cannot reverse order
without meeting, they give a connecting path.

An anchor is the decreasing limit of the same requirements for
the first $N$ steps in both directions. This follows from finite
branching. The finite events read at most $2N+1$ consecutive
time layers. If $a>0$ is the anchor probability, first choose
$j$ so $(1-a)^j$ is small, then $N$ so the approximation error
times $j$ is small. From a sufficiently long list take $j$
times at separations above $2N+1$. The probability of no anchor
is bounded by $(1-a)^j$ plus the stated approximation error
times $j$. This proves uniformity.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{thm:allpairs}]
\step{Linear upper bounds}
Work at departures. Under (E), $V=\max(0,\eta_0,\eta_1)$ has
finite fifth moment by Theorem~\ref{thm:windowtest}. In step-count
coordinates extend paths with these nonnegative payments up to
$(n,n)$. By \citet[Propositions 2.1 and 2.2]{Martin}, their
maximum is below a fixed linear bound with probability tending
to one, since $\int_0^\infty\PP(V>u)^{1/2}\dd u<\infty$.
For sums add $n\log 2$. Thus if either upper endpoint is
infinite the previous change of law and refilling arguments
apply. At finite upper endpoints they show that both improvements
are equivalent to a strict linear loss in probability from
$s(v)$. Test \eqref{oneblock} implies such a loss by iteration
as in the proof of Theorem~\ref{faces}, using exponential
Markov instead of Jensen at the final step. A remainder of fewer
than $h$ layers gives a bounded factor since the entries are
bounded above.

In using Lemma~\ref{lem:cones} below we take the good probability
so close to one that the anchor probability exceeds $1-\zeta$,
for an arbitrary $\zeta>0$. This follows from the same circuit
sum, which tends to zero with the failure probability, at the
fixed block length $b$.

\step{Sums}
Use the minimizing tilt of \eqref{ceiling}. At $h=1$ and
$\lambda=1$ the tilted expectation in \eqref{law} is strictly
less than one unless the total tilted mass is constant. If it
is constant but the normalized mean displacement differs from
$v$, vary the tilt in \eqref{law} a little. The derivative
at the old tilt is that difference, so one sign gives the
strict inequality.

If \eqref{propagate} holds, normalize the two tilted weights
to probabilities $Y_i=e^{\eta_i+mi}/c_*$. The deterministic
upper bound is $n\log c_*-m\lfloor nv\rfloor$. At time
$n-l$ with $l=\lceil n^{3/4}\rceil$, some point within
$n^{3/5}$ of $(n-l)v$ has mass at least $1/(2n+2)$ with
probability tending to one, by the binomial variance and
Markov's inequality. Choose one using only those layers.
In the fresh layers declare a site good if
$\min_i Y_i\geq e^{-K}$. This has probability tending to one
with $K$, since the entries are finite. Use Lemma~\ref{lem:cones}
with $\gamma=\min(v,1-v)/2$ on these layers, extended by
independent layers in both directions. For fixed $K=K(v,\zeta)$
large enough, with probability at least $1-2\zeta$ the chosen
point and the target are anchors. Their displacement fraction
is between $\gamma$ and $1-\gamma$ for large $n$. Their
connection loses at most $Kl$ in log mass. First let $n$ grow,
then $\zeta$ decrease. This proves convergence in probability
to $\log c_*-mv$ per step, necessarily $s(v)$ by the upper
bound at every tilt.

\step{Maxima and top indicators}
Put $L_i=b_i-\eta_i\geq0$ and call a step perfect if $L_i=0$.
If \eqref{onlyatoms} holds, take $h,a$ from that inequality
and write $R_h(j)$ for the least total loss to $(j,h)$. Then
for some finite $\lambda>0$,
\begin{equation*}
       \sum_j e^{a(j-hv)}\E e^{-\lambda R_h(j)}=\rho<1
\end{equation*}
by dominated convergence as $\lambda\to\infty$. If $\lambda>1$,
iterate on $k$ slabs and use concavity of $x^{1/\lambda}$,
first in expectation and then in the sum over endpoints.
The corresponding sum with parameters $a/\lambda,1$ at
length $kh$ is at most
$(kh+1)^{1-1/\lambda}\rho^{k/\lambda}<1$ for large $k$.
Writing out the deterministic linear part of $G$ gives
\eqref{law} with the transverse tilt adjusted by $b_0-b_1$.

Now suppose \eqref{onlyatoms} fails. Write
$p_i=\PP(L_i=0)$. Both are positive, since for $h=1$ an
absent type allows a tilt sending the sum to zero. We construct
a reference path $Y$ ending exactly at $\lfloor nv\rfloor$
which uses only the top indicators and auxiliary random coins.
It has $o(n)$ imperfect steps in expectation. Moreover there
exists $0<d<1/2$ such that when the path is divided into blocks
of length $m$, the expected fraction with fewer than $dm$ steps
of either type tends to zero as first $n$ and then $m$ grow.
In this assertion discard an incomplete block at the end.

If $p_0=1$, the rightmost perfect path takes type one whenever
possible, by order, and its position at $h$ is binomial with
parameters $h,p_1$. If $v>p_1$, the left side of
\eqref{onlyatoms} is at most
$(h+1)[e^{-av}(1-p_1+p_1e^a)]^h<1$ for small $a>0$ and large
$h$, a contradiction. Thus take type one when possible with
probability $v/p_1$. These are independent Bernoulli steps of
mean $v$. For the two reference properties use the binomial
variance on each block. Prescribe the last $\lceil n^{3/4}\rceil$
steps to finish at the exact target, using a deterministic
full path on the event of probability $o(1)$ that this is
impossible. Reflection handles $p_1=1$.

Otherwise choose $Y$ minimizing the number of imperfect steps.
Apply Theorem~\ref{faces} to the bounded pair of scores
$-\ind_{\{L_i>0\}}$. A strict gap would imply \eqref{onlyatoms}
by keeping only the terms with zero loss in \eqref{law}.
Thus the first property follows from \eqref{firstorder}.
For the second put $p=\max_i p_i<1$ and choose $d$ so small
that $p\exp(e(d))<1$, with $e$ the binary entropy above.
At a fixed start the chance of a perfect block using fewer
than $dm$ steps of either type is at most
$2\exp(me(d))p^m\leq e^{-cm}$ for large $m$. For
$k=\lfloor n/m\rfloor$ there are at most $(m+1)^k$ lists of
starts at the block boundaries. For each list the tests use
disjoint layers. The probability of seeing the event in
at least $k/\sqrt m$ blocks on some list is at most
$[2(m+1)\exp(-c\sqrt m)]^k$. The expected fraction of blocks
containing an imperfect step tends to zero for fixed $m$.
This proves the two reference properties.

\step{Replacing whole intervals of the reference path}
Apply Lemma~\ref{lem:cones} with $\gamma=d/8$.
Conditional on the indicator field one can realize independent
good bits, independent also of the reference path, such that
both losses are at most $K$ on good sites. Indeed there are
only four possible indicator values. Choose $K$ so large that
in each state of positive probability the conditional probability
of two losses at most $K$ is at least the required good
probability. Thin the event to that probability with a fresh
uniform variable at each site. Thus the anchor set is independent
of $Y$. Take the endpoint anchors as given on their joint event
of probability at least $1-2\zeta$.

Use full blocks of length $m$, adding the final remainder to
the last block. At each interior boundary time $t$ look for
an anchor along $Y$ at times $[t,t+\lfloor dm/4\rfloor]$.
If there is one, shift the cut forward to the first such anchor.
Otherwise keep the cut and mark both incident blocks.
Mark also the last block, all blocks with fewer than $dm$
steps of either type before the shift, and each block whose
shifted interval contains an imperfect step. If $B$ is the
total number marked, then
\begin{equation*}
      \lim_{m\to\infty}\limsup_{n\to\infty}
                            \E[B/k]=0\,.
\end{equation*}
Indeed the search failure probability tends uniformly to zero
by independence and the second assertion of the lemma. The
other terms follow from the reference properties. Every
unmarked interval is perfect and still has at least $dm/2$
steps of each type. All lengths are between $m/2$ and $2m$.

If $2B\leq k$, partition the list into single unmarked blocks
and intervals with equal numbers of marked and unmarked blocks.
To obtain this partition cancel neighboring opposite signs
until only unmarked signs remain. The gaps between survivors,
including the two extreme gaps, have equal numbers of canceled
signs of each type. Use these entire gaps, so every cut used is
an anchor, since an interior cut used adjoins a surviving
unmarked block. In a nonempty gap at least the fraction $d/8$
of the steps are of each type, by the length and count bounds.
The two anchor endpoints therefore admit a good path across the
gap for sufficiently large $m$. Keep $Y$ on the surviving
blocks. The total loss is at most $4KmB$.

For each fixed $\zeta$ and $K$ the probability of total minimum
loss above $\epsilon n$ has upper limit at most $2\zeta$ for
each $\epsilon>0$, by Markov's inequality and the displayed
double limit. Let $\zeta$ decrease. This proves saturation
without a moment of either loss. At saturation the deterministic
upper plane excludes the landscape as in Theorem~\ref{faces}.
\end{proof}
