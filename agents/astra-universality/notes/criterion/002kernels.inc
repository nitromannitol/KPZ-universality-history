\section*{Products and the two tests}\label{sec:kernels}

Assume all the quantities used in the tests are measurable and
every product entry is below $+\infty$. At real spatial arguments
require the uniform conclusion over all points, using interpolation
only in discrete coordinates. On a grid interpolate affinely in
each physical coordinate, setting missing entries to zero for
interpolation only. For any fixed compact in the scaled open time
domain all its grid entries must be real with probability tending to one.
An interior velocity allows failure of any specified connection with
probability tending to zero. In (I), restrict \emph{both} indices of
a factor to each of finitely many intervals of length at most $R$
separated by at least $R$. Require a coupling of these restrictions
to independent copies with uniform error at most $R^{-k}$ except
with probability at most $C_{k,l}R^{-k}$, for every $k\ge1$, where
$l$ is the number of intervals. Missing entries must match.
No independence of distant entire rows is imposed.

\begin{proposition}\label{prop:rate}
\proved The order in \textup{(S)} passes to every product.
The conclusion on page one implies \textup{(N)}, even if we ask
only for tight local oscillations with continuous limits and a
one-point limit of unbounded upper support at the central point.
\end{proposition}

\begin{proof}
Our sign is the inverse Monge convention of
\citet[Section 2.1, (3)]{BKR}.
For maxima negate scores and use \citet[Definition 2.1 and Fact 2.4]{GGK}.
The argument also works for arbitrary suprema and missing entries.
Indeed choose two intermediate states approximating the crossed
scores. If the first state is smaller, uncross the second factor,
and if it is larger, uncross the first. Equality needs only
recombination. Infinite negative crossed sums need no proof.
For integrals apply the basic composition formula
\citep[Lemma 0.1, (0.4)]{Karlin} to $e^J,e^K$.
Each two by two minor is nonnegative, so its integral product
over ordered intermediate pairs is nonnegative. Exponentiating
the score inequality shows exactly why that sign is needed.

The centered scores on both unit rectangles in the definition of
$b_m$ have oscillation $o_{\PP}(m^{1/3})$, including their union,
by the modulus. The centering differs there from $mb$ by $O(1)$.
With positive probability all those scores exceed $mb+m^{1/3}$
for each large enough $m$. Fix one such $m$. Then $b_m(v)>b$,
and $G_n/n\to b$ in probability proves (N).
\end{proof}

\noindent
The product formulation was suggested by A.~Bou-Rabee.
The spatial width of the test is the one proposed in the
Astra adviser note of 15 December for products in a time window.
Here we use just one time step. The distinction between entire
rows and restrictions to intervals matters even for bounded marks.
