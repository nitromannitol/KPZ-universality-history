
\noindent
At every site of $\Z^2$ put an independent copy of a pair
of real rewards $(\eta_0,\eta_1)$, with any dependence
inside the pair. Charge $\eta_i$ for a step $(i,1)$ at
its departure, or throughout at arrival. Let $G$ denote
either the maximum of path scores or the logarithm of the
sum of their exponentials. Write, with an independent copy
$\hat\eta$,
\[
 V=\max(0,\eta_0,\eta_1),\qquad
 D=\max\{\min(\eta_0^-,\eta_1^-),\min(\eta_0^-,\hat\eta_1^-)\}.
\]

\begin{principal}\label{amain}
\proved Suppose
\[
      \PP(V>u)=O(u^{-r}),\quad 5<r\le 6,\qquad
                          \PP(D>u)=o(u^{-5}).
\]
At $0<v<1$ let $f(v),s(v)$ be the limits in probability
of $G((0,0),(\lfloor nv\rfloor,n))/n$ and its essential
supremum, respectively. Suppose $f(v)<s(v)$.

For $r=6$, at every such velocity, $f$ is locally
$C^{2,\alpha}$ for some $\alpha>0$, $f''(v)<0$ and there
are constants $A,H>0$ such that, for
$p_n(x,s)=(nvs+A n^{2/3}x,ns)$,
\[
 \frac{G(p_n(x,s),p_n(y,t))-n f(v)(t-s)-f'(v)A n^{2/3}(y-x)}
      {H n^{1/3}}\ \tod\ \DL(x,s;y,t)
\]
in law locally uniformly on $s<t$. Here $\DL$ is the
standard directed landscape. Interpolate multilinearly
on the physical grid, filling missing entries by zero.

For $5<r<6$ the same holds on an open set whose complement
among these velocities has Hausdorff dimension at most
$1/(r-4)$. The exact set is where $f''(v)$ exists,
is finite and is strictly negative. In either range the
test on $D$ and the strict gap are necessary.
\end{principal}

\noindent
For example two independent edge rewards with a common
law require $\PP(\eta_0<-u)=o(u^{-5/2})$ on the loss side.
One of the two coordinates may even have infinite mean
loss if the other is bounded below. The tests are on the
two better moves, one in each orientation.

\smallskip\noindent
\textbf{Status.} This is a proof using the companion
manuscripts M, P, L and C. Independent verification is
needed. The upper fifth moment alone remains open. For
vertex rewards the conclusions above are in M. For
bounded gains the entire assertion, at all speeds with
a strict gap, is in L.
\clearpage

\section*{Organization of the proof}

We build on M \citep{M}, Sections~45--50, which treat
a common vertex reward. P \citep{P} permits dependent
edge rewards with an absolute exponential moment and
L \citep{L} removes the assumption on the individual
losses when the gains have an exponential moment.
C \citep{C} gives the rate and endpoint tests. We prove
the additional estimates required for power tails. We
can assume that $V$ has unbounded support, so that
$s(v)=\infty$ for every $0<v<1$ by the prescribed path argument of C,
Lemma~1.2. At either temperature use a single path
with a step of the unbounded type and restrict every
other pair to a fixed bounded set of positive probability.
The bounded gain case is covered by L, Theorem~1.
In particular no assumption of a density is used.

There are two obstacles even to passing the fluctuation
estimates to this setting.
\begin{enumerate}
\item A fixed point score can have mean $-\infty$ for
every finite duration. Raising the most expensive moves
can make otherwise inaccessible gains available. We
isolate large rewards on a path and cut the path
immediately before and after each such payment. This
avoids any need to control the change by the size of
an individual loss.
\item The covariance argument at the sixth power
conditions on events in overlapping boxes of many
different sizes. In P the event for a box can depend
on the price profile at its entrance. Here a link
through the preceding time interval permits us to
use one fixed starting station in the box. The events
are then increasing functions of a common independent
array of uniforms in their own boxes.
\end{enumerate}
We write $\bigoplus$ for the aggregation in use.
An upper cutoff $H$ and a floor $B$ mean replacing
each individual score $x$ by $x\wedge H$ and $x\vee(-B)$,
respectively, with infinity allowed for no change.
A rapid error at $n$ is $O_a(n^{-a})$ for every fixed $a$.
Positive constants in bounds can depend on the law,
fixed compact sets of velocities or prices and the
parameters specified in the proof. We keep them uniform
when varying cutoffs as indicated.

