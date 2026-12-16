
\subsection{Prescribed endpoints}

\begin{lemma}\label{fixed}
Use the simultaneous estimates just given.
For a duration $h$ and units $a_0$ with
$1\le h/a_0\le n^{100}$ and
$n^{-90}\le a_0\le100n$, let a path have slack
at most $S_{a_0}$ and whole velocity at most
$D u_{a_0}$ in magnitude. Then on every subarc
of duration $j\ge a_0$ its velocity has magnitude
at most $\Lambda u_{a_0}$. The power in $\Lambda$
depends only on the fixed test parameters and $D$.
\end{lemma}

\begin{proof}
Take nested intervals from the whole arc to the
given one by halving, with at most one ratio below
two and all ratios in $[1,2]$. The intervals can
be chosen to have a common left or right endpoint
at each step when the requested arc is at an end.
In general the following argument allows two
complementary pieces.

Start with an amplitude $A\ge1$ fixed above $D$,
in units $a=a_0/A^3$. The starting velocity is at
most one in magnitude in these units. We shall
restart with a fixed multiple of $A$ whenever a
velocity of magnitude above a certain constant $B$
is reached. Write $T$ for the current starting
duration in units $a$. We follow the nested list
until just before a parent of duration below a
large fixed power of the logarithm, or up to and
including the first crossing of $B$, or until
the desired interval is reached.

\step{The cost of crossing}
Use a fixed large slope cutoff $P$ and put
\[
   f(z)=\sup_{|p|\le P}\big(pz-F_a^*(p)\big).
\]
Choose $B>2$ so large, then $P$ large enough, that
$f=F_a$ on $[-B,B]$ and the following convex
function $g$ has $g(z)\ge1$ for $|z|\ge B$.
Set $g=0$ on $[-1,1]$. To the right use $f$
less its supporting line at $1$, and to the left
$f$ less its supporting line at $-1$. This works
by \eqref{Fbound} and the uniform slope bounds at
$\pm1$. Both $g$ and $f-g$ are convex by their
one-sided slopes at the joins.

At a parent of duration $l$ before crossing,
velocity $v$, split off the requested child and
write $l_i,v_i$ for the durations and velocities
of all the resulting nonempty pieces, in these
units. Thus $\sum l_i v_i=lv$ and $\sum l_i=l$.
Use the lower chord on the parent, which has
$|v|\le B$, and the upper lines with $|p|\le P$
on the pieces. In the current units the slack is
at most $A$, whence
\[
 \sum_i l_i g(v_i)-l g(v)
 \le \sum_i l_i f(v_i)-l f(v)
 \le C\Lambda l^{1-\beta}+A.
\]
The first bound is Jensen for $f-g$. The argument
for short complementary pieces in Lemma~\ref{natural}
applies here too. Drop the complementary $g$ terms
and sum down the list, whose length is $O(\log n)$.
Since $g$ vanishes at the initial velocity, a
crossing at duration $T'$ requires
\begin{equation}\label{reset}
        T'\le C\Lambda T^{1-\beta}+C A\log(2+n).
\end{equation}
In this proof we can take $\beta$ at most $1/4$.
As $A^3\le T$, the right side is bounded by
$\Lambda T^{1-\beta}$ with an enlarged $\Lambda$.

\step{Iteration}
On crossing, if the last parent duration $l$ is
at least a sufficiently large power of the logarithm,
the new velocity has magnitude at most a constant
$B_1>B$. Indeed apply the rough quadratic estimates
\eqref{global} using the parent lower bound and
the upper bounds for the child and the rest. The
child has length at least $l/2$, and
$A\le l^{1/3}$ since every parent has physical
duration at least $a_0$. Thus the terms
$\Lambda l^{1/3}+A$ are at most $l$ after increasing
the logarithmic threshold. Restart at amplitude
$B_1 A$ with duration at most
$B_1^3\Lambda T^{1-\beta}$ by \eqref{reset}.

After $k$ such restarts the logarithm of the current
duration is at most
\[
        (1-\beta)^k\log T_{\rm initial}
                 +\beta^{-1}\log(B_1^3\Lambda).
\]
After $O(1+\log\log n)$ restarts this is
$O(1+\log\log n)$. Throughout these restarts $A$
is bounded by a fixed power of the logarithm, so
all the units used have $a\ge n^{-300}$, as
promised. If the target has already been reached
this proves the desired velocity bound. If any
starting or last parent duration is bounded by a
power of the logarithm, its velocity was bounded
by a fixed constant before the last step.
Use the rough lower bound on that parent and
the upper bounds on the target and remaining pieces,
with slack at most $A$. The target duration in the
same units is at least $A^3\ge1$, so this also gives
a logarithmic power for its velocity. This proves
the lemma.
\end{proof}

In particular, changing an endpoint of any chord
of duration in $[1,100n]$ and positions of magnitude
at most $n^5$ by at most $2n^{-100}$ in space
costs at most $n^{-20}$ with rapid error, uniformly.
Apply Lemma~\ref{fixed} at $a_0=n^{-90}$.
The full velocity is at most $3 n^5<u_{a_0}$.
Replace the initial or final piece of duration
$a_0$ on an optimal path. Its displacement and
that of the replacement are bounded by
$\Lambda W_{a_0}$, and both optimal scores have
absolute value at most $\Lambda S_{a_0}$ by
\eqref{global}. Reverse the change to get both
inequalities.

