
\section{Control of paths from bounds in probability}\label{tgeometry}

In this section use only \textup{(S)}, time independence
and \eqref{tframe}. Work with any member of $\mathfrak K$,
in any frame and at any scale, again writing $K$.
Successive changes of frame add their slopes, rescaling
changes the slope by a constant factor, and the endpoint
corrections telescope. In particular these fields
satisfy the same assumptions. All probability bounds
below are uniform unless stated otherwise.

\begin{lemma}\label{tjump}
On a fixed bounded space-time box all scores are bounded
above in probability. For each $D,\delta>0$,
\[
 \lim_{\gamma\downarrow0}\ \sup_K
 \PP\{\exists\ p,p'\text{ in the box}:
    0<t-s\le\gamma,\ |y-x|\ge\delta,\ K(p,p')\ge-D\}=0 .
\]
\end{lemma}
\begin{proof}
Take a point $b$ one unit earlier than the box and $a$
one unit later, both at position zero. By \eqref{tframe}
each extension from $b$ or to $a$ at specified points
in the box has score above $-C$ with probability at
least $1/2$, for a common $C$.

First test finitely many pairs in the box. On an
exceedance above $M$, take the first terminal time
of such an exceedance, breaking ties deterministically.
Given all the scores through that time, the extension
from the selected terminal to $a$ has its original law
for that terminal. This follows by splitting over the
finitely many choices of time and terminal and using
time independence. Thus by superadditivity
\[
 \PP\{\max K(p,p')>M\}\le
       2\PP\{\max_p K(p,a)>M-C\}
       \le 4\PP\{K(b,a)>M-2C\}.
\]
For the second inequality take the latest starting
time in the event on the right of the first inequality
and extend backwards. Increase the finite tests to
a dense set and use continuity. This proves the first
assertion, by the one-point bound alone.

For $y-x\ge\delta$ use velocity $w=T^{2/3}$ and
duration unit $T$, for large $T$. The new positions
$(x-ws)/T^{2/3},(y-wt)/T^{2/3}$ remain in a fixed
bounded interval. By the upper bound just proved,
simultaneously on the original box,
\[
      K(p,p')\le -2\lambda T^{2/3}(y-x)
         +\lambda T^{4/3}(t-s)+M T^{1/3}
\]
off an event of uniformly small probability. Choose
$M$ for this probability, then $T$ large and finally
$\gamma$ small. Use the negative velocity for the
opposite sign.
\end{proof}

\begin{lemma}\label{tgeo}
Almost surely for every pair of endpoints there is a
continuous path between them whose score on every
partition equals the full score. All subpaths have the
same property. The score accumulated from the first
point, starting at zero, is continuous.
For each fixed field law, almost surely on every compact
set of pairs these paths form a bounded equicontinuous
family when linearly parametrized in time on $[0,1]$.
\end{lemma}
\begin{proof}
For this proof fix a field law. Work in a compact
window with time gaps bounded below and with all
positions and times bounded by $D$. Choose $a>D+1$.
Any list on any partition with score within one
of the full score $V=K(p,p')$ cannot go arbitrarily
far. Indeed suppose it visits $z\ge R>D+1$ at an
intermediate time $u\ge(s+t)/2$. By \eqref{torder}
and superadditivity,
\begin{align*}
 V-1&\le K(p;(z,u))+K((z,u);p')\\
 &\le K((R,s);p')+K(p;(R,a))
          -K((R,s);(R,u))-K((R,u);(R,a)).
\end{align*}
The two subtracted terms are bounded in probability
simultaneously in $s,u$ by continuity on a translated
compact set. Each positive-sign term is bounded above
by $-c R^2+O_{\PP}(1)$ uniformly on the window.
For the first extend from $(R,-a)$ and to $(0,a)$,
subtracting the two connection scores. For the second
extend from $(0,-a)$. The connection scores lie on
fixed or translated compact sets, and the extended
scores have the stated upper bound by \eqref{tframe}.
Reverse time in the argument for $u\le(s+t)/2$.
Use $-R$ for the other side. Since the infimum of
$V$ on this window is finite, these bounds exclude
every such visit with probability tending to one as
$R\to\infty$. Thus almost surely some finite $R$
works for all these lists.

On this event \eqref{tcomp} holds with attainment
for every intermediate time and pair in the window.
Indeed use equality first on a countable dense set of
triples of times and pairs of positions, restricting
the cut to the compact interval just obtained. The
restricted maximum is continuous at all such arguments
with positive time gaps. One may start with a slightly
larger window. Take a countable exhaustion.

Inside each bounded box Lemma~\ref{tjump} almost
surely bounds all scores above. It also gives, for
each fixed integer $D'>0$, almost sure uniform decay
to zero of the displacement as duration tends to zero
on pieces scoring at least $-D'$. Use countably many
displacement thresholds and boxes. Every sublist of a
maximizing list scores at least $V$ less twice the
upper bound and is maximizing between its own ends.
Thus we have a common modulus on partition times
for all such lists in the original window.

Use successive dyadic partitions of each time
interval, choosing maximizing lists by composition.
A diagonal subsequence on dyadic times gives a
continuous path with this modulus. Each coarser
partition score is preserved, by superadditivity
and continuity. Approximation then gives equality
on all partitions and hence on all subpaths.
The cumulative score at an interior time is both
the score from the start to that time and $V$ less
the remaining score. These two continuous formulas
extend respectively to the final and initial time.
The bounds on all lists give the last assertion.
\end{proof}

