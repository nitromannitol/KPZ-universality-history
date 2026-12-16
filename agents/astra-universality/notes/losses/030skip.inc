
\section{Changing large losses in the interior}\label{lskip}

\step{The upper rate}
Let $b_i^+=\operatorname{ess\,sup}\eta_i$.
For maxima $s(z)=(1-z)b_0^++z b_1^+$ and for sums
\[
     s(z)=\inf_m\{\operatorname{ess\,sup}
              \log(e^{\eta_0}+e^{\eta_1+m})-mz\}.
\]
The limit assertion is C, Lemma~1.2, whose proof uses
finite possible values and the support of the pair, without
integrating its losses. If either upper endpoint is infinite
then any prescribed path using that type forces the infinite
upper value, by using independent pairs in a bounded set
elsewhere. Otherwise C, Theorem~22, applies. For sums
equality holds exactly when at some $m$ the tilted total
is a deterministic $b>0$ and
$z=b^{-1}\E e^{\eta_1+m}$. For maxima equality fails if
and only if the test in that theorem on the top indicators
passes. The upper bound by $ns(z)+O(1)$ at equality
excludes even the central limit in Theorem~\ref{lost}
by C, Proposition~8 and its proof.
For finite floors write $s_B$ for the upper rate. In the
maximum case $s_B=s$ for large $B$. In the sum case with
both endpoints finite the tilted log totals at bounded $m$
converge in essential supremum by monotonicity and the
added upper mass at most $(1+e^m)e^{-B}$. Minimizing labels
for the upper rate stay bounded on compact interior intervals
by comparison with the two individual upper offers. Thus
$s_B\to s$ locally uniformly there.

\begin{lemma}\label{laxis}
\proved If a label has an axis and an interior point among
its contacts at $B=\infty$, the rule is a maximum, the
step in that axis has constant reward, and the other
step has a finite upper endpoint with a positive atom there.
Every interior contact at this label is saturated.
\end{lemma}
\begin{proof}
Consider the zero axis. By comparison to fixed floors,
$f_\infty(0)\le\E\eta_0$, including a possible value
$-\infty$, since $f_B(0)=\E(\eta_0\vee(-B))$ at finite
floors. Following a straight path gives the opposite
inequality when the mean is finite. Only this case can
give a contact. Suppose $\eta_0$ is nonconstant. For
$n$ steps compare staying at zero to moving right
immediately and staying at one. Use departures. Allow the
second path only if $\eta_1\ge-K$ and $|\eta_0|\le K$
at the origin. This event has fixed positive probability
for some $K$. It is independent of the two columns over
the remaining $n-1$ steps. On the event the switch costs
at most $2K+|m|$ apart from the difference of the sums
on those columns. The expected positive part of that difference
is at least $c\sqrt n$ for large $n$. Indeed truncate
the absolute values of the independent symmetric differences
at one, which can only decrease the mean absolute sum
by conditioning on the magnitudes and averaging over
each sign. Apply the central limit theorem to the bounded
nonconstant differences \citep[Theorem 3.4.1]{Dur}.
Thus $\E F_n>n\E\eta_0$ for large $n$, excluding contact.

If $\eta_0$ is constant, the free score in a single step
excludes contact for sums and also for maxima unless
$b_1^++m\le\eta_0$. Then $P_\infty(m)=\eta_0$ and an
interior contact forces equality in this inequality,
and saturation, by the linear upper bound. In the absence
of a type-one top atom the only path using top rewards
at every step would be the straight one. In C, Theorem~22,
the weighted sum for $h=1$ is then $e^{-az}<1$ at any
$a>0$ and interior $z$, a contradiction. Reflect the
step labels for the other axis.
\end{proof}

\begin{proposition}\label{lpower}
\proved On every compact interior interval $I$, for each
$A>0$,
\[
       0\le f_B-f_\infty\le C_{I,A}B^{-A}.
\]
The same bound holds for $P_B-P_\infty$ on compact price
intervals whose contacts for $P_\infty$ are interior.
\end{proposition}
\begin{proof}
We can exclude a constant pair, for which the result
is immediate. Fix $D_0>10$ and take a large finite floor
$B$. Consider every pair in a box of diameter $B^{D_0}$
with duration at least $B^8$ and speed in $I$. We show
that, except with probability $C e^{-c B^\beta}$ for
some $\beta>0$, at each such pair all maximizing paths,
or paths accounting for a fraction at least
$1-C e^{-c B^\beta}$ of the mass, never use a reward
$\eta_i\le-B$ at time distance at least $2B^8$ from the ends.

For sums write $R$ on a path segment for the increment
of the log partition function from the given start.
For maxima take the paid sum. As in M, (43.5), we have
simultaneously for all segments of the retained paths,
with $G_B$ taken at the segment ends,
\begin{equation}\label{lprefix}
          G_B\le R\le G_B+B^{1/16}.
\end{equation}
For sums, given the terminal station of a segment on a
sampled path, the conditional probability of a specified
initial station is $\exp(G_B-R)$. Sum over choices of
times and stations to discard exceptional paths. No
change of the score convention is made at the two cuts.

Apply Lemma~\ref{lsim} at every integer scale between
$B^{1/3}$ and $2B^{D_0}$, with finitely many fixed intervals
and price bounds specified below. The sum of the error
probabilities has the stated form. Consider a parent arc
of duration $d\ge B^{1/2}/2$ with lower bound
$d f_B(z)-C d^{1-\nu}$ at its velocity $z$ in a compact
interior interval. Use any label $m$ supporting $z$.
For each child arc of duration $h\ge d^{1-\nu/2}$ and
velocity $y$, subtract the upper estimates at that label
on the two complementary arcs. By \eqref{lprefix},
the child score satisfies
\begin{equation}\label{lchild}
        G_B\ge h(P_B(m)-my)-C d^{1-\nu}.
\end{equation}
The upper estimates at any other fixed bounded price $m'$
therefore give
\begin{equation}\label{lcontact}
     P_B(m')-m'y\ge P_B(m)-my-C d^{-\nu/2}.
\end{equation}
Consequently any limiting child velocity must be a contact
of the limiting label. For the compactness assertion here
one needs only a finite set of comparison prices for any
closed set of excluded triples $(z,m,y)$. Indeed each
noncontact violates a strict supporting inequality at
some finite price, which holds on a neighborhood by
Proposition~\ref{lpressure}. Apply compactness using
\eqref{lcompact} and the closed contact relation.

Except in the case of Lemma~\ref{laxis}, the children are
thus in a new compact interior interval. In the exceptional
case take the constant reward at step zero and write
$p=\PP(\eta_1=b_1^+)>0$. In every arc of velocity at
most $p/2$ and length at least $B^{1/3}$ the score is
exactly the upper rate times its length except with a
stretched exponential error, simultaneously. Indeed take
departures and greedily move right when possible at the
top until the displacement is reached. The number of
possible moves before stopping is controlled by a binomial
variable of parameter $p$ on extending the greedy trial.
A union over the polynomial box suffices. The arrival
statement follows by reversal. On such an arc a maximizing
path cannot use a floored payment, so a descent into such
an arc can stop. All other children are bounded away from
both axes by the preceding argument for axis one and
the lower bound $p/2$. This covers the reflected exception
as well.

Fix a step in the indicated middle. From the full chord
reduce to arcs containing the step, of successive lengths
$\lceil d^{1-\nu/4}\rceil$ stopped at $\lceil B^8\rceil$,
keeping the last such arc centered on the step to within
rounding. This is possible by nesting, and the initial
and new lower bounds come from Lemma~\ref{lsim}, item 3.
Then use the nominal child length
\[
       l=\max(\lceil B^{1/2}\rceil,\lceil d^{1-\nu/4}\rceil)
\]
until $d\le 2\lceil B^{1/2}\rceil$. Center on the step
and adjust both ends inwards by at most $2l^{.98}$
to stations of item 2 at scale $l$. These arcs fit inside
their parents for large $B$ since the ratio of nominal
child length to parent length is at most $1/2+o(1)$.
The actual duration is between $l/2$ and $l$ and at least
$d^{1-\nu/2}$. The child lower bound now uses item 2.
The number of reductions in both parts is bounded solely
in terms of $D_0,\nu$. Thus all interior intervals and
price ranges above can be chosen in advance, successively.
At the last arc $R\ge-C B^{1/2}$, whereas a floored
payment would give $R\le -B+C B^{1/2}$ by \eqref{lprefix}
on that step and the simultaneous upper bounds on the
other two parts. This proves the assertion.

At $n=\lfloor B^{D_0}/2\rfloor$ compare the two floors
$B$ and $2B$. Restoring the end payments costs at most
$C B^9$ in score and discarding exceptional paths in a
sum costs at most one in log mass. On the exceptional
event the loss is at most $n B$. The finite-floor mean
bound in M, (43.3) with the proof given in
Lemma~\ref{lsim}, bounds the bias by
$C(1+B)\sqrt n\log^3(2+n)$. This proves the asserted
estimate between these floors, taking $D_0>20+2A$ and
using \eqref{lcompact} for rounding. Sum over dyadic
floors and use convergence of the shapes. For the stated
prices, all contacts remain in a compact interior interval
at large floors. Test the same maximizing velocity at
the two floors to finish.
\end{proof}

