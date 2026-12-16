
\section{Control of paths from bounds in probability}\label{tgeometry}

For the path and upper estimates use only \textup{(S)}, time
independence and the frame bounds. Work with any member of
$\mathfrak K$, in any frame and at any scale. All estimates
are uniform over those choices. Successive changes of frame add
their slopes, rescaling changes the frame slope by a constant
factor, and the endpoint corrections telescope. In these
sections denote the resulting field by $K$.

\begin{lemma}\label{tjump}
On a fixed bounded space-time box all scores are bounded above
in probability. For each $D,\delta>0$,
\[
 \lim_{\gamma\downarrow0}\ \sup_K
 \PP\{\exists\ p,p'\text{ in the box}:
    0<t-s\le\gamma,\ |y-x|\ge\delta,\ K(p,p')\ge-D\}=0 .
\]
The bound holds also for the expression in braces in
\eqref{tprobe} at any side $r$ with $|r-x|,|r-y|\ge\delta$
in the box, with suitably chosen probes depending just on the
box, the signs, $D,\delta$ and the desired probability.
\end{lemma}
\begin{proof}
For a fixed $a$ later than the box,
$K(p,p')\le K(p,a)-K(p',a)$, giving the first bound.
For $y-x\ge\delta$ take $a=(T^{5/3},T)$ with $T$ large.
In the frame of velocity $T^{2/3}$ in units of duration
$T$, both terms after adding their corresponding linear
and constant corrections are bounded by $M T^{1/3}$ in
absolute value simultaneously, except with probability
tending to zero as $M$ increases. Indeed the transformed
arguments are in a common compact set since the original
box is fixed. Thus the difference is at most
\[
    -2\lambda T^{2/3}\delta+
               \lambda T^{4/3}(t-s)+2 M T^{1/3}.
\]
First choose $M$, then $T$, then $\gamma$. Use the opposite
sign for $y-x\le-\delta$. For the second difference in
\eqref{tprobe} with $b$ before the box use the time-reversed
argument, with the sign chosen for the displacement from $r$
to $y$. Both time lengths are bounded by $\gamma$. Take a
union bound over the finitely many signs.
\end{proof}

\begin{lemma}\label{tgeo}
For any fixed endpoints there is almost surely a continuous
path between them whose score on every partition equals the
full score. All subpaths have the same property and the score
accumulated from the first point, starting at zero, is
continuous. At duration one with both positions zero, for
each $\epsilon>0$ there are a deterministic compact family of
paths and $C<\infty$ such that with probability at least
$1-\epsilon$ there is such a path in the family and every
subpath scores at least $-C$.
\end{lemma}
\begin{proof}
Use $[0,1]$ and positions zero by translation, scaling and
change of frame. On every dyadic partition the supremum
over all intermediate positions is the full score $V$.
Apply \eqref{tcomp} repeatedly, first on rational positions
in intermediate suprema and using continuity on each fixed
finite partition. Only countably many equalities are needed.

A list within one of $V$ cannot go arbitrarily far.
Indeed suppose it visits $z\ge R$ at $u\ge1/2$ in the
interior. By \eqref{torder} followed by superadditivity,
\begin{align*}
 V-1
 &\le K(0,0;z,u)+K(z,u;0,1)\\
 &\le K(R,0;0,1)+K(0,0;R,2)
            -K(R,0;R,u)-K(R,u;R,2).
\end{align*}
The first two scores sum to $-3\lambda R^2/2+O_{\PP}(1)$
by the frame bound. Both subtracted terms are bounded in
probability uniformly in $u$ by spatial stationarity and
compact bounds. For $u\le1/2$ reverse time in the inequality.
Use $-R$ for the other direction. The exclusion holds
simultaneously on all partitions with probability tending
uniformly to one as $R\to\infty$, hence almost surely for
some finite $R$.

Inside this box Lemma~\ref{tjump} bounds all scores above.
All sublists therefore score at least $V-1$ less two
such upper bounds. For each $\delta=2^{-j}$ Lemma~\ref{tjump}
gives a modulus on the partition times. Take $R$ and
the score bounds deterministic with total error $\epsilon/2$,
then sum errors $\epsilon 2^{-j-1}$ for $j\ge1$.
Almost sure control follows by taking a countable union
of such events.

Choose lists within $2^{-k}$ of $V$ at mesh $2^{-k}$ and
take a diagonal subsequence on dyadic times. The modulus
gives a continuous extension with the indicated deterministic
bounds on the chosen event. The set with those closed bounds
is compact by Arzelà--Ascoli \citep[p.~1, Theorem]{AA}.
By superadditivity each coarser dyadic partition sum on a
list is between its score and $V$. Continuity and then
density give equality on every partition of the path.
Refining a partition gives the subpath assertion.
The cumulative score at an interior time is the score from
the start to that time, also $V$ minus the remaining score.
These two continuous formulas extend respectively to the
final and initial time. Existence in the deterministic
compact family is measurable by projection with a compact
path variable, using the equalities and lower bounds on
rational partitions.
\end{proof}
